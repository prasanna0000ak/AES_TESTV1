/*
 * AES-128 decryption AXI4-Lite demonstration on AMD ZCU104.
 * Board: Zynq UltraScale+ MPSoC ZCU104 (XCZU7EV).
 * CPU: Cortex-A53 (standalone/bare-metal Vitis application).
 * Custom RTL IP instance: AXI_AES_0 (aes_decrypt_axi).
 *
 * IMPORTANT: AES_BASEADDR must match the AXI_AES_0 address in the
 * FINAL ZCU104 Vivado Address Editor and exported XSA/xparameters.h.
 * 0x43C00000 was the address in the PREVIOUS Zynq-7000 project.
 * DO NOT assume it remains valid after switching to ZCU104.
 *
 * BSP: configure standalone stdout for the physical board's UART.
 */

#include "xil_io.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

/* Replace this with the address from YOUR ZCU104 Address Editor. */
#define AES_BASEADDR             0x43C00000U

/* Fixed offsets implemented by our aes_decrypt_axi AXI slave. */
#define AES_CONTROL              0x00U
#define AES_STATUS               0x04U
#define AES_KEY0                 0x10U
#define AES_KEY1                 0x14U
#define AES_KEY2                 0x18U
#define AES_KEY3                 0x1CU
#define AES_DIN0                 0x20U
#define AES_DIN1                 0x24U
#define AES_DIN2                 0x28U
#define AES_DIN3                 0x2CU
#define AES_DOUT0                0x30U
#define AES_DOUT1                0x34U
#define AES_DOUT2                0x38U
#define AES_DOUT3                0x3CU

#define AES_START                0x00000001U
#define AES_DONE                 0x00000002U
#define AES_MAX_STATUS_POLLS     1000000U

static void aes_write(u32 offset, u32 value)
{
    Xil_Out32((UINTPTR)AES_BASEADDR + (UINTPTR)offset, value);
}

static u32 aes_read(u32 offset)
{
    return Xil_In32((UINTPTR)AES_BASEADDR + (UINTPTR)offset);
}

int main(void)
{
    u32 status = 0U;
    u32 polls;
    u32 plaintext[4];
    int passed;

    xil_printf("\r\n===============================================\r\n");
    xil_printf(" ZCU104 | Zynq UltraScale+ AES-128 Decryption\r\n");
    xil_printf(" Application CPU : ARM Cortex-A53\r\n");
    xil_printf(" Vivado design   : aes_axi (ZCU104 version)\r\n");
    xil_printf(" Custom AES IP   : AXI_AES_0\r\n");
    xil_printf(" AXI base addr   : 0x%08x\r\n", (unsigned int)AES_BASEADDR);
    xil_printf("===============================================\r\n");

    /* Clear the sticky DONE status bit (write-one-to-clear). */
    aes_write(AES_STATUS, AES_DONE);

    /* Key: 000102030405060708090A0B0C0D0E0F. */
    aes_write(AES_KEY0, 0x0C0D0E0FU);
    aes_write(AES_KEY1, 0x08090A0BU);
    aes_write(AES_KEY2, 0x04050607U);
    aes_write(AES_KEY3, 0x00010203U);
    xil_printf("[OK] AES-128 key written\r\n");

    /* Ciphertext: 69C4E0D86A7B0430D8CDB78070B4C55A. */
    aes_write(AES_DIN0, 0x70B4C55AU);
    aes_write(AES_DIN1, 0xD8CDB780U);
    aes_write(AES_DIN2, 0x6A7B0430U);
    aes_write(AES_DIN3, 0x69C4E0D8U);
    xil_printf("[OK] Ciphertext written\r\n");

    /* Start the AES decryption core. */
    aes_write(AES_CONTROL, AES_START);
    xil_printf("[OK] START issued\r\n");

    /* Wait for STATUS.DONE with a bounded software timeout. */
    for (polls = 0U; polls < AES_MAX_STATUS_POLLS; ++polls) {
        status = aes_read(AES_STATUS);
        if ((status & AES_DONE) != 0U) {
            break;
        }
    }
    if ((status & AES_DONE) == 0U) {
        xil_printf("[FAIL] AES DONE timeout; STATUS=0x%08x\r\n",
                   (unsigned int)status);
        return XST_FAILURE;
    }
    xil_printf("[OK] DONE detected after %u status reads\r\n",
               (unsigned int)(polls + 1U));

    /* The hardware returns the least significant 32-bit word first. */
    plaintext[0] = aes_read(AES_DOUT0);
    plaintext[1] = aes_read(AES_DOUT1);
    plaintext[2] = aes_read(AES_DOUT2);
    plaintext[3] = aes_read(AES_DOUT3);

    xil_printf("\r\nExpected: 00112233445566778899aabbccddeeff\r\n");
    xil_printf("Actual  : %08x%08x%08x%08x\r\n",
               (unsigned int)plaintext[3],
               (unsigned int)plaintext[2],
               (unsigned int)plaintext[1],
               (unsigned int)plaintext[0]);

    passed = (plaintext[0] == 0xCCDDEEFFU) &&
             (plaintext[1] == 0x8899AABBU) &&
             (plaintext[2] == 0x44556677U) &&
             (plaintext[3] == 0x00112233U);

    /* Prepare the peripheral for a future transaction. */
    aes_write(AES_STATUS, AES_DONE);
    status = aes_read(AES_STATUS);
    if ((status & AES_DONE) != 0U) {
        xil_printf("[FAIL] DONE flag could not be cleared\r\n");
        passed = 0;
    }

    xil_printf("===============================================\r\n");
    xil_printf(passed ? " AES-128 DECRYPTION: PASS\r\n" :
                        " AES-128 DECRYPTION: FAIL\r\n");
    xil_printf("===============================================\r\n");

    return passed ? XST_SUCCESS : XST_FAILURE;
}
