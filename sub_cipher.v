module sub_cipher (
    input  wire [7:0] data_in,
    input  wire       encrypt,
    output wire [7:0] data_out
);
    wire [3:0] nibble_hi_in = data_in[7:4];
    wire [3:0] nibble_lo_in = data_in[3:0];

    wire [3:0] sbox_hi_out;
    wire [3:0] sbox_lo_out;

    wire [3:0] inv_sbox_hi_out;
    wire [3:0] inv_sbox_lo_out;

    wire [3:0] nibble_hi_out;
    wire [3:0] nibble_lo_out;

    sbox sbox_hi_inst (
        .x_in(nibble_hi_in),
        .y_out(sbox_hi_out)
    );
    
    sbox sbox_lo_inst (
        .x_in(nibble_lo_in),
        .y_out(sbox_lo_out)
    );

    inv_sbox inv_sbox_hi_inst (
        .y_in(nibble_hi_in),
        .x_out(inv_sbox_hi_out)
    );
    
    inv_sbox inv_sbox_lo_inst (
        .y_in(nibble_lo_in),
        .x_out(inv_sbox_lo_out)
    );

    assign nibble_hi_out = encrypt ? sbox_hi_out : inv_sbox_hi_out;
    assign nibble_lo_out = encrypt ? sbox_lo_out : inv_sbox_lo_out;

    assign data_out = {nibble_hi_out, nibble_lo_out};
endmodule