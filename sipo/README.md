# SIPO Shift Register using Verilog

## Description

A SIPO (Serial-In Parallel-Out) Shift Register is a sequential digital circuit
that accepts data serially, one bit at a time, and provides the stored data
simultaneously at multiple parallel outputs.

This project implements a 4-bit SIPO shift register using Verilog HDL.

## Features

* 4-bit shift register
* Serial data input
* 4-bit parallel output
* Active-high reset
* Positive-edge triggered operation
* Verilog testbench included
* Simulation waveform generation included

## Block Diagram

```text
                  Serial Input
                       |
                       v
                 +-----------+
                 |   FF3     |
                 +-----------+
                       |
                       v
                 +-----------+
                 |   FF2     |
                 +-----------+
                       |
                       v
                 +-----------+
                 |   FF1     |
                 +-----------+
                       |
                       v
                 +-----------+
                 |   FF0     |
                 +-----------+
                       |
                       v

             Parallel Output [3:0]
```

## Working Principle

The SIPO register receives one serial bit at each positive edge of the clock.

The data is shifted through the four flip-flops:

```text
shift_reg[3] <= shift_reg[2]
shift_reg[2] <= shift_reg[1]
shift_reg[1] <= shift_reg[0]
shift_reg[0] <= serial_in
```

After four clock cycles, the complete 4-bit serial data is available at the
parallel output.

## Example

If the serial input sequence is:

```text
1 0 1 1
```

the register contents become:

```text
Clock 1 -> 0001
Clock 2 -> 0010
Clock 3 -> 0101
Clock 4 -> 1011
```

Therefore, after four clock cycles, the parallel output is:

```text
1011
```

## Files

| File                       | Description                |
| -------------------------- | -------------------------- |
| `README.md`                | Project documentation      |
| `sipo_shift_register.v`    | SIPO shift register design |
| `sipo_shift_register_tb.v` | Verilog testbench          |
| `simulation_output.txt`    | Expected simulation output |

## Simulation

This project can be simulated using:

* Icarus Verilog
* ModelSim
* QuestaSim
* Vivado
* EDA Playground

### Compile

```bash
iverilog -o sipo_sim sipo_shift_register.v sipo_shift_register_tb.v
```

### Run

```bash
vvp sipo_sim
```

### View Waveform

```bash
gtkwave sipo_shift_register.vcd
```

## Applications

SIPO shift registers are commonly used in:

* Serial-to-parallel data conversion
* Digital communication
* Microprocessor interfaces
* Data storage
* LED control
* FPGA systems
* Digital electronics

## Advantages

* Reduces the number of required input connections
* Converts serial data into parallel data
* Simple and efficient design
* Easy to implement using flip-flops
