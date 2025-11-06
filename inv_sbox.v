/*
4x4 inverse subsitution cipher mapping
    0->14, 1->3, 2->4, 3->8, 4->1, 5->12, 6->10, 7->15,
    8->7, 9->13, 10->9, 11->6, 12->11, 13->2, 14->0, 15->5

Suppose input: y3 y2 y1 y0 and output: x3 x2 x1 x0
by matching minterms of input with each bit of output
we get,
    x_out[3] = Σm(0,3,5,6,7,9,10,12)
    x_out[2] = Σm(0,2,5,7,8,9,11,15)
    x_out[1] = Σm(0,1,6,7,8,11,12,13)
    x_out[0] = Σm(1,4,7,8,9,10,12,15)
*/

module inv_sbox(
    input wire[3:0] y_in;
    output wire[3:0] x_out;
);
    wire ny3, ny2, ny1, ny0;
    wire[15:0] m;

    not(ny3, y_in[3]);
    not(ny2, y_in[2]);
    not(ny1, y_in[1]);
    not(ny0, y_in[0]);

    /* ---------- Forming Minterms ---------- */
    and(m[0], ny3, ny2, ny1, ny0);
    and(m[1], ny3, ny2, ny1, y_in[0]);
    and(m[2], ny3, ny2, y_in[1], ny0);
    and(m[3], ny3, ny2, y_in[1], y_in[0]);
    and(m[4], ny3, y_in[2], ny1, ny0);
    and(m[5], ny3, y_in[2], ny1, y_in[0]);
    and(m[6], ny3, y_in[2], y_in[1], ny0);
    and(m[7], ny3, y_in[2], y_in[1], y_in[0]);
    and(m[8], y_in[3], ny2, ny1, ny0);
    and(m[9], y_in[3], ny2, ny1, y_in[0]);
    and(m[10], y_in[3], ny2, y_in[1], ny0);
    and(m[11], y_in[3], ny2, y_in[1], y_in[0]);
    and(m[12], y_in[3], y_in[2], ny1, ny0);
    and(m[13], y_in[3], y_in[2], ny1, y_in[0]);
    and(m[14], y_in[3], y_in[2], y_in[1], ny0);
    and(m[15], y_in[3], y_in[2], y_in[1], y_in[0]);

    /* ---------- Defining Each Output bit wrt Minterms using truth table ---------- */
    or(x_out[3], m[0], m[3], m[5], m[6], m[7], m[9], m[10], m[12]);
    or(x_out[2], m[0], m[2], m[5], m[7], m[8], m[9], m[11], m[15]);
    or(x_out[1], m[0], m[1], m[6], m[7], m[8], m[11], m[12], m[13]);
    or(x_out[0], m[1], m[4], m[7], m[8], m[9], m[10], m[12], m[15]);
endmodule