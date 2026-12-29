// Adapted from Digital Design by M. Morris Mano and Michael D. Ciletti, Chapter 4.
// HDL Example 4.9 — Stimulus and monitor for Example 4.6
module t_mux_2x1_df;
    wire t_mux_out;
    reg t_A, t_B, t_select;
    parameter stop_time = 50;

    mux_2x1_df M1 (t_mux_out, t_A, t_B, t_select);

    initial #stop_time $finish;

    initial begin
        t_select = 1; t_A = 0; t_B = 1;
        #10 t_A = 1; t_B = 0;
        #10 t_select = 0;
        #10 t_A = 0; t_B = 1;
    end

    initial
        $monitor("select %b A %b B %b OUT %b time %0t",
                 t_select, t_A, t_B, t_mux_out, $time);
endmodule
