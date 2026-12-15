`timescale 1ns / 1ps
//=============================================================================
//  aes128_encrypt  --  AES-128 encryption controller
//
//  One round of combinational logic, reused ten times under FSM control,
//  with the key schedule generated ON THE FLY beside it.
//
//  Latency: 13 clocks from start to done.
//
//  The previous version precomputed all eleven round keys into a 1408-bit
//  register first, which cost 82 extra clocks and about 2,900 flip-flops.
//  Here the key expander holds one round key and advances every clock, so
//  the schedule costs no clocks of its own.
//
//  Round key timing, which is the part to get right:
//
//      IDLE     load   -> round_key becomes key 0
//      INITIAL  uses key 0, then advances -> key 1
//      ROUNDS   round_count 1..9, uses key 1..9, advancing each clock
//      FINAL    uses key 10, no advance
//=============================================================================
module aes128_encrypt (
    input  wire         clk,
    input  wire         rst,        // synchronous, active high

    input  wire [127:0] plaintext,
    input  wire [127:0] key,

    output reg  [127:0] ciphertext,
    
    (* mark_debug = "true" *) input  wire         start,   
    (* mark_debug = "true" *) output wire         busy,
    (* mark_debug = "true" *) output reg          done   

);

    //-------------------------------------------------------------------
    //  Controller states
    //-------------------------------------------------------------------
    localparam IDLE     = 3'd0;
    localparam INITIAL  = 3'd1;
    localparam ROUNDS   = 3'd2;
    localparam FINAL    = 3'd3;
    localparam COMPLETE = 3'd4;

    reg [2:0] state;
    reg [3:0] round_count;

    reg [127:0] plaintext_reg;
    reg [127:0] state_reg;

    //-------------------------------------------------------------------
    //  Key schedule control
    //
    //  Combinational from the current state, so the round key advances on
    //  the same clock edge as the cipher state. Both the round logic and
    //  the key expander read the OLD value of round_key, which is the one
    //  belonging to the round being computed.
    //-------------------------------------------------------------------
    wire key_load = (state == IDLE) && start;
    wire key_next = (state == INITIAL) || (state == ROUNDS);

    wire [127:0] round_key;

    aes_key_expand u_key_expand (
        .clk       (clk),
        .rst       (rst),
        .load      (key_load),
        .next      (key_next),
        .key       (key),
        .round_key (round_key)
    );

    //-------------------------------------------------------------------
    //  AES datapath
    //
    //  All three blocks take the SAME round_key. There is no eleven-way
    //  multiplexer any more -- that mux was most of the old area cost.
    //-------------------------------------------------------------------
    wire [127:0] initial_state;
    wire [127:0] normal_round_state;
    wire [127:0] final_round_state;

    aes_add_round_key u_initial_add_key (
        .state_in  (plaintext_reg),
        .round_key (round_key),          // round key 0
        .state_out (initial_state)
    );

    aes_round u_round (
        .state_in  (state_reg),
        .round_key (round_key),          // round keys 1 to 9
        .state_out (normal_round_state)
    );

    aes_final_round u_final_round (
        .state_in  (state_reg),
        .round_key (round_key),          // round key 10
        .state_out (final_round_state)
    );

    //-------------------------------------------------------------------
    //  Encryption FSM
    //-------------------------------------------------------------------
    assign busy = (state != IDLE) && (state != COMPLETE);

    always @(posedge clk) begin
        if (rst) begin
            state         <= IDLE;
            round_count   <= 4'd0;
            plaintext_reg <= 128'h0;
            state_reg     <= 128'h0;
            ciphertext    <= 128'h0;
            done          <= 1'b0;
        end
        else begin
            // Default first, so no branch can leave this unassigned
            // and infer a latch.
            done <= 1'b0;

            case (state)

                IDLE: begin
                    if (start) begin
                        plaintext_reg <= plaintext;
                        round_count   <= 4'd1;
                        state         <= INITIAL;
                        // key_load is asserted combinationally this clock,
                        // so round_key becomes key 0 at this same edge.
                    end
                end

                INITIAL: begin
                    // AddRoundKey with round key 0
                    state_reg <= initial_state;
                    state     <= ROUNDS;
                end

                ROUNDS: begin
                    // Full round with round key = round_count
                    state_reg <= normal_round_state;

                    if (round_count == 4'd9)
                        state <= FINAL;         // round 9 done, key 10 next
                    else
                        round_count <= round_count + 1'b1;
                end

                FINAL: begin
                    // SubBytes, ShiftRows, AddRoundKey with round key 10.
                    // No MixColumns.
                    ciphertext <= final_round_state;
                    state      <= COMPLETE;
                end

                COMPLETE: begin
                    done  <= 1'b1;
                    state <= IDLE;
                end

                default: state <= IDLE;

            endcase
        end
    end

endmodule
