# SPI Master-Slave Communication using Verilog HDL

A Verilog implementation of the **Serial Peripheral Interface (SPI)** protocol featuring an FSM-based SPI Master and an event-driven SPI Slave. The design supports **8-bit full-duplex communication** in **SPI Mode 0 (CPOL = 0, CPHA = 0)** and includes both waveform-based and self-checking verification testbenches.

---

## 📌 Project Overview

The **Serial Peripheral Interface (SPI)** is a synchronous serial communication protocol widely used for communication between microcontrollers, processors, sensors, memories, ADCs, DACs, and various peripheral devices.

This project implements:

- SPI Master
- SPI Slave
- 8-bit full-duplex data transfer
- Clock divider for SCLK generation
- Master Finite State Machine (FSM)
- Shift-register based serial communication
- Self-checking verification environment

The objective of this project was to understand the complete SPI communication process, including protocol timing, serial data transfer, clock generation, and RTL verification.

---

## ✨ Features

- 8-bit SPI communication
- SPI Mode 0 (CPOL = 0, CPHA = 0)
- Full-duplex data transfer
- Configurable clock divider for SCLK generation
- FSM-based SPI Master
- Shift-register based SPI Slave
- MSB-first data transmission
- Waveform-based verification
- Self-checking testbench
- Randomized and directed test cases

---

## 🏗️ Project Architecture

![Architecture](docs/architecture.png)

---

## 📁 Repository Structure

```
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
        ├── sim/
        │   ├── waveform.png
        │   └── selfcheck_waveform.png
        │
        ├── docs/
        │   ├── architecture.png
        │   └── fsm.png
        │
        ├── README.md
        └── LICENSE
```

---

## ⚙️ SPI Mode Implemented

| Parameter | Value |
|-----------|------:|
| CPOL | 0 |
| CPHA | 0 |
| Data Width | 8-bit |
| Transmission | MSB First |
| Communication | Full Duplex |

---

# SPI Master

The SPI Master controls the entire communication process.

### Responsibilities

- Generate Serial Clock (SCLK)
- Generate Slave Select (SS)
- Transmit serial data through MOSI
- Receive serial data from MISO
- Generate transfer completion signal

---

## Master FSM

![Master FSM](docs/fsm.png)

### State Description

### IDLE

- Waits for Start signal
- SCLK remains in idle state
- SS remains inactive

### LOAD

- Loads transmit shift register
- Clears receive shift register
- Initializes bit counter
- Activates Slave Select

### TRANSFER

- Generates divided SCLK
- Shifts MOSI data
- Samples MISO data
- Counts transmitted bits

### DONE

- Stores received byte
- Deactivates Slave Select
- Indicates transfer completion

---

# SPI Slave

The SPI Slave responds to the master's clock and chip-select signals.

Unlike the master, it does **not** require a finite state machine because the master controls the entire communication sequence.

### Responsibilities

- Detect Slave Select activation
- Load transmit shift register
- Sample MOSI
- Drive MISO
- Assemble received byte
- Assert completion signal

---

## Communication Timing

SPI Mode 0 timing:

```
Falling Edge
-------------
Transmit next bit

Rising Edge
------------
Sample incoming bit
```

Master and Slave operate simultaneously, enabling **full-duplex communication**.

---

## Clock Generation

The SPI Master generates SCLK from the system clock using a programmable clock divider.

This allows the SPI communication speed to be adjusted independently of the system clock.

---

# Simulation Result

Successful full-duplex communication between Master and Slave.

![waveform](sim/waveform.png)

---

## Verification

Two verification strategies were implemented.

### 1. Waveform Verification

Verified:

- Slave Select timing
- SCLK generation
- MOSI transmission
- MISO reception
- Full-duplex communication
- Completion signals

### 2. Self-Checking Testbench

The self-checking environment automatically verifies that:

```
Master RX == Slave TX

Slave RX == Master TX
```

Directed as well as randomized test cases were executed to validate protocol functionality.

---

## Sample Test Cases

| Master TX | Slave TX | Expected Master RX | Expected Slave RX |
|-----------|-----------|-------------------|-------------------|
| A5 | 3C | 3C | A5 |
| AA | 55 | 55 | AA |
| 00 | FF | FF | 00 |
| FF | 00 | 00 | FF |
| Random | Random | Verified | Verified |

---

# Key Learnings

This project strengthened my understanding of:

- SPI communication protocol
- Full-duplex serial communication
- FSM design
- Clock divider implementation
- Shift register design
- Serial data transmission and reception
- Bit counter implementation
- Edge-triggered communication
- RTL design methodology
- Testbench development
- Self-checking verification
- Waveform debugging

---

# Tools Used

- Verilog HDL
- ModelSim
- Git
- GitHub

---

# License

This project is released under the MIT License.
