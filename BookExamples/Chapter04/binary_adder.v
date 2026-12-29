// Adapted from Digital Design by M. Morris Mano and Michael D. Ciletti, Chapter 4.
// HDL Example 4.4 — Dataflow four-bit adder
module binary_adder (
    output [3:0] Sum,
    output C_out,
    input [3:0] A, B,
    input C_in
);
    assign {C_out, Sum} = A + B + C_in;
endmodule
