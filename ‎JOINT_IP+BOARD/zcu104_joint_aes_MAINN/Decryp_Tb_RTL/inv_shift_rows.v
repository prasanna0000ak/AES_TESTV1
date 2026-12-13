//------------------------------------------------------------------------------
// Module: inv_shift_rows
// Standard: Verilog-2001
// Description:
//   Performs the AES Inverse ShiftRows permutation.
//   Column-major state: s0=in_state[127:120], ..., s15=in_state[7:0].
//   Matrix layout:
//       s0   s4   s8   s12
//       s1   s5   s9   s13
//       s2   s6   s10  s14
//       s3   s7   s11  s15
//   Row shifts right by row index (0, 1, 2, 3):
//       Row 0 (right shift 0): s0   s4   s8   s12
//       Row 1 (right shift 1): s13  s1   s5   s9
//       Row 2 (right shift 2): s10  s14  s2   s6
//       Row 3 (right shift 3): s7   s11  s15  s3
//   Repacked column-major output:
//       Col 0: {s0,  s13, s10, s7}
//       Col 1: {s4,  s1,  s14, s11}
//       Col 2: {s8,  s5,  s2,  s15}
//       Col 3: {s12, s9,  s6,  s3}
//------------------------------------------------------------------------------
`timescale 1ns / 1ps

module inv_shift_rows (
    input  wire [127:0] in_state,
    output wire [127:0] out_state
);

    // Extract input state bytes (column-major)
    wire [7:0] s0  = in_state[127:120];
    wire [7:0] s1  = in_state[119:112];
    wire [7:0] s2  = in_state[111:104];
    wire [7:0] s3  = in_state[103:96];

    wire [7:0] s4  = in_state[95:88];
    wire [7:0] s5  = in_state[87:80];
    wire [7:0] s6  = in_state[79:72];
    wire [7:0] s7  = in_state[71:64];

    wire [7:0] s8  = in_state[63:56];
    wire [7:0] s9  = in_state[55:48];
    wire [7:0] s10 = in_state[47:40];
    wire [7:0] s11 = in_state[39:32];

    wire [7:0] s12 = in_state[31:24];
    wire [7:0] s13 = in_state[23:16];
    wire [7:0] s14 = in_state[15:8];
    wire [7:0] s15 = in_state[7:0];

    // Map output lanes in column-major order
    // Column 0
    assign out_state[127:120] = s0;   // Row 0, Col 0
    assign out_state[119:112] = s13;  // Row 1, Col 0 (shifted right from col 3)
    assign out_state[111:104] = s10;  // Row 2, Col 0 (shifted right from col 2)
    assign out_state[103:96]  = s7;   // Row 3, Col 0 (shifted right from col 1)

    // Column 1
    assign out_state[95:88]   = s4;   // Row 0, Col 1
    assign out_state[87:80]   = s1;   // Row 1, Col 1 (shifted right from col 0)
    assign out_state[79:72]   = s14;  // Row 2, Col 1 (shifted right from col 3)
    assign out_state[71:64]   = s11;  // Row 3, Col 1 (shifted right from col 2)

    // Column 2
    assign out_state[63:56]   = s8;   // Row 0, Col 2
    assign out_state[55:48]   = s5;   // Row 1, Col 2 (shifted right from col 1)
    assign out_state[47:40]   = s2;   // Row 2, Col 2 (shifted right from col 0)
    assign out_state[39:32]   = s15;  // Row 3, Col 2 (shifted right from col 3)

    // Column 3
    assign out_state[31:24]   = s12;  // Row 0, Col 3
    assign out_state[23:16]   = s9;   // Row 1, Col 3 (shifted right from col 2)
    assign out_state[15:8]    = s6;   // Row 2, Col 3 (shifted right from col 1)
    assign out_state[7:0]     = s3;   // Row 3, Col 3 (shifted right from col 0)

endmodule

