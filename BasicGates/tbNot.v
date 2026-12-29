//testBench for not gate
//FOR notGate.v
//top module for not gate
module tbNot();
    reg A;//register for input
    wire B;//wire for output
    notGate not1(A, B);//instantiation of not gate module
    initial begin
        $dumpfile("not_gate.vcd");
        $dumpvars(0, tbNot);
        $monitor("A=%b, B=%b", A, B);
        // Test both possible input values.
        A = 0; #10;
        if (B !== 1) $fatal(1, "Failed for A=0");

        A = 1; #10;
        if (B !== 0) $fatal(1, "Failed for A=1");

        #1;
        $display("All NOT gate test cases passed.");
        $finish;
    end
endmodule
