/*carryLookaheadAdder.v
* This module implements a N-bit carry lookahead adder.
* It takes two N-bit inputs (A and B) and a carry-in (Cin) and produces a N-bit sum (S) and a carry-out (Cout).
* carry lookahead adder is faster than ripple carry adder because it reduces the propagation delay by calculating the carry signals in advance.
*/
module carryLookaheadAdder #(
    parameter N = 16
) (
    input  wire [N-1:0] x,
    input  wire [N-1:0] y,
    input  wire         cin,
    output wire [N-1:0] sum,
    output wire         cout
);

    wire [N:0] carry;
    assign carry[0] = cin;

    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin : gen_cla
            wire p;
            wire g;

            assign p = x[i] ^ y[i];
            assign g = x[i] & y[i];
            assign sum[i] = p ^ carry[i];
            assign carry[i+1] = g | (p & carry[i]);
        end
    endgenerate

    assign cout = carry[N];

endmodule