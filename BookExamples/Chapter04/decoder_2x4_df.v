// Adapted from Digital Design by M. Morris Mano and Michael D. Ciletti, Chapter 4.
// HDL Example 4.3 — Dataflow decoder (Fig. 4.19).
// Both enable (E in the figure) and the decoded outputs are active low.
module decoder_2x4_df (output [0:3] D, input A, B, enable);
    assign D[0] = !(!A && !B && !enable),
           D[1] = !(!A &&  B && !enable),
           D[2] = !( A && !B && !enable),
           D[3] = !( A &&  B && !enable);
endmodule
