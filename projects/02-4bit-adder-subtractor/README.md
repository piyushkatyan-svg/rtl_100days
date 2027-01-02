# 4-Bit Adder/Subtractor with Overflow Flag

Day 2 project: build a 4-bit circuit that adds or subtracts two signed inputs and reports signed overflow.

## Operation

- `sub = 0`: calculate `a + b`
- `sub = 1`: calculate `a - b`
- `overflow = 1`: the signed result is outside the range -8 to +7

## Files

- `rtl/adder_subtractor_4bit.v` — RTL design
- `sim/tb_adder_subtractor_4bit.v` — testbench
- `results/waveform.png` — simulation waveform screenshot

## Verification

Test addition and subtraction, including boundary cases that do and do not cause signed overflow.

## Status

DONE
