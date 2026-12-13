`timescale 1ns / 1ps

module aes_round (
    input wire [127:0] state_in,
    input wire [127:0] round_key,
    (* mark_debug = "true" *) output wire [127:0] state_out//ILA EDIT 

);

    // Intermediate signals
    (* mark_debug = "true" *) wire [127:0] sub_bytes_out;//ILA EDIT 

    (* mark_debug = "true" *) wire [127:0] shift_rows_out;//ILA EDIT 

    (* mark_debug = "true" *) wire [127:0] mix_columns_out;//ILA EDIT 

  


    // SubBytes

    aes_sub_bytes u_sub_bytes ( 
        .state_in(state_in),
        .state_out(sub_bytes_out)
    );

    // ShiftRows

    aes_shift_rows u_shift_rows (
        .state_in(sub_bytes_out),
        .state_out(shift_rows_out)
    );

    // MixColumns

    aes_mix_columns u_mix_columns (
        .state_in(shift_rows_out),
        .state_out(mix_columns_out)
    );

    // AddRoundKey

    aes_add_round_key u_add_round_key (
        .state_in(mix_columns_out),
        .round_key(round_key),
        .state_out(state_out)
    );

endmodule
