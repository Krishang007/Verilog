//testbench for nand gate
//FOR nandGate.v
//top module for nand gate
module tbNand();
    reg A, B;//registers for inputs
    wire C;//wire for output
    nandGate nand1(A, B, C);//instantiation of nand gate module
    initial begin
        $dumpfile("nand_gate.vcd");
        $dumpvars(0, tbNand);
        $monitor("A=%b, B=%b, C=%b", A, B, C);
        // Test all possible input combinations.
        A = 0; B = 0; #10;
        if (C !== 1) $fatal(1, "Failed for A=0, B=0");

        A = 0; B = 1; #10;
        if (C !== 1) $fatal(1, "Failed for A=0, B=1");

        A = 1; B = 0; #10;
        if (C !== 1) $fatal(1, "Failed for A=1, B=0");

        A = 1; B = 1; #10;
        if (C !== 0) $fatal(1, "Failed for A=1, B=1");

        #1;
        $display("All NAND gate test cases passed.");
        $finish;
    end
endmodule
