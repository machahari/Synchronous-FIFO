This project implements a FIFO (First-In First-Out) buffer in Verilog HDL.
The FIFO is 32-bit wide and has a depth of 8, meaning it can store up to 8 words of 32-bit data at a time.

It supports:

Synchronous Write and Read operations

Full and Empty status flags

Reset to clear memory and pointers

This module is useful for:

Data buffering between producer/consumer modules

Handling different clock domains (with modifications)

Queue-style storage in digital systems

⚙️ Specifications

Data Width: 32 bits

FIFO Depth: 8 entries

Pointer Size: 3 bits (to address 8 locations)

Flags:

full → FIFO is full, no more writes allowed

empty → FIFO is empty, no data to read

🏗️ Design

The design uses:

Memory Array: 8 × 32-bit storage

Read Pointer (rd_ptr) and Write Pointer (wr_ptr)

Counter to track number of elements

📜 Module I/O
module fifo_32x8 (
    input        clk,
    input        rst_n,      // Active low reset
    input        wr_en,      // Write enable
    input        rd_en,      // Read enable
    input  [31:0] din,       // Data input
    output reg [31:0] dout,  // Data output
    output       full,       // FIFO full flag
    output       empty       // FIFO empty flag
);

🧪 Testbench

A testbench (fifo_32x8_tb.v) is provided to:

Apply random write/read sequences

Verify correct full and empty flag behavior

Check FIFO ordering (first written = first read)

Run with:

iverilog -o fifo_tb fifo_32x8.v fifo_32x8_tb.v
vvp fifo_tb

📊 Timing Diagram

Example write/read operation:

clk   __/‾\__/‾\__/‾\__/‾\__/‾\__/‾\__
wr_en ____‾‾‾‾‾‾______
din   ----[DATA1]-----[DATA2]-----
rd_en ____________‾‾‾‾‾‾‾‾
dout  -----------------[DATA1]-----

🚀 Future Improvements

Asynchronous FIFO (different read/write clocks)

Parameterized depth and width

Almost-Full / Almost-Empty flags



Developed in Verilog HDL for FPGA/ASIC practice and reusable digital design blocks.