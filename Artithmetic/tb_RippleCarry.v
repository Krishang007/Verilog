`timescale 1ns/1ps // time unit / time precision

module tb_RippleCarryAdder;
    parameter integer N = 16;

    reg  [N-1:0] a;
    reg  [N-1:0] b;
    reg          cin;
    wire [N-1:0] sum;
    wire         cout;

    integer i;

    rippleCarryAdder #(.N(N)) dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    task check;
        input [N-1:0] lhs;
        input [N-1:0] rhs;
        input         carry_in;
        reg   [N:0]   expected;
        begin
            a = lhs;
            b = rhs;
            cin = carry_in;
            expected = {1'b0, lhs} + {1'b0, rhs} + carry_in;
            #1;

            if ({cout, sum} !== expected) begin
                $display("FAIL: a=%h b=%h cin=%b expected=%h got=%h",
                         lhs, rhs, carry_in, expected, {cout, sum});
                $fatal(1);
            end
        end
    endtask

    initial begin
        $dumpfile("ripple_carry_adder.vcd");
        $dumpvars(0, tb_RippleCarryAdder);

        check(0, 0, 0);
        check(1, 1, 0);
        check({N{1'b1}}, 0, 1);
        check({N{1'b1}}, 1, 0);
        check({N{1'b1}}, {N{1'b1}}, 1);

        for (i = 0; i < 100; i = i + 1)
            check($random, $random, $random);

        $display("All ripple-carry adder tests passed.");
        $finish;
    end
endmodule