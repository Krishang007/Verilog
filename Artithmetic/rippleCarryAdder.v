/*
 * Ripple Carry Adder (N-bit)
 * Adds two N-bit unsigned inputs (a, b) with carry-in (cin) to produce sum and cout.
 */
module rippleCarryAdder #(
    parameter integer N = 16//16 bit adder
) (
    input  wire [N-1:0] a,
    input  wire [N-1:0] b,
    input  wire         cin,
    output wire [N-1:0] sum,
    output wire         cout
);
    wire [N:0] carry;        // Internal carry signals
    assign carry[0] = cin;   // Initial carry input

    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin : gen_fa
        //using a full adder for each bit
            fullAdder fa (
                .x(a[i]),
                .y(b[i]),
                .cin(carry[i]),
                .sum(sum[i]),
                .cout(carry[i+1])
            );
        end
    endgenerate

    assign cout = carry[N];  // Final carry output
endmodule