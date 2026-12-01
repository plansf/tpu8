# tpu8

A TPU-style 8x8 int8 systolic-array matrix engine in SystemVerilog, targeting the Nexys A7-50T (Artix-7).

**Status:** in progress. Phase 1: a 4x4 array verified in simulation.

## Goal

- Weight-stationary systolic array of int8 multiply-accumulate (MAC) cells with int32 accumulation
- Verified against a NumPy golden model with cocotb + Verilator
- Matrices sent from a PC over UART; results checked on the host
- Later: 8x8 array, int8 MNIST inference on the board, formal checks, RTL-to-GDS in Cadence Genus/Innovus

## How it works

Each processing element (PE) holds one weight. Inputs enter from the left and shift right one PE per cycle. Partial sums enter from the top and shift down. Each PE computes:

```
psum_out = psum_in + a_in * w
```

Rows are fed with a one-cycle skew so the right values meet in the right PE.

## Layout

```
rtl/      SystemVerilog sources (pe.sv, systolic_array.sv)
tb/       cocotb tests and the NumPy golden model
formal/   SymbiYosys checks (later)
fpga/     Vivado scripts and Nexys A7 constraints (later)
asic/     Genus/Innovus scripts and reports (later)
host/     Python UART driver (later)
model/    PyTorch MNIST training and quantization (later)
docs/     diagrams and results
```

## Running the tests

Requires Verilator 5+, Python 3.10+, and `pip install cocotb numpy pytest`.

```
cd tb
make
```

## Roadmap

| Phase | Dates | Goal |
| --- | --- | --- |
| 1. Core | Nov 23 to Dec 13 | 4x4 array, tests, controller, UART, matmul on the board |
| 2. Scale and demo | Dec 14 to Jan 3 | 8x8, timing closure, benchmarks, MNIST on the board |
| 3. Harden and layout | Jan 4 to Jan 17 | Coverage, assertions, formal, Genus/Innovus |
| 4. Ship | Jan 18 to Jan 31 | Results, demo video, writeup |

## Results

To be filled in with measured numbers (Fmax, utilization, GOPS, power, accuracy).
