# Task 02 - Write Verilog (VLSI Design Internship, Curriculum V2)
All data is **synthetic** (practice-data.csv). No credentials or personal data are included.

## Deliverable
`rtl/gated_and.v` - synthesizable combinational module: `y = ~reset & enable & input_a & input_b`.

## Workflow (original -> output)
1. `input/practice-data.csv` (original, untouched) + `input/data-dictionary.csv`.
2. Truth table analysis: only T08 (reset=0, enable=1, a=1, b=1) gives 1; every reset=1 row gives 0 -> reset has priority.
3. `sim/vectors.mem` = working copy of the CSV as `{reset,enable,a,b,expected}` bits (case_id kept in `sim/case_ids.txt`, as text).
4. `tb/tb_gated_and.v` replays all 16 rows plus 4 extra cases (V1-V4).
5. Results: `sim/simulation_log.txt`, `docs/validation-template.csv`, waveform `sim/gated_and.vcd`.

## Reproduce
```
sudo apt install iverilog     # Icarus Verilog 12.0 used
iverilog -g2005 -Wall -o sim/sim.out rtl/gated_and.v tb/tb_gated_and.v
vvp sim/sim.out
```

## Assumptions
- All ports are 1 bit, values 0/1. Module is purely combinational (the CSV has no clock).
- Constraint: reset overrides enable.
- Task 01 output was not supplied, so a baseline truth table was reconstructed from the CSV.

## Limitations
- Unknown/missing inputs (X/Z) are not replaced; they propagate as X when they affect the result (V2). If enable=0 or reset=1 forces the result, the output stays defined (V4).
- Simulation only; no synthesis run (Yosys not used).
