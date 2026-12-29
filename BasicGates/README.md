# Basic gates

[Repository overview](../Readme.md)

Read the output bits from left to right for inputs 00, 01, 10 and 11. For NOT, use 0 then 1.

| Circuit | Design | Testbench | Simulation top | Output bits |
| --- | --- | --- | --- | --- |
| AND | [andGate.v](andGate.v) | [tbAnd.v](tbAnd.v) | `tbAnd` | 0001 |
| OR | [orGate.v](orGate.v) | [tbOR.v](tbOR.v) | `tbOR` | 0111 |
| NOT | [notGate.v](notGate.v) | [tbNot.v](tbNot.v) | `tbNot` | 10 |
| NAND | [nandGate.v](nandGate.v) | [tbNand.v](tbNand.v) | `tbNand` | 1110 |
| NOR | [norGate.v](norGate.v) | [tbNorGate.v](tbNorGate.v) | `tbNorGate` | 1000 |
| XOR | [xorGate.v](xorGate.v) | [tbXor.v](tbXor.v) | `tbXor` | 0110 |
| XNOR | [xnorGate.v](xnorGate.v) | [tbxnorGate.v](tbxnorGate.v) | `tbXnorGate` | 1001 |

## Simulation

Run from this folder with Icarus Verilog. Replace `tbAnd` with any simulation top in the table.

```sh
iverilog -g2012 -s tbAnd -o sim.vvp *.v
vvp sim.vvp
```

Compare the printed values with the output bits above. See the [Icarus guide](VERILOG_ICARUS_GUIDE.md) for waveform viewing.
