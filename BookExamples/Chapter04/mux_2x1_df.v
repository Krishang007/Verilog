// Adapted from Digital Design by M. Morris Mano and Michael D. Ciletti, Chapter 4.
// HDL Example 4.6 — Dataflow two-to-one multiplexer
module mux_2x1_df (m_out, A, B, select);
    output m_out;
    input A, B, select;

    assign m_out = select ? A : B;
endmodule
