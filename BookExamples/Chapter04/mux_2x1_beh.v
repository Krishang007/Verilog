// Adapted from Digital Design by M. Morris Mano and Michael D. Ciletti, Chapter 4.
// HDL Example 4.7 — Behavioral two-to-one multiplexer
module mux_2x1_beh (m_out, A, B, select);
    output m_out;
    input A, B, select;
    reg m_out;

    always @(A or B or select)
        if (select == 1'b1) m_out = A;
        else                m_out = B;
endmodule
