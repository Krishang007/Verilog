//touch tb_FA.v
`timescale 1ns/1ps
module  tb_FA;
    reg x, y, cin;
    wire sum, cout;

    fullAdder FA(x, y, cin, sum, cout);// Instantiate the Device Under Test (DUT)

    initial begin
       $monitor("t=%0t | x=%b y=%b cin=%b | sum=%b cout=%b",
         $time, x, y, cin, sum, cout);
        $dumpfile("fullAdder.vcd");// Create a VCD file for waveform viewing
        $dumpvars(0, tb_FA);
        x = 0; y = 0; cin = 0;
        #10 x = 0; y = 0; cin = 1;
        #10 x = 0; y = 1; cin = 0;
        #10 x = 0; y = 1; cin = 1;
        #10 x = 1; y = 0; cin = 0;
        #10 x = 1; y = 0; cin = 1;
        #10 x = 1; y = 1; cin = 0;
        #10 x = 1; y = 1; cin = 1;
        #10 $finish;
    end
endmodule