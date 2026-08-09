# 1-Bit Full Subtractor Using Verilog

## Project Description

This project implements a **1-bit Full Subtractor** using Verilog HDL.

A full subtractor is a combinational logic circuit that performs binary subtraction using three inputs:

```text
A - B - Bin
```

Where:

* `A` = Minuend
* `B` = Subtrahend
* `Bin` = Borrow Input
* `Diff` = Difference Output
* `Bout` = Borrow Output

## Project Structure

```text
1-bit-full-subtractor/
├── full_subtractor.v
├── full_subtractor_tb.v
└── README.md
```

## Inputs

| Input | Description  |
| ----- | ------------ |
| A     | Minuend      |
| B     | Subtrahend   |
| Bin   | Borrow input |

## Outputs

| Output | Description       |
| ------ | ----------------- |
| Diff   | Difference output |
| Bout   | Borrow output     |

## Logic Equations

### Difference

```text
Diff = A XOR B XOR Bin
```

### Borrow

```text
Bout = (~A & B) | (~A & Bin) | (B & Bin)
```

## Truth Table

| A | B | Bin | Diff | Bout |
| - | - | --- | ---- | ---- |
| 0 | 0 | 0   | 0    | 0    |
| 0 | 0 | 1   | 1    | 1    |
| 0 | 1 | 0   | 1    | 1    |
| 0 | 1 | 1   | 0    | 1    |
| 1 | 0 | 0   | 1    | 0    |
| 1 | 0 | 1   | 0    | 0    |
| 1 | 1 | 0   | 0    | 0    |
| 1 | 1 | 1   | 1    | 1    |

## Example

For:

```text
A   = 1
B   = 0
Bin = 1
```

The operation is:

```text
1 - 0 - 1 = 0
```

Therefore:

```text
Diff = 0
Bout = 0
```

For another example:

```text
A   = 0
B   = 1
Bin = 0
```

The operation is:

```text
0 - 1 = -1
```

Therefore:

```text
Diff = 1
Bout = 1
```

## Expected Output

```text
A B Bin | Diff Bout
--------------------
0 0  0  |  0    0
0 0  1  |  1    1
0 1  0  |  1    1
0 1  1  |  0    1
1 0  0  |  1    0
1 0  1  |  0    0
1 1  0  |  0    0
1 1  1  |  1    1
```

## Expected Simulation Output

```text
Time = 0 ns  | A = 0 | B = 0 | Bin = 0 | Diff = 0 | Bout = 0
Time = 10 ns | A = 0 | B = 0 | Bin = 1 | Diff = 1 | Bout = 1
Time = 20 ns | A = 0 | B = 1 | Bin = 0 | Diff = 1 | Bout = 1
Time = 30 ns | A = 0 | B = 1 | Bin = 1 | Diff = 0 | Bout = 1
Time = 40 ns | A = 1 | B = 0 | Bin = 0 | Diff = 1 | Bout = 0
Time = 50 ns | A = 1 | B = 0 | Bin = 1 | Diff = 0 | Bout = 0
Time = 60 ns | A = 1 | B = 1 | Bin = 0 | Diff = 0 | Bout = 0
Time = 70 ns | A = 1 | B = 1 | Bin = 1 | Diff = 1 | Bout = 1
```

## Expected Waveform

```text
Time(ns)   0       10      20      30      40      50      60      70
           |        |       |       |       |       |       |       |

A          0        0       0       0       1       1       1       1
B          0        0       1       1       0       0       1       1
Bin        0        1       0       1       0       1       0       1

Diff       0        1       1       0       1       0       0       1
Bout       0        1       1       1       0       0       0       1
```

## Simulation Using Icarus Verilog

Compile the Verilog files:

```bash
iverilog -o full_subtractor_sim full_subtractor.v full_subtractor_tb.v
```

Run the simulation:

```bash
vvp full_subtractor_sim
```

## Generate Waveform

The testbench generates:

```text
full_subtractor.vcd
```

Open the waveform using GTKWave:

```bash
gtkwave full_subtractor.vcd
```

## Signals to View

```text
A
B
Bin
Diff
Bout
```

## Conclusion

The 1-bit Full Subtractor successfully performs binary subtraction using three inputs: `A`, `B`, and `Bin`.

The design produces the correct `Diff` and `Bout` outputs for all eight possible input combinations.

This project demonstrates the basic concept of binary subtraction and borrow generation using Verilog HDL.
