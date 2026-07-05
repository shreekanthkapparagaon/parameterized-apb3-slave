# Register Map

## Overview

The APB3 Slave Peripheral implements a parameterized register bank. Each register occupies one 32-bit word and is accessible through the APB3 interface.

The default configuration provides **8 general-purpose read/write registers**.

---

# Address Map

| Register | Address | Offset | Access | Reset Value |
|-----------|:-------:|:------:|:------:|:-----------:|
| REG0 | 0x00 | 0 | RW | 0x00000000 |
| REG1 | 0x04 | 1 | RW | 0x00000000 |
| REG2 | 0x08 | 2 | RW | 0x00000000 |
| REG3 | 0x0C | 3 | RW | 0x00000000 |
| REG4 | 0x10 | 4 | RW | 0x00000000 |
| REG5 | 0x14 | 5 | RW | 0x00000000 |
| REG6 | 0x18 | 6 | RW | 0x00000000 |
| REG7 | 0x1C | 7 | RW | 0x00000000 |

---

# Address Layout

```
Address Range

0x00 ───────── REG0

0x04 ───────── REG1

0x08 ───────── REG2

0x0C ───────── REG3

0x10 ───────── REG4

0x14 ───────── REG5

0x18 ───────── REG6

0x1C ───────── REG7
```

---

# Register Description

## REG0

| Property | Value |
|----------|-------|
| Address | 0x00 |
| Width | 32 bits |
| Access | Read / Write |
| Reset | 0x00000000 |

General-purpose storage register.

---

## REG1

| Property | Value |
|----------|-------|
| Address | 0x04 |
| Width | 32 bits |
| Access | Read / Write |
| Reset | 0x00000000 |

General-purpose storage register.

---

## REG2

| Property | Value |
|----------|-------|
| Address | 0x08 |
| Width | 32 bits |
| Access | Read / Write |
| Reset | 0x00000000 |

General-purpose storage register.

---

## REG3

| Property | Value |
|----------|-------|
| Address | 0x0C |
| Width | 32 bits |
| Access | Read / Write |
| Reset | 0x00000000 |

General-purpose storage register.

---

## REG4

| Property | Value |
|----------|-------|
| Address | 0x10 |
| Width | 32 bits |
| Access | Read / Write |
| Reset | 0x00000000 |

General-purpose storage register.

---

## REG5

| Property | Value |
|----------|-------|
| Address | 0x14 |
| Width | 32 bits |
| Access | Read / Write |
| Reset | 0x00000000 |

General-purpose storage register.

---

## REG6

| Property | Value |
|----------|-------|
| Address | 0x18 |
| Width | 32 bits |
| Access | Read / Write |
| Reset | 0x00000000 |

General-purpose storage register.

---

## REG7

| Property | Value |
|----------|-------|
| Address | 0x1C |
| Width | 32 bits |
| Access | Read / Write |
| Reset | 0x00000000 |

General-purpose storage register.

---

# Address Decoding

The register index is computed from the word-aligned APB address.

```
reg_index = PADDR >> 2
```

Example:

| PADDR | Register |
|-------:|----------|
| 0x00 | REG0 |
| 0x04 | REG1 |
| 0x08 | REG2 |
| 0x0C | REG3 |
| 0x10 | REG4 |
| 0x14 | REG5 |
| 0x18 | REG6 |
| 0x1C | REG7 |

---

# Invalid Address Handling

Any address outside the implemented register space is treated as an invalid transaction.

For invalid accesses:

- No register is modified.
- Read data returns `0x00000000`.
- `PSLVERR` is asserted.

Examples:

| Address | Result |
|----------|--------|
| 0x20 | Invalid |
| 0x40 | Invalid |
| 0x80 | Invalid |
| 0xFC | Invalid |

---

# Parameterization

The register map automatically scales according to the configured parameter values.

| Parameter | Description |
|-----------|-------------|
| NUM_REGS | Number of registers |
| DATA_WIDTH | Register width |
| ADDR_WIDTH | Address bus width |

For example:

| NUM_REGS | Address Space |
|----------:|--------------:|
| 8 | 32 Bytes |
| 16 | 64 Bytes |
| 32 | 128 Bytes |

---

# Notes

- All registers are synchronous to `PCLK`.
- Registers are reset to zero when `PRESETn` is asserted low.
- Register addresses are word-aligned.
- The peripheral supports one APB transfer at a time.