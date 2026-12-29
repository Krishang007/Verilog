# Chapter 4 HDL examples

HDL Examples 4.3–4.9 are adapted from Chapter 4 of *Digital Design* by M. Morris Mano and Michael D. Ciletti.

| Example | Source | Behavior |
| --- | --- | --- |
| 4.3 | [Decoder](decoder_2x4_df.v) | With enable low, the index given by {A,B} goes low. Otherwise all outputs are high. |
| 4.4 | [Adder](binary_adder.v) | Four-bit sum and carry-out |
| 4.5 | [Comparator](mag_compare.v) | Unsigned less than, equal and greater than |
| 4.6 | [Dataflow mux](mux_2x1_df.v) | Select 1 chooses A, select 0 chooses B |
| 4.7 | [Behavioral mux](mux_2x1_beh.v) | Same binary selection using if/else |
| 4.8 | [Four-input mux](mux_4x1_beh.v) | Select 0 through 3 chooses the corresponding input |
| 4.9 | [Testbench](t_mux_2x1_df.v) | Drives the mux from 4.6 and prints each change |

## Run Example 4.9

From this directory, use Icarus Verilog.

```sh
iverilog -g2001 -s t_mux_2x1_df -o mux.vvp mux_2x1_df.v t_mux_2x1_df.v
vvp mux.vvp
```

Expected monitor output before the simulation stops at time 50

```text
select 1 A 0 B 1 OUT 0 time 0
select 1 A 1 B 0 OUT 1 time 10
select 0 A 1 B 0 OUT 0 time 20
select 0 A 0 B 1 OUT 1 time 30
```
