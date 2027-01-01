# 100-Day RTL Design Portfolio

A hands-on portfolio of RTL design and verification projects built during a 100-day learning plan. Projects use Verilog/SystemVerilog and include testbenches, simulation results, and design notes as they are completed.

## Goals

- Build reusable RTL blocks and larger digital systems.
- Verify designs with self-checking testbenches.
- Document behavior, assumptions, and test results.
- Practice Git version control throughout the project.

## Projects

| # | Project | Plan days | Status |
|---|---|---:|---|
| 1 | Clean-slate 4-bit ALU | 1–12 | In progress |
| 2 | Arithmetic unit library | 13–30 | In progress |
| 3 | Parameterized FIR filter | 26–28 | Planned |
| 4 | Direct-mapped cache controller | 40–42 | Planned |
| 5 | Asynchronous FIFO | 49–52 | Planned |
| 6 | SoC-lite peripheral subsystem | 56–72 | Planned |
| 7 | 5-stage pipelined RV32I processor | 73–86 | Planned |
| 8 | Reusable verification environment | 87–95 | Planned |
| 9 | Tiny SoC capstone | 96–100 | Planned |

The plan also includes smaller daily exercises. Those can live under the closest main project folder or in a `daily-exercises/` folder.

## Repository layout

```text
projects/
├── 01-clean-slate-4bit-alu/
├── 02-arithmetic-unit-library/
├── 03-parameterized-fir-filter/
├── 04-direct-mapped-cache/
├── 05-asynchronous-fifo/
├── 06-soc-lite-peripherals/
├── 07-pipelined-rv32i/
├── 08-verification-environment/
└── 09-tiny-soc-capstone/
```

Each project folder should contain its RTL source, testbench, and a short project-level README. Add constraints or simulation setup files when needed. Waveform screenshots and concise result tables are welcome when they help explain the outcome.

## Tools

- Verilog/SystemVerilog
- AMD Vivado and XSim (where applicable)
- Git and GitHub

Tool and simulator versions may vary by project; record the version in that project's README when it affects the results.

## Running a project

Open the relevant project in Vivado, add the RTL and testbench files, select the testbench as the simulation top, and run behavioral simulation. Exact steps and expected results should be documented in each project's folder.

## Verification and results

For each completed project, document:

- What the design does and its interface
- Key design choices and assumptions
- Test scenarios and expected behavior
- Simulation result, including a waveform screenshot when useful
- Known limitations or future improvements

## Git workflow

Make focused commits as projects are developed:

```bash
git add projects/01-clean-slate-4bit-alu
git commit -m "Add 4-bit ALU and testbench"
git push
```

Keep source and useful project setup files in Git. Exclude generated build and simulation output using `.gitignore`.

## Progress

Update the project status table as work progresses. A project is complete when its RTL, verification, and documentation are checked in.
