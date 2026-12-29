`timescale 1ns/1ps
module tb_ripple_carry_4_bit_adder;
    reg [3:0] A, B;
    reg C0;
    wire [3:0] Sum;
    wire C4;
    reg [4:0] expected;
    integer i;

    ripple_carry_4_bit_adder dut (Sum, C4, A, B, C0);

    initial begin
        for (i = 0; i < 512; i = i + 1) begin
            {A, B, C0} = i[8:0];
            expected = A + B + C0;
            #1;
            if ({C4, Sum} !== expected)
                $fatal(1, "A=%h B=%h C0=%b expected=%h got=%h",
                       A, B, C0, expected, {C4, Sum});
        end
        $display("All 512 four-bit ripple-carry adder tests passed.");
        $finish;
    end
endmodule
