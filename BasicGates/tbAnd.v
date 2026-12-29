//test bench for and gate
//FOR andGate.v
//top module for and gate

module tbAnd;
    reg A, B;
    wire C;

    And_Gate and1(A, B, C);

    initial begin
        $dumpfile("and_gate.vcd");
        $dumpvars(0, tbAnd);
        $monitor("A=%b, B=%b, C=%b", A, B, C);
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;
        #1;
        $finish;
    end
endmodule
