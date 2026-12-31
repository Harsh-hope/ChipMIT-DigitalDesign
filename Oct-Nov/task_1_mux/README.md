# 4-to-1 Multiplexer

## Design
The mux has four one-bit inputs grouped into data[3:0], two select
bits sel[1:0], and one output y. The statement assign y = data[sel];
connects the selected input bit to the output.

## Verification
I simulated the design in EDA Playground using Icarus Verilog.
The outer loop tried all 16 data patterns. For each pattern, the inner
loop tried all four selector values. A case statement gave the expected
output for each selector.

Result: PASS mux4: 64 input combinations

## What I learned
The selector tells the mux which bit to read. For example, when
data = 1101 and sel = 01, the mux reads data[1], so y = 0.

## Simulation notes
I used dump.vcd as the waveform filename in EDA Playground.
All 64 checks passed in the run shown in the log.
