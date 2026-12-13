//------------------------------------------------------------------------------
// Module: aes_decrypt_axi_S00_AXI
// Standard: Verilog-2001
// Description:
//   Robust, synthesizable AXI4-Lite slave interface for AES-128 Decryption core.
//   Full compliance with ARM AXI4-Lite protocol specifications:
//     - Independent AW and W channel arrival tracking (no deadlock if AW or W is delayed)
//     - Stable BVALID until BREADY handshake
//     - AR channel backpressure checking (no new AR accepted unless R response ready)
//     - Stable RVALID, RDATA, and RRESP until RREADY handshake
//     - 16 32-bit registers (64-byte address space, no address aliasing)
//     - WSTRB byte-enable support across all writeable registers
//     - Clean 1-cycle start pulse with busy gating
//     - Sticky DONE status with Write-1-to-Clear priority handling
//------------------------------------------------------------------------------
`timescale 1ns / 1ps

module aes_decrypt_axi_S00_AXI #
(
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 6
)
(
    // AXI4-Lite Clock and Reset
    input  wire                              S_AXI_ACLK,
    input  wire                              S_AXI_ARESETN,
    // Write Address Channel
    input  wire [C_S_AXI_ADDR_WIDTH-1 : 0]   S_AXI_AWADDR,
    input  wire [2 : 0]                      S_AXI_AWPROT,
    input  wire                              S_AXI_AWVALID,
    output wire                              S_AXI_AWREADY,
    // Write Data Channel
    input  wire [C_S_AXI_DATA_WIDTH-1 : 0]   S_AXI_WDATA,
    input  wire [(C_S_AXI_DATA_WIDTH/8)-1:0] S_AXI_WSTRB,
    input  wire                              S_AXI_WVALID,
    output wire                              S_AXI_WREADY,
    // Write Response Channel
    output wire [1 : 0]                      S_AXI_BRESP,
    output wire                              S_AXI_BVALID,
    input  wire                              S_AXI_BREADY,
    // Read Address Channel
    input  wire [C_S_AXI_ADDR_WIDTH-1 : 0]   S_AXI_ARADDR,
    input  wire [2 : 0]                      S_AXI_ARPROT,
    input  wire                              S_AXI_ARVALID,
    output wire                              S_AXI_ARREADY,
    // Read Data Channel
    output wire [C_S_AXI_DATA_WIDTH-1 : 0]   S_AXI_RDATA,
    output wire [1 : 0]                      S_AXI_RRESP,
    output wire                              S_AXI_RVALID,
    input  wire                              S_AXI_RREADY
);

    // Address decoding constants
    localparam integer ADDR_LSB = 2; // 32-bit word alignment
    localparam integer OPT_MEM_ADDR_BITS = 3; // bits [5:2] select 16 registers

    // Internal Slave Registers
    reg [31:0] key0_reg;
    reg [31:0] key1_reg;
    reg [31:0] key2_reg;
    reg [31:0] key3_reg;

    reg [31:0] din0_reg;
    reg [31:0] din1_reg;
    reg [31:0] din2_reg;
    reg [31:0] din3_reg;

    reg [31:0] dout0_reg;
    reg [31:0] dout1_reg;
    reg [31:0] dout2_reg;
    reg [31:0] dout3_reg;

    reg        sticky_done;
    reg        aes_start;

    // AES Core Wires
    wire [127:0] aes_key;
    wire [127:0] aes_ciphertext;
    wire [127:0] aes_plaintext;
    wire         aes_busy;
    wire         aes_done;

    // 128-bit Key & Ciphertext assembly (least significant word first)
    assign aes_key        = {key3_reg, key2_reg, key1_reg, key0_reg};
    assign aes_ciphertext = {din3_reg, din2_reg, din1_reg, din0_reg};

    // Instantiate AES-128 Decryption Core
    aes_inv_cipher u_aes_decrypt (
        .clk   (S_AXI_ACLK),
        .rst_n (S_AXI_ARESETN),
        .start (aes_start),
        .key   (aes_key),
        .din   (aes_ciphertext),
        .dout  (aes_plaintext),
        .busy  (aes_busy),
        .done  (aes_done)
    );

    //--------------------------------------------------------------------------
    // AXI4-Lite Write Channels (AW, W, B) with Independent Arrival Handling
    //--------------------------------------------------------------------------
    reg                            axi_awready;
    reg                            axi_wready;
    reg [1:0]                      axi_bresp;
    reg                            axi_bvalid;

    reg [C_S_AXI_ADDR_WIDTH-1 : 0] latched_awaddr;
    reg                            aw_received;
    reg [C_S_AXI_DATA_WIDTH-1 : 0] latched_wdata;
    reg [(C_S_AXI_DATA_WIDTH/8)-1:0] latched_wstrb;
    reg                            w_received;

    // Write channel can accept when no response is currently stalled
    wire write_can_accept = (~axi_bvalid || S_AXI_BREADY);

    // Commit condition: both address and data are valid (either previously latched or handshaking this cycle)
    wire aw_active = aw_received || (axi_awready && S_AXI_AWVALID);
    wire w_active  = w_received  || (axi_wready  && S_AXI_WVALID);
    wire write_commit = aw_active && w_active && write_can_accept;

    // Active signals for register assignment
    wire [C_S_AXI_ADDR_WIDTH-1 : 0]   eff_awaddr = aw_received ? latched_awaddr : S_AXI_AWADDR;
    wire [C_S_AXI_DATA_WIDTH-1 : 0]   eff_wdata  = w_received  ? latched_wdata  : S_AXI_WDATA;
    wire [(C_S_AXI_DATA_WIDTH/8)-1:0] eff_wstrb  = w_received  ? latched_wstrb  : S_AXI_WSTRB;

    // AW Channel Ready and Latch
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_awready    <= 1'b0;
            latched_awaddr <= {C_S_AXI_ADDR_WIDTH{1'b0}};
            aw_received    <= 1'b0;
        end else begin
            // Clear on successful commit
            if (write_commit) begin
                aw_received    <= 1'b0;
                axi_awready    <= 1'b0;
            end else if (S_AXI_AWVALID && !axi_awready && !aw_received && write_can_accept) begin
                axi_awready    <= 1'b1;
                latched_awaddr <= S_AXI_AWADDR;
                aw_received    <= 1'b1;
            end else begin
                axi_awready    <= 1'b0;
            end
        end
    end

    // W Channel Ready and Latch
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_wready    <= 1'b0;
            latched_wdata <= {C_S_AXI_DATA_WIDTH{1'b0}};
            latched_wstrb <= {(C_S_AXI_DATA_WIDTH/8){1'b0}};
            w_received    <= 1'b0;
        end else begin
            // Clear on successful commit
            if (write_commit) begin
                w_received    <= 1'b0;
                axi_wready    <= 1'b0;
            end else if (S_AXI_WVALID && !axi_wready && !w_received && write_can_accept) begin
                axi_wready    <= 1'b1;
                latched_wdata <= S_AXI_WDATA;
                latched_wstrb <= S_AXI_WSTRB;
                w_received    <= 1'b1;
            end else begin
                axi_wready    <= 1'b0;
            end
        end
    end

    // B Channel: Response Generation
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_bvalid <= 1'b0;
            axi_bresp  <= 2'b00; // OKAY
        end else begin
            if (write_commit) begin
                axi_bvalid <= 1'b1;
                axi_bresp  <= 2'b00; // OKAY
            end else if (S_AXI_BREADY && axi_bvalid) begin
                axi_bvalid <= 1'b0;
            end
        end
    end

    // Memory-mapped Register Write Logic
    integer byte_index;
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            key0_reg    <= 32'h0;
            key1_reg    <= 32'h0;
            key2_reg    <= 32'h0;
            key3_reg    <= 32'h0;
            din0_reg    <= 32'h0;
            din1_reg    <= 32'h0;
            din2_reg    <= 32'h0;
            din3_reg    <= 32'h0;
            dout0_reg   <= 32'h0;
            dout1_reg   <= 32'h0;
            dout2_reg   <= 32'h0;
            dout3_reg   <= 32'h0;
            sticky_done <= 1'b0;
            aes_start   <= 1'b0;
        end else begin
            // Default: aes_start is a single-cycle pulse
            aes_start <= 1'b0;

            // Capture plaintext when core finishes
            if (aes_done) begin
                dout0_reg   <= aes_plaintext[31:0];
                dout1_reg   <= aes_plaintext[63:32];
                dout2_reg   <= aes_plaintext[95:64];
                dout3_reg   <= aes_plaintext[127:96];
                sticky_done <= 1'b1;
            end

            // Process Write Transaction Commit
            if (write_commit) begin
                case (eff_awaddr[ADDR_LSB+OPT_MEM_ADDR_BITS : ADDR_LSB])
                    4'h0: begin // CONTROL Register (0x00)
                        if (eff_wstrb[0] && eff_wdata[0]) begin
                            // Only trigger start if core is idle
                            if (!aes_busy) begin
                                aes_start   <= 1'b1;
                                sticky_done <= 1'b0; // Clear DONE on new start
                            end
                        end
                    end

                    4'h1: begin // STATUS Register (0x04) - Write-1-to-Clear bit 1
                        if (eff_wstrb[0] && eff_wdata[1]) begin
                            // Priority: if aes_done occurred this cycle, keep sticky_done high
                            if (!aes_done) begin
                                sticky_done <= 1'b0;
                            end
                        end
                    end

                    4'h2, 4'h3: begin
                        // 0x08, 0x0C: RESERVED (no action)
                    end

                    4'h4: begin // KEY0 (0x10)
                        for (byte_index = 0; byte_index < 4; byte_index = byte_index + 1)
                            if (eff_wstrb[byte_index])
                                key0_reg[(byte_index*8) +: 8] <= eff_wdata[(byte_index*8) +: 8];
                    end

                    4'h5: begin // KEY1 (0x14)
                        for (byte_index = 0; byte_index < 4; byte_index = byte_index + 1)
                            if (eff_wstrb[byte_index])
                                key1_reg[(byte_index*8) +: 8] <= eff_wdata[(byte_index*8) +: 8];
                    end

                    4'h6: begin // KEY2 (0x18)
                        for (byte_index = 0; byte_index < 4; byte_index = byte_index + 1)
                            if (eff_wstrb[byte_index])
                                key2_reg[(byte_index*8) +: 8] <= eff_wdata[(byte_index*8) +: 8];
                    end

                    4'h7: begin // KEY3 (0x1C)
                        for (byte_index = 0; byte_index < 4; byte_index = byte_index + 1)
                            if (eff_wstrb[byte_index])
                                key3_reg[(byte_index*8) +: 8] <= eff_wdata[(byte_index*8) +: 8];
                    end

                    4'h8: begin // DIN0 (0x20)
                        for (byte_index = 0; byte_index < 4; byte_index = byte_index + 1)
                            if (eff_wstrb[byte_index])
                                din0_reg[(byte_index*8) +: 8] <= eff_wdata[(byte_index*8) +: 8];
                    end

                    4'h9: begin // DIN1 (0x24)
                        for (byte_index = 0; byte_index < 4; byte_index = byte_index + 1)
                            if (eff_wstrb[byte_index])
                                din1_reg[(byte_index*8) +: 8] <= eff_wdata[(byte_index*8) +: 8];
                    end

                    4'hA: begin // DIN2 (0x28)
                        for (byte_index = 0; byte_index < 4; byte_index = byte_index + 1)
                            if (eff_wstrb[byte_index])
                                din2_reg[(byte_index*8) +: 8] <= eff_wdata[(byte_index*8) +: 8];
                    end

                    4'hB: begin // DIN3 (0x2C)
                        for (byte_index = 0; byte_index < 4; byte_index = byte_index + 1)
                            if (eff_wstrb[byte_index])
                                din3_reg[(byte_index*8) +: 8] <= eff_wdata[(byte_index*8) +: 8];
                    end

                    // 0x30..0x3C: DOUT0..DOUT3 are Read-Only (writes ignored)
                    default: ;
                endcase
            end
        end
    end

    //--------------------------------------------------------------------------
    // AXI4-Lite Read Channels (AR, R) with Backpressure Protection
    //--------------------------------------------------------------------------
    reg                            axi_arready;
    reg [C_S_AXI_ADDR_WIDTH-1 : 0] axi_araddr;
    reg                            axi_rvalid;
    reg [1:0]                      axi_rresp;
    reg [C_S_AXI_DATA_WIDTH-1 : 0] axi_rdata;

    // Slave can ONLY accept a new read address if R response is not stalled
    wire read_can_accept = (~axi_rvalid || S_AXI_RREADY);

    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_arready <= 1'b0;
            axi_araddr  <= {C_S_AXI_ADDR_WIDTH{1'b0}};
        end else begin
            if (~axi_arready && S_AXI_ARVALID && read_can_accept) begin
                axi_arready <= 1'b1;
                axi_araddr  <= S_AXI_ARADDR;
            end else begin
                axi_arready <= 1'b0;
            end
        end
    end

    // Read Data Multiplexer
    reg [C_S_AXI_DATA_WIDTH-1 : 0] mux_data_out;
    always @(*) begin
        case (axi_araddr[ADDR_LSB+OPT_MEM_ADDR_BITS : ADDR_LSB])
            4'h0: mux_data_out = 32'h00000000;                     // CONTROL (Reads 0)
            4'h1: mux_data_out = {30'h0, sticky_done, aes_busy};  // STATUS: [1]=DONE, [0]=BUSY
            4'h2: mux_data_out = 32'h00000000;                     // RESERVED
            4'h3: mux_data_out = 32'h00000000;                     // RESERVED
            4'h4: mux_data_out = key0_reg;                         // KEY0 (0x10)
            4'h5: mux_data_out = key1_reg;                         // KEY1 (0x14)
            4'h6: mux_data_out = key2_reg;                         // KEY2 (0x18)
            4'h7: mux_data_out = key3_reg;                         // KEY3 (0x1C)
            4'h8: mux_data_out = din0_reg;                         // DIN0 (0x20)
            4'h9: mux_data_out = din1_reg;                         // DIN1 (0x24)
            4'hA: mux_data_out = din2_reg;                         // DIN2 (0x28)
            4'hB: mux_data_out = din3_reg;                         // DIN3 (0x2C)
            4'hC: mux_data_out = dout0_reg;                        // DOUT0 (0x30)
            4'hD: mux_data_out = dout1_reg;                        // DOUT1 (0x34)
            4'hE: mux_data_out = dout2_reg;                        // DOUT2 (0x38)
            4'hF: mux_data_out = dout3_reg;                        // DOUT3 (0x3C)
            default: mux_data_out = 32'h00000000;
        endcase
    end

    // R Channel Handshake and Data Stabilization
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            axi_rvalid <= 1'b0;
            axi_rresp  <= 2'b00;
            axi_rdata  <= 32'h0;
        end else begin
            if (axi_arready && S_AXI_ARVALID) begin
                axi_rvalid <= 1'b1;
                axi_rresp  <= 2'b00; // OKAY
                axi_rdata  <= mux_data_out;
            end else if (axi_rvalid && S_AXI_RREADY) begin
                axi_rvalid <= 1'b0;
            end
            // When axi_rvalid && !S_AXI_RREADY, axi_rdata and axi_rresp remain completely unchanged!
        end
    end

    // Assign top-level outputs
    assign S_AXI_AWREADY = axi_awready;
    assign S_AXI_WREADY  = axi_wready;
    assign S_AXI_BRESP   = axi_bresp;
    assign S_AXI_BVALID  = axi_bvalid;
    assign S_AXI_ARREADY = axi_arready;
    assign S_AXI_RDATA   = axi_rdata;
    assign S_AXI_RRESP   = axi_rresp;
    assign S_AXI_RVALID  = axi_rvalid;

endmodule
