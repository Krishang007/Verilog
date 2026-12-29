# Digital electronics in Verilog

| Module | Contents |
| --- | --- |
| [Basic gates](BasicGates/) | Seven single-bit gates and their truth tables |
| [Arithmetic](Artithmetic/) | Adders, a subtractor and an 8-bit multiplier |
| [Combinational logic](combinational/) | 2:1 multiplexer exercise in progress |
| [HDL examples 4.3–4.9](BookExamples/Chapter04/) | Dataflow and behavioral models with a multiplexer testbench |

The gate-level four-bit ripple-carry adder and HDL Examples 4.3–4.9 are adapted from Chapter 4 of *Digital Design* by M. Morris Mano and Michael D. Ciletti.

## Run a simulation

Install [Icarus Verilog](https://steveicarus.github.io/iverilog/) and run these commands from the repository root.

```sh
cd BasicGates
iverilog -g2012 -s tbAnd -o sim.vvp *.v
vvp sim.vvp
```

Compare the console output with the gate truth table. To inspect signal transitions, open `and_gate.vcd` in GTKWave. Each folder lists its testbenches and expected results. Generated waveforms and simulator binaries stay local.
