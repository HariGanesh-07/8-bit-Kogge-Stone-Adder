# 8-bit Kogge–Stone Parallel Prefix Adder (90 nm CMOS)

This repository documents an 8-bit Kogge–Stone parallel prefix adder project implemented as a custom CMOS design. The project description supplied for this portfolio identifies Cadence Virtuoso for schematic/layout/ADE work, Spectre for circuit simulation, and a 90 nm CMOS process.

## Project overview

A Kogge–Stone adder computes carry signals using a parallel prefix network. Compared with a ripple-carry structure, the prefix network reduces the number of serial carry-propagation stages at the cost of additional logic and wiring.

For each bit:

- Propagate: `P[i] = A[i] XOR B[i]`
- Generate: `G[i] = A[i] AND B[i]`
- Prefix combine: `Ghigh:low = Ghigh:mid OR (Phigh:mid AND Gmid-1:low)`
- Prefix propagate: `Phigh:low = Phigh:mid AND Pmid-1:low`

For an 8-bit implementation, the prefix network uses three stages with distances 1, 2, and 4. The `rtl/` directory contains a synthesizable Verilog reference model of this architecture for logic-level illustration and optional functional simulation. **It is not a substitute for the original Cadence transistor-level schematic, layout, or extracted netlist.**

## Reported project setup and results

The following values are transcribed from the project description and should be checked against the original Cadence/ADE reports before public release:

| Parameter | Reported value |
|---|---:|
| Process | 90 nm CMOS |
| Supply voltage | 1.8 V |
| Transistor count | 576 MOSFETs |
| Gate count | 152 gates |
| Worst-case propagation delay | 223.4 ps |
| Reported improvement vs. ripple-carry baseline | Approximately 35% faster |
| Best-case delay | 89.11 ps |
| Average power | 183.1 µW |
| Power-delay product (PDP) | 28.61 fJ |
| Functional test set | 256 input vectors |
| Physical verification | Zero DRC errors and zero LVS errors reported |
| Post-layout analysis | RC parasitic extraction and Spectre post-layout simulation; reported within ±3% of schematic targets |

### Metric consistency check before publishing

The stated average power (183.1 µW) multiplied by the stated worst-case delay (223.4 ps) is approximately **40.9 fJ**, not 28.61 fJ. Therefore, the 28.61 fJ PDP may have been calculated using a different delay or operating point. Keep both values only after checking the exact ADE calculation and documenting which delay was used for PDP. Do not silently change either figure.

The 256 input vectors are a test set, not the full possible input space of an 8-bit two-operand adder. Avoid describing this as exhaustive verification of every possible input combination unless the original simulation actually covered that space.

## Repository structure

```text
8-bit-kogge-stone-adder-cmos/
├── rtl/
│   └── kogge_stone_adder_8bit.v        # Reference RTL model
├── sim/
│   └── tb_kogge_stone_adder_8bit.v     # 256-vector self-checking test
├── docs/
│   ├── cadence-implementation-flow.md
│   └── reported-results.md
├── cadence/
│   └── README.md                       # Add your own Virtuoso exports here
├── data/
│   └── README.md                       # Add original vector/log files here
├── .gitignore
├── LICENSE
└── README.md
```

## Tools and flow

- Cadence Virtuoso: schematic capture and manual layout (as reported for the project)
- Cadence ADE / Spectre: pre-layout and post-layout circuit simulation
- 90 nm CMOS PDK: technology/process environment (use only files you are permitted to share)
- DRC/LVS: physical verification
- RC extraction: parasitic extraction for post-layout simulation

## Optional RTL reference simulation

The RTL model can be simulated independently of Cadence to check the Boolean function:

```bash
iverilog -g2012 -o ks_sim rtl/kogge_stone_adder_8bit.v sim/tb_kogge_stone_adder_8bit.v
vvp ks_sim
```

Expected final message:

```text
KOGGE-STONE RTL TESTS PASSED (256 vectors)
```

This testbench validates the reference RTL model only. It does not reproduce or validate the transistor-level Cadence results.

## Important before uploading

1. Add only screenshots, netlists, layout exports, and reports that you created and are permitted to share.
2. Do not upload proprietary 90 nm PDK files, foundry models, or restricted Cadence databases.
3. Add a concise screenshot of your own schematic/layout/ADE results if permitted.
4. Confirm the PDP calculation and the meaning of the reported ±3% comparison.
5. If the original Virtuoso implementation differs from the reference RTL interface, update the reference RTL or label it clearly as supplementary.
