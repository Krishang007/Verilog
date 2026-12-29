`timescale 1ns/1ps
module tb_2to1Mux;
    //registers for inputs 
    reg  a;
    reg  b;
    reg  sel;
    wire out;//wire for output
//design under test (DUT) instantiation
    top_module dut  (
        .a(a),
        .b(b),
        .sel(sel),
        .out(out)
    );

    integer i;//loop variable

    initial begin
        $dumpfile("mux2to1.vcd");//waveform dump file for simulation results
        $dumpvars(0, tb_2to1Mux);
        //loop through all possible combinations of inputs
        for (i = 0; i < 8; i = i + 1) begin
            a   = i[2];
            b   = i[1];
            sel = i[0];
            #1;
            //sel?b:a is a ternary operator that returns b if sel is true (1), and a if sel is false (0). This is used to determine the expected output of the multiplexer based on the value of the select line.
            if (out !== (sel ? b : a))
                $fatal(1,
                       "FAIL: a=%b b=%b sel=%b expected=%b got=%b",
                       a, b, sel,
                       (sel ? b : a), out);
        end

        $display("All 2-to-1 multiplexer tests passed.");
        $finish;
    end
endmodule