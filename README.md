# VLSI Course Project
### 4-bit Domino CLA and SIMD 8-bit Adder

**Sayana Sajan | 2025102094**

## Project Overview

This project involves the design and implementation of a 4-bit carry look-ahead adder and an 8-bit SIMD-reconfigurable adder using TSMC 180 nm CMOS technology.

The 4-bit CLA uses domino logic for carry generation, along with TSPC flip-flops. The SIMD adder combines two 4-bit CLAs and supports both 8-bit addition and two independent 4-bit additions.

A baseline 8-bit CLA is also implemented for comparison.

## Repository Structure

- `MAGIC/` – Circuit layouts
- `Pre_Layout/` – Schematic simulations
- `Post_Layout/` – Extracted netlists and simulations
- `VERILOG/` – Verilog modules and testbenches

## Tools Used

- MAGIC
- NGSpice
- AMD Vivado

## Running Simulations

Navigate to the required folder and run:

```bash
ngspice <file>.cir
```

Make sure `TSMC_180nm.txt` is present in the same folder.

## Key Results

The project includes schematic and post-layout simulations, functional verification, timing analysis, power measurements and a comparison of the baseline and SIMD adder designs.
