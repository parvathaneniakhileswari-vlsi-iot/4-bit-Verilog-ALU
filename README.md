# 4-Bit ALU Using Verilog HDL

## 1. Project Overview

This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs arithmetic, logical, and shift operations based on a 3-bit selection input.

## 2. Operations Supported

| Select (`sel`) | Operation |
|---|---|
| `000` | Addition |
| `001` | Subtraction |
| `010` | Bitwise AND |
| `011` | Bitwise OR |
| `100` | Bitwise XOR |
| `101` | Bitwise NOT of A |
| `110` | Left shift A by 1 |
| `111` | Right shift A by 1 |

## 3. Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Ubuntu on WSL2

## 4. Project Structure

```text
4-bit-Verilog-ALU/
├── rtl/
│   └── alu.v
├── testbench/
│   └── alu_tb.v
├── waveforms/
│   └── alu.vcd
├── screenshots/
│   └── alu_waveform.png
└── README.md
```

## 5. How It Works

The ALU takes two 4-bit inputs, `A` and `B`, and a 3-bit selection input, `sel`.

The selection input determines which operation is performed. The result is available at the 4-bit output `Y`. A `carry` output indicates carry-out for addition and the bit shifted out for shift operations.

## 6. Simulation

The design was simulated using Icarus Verilog with a testbench covering all eight operations.

Compile:

```bash
iverilog -g2012 -Wall -o alu_sim rtl/alu.v testbench/alu_tb.v
```

Run:

```bash
vvp alu_sim
```

## 7. Verification

The testbench checks:
- Addition and addition with carry
- Subtraction and 4-bit wraparound
- AND, OR, XOR, and NOT
- Left and right shifts

**Simulation result:** Replace this line with your actual result after running the testbench, for example: `ALL TESTS PASSED`.

## 8. What I Learned

- Verilog module design
- Combinational logic using `always @(*)`
- `case` statements and operators
- Testbench development
- Simulation using Icarus Verilog
- Waveform inspection using GTKWave

## 9. Future Improvements

- Add zero and overflow flags
- Expand the ALU to support more operations
- Perform logic synthesis using Yosys
