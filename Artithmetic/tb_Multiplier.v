`timescale 1ns/1ps

module tb_Multiplier;
    reg  [7:0]  A;
    reg  [7:0]  B;
    wire [15:0] P;

    integer i;
    integer j;

    multiplier dut (
        .A(A),
        .B(B),
        .P(P)
    );

    initial begin
        $dumpfile("multiplier.vcd");
        $dumpvars(0, tb_Multiplier);

        for (i = 0; i < 256; i = i + 1) begin
            for (j = 0; j < 256; j = j + 1) begin
                A = i;
                B = j;
                #1;

                if (P !== i * j)
                    $fatal(1, "FAIL: A=%0d B=%0d expected=%0d got=%0d",
                           i, j, i * j, P);
            end
        end

        $display("All multiplier tests passed.");
        $finish;
    end
endmodule