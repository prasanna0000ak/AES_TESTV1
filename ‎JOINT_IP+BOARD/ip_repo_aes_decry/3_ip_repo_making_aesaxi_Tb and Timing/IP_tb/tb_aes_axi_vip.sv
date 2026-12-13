// ============================================================================
// File: tb_aes_axi_vip.sv
// Module: tb_aes_axi_vip
// Project: AES-128 Decryption IP (Zynq-7000)
// Description: AXI Verification IP (VIP) SystemVerilog testbench for the
//              packaged AXI_AES IP inside aes_axi_vip_sim_wrapper.
// ============================================================================
`timescale 1ns / 1ps

import axi_vip_pkg::*;
import aes_axi_vip_sim_axi_vip_0_0_pkg::*;

module tb_aes_axi_vip;

    // Base Address assigned in aes_axi_vip_sim Address Editor
    localparam bit [31:0] BASE_ADDR = 32'h43C0_0000;

    // Register Offsets
    localparam bit [31:0] REG_CONTROL = BASE_ADDR + 32'h00;
    localparam bit [31:0] REG_STATUS  = BASE_ADDR + 32'h04;
    localparam bit [31:0] REG_KEY0    = BASE_ADDR + 32'h10;
    localparam bit [31:0] REG_KEY1    = BASE_ADDR + 32'h14;
    localparam bit [31:0] REG_KEY2    = BASE_ADDR + 32'h18;
    localparam bit [31:0] REG_KEY3    = BASE_ADDR + 32'h1C;
    localparam bit [31:0] REG_DIN0    = BASE_ADDR + 32'h20;
    localparam bit [31:0] REG_DIN1    = BASE_ADDR + 32'h24;
    localparam bit [31:0] REG_DIN2    = BASE_ADDR + 32'h28;
    localparam bit [31:0] REG_DIN3    = BASE_ADDR + 32'h2C;
    localparam bit [31:0] REG_DOUT0   = BASE_ADDR + 32'h30;
    localparam bit [31:0] REG_DOUT1   = BASE_ADDR + 32'h34;
    localparam bit [31:0] REG_DOUT2   = BASE_ADDR + 32'h38;
    localparam bit [31:0] REG_DOUT3   = BASE_ADDR + 32'h3C;

    bit aclk = 1'b0;
    bit aresetn = 1'b0;

    // 100 MHz clock (10 ns period)
    always #5 aclk = ~aclk;

    // Instantiate Simulation Block Design Wrapper
    aes_axi_vip_sim_wrapper DUT (
        .aclk    (aclk),
        .aresetn (aresetn)
    );

    // AXI4-Lite Master VIP Agent
    aes_axi_vip_sim_axi_vip_0_0_mst_t master_agent;

    // Helper task: AXI4-Lite Write with BRESP check
    task automatic axi_write(input bit [31:0] addr, input bit [31:0] data);
        xil_axi_resp_t resp;
        master_agent.AXI4LITE_WRITE_BURST(addr, 3'b000, data, resp);
        if (resp !== XIL_AXI_RESP_OKAY) begin
            $display("[FAIL] Write @ 0x%08h returned bad BRESP = %0d", addr, resp);
            $fatal(1, "AXI4-Lite Write BRESP error");
        end
    endtask

    // Helper task: AXI4-Lite Read with RRESP check
    task automatic axi_read(input bit [31:0] addr, output bit [31:0] data);
        xil_axi_resp_t resp;
        master_agent.AXI4LITE_READ_BURST(addr, 3'b000, data, resp);
        if (resp !== XIL_AXI_RESP_OKAY) begin
            $display("[FAIL] Read @ 0x%08h returned bad RRESP = %0d", addr, resp);
            $fatal(1, "AXI4-Lite Read RRESP error");
        end
    endtask

    // Global simulation watchdog timeout
    initial begin
        #200000;
        $display("[FAIL] Global simulation watchdog timeout reached!");
        $fatal(1, "Simulation timed out");
    end

    // Main Test Sequence
    initial begin
        bit [31:0] status_val;
        bit [31:0] pt0, pt1, pt2, pt3;
        bit [127:0] plaintext;
        bit [127:0] expected_pt;
        int poll_count;

        expected_pt = 128'h00112233_44556677_8899AABB_CCDDEEFF;

        $display("==========================================================");
        $display("   Starting AXI VIP Simulation: Packaged AXI_AES IP");
        $display("==========================================================");

        // Hold active-low reset for 20 clock cycles (>= 16 cycles required by AXI VIP)
        aresetn = 1'b0;
        repeat (20) @(posedge aclk);
        aresetn = 1'b1;
        repeat (5) @(posedge aclk);

        // Create and start AXI4-Lite Master Agent
        master_agent = new("master_agent", DUT.aes_axi_vip_sim_i.axi_vip_0.inst.IF);
        master_agent.start_master();

        // 1. Write FIPS-197 Key (00010203 04050607 08090A0B 0C0D0E0F)
        axi_write(REG_KEY0, 32'h0C0D0E0F);
        axi_write(REG_KEY1, 32'h08090A0B);
        axi_write(REG_KEY2, 32'h04050607);
        axi_write(REG_KEY3, 32'h00010203);

        // 2. Write FIPS-197 Ciphertext (69C4E0D8 6A7B0430 D8CDB780 70B4C55A)
        axi_write(REG_DIN0, 32'h70B4C55A);
        axi_write(REG_DIN1, 32'hD8CDB780);
        axi_write(REG_DIN2, 32'h6A7B0430);
        axi_write(REG_DIN3, 32'h69C4E0D8);

        // 3. Clear any sticky DONE (W1C) and trigger START
        axi_write(REG_STATUS,  32'h0000_0002);
        axi_write(REG_CONTROL, 32'h0000_0001);

        // 4. Poll STATUS[1] (DONE) with bounded timeout
        poll_count = 0;
        status_val = 32'h0;
        while ((status_val[1] == 1'b0) && (poll_count < 100)) begin
            axi_read(REG_STATUS, status_val);
            poll_count++;
        end

        if (status_val[1] !== 1'b1) begin
            $display("[FAIL] Timed out waiting for STATUS.DONE! STATUS=0x%08h", status_val);
            $fatal(1, "AES decryption timeout");
        end
        $display("[INFO] STATUS.DONE asserted after %0d polls.", poll_count);

        // 5. Read Plaintext DOUT0..DOUT3
        axi_read(REG_DOUT0, pt0);
        axi_read(REG_DOUT1, pt1);
        axi_read(REG_DOUT2, pt2);
        axi_read(REG_DOUT3, pt3);
        plaintext = {pt3, pt2, pt1, pt0};

        $display("[INFO] Expected Plaintext : 0x%032h", expected_pt);
        $display("[INFO] Actual Plaintext   : 0x%032h", plaintext);

        if (plaintext !== expected_pt) begin
            $display("[FAIL] Plaintext mismatch!");
            $fatal(1, "AES AXI VIP SIMULATION FAILED");
        end

        // 6. Verify W1C clears DONE
        axi_write(REG_STATUS, 32'h0000_0002);
        axi_read(REG_STATUS, status_val);
        if (status_val[1] !== 1'b0) begin
            $display("[FAIL] STATUS.DONE did not clear via W1C! STATUS=0x%08h", status_val);
            $fatal(1, "W1C failure");
        end

        $display("==========================================================");
        $display("   AES AXI VIP SIMULATION PASSED");
        $display("==========================================================");
        $finish;
    end

endmodule
