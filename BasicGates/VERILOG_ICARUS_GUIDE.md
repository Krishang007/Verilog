# Verilog project guide with Icarus Verilog

Use Icarus Verilog to compile Verilog source files into a simulation executable. Run that executable with `vvp`. Add waveform dump commands to the testbench when you want to inspect signals in GTKWave.

## Project files

- The design file contains the hardware module, such as `andGate.v`.
- The testbench file instantiates the design, drives its inputs, and checks or displays its outputs, such as `tbAnd.v`.
- The top module is the testbench module. In this project it is named `tbAnd`.

## Compile and run this project

From the folder containing `andGate.v` and `tbAnd.v`, run:

```sh
iverilog -g2012 -s tbAnd -o and_test andGate.v tbAnd.v
vvp and_test
```

`iverilog` compiles both files and writes the simulation executable as `and_test`. The `-s tbAnd` option selects the testbench as the simulation's top module. `vvp` runs the compiled simulation.

## General command pattern

```sh
iverilog -g2012 -s <testbench_module> -o <output_name> <design_file(s)> <testbench_file>
vvp <output_name>
```

For example, for a counter design in `counter.v` with a testbench module named `tbCounter` in `tbCounter.v`:

```sh
iverilog -g2012 -s tbCounter -o counter_test counter.v tbCounter.v
vvp counter_test
```

Include every source file needed by the design. The module name after `-s` must exactly match the testbench's `module` declaration.

## Add waveform output for GTKWave

Put these system tasks inside the testbench's `initial` block:

```verilog
$dumpfile("signals.vcd");
$dumpvars(0, tbAnd);
```

Replace `tbAnd` with the testbench module name. Compile and run the testbench, then open the VCD file with GTKWave:

```sh
iverilog -g2012 -s tbAnd -o and_test andGate.v tbAnd.v
vvp and_test
gtkwave signals.vcd
```

The VCD file is created in the current working directory. `$dumpfile` and `$dumpvars` are Verilog code and belong in the testbench, not at the terminal prompt.

## Common problems

- **Unknown module type:** Include the design source file in the `iverilog` command and check that the instantiated module name matches its declaration.
- **Unable to open input file:** Check the filename and current folder with `ls` and `pwd`.
- **Unknown top module:** Make the `-s` value match the testbench module name exactly.
- **No waveform file:** Confirm the testbench has `$dumpfile` and `$dumpvars`, run `vvp`, and look for the VCD file in the current folder.
- **Unexpected output:** Check the testbench connections, expected values, and that it waits briefly after changing inputs before sampling outputs.

## Suggested project layout

```text
my_project/
├── design.v
├── tb_design.v
└── VERILOG_ICARUS_GUIDE.md
```
