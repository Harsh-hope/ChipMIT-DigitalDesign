# Gate network from the Oct–Nov diagram

The drawing labels the input wires from top to bottom as **x1, x3, x2, x4**. The truth table below uses numerical input order. The upper OR produces `g = (x1 & x3) | (x2 & x4)`. The lower AND produces `h = (x1 | ~x3) & (~x2 | x4)`. The last OR gives `f = g | h`.

| x1 x2 x3 x4 | g | h | f |
|---|---:|---:|---:|
| `0000` | 0 | 1 | 1 |
| `0001` | 0 | 1 | 1 |
| `0010` | 0 | 0 | 0 |
| `0011` | 0 | 0 | 0 |
| `0100` | 0 | 0 | 0 |
| `0101` | 1 | 1 | 1 |
| `0110` | 0 | 0 | 0 |
| `0111` | 1 | 0 | 1 |
| `1000` | 0 | 1 | 1 |
| `1001` | 0 | 1 | 1 |
| `1010` | 1 | 1 | 1 |
| `1011` | 1 | 1 | 1 |
| `1100` | 0 | 0 | 0 |
| `1101` | 1 | 1 | 1 |
| `1110` | 1 | 0 | 1 |
| `1111` | 1 | 1 | 1 |
