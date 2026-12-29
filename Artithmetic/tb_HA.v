`timescale 1ns/1ps

module tb_half_adder;
  reg  x;
  reg  y;
  wire s;
  wire c;

  // Instantiate the Device Under Test (DUT)
  //where the top level module is halfAdder and the instance name is dut
halfAdder dut (
  .x(x),
  .y(y),
  .sum(s),
  .carry(c)
);

  initial begin
    $monitor("t=%0t | x=%b y=%b | s=%b c=%b", $time, x, y, s, c);

    // Optional: dump waveform for GTKWave / EDA Playground
    $dumpfile("half_adder.vcd");
    $dumpvars(0, tb_half_adder);

    // Test all 4 input combinations
    x = 0; y = 0; #10;
    x = 0; y = 1; #10;
    x = 1; y = 0; #10;
    x = 1; y = 1; #10;

    $finish;
  end
endmodule