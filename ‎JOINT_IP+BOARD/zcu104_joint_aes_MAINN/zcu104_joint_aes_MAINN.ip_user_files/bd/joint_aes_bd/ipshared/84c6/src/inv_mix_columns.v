//------------------------------------------------------------------------------
// Module: inv_mix_columns
// Standard: Verilog-2001
// Description:
//   Applies the AES Inverse MixColumns transformation to the 128-bit state.
//   Operates independently on the 4 columns in column-major order.
//   All multiplications are over GF(2^8) modulo m(x) = x^8 + x^4 + x^3 + x + 1.
//   Multiplications by 0E, 0B, 0D, 09 are decomposed into xtime and XOR:
//     x2 = xtime(a)
//     x4 = xtime(x2)
//     x8 = xtime(x4)
//     mul9(a) = x8 ^ a
//     mulB(a) = x8 ^ x2 ^ a
//     mulD(a) = x8 ^ x4 ^ a
//     mulE(a) = x8 ^ x4 ^ x2
//------------------------------------------------------------------------------
`timescale 1ns / 1ps

module inv_mix_columns (
    input  wire [127:0] in_state,
    output wire [127:0] out_state
);

    // Multiplication by x in GF(2^8) with polynomial reduction modulo 8'h1B
    function [7:0] xtime;
        input [7:0] a;
        begin
            xtime = {a[6:0], 1'b0} ^ (a[7] ? 8'h1b : 8'h00);
        end
    endfunction

    // 0x09 = 8 + 1: x8 ^ a
    function [7:0] mul9;
        input [7:0] a;
        reg [7:0] x2, x4, x8;
        begin
            x2 = xtime(a);
            x4 = xtime(x2);
            x8 = xtime(x4);
            mul9 = x8 ^ a;
        end
    endfunction

    // 0x0B = 8 + 2 + 1: x8 ^ x2 ^ a
    function [7:0] mulB;
        input [7:0] a;
        reg [7:0] x2, x4, x8;
        begin
            x2 = xtime(a);
            x4 = xtime(x2);
            x8 = xtime(x4);
            mulB = x8 ^ x2 ^ a;
        end
    endfunction

    // 0x0D = 8 + 4 + 1: x8 ^ x4 ^ a
    function [7:0] mulD;
        input [7:0] a;
        reg [7:0] x2, x4, x8;
        begin
            x2 = xtime(a);
            x4 = xtime(x2);
            x8 = xtime(x4);
            mulD = x8 ^ x4 ^ a;
        end
    endfunction

    // 0x0E = 8 + 4 + 2: x8 ^ x4 ^ x2
    function [7:0] mulE;
        input [7:0] a;
        reg [7:0] x2, x4, x8;
        begin
            x2 = xtime(a);
            x4 = xtime(x2);
            x8 = xtime(x4);
            mulE = x8 ^ x4 ^ x2;
        end
    endfunction

    // Transform a single 32-bit column {a0, a1, a2, a3}
    function [31:0] inv_mix_single_column;
        input [31:0] col;
        reg [7:0] a0, a1, a2, a3;
        reg [7:0] b0, b1, b2, b3;
        begin
            a0 = col[31:24];
            a1 = col[23:16];
            a2 = col[15:8];
            a3 = col[7:0];

            b0 = mulE(a0) ^ mulB(a1) ^ mulD(a2) ^ mul9(a3);
            b1 = mul9(a0) ^ mulE(a1) ^ mulB(a2) ^ mulD(a3);
            b2 = mulD(a0) ^ mul9(a1) ^ mulE(a2) ^ mulB(a3);
            b3 = mulB(a0) ^ mulD(a1) ^ mul9(a2) ^ mulE(a3);

            inv_mix_single_column = {b0, b1, b2, b3};
        end
    endfunction

    // Apply independently to all four columns
    assign out_state[127:96] = inv_mix_single_column(in_state[127:96]);
    assign out_state[95:64]  = inv_mix_single_column(in_state[95:64]);
    assign out_state[63:32]  = inv_mix_single_column(in_state[63:32]);
    assign out_state[31:0]   = inv_mix_single_column(in_state[31:0]);

endmodule

