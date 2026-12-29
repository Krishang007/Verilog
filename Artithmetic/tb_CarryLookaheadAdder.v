`timescale 1ns/1ps

module tb_CarryLookaheadAdder;
    parameter integer N = 16;

    reg  [N-1:0] x;
    reg  [N-1:0] y;
    reg          cin;
    wire [N-1:0] sum;
    wire         cout;

    integer i;
    reg [N:0] expected;

    carryLookaheadAdder #(.N(N)) dut (
        .x(x),
        .y(y),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $dumpfile("carry_lookahead_adder.vcd");
        $dumpvars(0, tb_CarryLookaheadAdder);

        for (i = 0; i < 1000; i = i + 1) begin
            x = $random;
            y = $random;
            cin = $random;
            expected = {1'b0, x} + {1'b0, y} + cin;
            #1;

            if ({cout, sum} !== expected)
                $fatal(1,
                       "FAIL: x=%h y=%h cin=%b expected=%h got=%h",
                       x, y, cin, expected, {cout, sum});
        end

        $display("All carry-lookahead adder tests passed.");
        $finish;
    end
endmodule