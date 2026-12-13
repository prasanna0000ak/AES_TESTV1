
#include "xil_io.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

/* Built-in Xilinx standalone BSP UART character I/O (requires stdin/stdout = psu_uart_0) */
extern char8 inbyte(void);
extern void outbyte(char8 c);

#define ENC_BASEADDR 0xA0000000U
#define DEC_BASEADDR 0xA0001000U
#define BRAM_BASEADDR 0xA0002000U

/* Group A (Encrypt) Offsets - MSB word [127:96] at lower offset */
#define ENC_CONTROL 0x00U
#define ENC_STATUS 0x04U
#define ENC_PT0 0x10U
#define ENC_PT1 0x14U
#define ENC_PT2 0x18U
#define ENC_PT3 0x1CU
#define ENC_KEY0 0x20U
#define ENC_KEY1 0x24U
#define ENC_KEY2 0x28U
#define ENC_KEY3 0x2CU
#define ENC_CT0 0x30U
#define ENC_CT1 0x34U
#define ENC_CT2 0x38U
#define ENC_CT3 0x3CU

/* Group B (Decrypt) Offsets - LSB word [31:0] at lower offset */
#define DEC_CONTROL 0x00U
#define DEC_STATUS 0x04U
#define DEC_KEY0 0x10U
#define DEC_KEY1 0x14U
#define DEC_KEY2 0x18U
#define DEC_KEY3 0x1CU
#define DEC_DIN0 0x20U
#define DEC_DIN1 0x24U
#define DEC_DIN2 0x28U
#define DEC_DIN3 0x2CU
#define DEC_DOUT0 0x30U
#define DEC_DOUT1 0x34U
#define DEC_DOUT2 0x38U
#define DEC_DOUT3 0x3CU

#define START_MASK 0x00000001U
#define DONE_MASK 0x00000002U
#define MAX_POLLS 1000000U

static void reg_write(u32 base, u32 off, u32 val)
{
    Xil_Out32((UINTPTR)base + (UINTPTR)off, val);
    __asm__ volatile ("dsb sy" ::: "memory");
    (void)Xil_In32((UINTPTR)base + (UINTPTR)0x04U);
}

static u32 reg_read(u32 base, u32 off)
{
    return Xil_In32((UINTPTR)base + (UINTPTR)off);
}

static int hex_val(char c)
{
    if (c >= '0' && c <= '9') return (int)(c - '0');
    if (c >= 'a' && c <= 'f') return (int)(c - 'a' + 10);
    if (c >= 'A' && c <= 'F') return (int)(c - 'A' + 10);
    return -1;
}

/* Reads exactly 32 hex chars from UART into 4 MSB-first 32-bit words. */
static void read_hex_128(const char *prompt, u32 out_words[4])
{
    char buf[32];
    int count = 0;
    int i, j;

    xil_printf("%s", prompt);

    while (count < 32) {
        char c = (char)inbyte();

        /* Handle Backspace / Delete */
        if ((c == '\b' || c == 0x7F) && count > 0) {
            count--;
            outbyte('\b');
            outbyte(' ');
            outbyte('\b');
            continue;
        }

        if (hex_val(c) >= 0) {
            buf[count++] = c;
            outbyte(c);
        }
    }
    xil_printf("\r\n");

    for (i = 0; i < 4; ++i) {
        u32 word = 0U;
        for (j = 0; j < 8; ++j) {
            word = (word << 4) | (u32)hex_val(buf[i * 8 + j]);
        }
        out_words[i] = word;
    }
}

int main(void)
{
    u32 orig_pt[4];
    u32 key[4];
    u32 ct_from_enc[4];
    u32 ct_from_bram[4];
    u32 rec_pt[4];
    u32 status = 0U;
    u32 polls;
    int passed;

    xil_printf(" ZCU104 JOINT AES-128 RUNTIME ENCRYPT -> BRAM -> DECRYPT\r\n");
    xil_printf(" Encrypt Base : 0x%08x\r\n", (unsigned int)ENC_BASEADDR);
    xil_printf(" Decrypt Base : 0x%08x\r\n", (unsigned int)DEC_BASEADDR);
    xil_printf(" Shared BRAM : 0x%08x\r\n", (unsigned int)BRAM_BASEADDR);

    while (1) {
        xil_printf("\r\nNew AES-128 Transaction (enter 32 hex chars each)\r\n");
        read_hex_128("Enter 128-bit KEY (32 hex): ", key);
        read_hex_128("Enter 128-bit PLAINTEXT (32 hex): ", orig_pt);

        /* STEP 1: Encrypt (Group A, MSB-first) */
        reg_write(ENC_BASEADDR, ENC_PT0, orig_pt[0]);
        reg_write(ENC_BASEADDR, ENC_PT1, orig_pt[1]);
        reg_write(ENC_BASEADDR, ENC_PT2, orig_pt[2]);
        reg_write(ENC_BASEADDR, ENC_PT3, orig_pt[3]);

        reg_write(ENC_BASEADDR, ENC_KEY0, key[0]);
        reg_write(ENC_BASEADDR, ENC_KEY1, key[1]);
        reg_write(ENC_BASEADDR, ENC_KEY2, key[2]);
        reg_write(ENC_BASEADDR, ENC_KEY3, key[3]);

        reg_write(ENC_BASEADDR, ENC_CONTROL, START_MASK);

        for (polls = 0U; polls < MAX_POLLS; ++polls) {
            status = reg_read(ENC_BASEADDR, ENC_STATUS);
            if ((status & DONE_MASK) != 0U) break;
        }
        if ((status & DONE_MASK) == 0U) {
            xil_printf("[FAIL] Encryption timeout! STATUS=0x%08x\r\n", (unsigned int)status);
            continue;
        }

        ct_from_enc[0] = reg_read(ENC_BASEADDR, ENC_CT0);
        ct_from_enc[1] = reg_read(ENC_BASEADDR, ENC_CT1);
        ct_from_enc[2] = reg_read(ENC_BASEADDR, ENC_CT2);
        ct_from_enc[3] = reg_read(ENC_BASEADDR, ENC_CT3);

        xil_printf("AES-128 Key: %08x%08x%08x%08x\r\n",(unsigned int)key[0], (unsigned int)key[1],(unsigned int)key[2], (unsigned int)key[3]);
        
        xil_printf("Original Plaintext: %08x%08x%08x%08x\r\n",(unsigned int)orig_pt[0], (unsigned int)orig_pt[1],(unsigned int)orig_pt[2], (unsigned int)orig_pt[3]);

        xil_printf("Encrypted Cipher: %08x%08x%08x%08x\r\n",(unsigned int)ct_from_enc[0], (unsigned int)ct_from_enc[1],
                    (unsigned int)ct_from_enc[2], (unsigned int)ct_from_enc[3]);

        /* STEP 2: Stage Ciphertext in Shared BRAM */
        reg_write(BRAM_BASEADDR, 0x00U, ct_from_enc[0]);
        reg_write(BRAM_BASEADDR, 0x04U, ct_from_enc[1]);
        reg_write(BRAM_BASEADDR, 0x08U, ct_from_enc[2]);
        reg_write(BRAM_BASEADDR, 0x0CU, ct_from_enc[3]);
        xil_printf("[OK] Ciphertext staged in Shared BRAM @ 0x%08x\r\n", (unsigned int)BRAM_BASEADDR);

        /* STEP 3: Read from Shared BRAM & Decrypt (Group B, LSB-first) */
        ct_from_bram[0] = reg_read(BRAM_BASEADDR, 0x00U);
        ct_from_bram[1] = reg_read(BRAM_BASEADDR, 0x04U);
        ct_from_bram[2] = reg_read(BRAM_BASEADDR, 0x08U);
        ct_from_bram[3] = reg_read(BRAM_BASEADDR, 0x0CU);

        reg_write(DEC_BASEADDR, DEC_STATUS, DONE_MASK);

        reg_write(DEC_BASEADDR, DEC_KEY0, key[3]);
        reg_write(DEC_BASEADDR, DEC_KEY1, key[2]);
        reg_write(DEC_BASEADDR, DEC_KEY2, key[1]);
        reg_write(DEC_BASEADDR, DEC_KEY3, key[0]);

        reg_write(DEC_BASEADDR, DEC_DIN0, ct_from_bram[3]);
        reg_write(DEC_BASEADDR, DEC_DIN1, ct_from_bram[2]);
        reg_write(DEC_BASEADDR, DEC_DIN2, ct_from_bram[1]);
        reg_write(DEC_BASEADDR, DEC_DIN3, ct_from_bram[0]);

        reg_write(DEC_BASEADDR, DEC_CONTROL, START_MASK);

        for (polls = 0U; polls < MAX_POLLS; ++polls) {
            status = reg_read(DEC_BASEADDR, DEC_STATUS);
            if ((status & DONE_MASK) != 0U) break;
        }
        if ((status & DONE_MASK) == 0U) {
            xil_printf("[FAIL] Decryption timeout! STATUS=0x%08x\r\n", (unsigned int)status);
            continue;
        }

        rec_pt[3] = reg_read(DEC_BASEADDR, DEC_DOUT0);
        rec_pt[2] = reg_read(DEC_BASEADDR, DEC_DOUT1);
        rec_pt[1] = reg_read(DEC_BASEADDR, DEC_DOUT2);
        rec_pt[0] = reg_read(DEC_BASEADDR, DEC_DOUT3);

        reg_write(DEC_BASEADDR, DEC_STATUS, DONE_MASK);

        xil_printf("Recovered Plaintext: %08x%08x%08x%08x\r\n",(unsigned int)rec_pt[0], (unsigned int)rec_pt[1],(unsigned int)rec_pt[2], (unsigned int)rec_pt[3]);

        passed = (rec_pt[0] == orig_pt[0]) && (rec_pt[1] == orig_pt[1]) && (rec_pt[2] == orig_pt[2]) && (rec_pt[3] == orig_pt[3]);

        xil_printf(passed ? " JOINT ENCRYPT -> BRAM -> DECRYPT: PASS\r\n" : " JOINT ENCRYPT -> BRAM -> DECRYPT: FAIL\r\n");
    }

    return XST_SUCCESS;
}
