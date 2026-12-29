//testbench for or gate
//FOR orGate.v
//top module for or gate
module tbOR();
    reg A, B;//registers for inputs
    wire C;//wire for output

    OR_Gate or1(A, B, C);//instantiation of or gate module

    initial begin
        $dumpfile("or_gate.vcd");
        $dumpvars(0, tbOR);
        $monitor("A=%b, B=%b, C=%b", A, B, C);
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;
        #1;
        $finish;
    end

endmodule
