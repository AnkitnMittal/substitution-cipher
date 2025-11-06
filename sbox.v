/*
4x4 subsitution cipher mapping
    0->14, 1->4, 2->13, 3->1, 4->2, 5->15, 6->11, 7->8,
    8->3, 9->10, 10->6, 11->12, 12->5, 13->9, 14->0, 15->7

Suppose input: x3 x2 x1 x0 and output: y3 y2 y1 y0
by matching minterms of input with each bit of output
we get,
    y_out[3] = Σm(0,2,5,6,7,9,11,13)
    y_out[2] = Σm(0,1,2,5,10,11,12,15)
    y_out[1] = Σm(0,4,5,6,8,9,10,15)
    y_out[0] = Σm(2,3,5,6,8,12,13,15)
*/

module sbox(
    input wire[3:0] x_in;
    output wire[3:0] y_out;
);
    wire nx3, nx2, nx1, nx0;
    wire[15:0] m;

    not(nx3, x_in[3]);
    not(nx2, x_in[2]);
    not(nx1, x_in[1]);
    not(nx0, x_in[0]);

    /* ---------- Forming Minterms ---------- */
    and(m[0], nx3, nx2, nx1, nx0);
    and(m[1], nx3, nx2, nx1, x_in[0]);
    and(m[2], nx3, nx2, x_in[1], nx0);
    and(m[3], nx3, nx2, x_in[1], x_in[0]);
    and(m[4], nx3, x_in[2], nx1, nx0);
    and(m[5], nx3, x_in[2], nx1, x_in[0]);
    and(m[6], nx3, x_in[2], x_in[1], nx0);
    and(m[7], nx3, x_in[2], x_in[1], x_in[0]);
    and(m[8], x_in[3], nx2, nx1, nx0);
    and(m[9], x_in[3], nx2, nx1, x_in[0]);
    and(m[10], x_in[3], nx2, x_in[1], nx0);
    and(m[11], x_in[3], nx2, x_in[1], x_in[0]);
    and(m[12], x_in[3], x_in[2], nx1, nx0);
    and(m[13], x_in[3], x_in[2], nx1, x_in[0]);
    and(m[14], x_in[3], x_in[2], x_in[1], nx0);
    and(m[15], x_in[3], x_in[2], x_in[1], x_in[0]);

    /* ---------- Defining Each Output bit wrt Minterms using truth table ---------- */
    or(y_out[3], m[0], m[2], m[5], m[6], m[7], m[9], m[11], m[13]);
    or(y_out[2], m[0], m[1], m[2], m[5], m[10], m[11], m[12], m[15]);
    or(y_out[1], m[0], m[4], m[5], m[6], m[8], m[9], m[10], m[15]);
    or(y_out[0], m[2], m[3], m[5], m[6], m[8], m[12], m[13], m[15]);
endmodule