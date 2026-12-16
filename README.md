# APB Interface SPI Master — RTL Design and Verification

## Project Overview

This project implements an APB-based SPI Master interface that enables communication between an APB bus and SPI-compatible peripheral devices.

The design uses the APB protocol for register access and control, while the SPI interface handles serial data transmission and reception.

## Protocol Overview

### AMBA APB
The APB interface is used by the processor or bus master to configure and control the SPI Master.

Important APB signals include:
- PCLK
- PRESETn
- PSEL
- PENABLE
- PWRITE
- PADDR
- PWDATA
- PRDATA
- PREADY
- PSLVERR

### SPI
The SPI interface supports serial communication through the following signals:

- **MOSI:** Master Out Slave In
- **MISO:** Master In Slave Out
- **SCLK:** Serial Clock
- **CS:** Chip Select

## Project Architecture

The design integrates the APB interface with the SPI Master logic to control serial data transfers.

APB transactions are used to access the control and data registers, while the SPI Master manages serial communication with the connected peripheral.

## Key Design Features

- APB-based register access and control.
- SPI Master functionality.
- Serial data transmission through MOSI.
- Serial data reception through MISO.
- SPI clock generation.
- Chip-select control for peripheral communication.
- Integration of APB control and SPI data-transfer logic.

## Verification

The project includes verification of the APB interface and SPI communication functionality.

Important verification areas include:

- APB read and write transactions.
- APB control and register access.
- SPI serial data transmission.
- MOSI signal behavior.
- MISO signal behavior.
- SPI clock and chip-select operation.
- APB-to-SPI control interaction.

### SystemVerilog Assertions (SVA)

- Implementation of assertions to check protocol-related behavior.
- Checking APB transaction and handshake conditions.
- Monitoring SPI control-signal behavior.
- Detecting protocol violations during simulation.

### Functional Coverage

- Implementation of functional coverage to monitor verification scenarios.
- Coverage of APB read and write transactions.
- Coverage of SPI data transmission and reception scenarios.
- Monitoring of important SPI control signals and transaction behavior.
- Coverage analysis to identify untested verification scenarios.

## Tools and Technologies

- Verilog
- SystemVerilog (if used in the testbench)
- Synopsys VCS
- QuestaSim
- Linux command-line environment

## Repository Contents

This repository contains the RTL implementation and associated verification files, including design modules, testbench files, and simulation-related files.

## Author

  Suman Kumar Jena

- GitHub: [suman-kumar-jena-dv](https://github.com/suman-kumar-jena-dv)
