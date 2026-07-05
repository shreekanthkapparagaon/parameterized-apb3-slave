# architecture

# APB3 Slave Architecture

## Overview

The Parameterized APB3 Slave Peripheral is a configurable memory-mapped peripheral that implements the **AMBA APB3 protocol**. The design provides a simple register bank accessible through standard APB read and write transactions.

The implementation is fully parameterized, allowing the data width, address width, and number of registers to be configured without modifying the RTL.

---

# Architecture

```
                 APB Master
                      │
                      │
      PSEL PENABLE PWRITE
       PADDR   PWDATA
                      │
          ┌────────────────────┐
          │    APB3 Slave      │
          │                    │
          │ Address Decoder    │
          │                    │
          │ Write Logic        │
          │                    │
          │ Read Logic         │
          │                    │
          │ Register Bank      │
          │                    │
          │ Error Generation   │
          └────────────────────┘
                      │
                    PRDATA
```

---

# Functional Blocks

## Address Decoder

The address decoder validates every APB transaction.

Responsibilities:

- Checks address alignment
- Verifies address range
- Generates register index
- Generates invalid address indication

Output signals:

- `addr_valid`
- `reg_index`

---

## Register Bank

The register bank contains configurable 32-bit registers.

Default configuration:

| Parameter | Value |
|-----------|------:|
| Register Count | 8 |
| Register Width | 32 bits |

Each register supports:

- Read
- Write
- Reset to zero

---

## Write Logic

A register write occurs when all of the following conditions are true:

- PSEL asserted
- PENABLE asserted
- PWRITE asserted
- Valid address

During the ACCESS phase, the write data is stored in the selected register.

---

## Read Logic

Read transactions use the decoded register index.

When a valid read transaction occurs:

- Selected register value is placed on PRDATA
- No register contents are modified

---

## Error Logic

The slave detects invalid accesses.

Examples include:

- Address outside implemented register space
- Misaligned addresses

When an invalid transaction occurs:

- PSLVERR is asserted
- Register contents remain unchanged

---

# APB3 Transaction

## Write Transaction

```
Setup Phase

PSEL    = 1
PENABLE = 0

↓

Access Phase

PSEL    = 1
PENABLE = 1
PWRITE  = 1

↓

Register Updated
```

---

## Read Transaction

```
Setup Phase

↓

Access Phase

↓

PRDATA Valid
```

---

# Address Space

| Register | Address |
|----------|---------|
| REG0 | 0x00 |
| REG1 | 0x04 |
| REG2 | 0x08 |
| REG3 | 0x0C |
| REG4 | 0x10 |
| REG5 | 0x14 |
| REG6 | 0x18 |
| REG7 | 0x1C |

Total Address Space:

```
8 Registers × 4 Bytes = 32 Bytes
```

---

# Parameters

| Parameter | Description |
|-----------|-------------|
| DATA_WIDTH | APB data width |
| ADDR_WIDTH | APB address width |
| NUM_REGS | Number of implemented registers |

---

# Internal Signals

| Signal | Description |
|---------|-------------|
| addr_valid | Indicates valid address |
| reg_index | Register select index |
| write_access | Valid write transaction |
| read_access | Valid read transaction |

---

# Design Characteristics

- Fully synthesizable RTL
- Parameterized architecture
- Zero wait-state peripheral
- Self-checking verification support
- Compatible with Icarus Verilog
- GTKWave waveform configuration included