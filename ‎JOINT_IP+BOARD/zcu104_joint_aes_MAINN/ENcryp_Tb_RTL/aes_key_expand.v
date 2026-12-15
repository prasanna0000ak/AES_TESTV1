`timescale 1ns / 1ps
//=============================================================================
//  aes_key_expand  --  on-the-fly AES-128 key schedule
//
//  Holds ONE round key at a time and derives the next one combinationally
//  from it, so a new round key is available every clock.
//
//  This replaces the earlier version, which computed all eleven round keys
//  into a 1408-bit register before the cipher could start. That cost 82
//  clocks up front and roughly 2,900 flip-flops.
//
//  Round key r is { w[4r], w[4r+1], w[4r+2], w[4r+3] }, most significant
//  word first. Given round key r-1 = {a0,a1,a2,a3}:
//
//      w[4r]   = a0 ^ g(a3)        g = SubWord(RotWord(a3)) ^ Rcon[r]
//      w[4r+1] = a1 ^ w[4r]
//      w[4r+2] = a2 ^ w[4r+1]
//      w[4r+3] = a3 ^ w[4r+2]
//
//  Timing: the longest path is S-box -> four chained 32-bit XORs,
//  about six logic levels. Comfortable at 100 MHz.
//
//  Resources: four S-boxes, 128 flip-flops for the key, 8 for Rcon.
//=============================================================================
module aes_key_expand (
    input  wire         clk,
    input  wire         rst,        // synchronous, active high
    input  wire         load,       // capture the cipher key as round key 0
    input  wire         next,       // advance to the next round key
    input  wire [127:0] key,        // the 128-bit cipher key
    output wire [127:0] round_key   // the round key for the current round
);

    //-------------------------------------------------------------------
    //  State: the current round key, and the current round constant
    //-------------------------------------------------------------------
    reg [127:0] rk_reg;
    reg [7:0]   rcon_reg;

    assign round_key = rk_reg;

    //-------------------------------------------------------------------
    //  The four words of the current round key
    //-------------------------------------------------------------------
    wire [31:0] a0 = rk_reg[127:96];
    wire [31:0] a1 = rk_reg[95:64];
    wire [31:0] a2 = rk_reg[63:32];
    wire [31:0] a3 = rk_reg[31:0];

    //-------------------------------------------------------------------
    //  g(a3) = RotWord, then SubWord, then XOR the round constant
    //-------------------------------------------------------------------
    wire [31:0] rot_word = {a3[23:0], a3[31:24]};

    wire [31:0] sub_word;
    aes_sbox u_sb0 (.sbox_in(rot_word[31:24]), .sbox_out(sub_word[31:24]));
    aes_sbox u_sb1 (.sbox_in(rot_word[23:16]), .sbox_out(sub_word[23:16]));
    aes_sbox u_sb2 (.sbox_in(rot_word[15: 8]), .sbox_out(sub_word[15: 8]));
    aes_sbox u_sb3 (.sbox_in(rot_word[ 7: 0]), .sbox_out(sub_word[ 7: 0]));

    wire [31:0] g_word = sub_word ^ {rcon_reg, 24'h000000};

    //-------------------------------------------------------------------
    //  The next round key -- four chained XORs
    //-------------------------------------------------------------------
    wire [31:0] n0 = a0 ^ g_word;
    wire [31:0] n1 = a1 ^ n0;
    wire [31:0] n2 = a2 ^ n1;
    wire [31:0] n3 = a3 ^ n2;

    //-------------------------------------------------------------------
    //  Rcon doubles in GF(2^8) each round: 01 02 04 ... 80 1B 36
    //  Branchless, so every value takes the same time.
    //-------------------------------------------------------------------
    wire [7:0] rcon_next = {rcon_reg[6:0], 1'b0} ^ (8'h1b & {8{rcon_reg[7]}});

    //-------------------------------------------------------------------
    //  Register update
    //-------------------------------------------------------------------
    always @(posedge clk) begin
        if (rst) begin
            rk_reg   <= 128'h0;
            rcon_reg <= 8'h01;
        end
        else if (load) begin
            rk_reg   <= key;         // round key 0 is the cipher key itself
            rcon_reg <= 8'h01;       // Rcon[1], used to make round key 1
        end
        else if (next) begin
            rk_reg   <= {n0, n1, n2, n3};
            rcon_reg <= rcon_next;
        end
    end

endmodule