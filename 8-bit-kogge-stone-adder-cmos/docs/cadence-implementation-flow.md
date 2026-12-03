# Cadence custom CMOS implementation flow

This is a documentation checklist based on the tool flow named in the project description. It is not a record of tool commands or a substitute for the original design database.

1. **Schematic capture:** Build the 8-bit Kogge–Stone adder from transistor-level CMOS cells using the permitted 90 nm PDK. Keep the schematic hierarchy readable and label inputs, outputs, supplies, and internal carry/prefix signals.
2. **Pre-layout simulation:** Configure ADE with the required process models, supply voltage, stimulus, analysis, and output expressions. Use Spectre to inspect sum and carry-out correctness and measure propagation delay and power.
3. **Layout:** Create the physical layout corresponding to the schematic. Add guard rings, well taps, and supply routing as required by the PDK and design rules.
4. **DRC:** Run design-rule checking and resolve all violations. Save the final report or a permitted screenshot.
5. **LVS:** Run layout-versus-schematic and resolve mismatches. Save the final report or a permitted screenshot.
6. **Parasitic extraction:** Extract RC parasitics from the verified layout using the available flow.
7. **Post-layout simulation:** Simulate the extracted view with Spectre and compare timing/power with pre-layout results under matching conditions.
8. **Results documentation:** Record process corner, temperature, supply, load, input transition, output load, measurement thresholds, and the exact expressions used for delay, power, and PDP.

Do not publish proprietary PDK files, model cards, or restricted Cadence databases. Use only assets you are permitted to share.
