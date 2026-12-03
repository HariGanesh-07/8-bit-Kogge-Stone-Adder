# Reported results — verify before publication

These values are transcribed from the project description supplied for the repository. Attach the corresponding original ADE, DRC, LVS, and extraction reports before treating them as independently reproducible results.

| Metric | Supplied value |
|---|---:|
| Technology | 90 nm CMOS |
| VDD | 1.8 V |
| MOSFET count | 576 |
| Gate count | 152 |
| Worst-case propagation delay | 223.4 ps |
| Best-case delay | 89.11 ps |
| Average power | 183.1 µW |
| PDP | 28.61 fJ |
| Functional vectors | 256 |
| DRC/LVS | Zero errors reported |
| Post-layout comparison | Within ±3% of schematic targets reported |
| Relative timing | Approximately 35% faster than the ripple-carry baseline reported |

## Open verification item

183.1 µW × 223.4 ps = approximately 40.9 fJ. This differs from the supplied PDP of 28.61 fJ. Confirm the precise delay measurement used for PDP (and ensure power and delay are measured at the same operating point) from the ADE results before publishing the PDP value.
