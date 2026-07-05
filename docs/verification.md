# Verification Methodology

## Overview

The APB3 Slave Peripheral is verified using a self-checking Verilog testbench and a reusable APB Master Bus Functional Model (BFM).

The verification environment automatically generates APB transactions, compares expected and actual results, reports pass/fail status, and provides a verification summary at the end of simulation.

---

# Verification Environment

```
                    Testbench
                        │
                        │
        ┌──────────────────────────┐
        │                          │
        │  APB Master Model (BFM)  │
        │                          │
        └─────────────┬────────────┘
                      │
                      │ APB3 Interface
                      │
        ┌─────────────▼────────────┐
        │                          │
        │     APB3 Slave DUT       │
        │                          │
        └──────────────────────────┘
```

---

# Components

## Device Under Test (DUT)

- Parameterized APB3 Slave Peripheral
- Register bank
- Address decoder
- Read logic
- Write logic
- Error generation

---

## APB Master Model

The APB Master Model acts as a Bus Functional Model (BFM) to generate APB transactions.

Supported operations:

- APB Write
- APB Read
- Bus Reset

Implemented tasks:

- `reset_bus()`
- `apb_write()`
- `apb_read()`

---

## Self-Checking Testbench

The testbench automatically verifies DUT behavior by:

- Generating APB transactions
- Reading DUT responses
- Comparing expected and actual values
- Reporting PASS/FAIL
- Maintaining pass/fail counters
- Printing a verification summary

No manual waveform inspection is required to determine correctness.

---

# Verification Flow

```
Reset DUT

↓

Generate APB Transaction

↓

Capture DUT Response

↓

Compare Expected vs Actual

↓

PASS / FAIL

↓

Update Statistics

↓

Repeat
```

---

# Test Cases

## TC01 — Single Register Write / Read

### Objective

Verify a single write followed by a read.

### Procedure

- Write data to REG0
- Read REG0
- Compare received data

Expected Result

- Read data matches written data
- No slave error

Status

✅ PASS

---

## TC02 — Sequential Register Writes

### Objective

Write unique values to every register.

Expected Result

- Every register stores the correct value

Status

✅ PASS

---

## TC03 — Sequential Register Reads

### Objective

Read all registers written during TC02.

Expected Result

- Read values match expected values

Status

✅ PASS

---

## TC04 — Register Overwrite

### Objective

Verify that an existing register can be overwritten.

Expected Result

- Previous value replaced
- New value returned on read

Status

✅ PASS

---

## TC05 — Invalid Write

### Objective

Attempt a write to an invalid address.

Expected Result

- No register modified
- PSLVERR asserted

Status

✅ PASS

---

## TC06 — Invalid Read

### Objective

Attempt a read from an invalid address.

Expected Result

- Read returns default value
- PSLVERR asserted

Status

✅ PASS

---

## TC07 — Random Read / Write

### Objective

Stress test the peripheral using randomized transactions.

Verification

- Random address generation
- Random data generation
- Automatic comparison

Status

✅ PASS

---

## TC08 — Register Persistence

### Objective

Verify that registers retain their values after multiple transactions.

Expected Result

- All register contents remain correct

Status

✅ PASS

---

# Verification Summary

| Metric | Result |
|---------|-------:|
| Total Test Cases | 8 |
| Individual Checks | 40 |
| Passed | 40 |
| Failed | 0 |
| Result | PASS |

---

# Functional Coverage

The verification environment exercises:

- Reset behavior
- Write transactions
- Read transactions
- Sequential accesses
- Random accesses
- Register overwrite
- Register persistence
- Invalid address detection
- Error reporting

---

# Simulation Output

Example summary:

```
====================================================
Verification Summary
====================================================

Total Tests : 40
Passed      : 40
Failed      : 0

RESULT : PASS
====================================================
```

---

# Waveform Verification

Simulation waveforms were inspected using GTKWave.

Observed behavior includes:

- Correct APB setup and access phases
- Proper read and write timing
- Register updates
- Correct PRDATA generation
- Proper PSLVERR assertion for invalid accesses

---

# Verification Tools

- Verilog HDL
- Icarus Verilog
- GTKWave

---

# Conclusion

The APB3 Slave Peripheral successfully passed all verification scenarios.

The self-checking verification environment confirms correct functionality for normal operation, invalid accesses, randomized transactions, and register persistence while maintaining full parameterization and protocol compliance.