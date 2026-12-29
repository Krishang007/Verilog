
`timescale 1ns/1ps

module tb_Subtractor;
    reg  a;
    reg  b;
    reg  cin;
    wire sum;
    wire cout;

    subtractor dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    reg expected_sum;
    reg expected_cout;

    integer i;

    initial begin
        $dumpfile("subtractor.vcd");
        $dumpvars(0, tb_Subtractor);

        for (i = 0; i < 8; i = i + 1) begin
            a   = i[2];
            b   = i[1];
            cin = i[0];
            #1;

            expected_sum  = a ^ ~b ^ cin;
            expected_cout = (a & ~b) | (~b & cin) | (a & cin);

            if ({cout, sum} !== {expected_cout, expected_sum})
                $fatal(1,
                       "FAIL: a=%b b=%b cin=%b expected=%b%b got=%b%b",
                       a, b, cin,
                       expected_cout, expected_sum,
                       cout, sum);
        end

        $display("All subtractor tests passed.");
        $finish;
    end
endmodule