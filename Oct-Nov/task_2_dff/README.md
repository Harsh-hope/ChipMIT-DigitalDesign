# D Flip-Flop with Asynchronous Reset

## What I learned
When reset is low, q copies d on the rising edge of clk and holds
that value between rising edges. Raising reset clears q immediately.

## Verification
I simulated the design in EDA Playground using Icarus Verilog.
All 11 timing checks passed. One check raised reset while q was 1
between rising clock edges and verified that q cleared to 0.
