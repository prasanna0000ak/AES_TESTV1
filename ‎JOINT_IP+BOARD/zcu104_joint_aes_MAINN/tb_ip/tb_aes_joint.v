//------------------------------------------------------------------------------
// Module: tb_aes_joint
// Description:
//   Self-checking joint AXI4-Lite simulation testbench connecting:
//     - Group A: aes_axi_lite (AES-128 Encryption IP)
//     - Group B: aes_decrypt_axi (AES-128 Decryption IP)
//     - Shared BRAM buffer model (bram_buf[0:3]) in the testbench
//   Verifies end-to-end Encrypt -> BRAM -> Decrypt round-trip on two NIST
//   FIPS-197 test vectors with no direct core-to-core connection.
//------------------------------------------------------------------------------
`timescale 1ns / 1ps

module tb_aes_joint;

    localparam CLK_PERIOD = 10; // 100 MHz (matches ZCU104 clk_pl_0)

    reg clk;
    reg aresetn;

    // -------------------------------------------------------------------------
    // Encryption IP (Group A: aes_axi_lite) AXI4-Lite signals
    // -------------------------------------------------------------------------
    reg  [5:0]  enc_awaddr;
    reg         enc_awvalid;
    wire        enc_awready;
    reg  [31:0] enc_wdata;
    reg  [3:0]  enc_wstrb;
    reg         enc_wvalid;
    wire        enc_wready;
    wire [1:0]  enc_bresp;
    wire        enc_bvalid;
    reg         enc_bready;
    reg  [5:0]  enc_araddr;
    reg         enc_arvalid;
    wire        enc_arready;
    wire [31:0] enc_rdata;
    wire [1:0]  enc_rresp;
    wire        enc_rvalid;
    reg         enc_rready;

    wire [127:0] enc_dbg_plaintext;
    wire [127:0] enc_dbg_key;
    wire         enc_dbg_start;

    // -------------------------------------------------------------------------
    // Decryption IP (Group B: aes_decrypt_axi) AXI4-Lite signals
    // -------------------------------------------------------------------------
    reg  [5:0]  dec_awaddr;
    reg  [2:0]  dec_awprot;
    reg         dec_awvalid;
    wire        dec_awready;
    reg  [31:0] dec_wdata;
    reg  [3:0]  dec_wstrb;
    reg         dec_wvalid;
    wire        dec_wready;
    wire [1:0]  dec_bresp;
    wire        dec_bvalid;
    reg         dec_bready;
    reg  [5:0]  dec_araddr;
    reg  [2:0]  dec_arprot;
    reg         dec_arvalid;
    wire        dec_arready;
    wire [31:0] dec_rdata;
    wire [1:0]  dec_rresp;
    wire        dec_rvalid;
    reg         dec_rready;

    // Intermediate BRAM buffer (models axi_bram_ctrl_0 + BRAM)
    reg [31:0] bram_buf [0:3];

    integer errors;

    // Clock generation (100 MHz)
    initial begin
        clk = 1'b0;
        forever #(CLK_PERIOD / 2) clk = ~clk;
    end

    // Instantiate Group A: AES-128 Encryption IP
    aes_axi_lite u_enc (
        .S_AXI_ACLK    (clk),
        .S_AXI_ARESETN (aresetn),
        .S_AXI_AWADDR  (enc_awaddr),
        .S_AXI_AWVALID (enc_awvalid),
        .S_AXI_AWREADY (enc_awready),
        .S_AXI_WDATA   (enc_wdata),
        .S_AXI_WSTRB   (enc_wstrb),
        .S_AXI_WVALID  (enc_wvalid),
        .S_AXI_WREADY  (enc_wready),
        .S_AXI_BRESP   (enc_bresp),
        .S_AXI_BVALID  (enc_bvalid),
        .S_AXI_BREADY  (enc_bready),
        .S_AXI_ARADDR  (enc_araddr),
        .S_AXI_ARVALID (enc_arvalid),
        .S_AXI_ARREADY (enc_arready),
        .S_AXI_RDATA   (enc_rdata),
        .S_AXI_RRESP   (enc_rresp),
        .S_AXI_RVALID  (enc_rvalid),
        .S_AXI_RREADY  (enc_rready),
        .plaintext     (enc_dbg_plaintext),
        .key           (enc_dbg_key),
        .start         (enc_dbg_start)
    );

    // Instantiate Group B: AES-128 Decryption IP
    aes_decrypt_axi u_dec (
        .s00_axi_aclk    (clk),
        .s00_axi_aresetn (aresetn),
        .s00_axi_awaddr  (dec_awaddr),
        .s00_axi_awprot  (dec_awprot),
        .s00_axi_awvalid (dec_awvalid),
        .s00_axi_awready (dec_awready),
        .s00_axi_wdata   (dec_wdata),
        .s00_axi_wstrb   (dec_wstrb),
        .s00_axi_wvalid  (dec_wvalid),
        .s00_axi_wready  (dec_wready),
        .s00_axi_bresp   (dec_bresp),
        .s00_axi_bvalid  (dec_bvalid),
        .s00_axi_bready  (dec_bready),
        .s00_axi_araddr  (dec_araddr),
        .s00_axi_arprot  (dec_arprot),
        .s00_axi_arvalid (dec_arvalid),
        .s00_axi_arready (dec_arready),
        .s00_axi_rdata   (dec_rdata),
        .s00_axi_rresp   (dec_rresp),
        .s00_axi_rvalid  (dec_rvalid),
        .s00_axi_rready  (dec_rready)
    );

    // -------------------------------------------------------------------------
    // AXI4-Lite Write / Read Tasks for Group A (Encryption)
    // -------------------------------------------------------------------------
    task enc_write;
        input [5:0]  addr;
        input [31:0] data;
        reg aw_done, w_done;
        begin
            @(posedge clk);
            enc_awaddr  <= addr;
            enc_awvalid <= 1'b1;
            enc_wdata   <= data;
            enc_wstrb   <= 4'hF;
            enc_wvalid  <= 1'b1;
            enc_bready  <= 1'b1;
            aw_done = 1'b0;
            w_done  = 1'b0;
            while (!aw_done || !w_done) begin
                @(posedge clk);
                if (enc_awvalid && enc_awready) begin
                    enc_awvalid <= 1'b0;
                    aw_done = 1'b1;
                end
                if (enc_wvalid && enc_wready) begin
                    enc_wvalid <= 1'b0;
                    w_done = 1'b1;
                end
            end
            while (!enc_bvalid) @(posedge clk);
            @(posedge clk);
            enc_bready <= 1'b0;
        end
    endtask

    task enc_read;
        input  [5:0]  addr;
        output [31:0] data;
        begin
            @(posedge clk);
            enc_araddr  <= addr;
            enc_arvalid <= 1'b1;
            enc_rready  <= 1'b1;
            @(posedge clk);
            while (!enc_arready) @(posedge clk);
            enc_arvalid <= 1'b0;
            while (!enc_rvalid) @(posedge clk);
            data = enc_rdata;
            @(posedge clk);
            enc_rready <= 1'b0;
        end
    endtask

    // -------------------------------------------------------------------------
    // AXI4-Lite Write / Read Tasks for Group B (Decryption)
    // -------------------------------------------------------------------------
    task dec_write;
        input [5:0]  addr;
        input [31:0] data;
        reg aw_done, w_done;
        begin
            @(posedge clk);
            dec_awaddr  <= addr;
            dec_awprot  <= 3'b000;
            dec_awvalid <= 1'b1;
            dec_wdata   <= data;
            dec_wstrb   <= 4'hF;
            dec_wvalid  <= 1'b1;
            dec_bready  <= 1'b1;
            aw_done = 1'b0;
            w_done  = 1'b0;
            while (!aw_done || !w_done) begin
                @(posedge clk);
                if (dec_awvalid && dec_awready) begin
                    dec_awvalid <= 1'b0;
                    aw_done = 1'b1;
                end
                if (dec_wvalid && dec_wready) begin
                    dec_wvalid <= 1'b0;
                    w_done = 1'b1;
                end
            end
            while (!dec_bvalid) @(posedge clk);
            @(posedge clk);
            dec_bready <= 1'b0;
        end
    endtask

    task dec_read;
        input  [5:0]  addr;
        output [31:0] data;
        begin
            @(posedge clk);
            dec_araddr  <= addr;
            dec_arprot  <= 3'b000;
            dec_arvalid <= 1'b1;
            dec_rready  <= 1'b1;
            @(posedge clk);
            while (!dec_arready) @(posedge clk);
            dec_arvalid <= 1'b0;
            while (!dec_rvalid) @(posedge clk);
            data = dec_rdata;
            @(posedge clk);
            dec_rready <= 1'b0;
        end
    endtask

    // -------------------------------------------------------------------------
    // End-to-End Joint Round-Trip Task: Encrypt -> BRAM -> Decrypt -> Compare
    // -------------------------------------------------------------------------
    task run_joint_vector;
        input [127:0] key_vec;
        input [127:0] pt_vec;
        input [127:0] exp_ct_vec;
        input integer vec_id;

        reg [31:0] status;
        reg [31:0] ct_w0, ct_w1, ct_w2, ct_w3;
        reg [31:0] rec_w0, rec_w1, rec_w2, rec_w3;
        reg [127:0] ct_full;
        reg [127:0] rec_full;
        integer polls;
        begin
            $display("------------------------------------------------------------");
            $display("[VEC %0d] Key       : %032x", vec_id, key_vec);
            $display("[VEC %0d] Plaintext : %032x", vec_id, pt_vec);

            // 1. Write Plaintext & Key to Encryption IP (MSB-first)
            enc_write(6'h10, pt_vec[127:96]);
            enc_write(6'h14, pt_vec[95:64]);
            enc_write(6'h18, pt_vec[63:32]);
            enc_write(6'h1C, pt_vec[31:0]);

            enc_write(6'h20, key_vec[127:96]);
            enc_write(6'h24, key_vec[95:64]);
            enc_write(6'h28, key_vec[63:32]);
            enc_write(6'h2C, key_vec[31:0]);

            // Start Encryption
            enc_write(6'h00, 32'h00000001);

            // Poll Encryption STATUS bit[1] (done)
            status = 32'h0;
            polls  = 0;
            while (((status & 32'h2) == 0) && (polls < 1000)) begin
                enc_read(6'h04, status);
                polls = polls + 1;
            end
            if ((status & 32'h2) == 0) begin
                $display("[FAIL] VEC %0d: Encryption timeout!", vec_id);
                errors = errors + 1;
            end

            // Read Ciphertext from Encryption IP and store into BRAM buffer
            enc_read(6'h30, ct_w0);
            enc_read(6'h34, ct_w1);
            enc_read(6'h38, ct_w2);
            enc_read(6'h3C, ct_w3);

            bram_buf[0] = ct_w0;
            bram_buf[1] = ct_w1;
            bram_buf[2] = ct_w2;
            bram_buf[3] = ct_w3;

            ct_full = {bram_buf[0], bram_buf[1], bram_buf[2], bram_buf[3]};
            $display("[VEC %0d] Ciphertext (stored in BRAM): %032x", vec_id, ct_full);
            if (ct_full !== exp_ct_vec) begin
                $display("[FAIL] VEC %0d: Ciphertext mismatch! Expected %032x", vec_id, exp_ct_vec);
                errors = errors + 1;
            end else begin
                $display("[OK]   VEC %0d: Encryption matches FIPS-197", vec_id);
            end

            // 2. Clear sticky DONE on Decryption IP (W1C)
            dec_write(6'h04, 32'h00000002);

            // Write Key & BRAM Ciphertext to Decryption IP (LSB-first)
            dec_write(6'h10, key_vec[31:0]);
            dec_write(6'h14, key_vec[63:32]);
            dec_write(6'h18, key_vec[95:64]);
            dec_write(6'h1C, key_vec[127:96]);

            dec_write(6'h20, bram_buf[3]);
            dec_write(6'h24, bram_buf[2]);
            dec_write(6'h28, bram_buf[1]);
            dec_write(6'h2C, bram_buf[0]);

            // Start Decryption
            dec_write(6'h00, 32'h00000001);

            // Poll Decryption STATUS bit[1] (sticky_done)
            status = 32'h0;
            polls  = 0;
            while (((status & 32'h2) == 0) && (polls < 1000)) begin
                dec_read(6'h04, status);
                polls = polls + 1;
            end
            if ((status & 32'h2) == 0) begin
                $display("[FAIL] VEC %0d: Decryption timeout!", vec_id);
                errors = errors + 1;
            end

            // Read Recovered Plaintext (LSB-first)
            dec_read(6'h30, rec_w0);
            dec_read(6'h34, rec_w1);
            dec_read(6'h38, rec_w2);
            dec_read(6'h3C, rec_w3);

            // Clear sticky DONE
            dec_write(6'h04, 32'h00000002);

            rec_full = {rec_w3, rec_w2, rec_w1, rec_w0};
            $display("[VEC %0d] Recovered : %032x", vec_id, rec_full);

            if (rec_full !== pt_vec) begin
                $display("[FAIL] VEC %0d: Recovered plaintext mismatch!", vec_id);
                errors = errors + 1;
            end else begin
                $display("[PASS] VEC %0d: Encrypt -> BRAM -> Decrypt round-trip PASSED!", vec_id);
            end
        end
    endtask

    // -------------------------------------------------------------------------
    // Main Test Sequence
    // -------------------------------------------------------------------------
    initial begin
        errors      = 0;
        aresetn     = 1'b0;

        enc_awaddr  = 6'd0; enc_awvalid = 1'b0;
        enc_wdata   = 32'd0; enc_wstrb  = 4'd0; enc_wvalid = 1'b0;
        enc_bready  = 1'b0;
        enc_araddr  = 6'd0; enc_arvalid = 1'b0; enc_rready = 1'b0;

        dec_awaddr  = 6'd0; dec_awprot  = 3'd0; dec_awvalid = 1'b0;
        dec_wdata   = 32'd0; dec_wstrb  = 4'd0; dec_wvalid  = 1'b0;
        dec_bready  = 1'b0;
        dec_araddr  = 6'd0; dec_arprot  = 3'd0; dec_arvalid = 1'b0;
        dec_rready  = 1'b0;

        repeat (5) @(posedge clk);
        aresetn = 1'b1;
        repeat (5) @(posedge clk);

        // Vector 1: NIST FIPS-197 Appendix B
        run_joint_vector(
            128'h2b7e151628aed2a6abf7158809cf4f3c,
            128'h3243f6a8885a308d313198a2e0370734,
            128'h3925841d02dc09fbdc118597196a0b32,
            1
        );

        // Vector 2: NIST FIPS-197 Appendix C.1
        run_joint_vector(
            128'h000102030405060708090a0b0c0d0e0f,
            128'h00112233445566778899aabbccddeeff,
            128'h69c4e0d86a7b0430d8cdb78070b4c55a,
            2
        );

        $display("============================================================");
        if (errors == 0)
            $display(" JOINT TESTBENCH SUMMARY: ALL TESTS PASSED (0 errors)");
        else
            $display(" JOINT TESTBENCH SUMMARY: FAILED (%0d errors)", errors);
        $display("============================================================");
        $finish;
    end

endmodule
