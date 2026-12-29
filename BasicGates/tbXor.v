//test bench for xorGate.v
module tbXor;
    reg a, b;//registers to drive inputs
    wire out;//wire to monitor output
//  instantiate the design under test (DUT)
    top_module xorgate (
        .a(a),
        .b(b),
        .out(out)
    );

    initial begin
        // Test case 1: a=0, b=0
        a = 0; b = 0;
    // dump file for waveform viewing
        $dumpfile("xor.vcd");
        $dumpvars(0, a, b, out);
        #10;
        $display("Test case 1: a=%b, b=%b, out=%b", a, b, out);

        // Test case 2: a=0, b=1
        a = 0; b = 1;
        #10;
        $display("Test case 2: a=%b, b=%b, out=%b", a, b, out);

        // Test case 3: a=1, b=0
        a = 1; b = 0;
        #10;
        $display("Test case 3: a=%b, b=%b, out=%b", a, b, out);

        // Test case 4: a=1, b=1
        a = 1; b = 1;
        #10;
        $display("Test case 4: a=%b, b=%b, out=%b", a, b, out);

        $finish;
    end
endmodule
