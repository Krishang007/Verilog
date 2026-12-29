# Arithmetic circuits

[Repository overview](../Readme.md)

For ordinary subtraction, set `cin` to 1. A low `cout` indicates a borrow.

| Circuit | Design | Testbench | Simulation top | Behavior |
| --- | --- | --- | --- | --- |
| Half-adder | [halfAdder.v](halfAdder.v) | [tb_HA.v](tb_HA.v) | `tb_half_adder` | Two single-bit inputs, sum and carry |
| Full-adder | [fullAdder.v](fullAdder.v) | [tb_FA.v](tb_FA.v) | `tb_FA` | Adds a carry input |
| Ripple-carry | [rippleCarryAdder.v](rippleCarryAdder.v) | [tb_RippleCarry.v](tb_RippleCarry.v) | `tb_RippleCarryAdder` | Parameterized width, 16 bits by default |
| Book example | [ripple_carry_4_bit_adder.v](ripple_carry_4_bit_adder.v) | [tb_ripple_carry_4_bit_adder.v](tb_ripple_carry_4_bit_adder.v) | `tb_ripple_carry_4_bit_adder` | Four gate-level full adders, all 512 input combinations tested |
| Carry-lookahead | [carryLookaheadAdder.v](carryLookaheadAdder.v) | [tb_CarryLookaheadAdder.v](tb_CarryLookaheadAdder.v) | `tb_CarryLookaheadAdder` | Parameterized width, 16 bits by default |
| Subtractor | [subtractor.v](subtractor.v) | [tb_Subtractor.v](tb_Subtractor.v) | `tb_Subtractor` | One bit, computes a + ~b + cin |
| Multiplier | [multiplier.v](multiplier.v) | [tb_Multiplier.v](tb_Multiplier.v) | `tb_Multiplier` | Unsigned 8 × 8 bits, 16-bit product |

The gate-level four-bit ripple-carry adder is adapted from Chapter 4 of *Digital Design* by M. Morris Mano and Michael D. Ciletti.

## Simulation

Run from this folder with Icarus Verilog. Replace `tb_half_adder` with any simulation top in the table.

```sh
iverilog -g2012 -s tb_half_adder -o sim.vvp *.v
vvp sim.vvp
```

Inspect the half-adder and full-adder outputs manually. The remaining benches check results automatically. The multiplier bench covers all 65,536 input pairs.
