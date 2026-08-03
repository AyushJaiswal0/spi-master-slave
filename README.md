# SPI Master-Slave Controller | RTL to ASIC Implementation
<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-blue">
  <img src="https://img.shields.io/badge/RTL--to--ASIC-Complete-brightgreen">
  <img src="https://img.shields.io/badge/OpenROAD-Physical%20Design-orange">
  <img src="https://img.shields.io/badge/Yosys-Synthesis-red">
  <img src="https://img.shields.io/badge/Simulation-ModelSim-purple">
  <img src="https://img.shields.io/badge/License-MIT-green.svg">
</p>

A complete **ASIC implementation** of an **8-bit SPI (Serial Peripheral Interface) Master-Slave Controller** designed in **Verilog HDL**. This project demonstrates the complete digital ASIC design flow—from **RTL design and functional verification** to **logic synthesis, floorplanning, placement, clock tree synthesis (CTS), routing, static timing analysis (STA), and final layout generation** using an open-source ASIC toolchain.

---

## Project Status

- ✅ RTL Design
- ✅ Functional Verification
- ✅ Logic Synthesis
- ✅ Floorplanning
- ✅ Standard Cell Placement
- ✅ Clock Tree Synthesis (CTS)
- ✅ Routing
- ✅ Static Timing Analysis (STA)
- ✅ Final Layout Generated

---

# Project Overview

The **Serial Peripheral Interface (SPI)** is a synchronous serial communication protocol widely used for communication between processors and peripheral devices such as memories, sensors, ADCs, DACs, and communication modules.

This project implements an **8-bit full-duplex SPI Master and SPI Slave** operating in **SPI Mode 0 (CPOL = 0, CPHA = 0)**. The design features an FSM-based master controller, an event-driven slave, configurable clock generation, functional verification, and a complete RTL-to-ASIC implementation flow.

---

# Features

## RTL Design

- 8-bit SPI Master and SPI Slave
- SPI Mode 0 (CPOL = 0, CPHA = 0)
- Full-duplex communication
- FSM-based Master Controller
- Shift-register based serial communication
- Configurable clock divider
- MSB-first transmission

---

## Verification

- Functional simulation using ModelSim
- Waveform-based verification
- Directed test cases
- Randomized test cases
- Self-checking testbench

---

## ASIC Implementation

- Logic synthesis
- Floorplanning
- Standard cell placement
- Clock Tree Synthesis (CTS)
- Global & detailed routing
- Static Timing Analysis (STA)
- Final physical layout generation

---

## ASIC Design Flow

```mermaid
flowchart TD
    A[RTL Design] --> B[Functional Simulation]
    B --> C[Logic Synthesis]
    C --> D[Floorplanning]
    D --> E[Placement]
    E --> F[Clock Tree Synthesis]
    F --> G[Routing]
    G --> H[Static Timing Analysis]
    H --> I[Final Layout]
```

---

# Project Architecture

<p align="center">
<img src="docs/architecture.png" width="700">
</p>

---

# Repository Structure

```text
spi-master-slave/
│
├── rtl/
│   ├── spi_master.v
│   └── spi_slave.v
│
├── tb/
│   ├── tb_spi.v
│   └── tb_spi_selfcheck.v
│
├── constraints/
│   └── spi_master.sdc
│
├── docs/
│   ├── architecture.png
│   ├── fsm.png
│   └── spi_timing.png
│
├── results/
│   ├── waveforms/
│   ├── synthesis/
│   ├── floorplan/
│   ├── placement/
│   ├── cts/
│   └── routing/
│
├── README.md
└── LICENSE
```

---

# SPI Configuration

| Parameter | Value |
|-----------|------:|
| Protocol | SPI |
| Mode | 0 |
| CPOL | 0 |
| CPHA | 0 |
| Data Width | 8-bit |
| Communication | Full Duplex |
| Bit Order | MSB First |

---

# SPI Master

The SPI Master controls the communication between the master and slave devices.

### Responsibilities

- Generate Serial Clock (SCLK)
- Generate Slave Select (SS)
- Serial transmission through MOSI
- Serial reception through MISO
- Control data transfer
- Signal transfer completion

---

# Master FSM

<p align="center">
<img src="docs/fsm.png" width="650">
</p>

The controller consists of four states:

- **IDLE**
- **LOAD**
- **TRANSFER**
- **DONE**

The FSM manages data loading, serial shifting, clock generation, and transaction completion.

---

# SPI Slave

The SPI Slave operates synchronously with the master's clock and chip-select signals.

Responsibilities include:

- Detecting Slave Select activation
- Loading transmit data
- Receiving serial data from MOSI
- Driving serial data on MISO
- Updating receive registers
- Indicating transfer completion

---

# Functional Verification

The RTL design was verified using both waveform inspection and a self-checking verification environment.

### Verification Coverage

- SPI clock generation
- Slave Select timing
- MOSI transmission
- MISO reception
- Full-duplex communication
- Transfer completion
- Directed test cases
- Randomized test cases

---

## Self-Checking Verification

The self-checking testbench automatically verifies:

```text
Master RX == Slave TX

Slave RX == Master TX
```

---

# Simulation Results

<p align="center">
<img src="results/waveforms/waveform.png" width="900">
</p>

---

# ASIC Implementation Results

## Logic Synthesis

<p align="center">
<img src="results/synthesis/yosys_statistics.png" width="850">
</p>

---

## Floorplanning

<p align="center">
<img src="results/floorplan/floorplan.png" width="850">
</p>

---

## Standard Cell Placement

<p align="center">
<img src="results/placement/final_placement.webp" width="850">
</p>

---

## Clock Tree Synthesis (CTS)

<p align="center">
<img src="results/cts/final_clocks.webp" width="850">
</p>

---

## Final Routing

<p align="center">
<img src="results/routing/final_routing.webp" width="850">
</p>

---

## Final Layout

<p align="center">
<img src="results/routing/final_all.webp" width="850">
</p>

---

# Static Timing Analysis Summary

| Metric | Value |
|---------|------:|
| Technology | Nangate45 |
| Worst Negative Slack (WNS) | 0.00 ns |
| Total Negative Slack (TNS) | 0.00 ns |
| Worst Slack | 19.63 ns |
| Minimum Clock Period | 0.37 ns |
| Maximum Frequency | 2709.83 MHz |
| Setup Violations | 0 |
| Hold Violations | 0 |
| Max Slew Violations | 0 |
| Max Fanout Violations | 0 |
| Max Capacitance Violations | 0 |
| Total Power | 2.89 × 10⁻⁵ W |

---

# Tools Used

| Stage | Tool |
|--------|------|
| RTL Design | Verilog HDL |
| Functional Simulation | ModelSim |
| Logic Synthesis | Yosys |
| Physical Design | OpenROAD |
| Static Timing Analysis | OpenROAD |
| Technology Library | Nangate45 |

---

# Key Learnings

- SPI protocol implementation
- RTL design methodology
- FSM-based controller design
- Shift-register based communication
- Functional verification
- Self-checking testbench development
- Logic synthesis
- Floorplanning
- Standard cell placement
- Clock Tree Synthesis (CTS)
- Global & detailed routing
- Static Timing Analysis (STA)
- Complete RTL-to-ASIC implementation flow

---

# Future Improvements

- Support all SPI modes (0–3)
- Parameterizable data width
- Multi-slave support
- FIFO buffering
- APB wrapper
- Low-power optimization
- Design-for-Test (DFT)

---

# License

This project is licensed under the **MIT License**.

---

# Author

**Ayush Jaiswal**

Electronics and Communication Engineering Undergraduate

**Areas of Interest:** RTL Design • Physical Design • Digital IC Design • VLSI
