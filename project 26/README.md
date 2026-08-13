FIFO Design Using Verilog
1. Project Overview

This project implements a synchronous FIFO (First-In, First-Out) memory using Verilog HDL.

A FIFO is a data structure in which the first data written into the memory is the first data read from the memory.

For example:

Write: 10 → 20 → 30 → 40
Read:  10 → 20 → 30 → 40


The design contains:

8-bit data width
8 memory locations
Write pointer
Read pointer
FIFO counter
Full flag
Empty flag
2. Features
Synchronous FIFO design
8-bit data width
8 entries
Independent read and write enable signals
Full and empty status flags
Synchronous reset
Verilog HDL implementation
Self-checking testbench
Waveform generation for simulation
3. FIFO Architecture

The FIFO consists of four main components:

             +----------------+
din -------> |                |
             |   FIFO Memory  |
             |    8 x 8       |
             |                |
             +----------------+
                  ^       ^
                  |       |
             Write Ptr  Read Ptr
                  |       |
                 +---------+
                 | Counter |
                 +---------+

                     |
              +------+------+
              |             |
            empty          full

Write Operation

When wr_en is high and the FIFO is not full:

Input data is stored in FIFO memory.
Write pointer is incremented.
FIFO counter is incremented.
Read Operation

When rd_en is high and the FIFO is not empty:

Data is read from FIFO memory.
Read pointer is incremented.
FIFO counter is decremented.
Empty Condition

The FIFO is empty when:

count == 0

Full Condition

The FIFO is full when:

count == 8

4. Module Ports
Port	Direction	Width	Description
clk	Input	1	Clock
rst	Input	1	Synchronous reset
wr_en	Input	1	Write enable
rd_en	Input	1	Read enable
din	Input	8	Input data
dout	Output	8	Output data
full	Output	1	FIFO full flag
empty	Output	1	FIFO empty flag
5. Files
FIFO-Verilog-Project/
│
├── README.md
├── rtl/
│   └── fifo.v
│
├── tb/
│   └── fifo_tb.v
│
└── sim/
    └── run_sim.sh

6. Simulation

This project can be simulated using Icarus Verilog and GTKWave.

Install Icarus Verilog

On Ubuntu/Linux:

sudo apt update
sudo apt install iverilog gtkwave

Compile the design

From the project directory:

iverilog -o fifo_sim rtl/fifo.v tb/fifo_tb.v

Run simulation
vvp fifo_sim


The testbench generates:

fifo.vcd

Open waveform
gtkwave fifo.vcd


Add the following signals to the waveform:

clk
rst
wr_en
rd_en
din
dout
full
empty

7. Test Cases

The testbench performs the following tests:

Test 1: Reset

The FIFO is reset and should become empty.

Expected:

empty = 1
full  = 0

Test 2: Write Data

Several values are written:

10
20
30
40
50

Test 3: Read Data

The values are read in the same order:

10
20
30
40
50


This confirms FIFO behavior.

Test 4: Full Condition

Eight values are written into the FIFO.

Expected:

full = 1

Test 5: Empty Condition

All values are read from the FIFO.

Expected:

empty = 1

8. Expected Simulation Output

A successful simulation should display messages similar to:

FIFO Testbench Started

FIFO Reset Complete

Writing Data:
Write Data = 10
Write Data = 20
Write Data = 30
Write Data = 40
Write Data = 50

Reading Data:
Read Data = 10
Read Data = 20
Read Data = 30
Read Data = 40
Read Data = 50

FIFO Full Test Passed
FIFO Empty Test Passed

All FIFO Tests Passed

Simulation Finished

9. Applications of FIFO

FIFO memories are commonly used in:

Data buffering
UART communication
SPI communication
I2C interfaces
Network data buffering
Processor peripherals
Digital signal processing
Clock-domain data transfer
FPGA and ASIC designs
10. Conclusion

This project demonstrates the implementation and verification of a synchronous FIFO using Verilog HDL.

The design supports writing and reading data while maintaining the First-In-First-Out property. The testbench verifies normal operation, reset, full condition, empty condition, and correct data ordering.

11. Tools Used
Verilog HDL
Icarus Verilog
GTKWave
GitHub
12. Author

FIFO Design Project
Verilog HDL