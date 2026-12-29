`timescale 1ns/1ps

module tb_4to1Mux;
    reg  [3:0] d;
    reg  [1:0] sel;
    wire y;

    mux4to1 dut (
        .d(d),
        .sel(sel),
        .y(y)
    );

    integer data_value;
    integer select_value;

    initial begin
        $dumpfile("mux4to1.vcd");
        $dumpvars(0, tb_4to1Mux);

        for (data_value = 0; data_value < 16; data_value = data_value + 1) begin
            for (select_value = 0; select_value < 4;
                 select_value = select_value + 1) begin
                d = data_value;
                sel = select_value;
                #1;

                if (y !== d[sel])
                    $fatal(1,
                           "FAIL: d=%b sel=%b expected=%b got=%b",
                           d, sel, d[sel], y);
            end
        end

        $display("All 4-to-1 multiplexer tests passed.");
        $finish;
    end
endmodule