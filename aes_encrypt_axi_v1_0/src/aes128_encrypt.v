`timescale 1ns / 1ps

module aes128_encrypt (
    input wire clk,                  // 100 MHz system clock from Zynq PS
    input wire rst,                  // Active high synchronous reset
    input wire start,                // Single cycle start trigger from AXI wrapper

    input wire [127:0] plaintext,    // 128 bit input data block to encrypt
    input wire [127:0] key,          // 128 bit secret cipher key

    output reg [127:0] ciphertext,   // 128 bit final encrypted output
    output wire busy,                // High while encryption is running
    output reg done                  // Single cycle pulse when ciphertext is ready
);

    // FSM state encoding
    localparam IDLE       = 3'd0;    // Waiting for start trigger
    localparam KEY_EXPAND = 3'd1;    // Generating all 11 round keys
    localparam INITIAL    = 3'd2;    // Round 0 initial AddRoundKey step
    localparam ROUNDS     = 3'd3;    // Main iterative loop for Rounds 1 to 9
    localparam FINAL      = 3'd4;    // Round 10 final round without MixColumns
    localparam COMPLETE   = 3'd5;    // Asserting done pulse and wrapping up

    reg [2:0] state;                 // Current state of the encryption FSM
    reg [3:0] round_count;           // Tracks active AES round from 0 to 10

    reg [127:0] plaintext_reg;       // Latched plaintext so input changes mid run do not corrupt data

    wire [1407:0] round_keys;        // Packed bus holding all 11 round keys (11 x 128 = 1408 bits)
    wire key_busy;                   // High while key expansion module is working
    wire key_done;                   // Pulses high once all 11 round keys are ready

    reg key_start;                   // Triggers the key expansion module

    // Sequential key expansion module
    aes_key_expand u_key_expand (
        .clk(clk),
        .rst(rst),
        .start(key_start),
        .key(key),
        .round_keys(round_keys),
        .busy(key_busy),
        .done(key_done)
    );

    // Multiplexer to slice the active 128 bit round key based on round_count
    reg [127:0] selected_round_key;

    always @(*) begin
        case (round_count)
            4'd0:  selected_round_key = round_keys[1407:1280]; // Round 0 initial key
            4'd1:  selected_round_key = round_keys[1279:1152]; // Round 1 key
            4'd2:  selected_round_key = round_keys[1151:1024]; // Round 2 key
            4'd3:  selected_round_key = round_keys[1023:896];  // Round 3 key
            4'd4:  selected_round_key = round_keys[895:768];   // Round 4 key
            4'd5:  selected_round_key = round_keys[767:640];   // Round 5 key
            4'd6:  selected_round_key = round_keys[639:512];   // Round 6 key
            4'd7:  selected_round_key = round_keys[511:384];   // Round 7 key
            4'd8:  selected_round_key = round_keys[383:256];   // Round 8 key
            4'd9:  selected_round_key = round_keys[255:128];   // Round 9 key
            4'd10: selected_round_key = round_keys[127:0];     // Round 10 final key
            default: selected_round_key = 128'h0;
        endcase
    end

    // Iterative AES datapath blocks
    reg [127:0] state_reg;           // Holds the 128 bit intermediate AES state between clock cycles

    wire [127:0] initial_state;      // Output after Round 0 XOR
    wire [127:0] normal_round_state; // Output after one standard round (Rounds 1 to 9)
    wire [127:0] final_round_state;  // Output after final round (Round 10)

    // Pre round whitening step (Plaintext XOR Round Key 0)
    aes_add_round_key u_initial_add_key (
        .state_in(plaintext_reg),
        .round_key(round_keys[1407:1280]),
        .state_out(initial_state)
    );

    // Standard AES round (SubBytes -> ShiftRows -> MixColumns -> AddRoundKey)
    // Reused 9 times iteratively to save FPGA LUT resources
    aes_round u_round (
        .state_in(state_reg),
        .round_key(selected_round_key),
        .state_out(normal_round_state)
    );

    // Final AES round (SubBytes -> ShiftRows -> AddRoundKey, skips MixColumns)
    aes_final_round u_final_round (
        .state_in(state_reg),
        .round_key(round_keys[127:0]),
        .state_out(final_round_state)
    );

    // Busy flag stays high during all active processing states
    assign busy = (state != IDLE) && (state != COMPLETE);

    // Main encryption control FSM
    always @(posedge clk) begin
        if (rst) begin
            state         <= IDLE;
            round_count   <= 4'd0;
            plaintext_reg <= 128'h0;
            state_reg     <= 128'h0;
            ciphertext    <= 128'h0;
            done          <= 1'b0;
            key_start     <= 1'b0;
        end
        else begin
            // Default single cycle pulses back to 0 each clock
            done      <= 1'b0;
            key_start <= 1'b0;

            case (state)

                IDLE: begin
                    // Wait for start signal, latch plaintext, and kick off key expansion
                    if (start) begin
                        plaintext_reg <= plaintext;
                        key_start     <= 1'b1;
                        round_count   <= 4'd0;
                        state         <= KEY_EXPAND;
                    end
                end

                KEY_EXPAND: begin
                    // Stall here until all 11 round keys are generated
                    if (key_done) begin
                        state <= INITIAL;
                    end
                end

                INITIAL: begin
                    // Load Round 0 XOR result into state register and prepare Round 1
                    state_reg   <= initial_state;
                    round_count <= 4'd1;
                    state       <= ROUNDS;
                end

                ROUNDS: begin
                    // Execute Rounds 1 through 9, advancing one round per clock cycle
                    if (round_count < 4'd10) begin
                        state_reg   <= normal_round_state;
                        round_count <= round_count + 1'b1;
                    end
                    else begin
                        // After Round 9 completes, move to final round
                        state <= FINAL;
                    end
                end

                FINAL: begin
                    // Latch the Round 10 final round output as the encrypted ciphertext
                    state_reg  <= final_round_state;
                    ciphertext <= final_round_state;
                    state      <= COMPLETE;
                end

                COMPLETE: begin
                    // Pulse done for 1 clock cycle so AXI wrapper latches it, then return to IDLE
                    done  <= 1'b1;
                    state <= IDLE;
                end

                default: begin
                    state <= IDLE;
                end

            endcase
        end
    end

endmodule
