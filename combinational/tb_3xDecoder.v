`timescale 1ns/1ps

module tb_3x8Decoder;
    reg  [2:0] A;
    reg        en;
    wire [7:0] Y;

    decoder_3x8 dut (
        .A(A),
        .en(en),
        .Y(Y)
    );

    integer i;

    initial begin
        $dumpfile("decoder_3x8.vcd");
        $dumpvars(0, tb_3x8Decoder);

        en = 0;
        for (i = 0; i < 8; i = i + 1) begin
            A = i;
            #1;

            if (Y !== 8'b00000000)
                $fatal(1, "FAIL disabled: A=%b Y=%b", A, Y);
        end

        en = 1;
        for (i = 0; i < 8; i = i + 1) begin
            A = i;
            #1;

            if (Y !== (8'b1 << i))
                $fatal(1, "FAIL enabled: A=%b expected=%b got=%b",
                       A, (8'b1 << i), Y);
        end

        $display("All 3-to-8 decoder tests passed.");
        $finish;
    end
endmodule