# AXI4-Lite Slave Design and Verification

## Overview

This project implements a 32-bit AXI4-Lite Slave in Verilog HDL with memory-mapped register architecture. The design supports AXI4-Lite read and write transactions, address decoding, response generation, and byte-level register updates using WSTRB signals.

## Features

* 32-bit AXI4-Lite Slave Interface
* Four Memory-Mapped Registers
* Read and Write Transaction Support
* Address Decoding Logic
* BRESP and RRESP Response Generation
* WSTRB-Based Partial Register Updates
* Verilog Testbench for Functional Verification
* Vivado Simulation and Waveform Analysis

## Register Map

| Address | Register |
| ------- | -------- |
| 0x00    | slv_reg0 |
| 0x04    | slv_reg1 |
| 0x08    | slv_reg2 |
| 0x0C    | slv_reg3 |

## Tools Used

* Verilog HDL
* Xilinx Vivado 2024.2

## Verification

The design was verified using a custom Verilog testbench. Multiple test cases were executed including:

* Register Write Verification
* Register Read Verification
* Reset Verification
* WSTRB Partial Write Verification

## Results

Simulation results confirmed successful AXI4-Lite read/write transactions and correct byte-level updates using WSTRB signals. 

## Author

Chethana Kapuluru
