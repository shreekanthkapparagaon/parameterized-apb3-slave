# Simulation Guide

## Overview

This project includes a complete simulation environment based on **Icarus Verilog** and **GTKWave**.

The provided scripts automate the complete workflow:

1. Compile RTL
2. Run simulation
3. Generate waveform (VCD)
4. Open GTKWave using the provided layout

---

# Requirements

## Software

- Icarus Verilog (iverilog)
- GTKWave
- Git (optional)

---

# Directory Structure

```
parameterized-apb3-slave/
│
├── rtl/
├── tb/
├── sim/
│   ├── run.sh
│   ├── run.bat
│   ├── default.gtkw
│   ├── apb3_slave.vcd
│   └── apb3_slave.out
│
└── README.md
```

---

# Linux / macOS / Git Bash

Navigate to the simulation directory.

```bash
cd sim
```

Run the complete simulation.

```bash
./run.sh
```

The script performs:

- RTL compilation
- Simulation
- VCD generation
- GTKWave launch

---

# Windows

Open Command Prompt.

Navigate to the simulation directory.

```cmd
cd sim
```

Run

```cmd
run.bat
```

---

# Manual Compilation

Compile the design.

```bash
iverilog -g2012 \
-I../rtl \
-o apb3_slave.out \
../rtl/apb3_slave.v \
../tb/apb_master_model.v \
../tb/tb_apb3_slave.v
```

---

# Manual Simulation

Run

```bash
vvp apb3_slave.out
```

This generates

```
apb3_slave.vcd
```

---

# Open GTKWave

Open the generated waveform.

```bash
gtkwave -a default.gtkw apb3_slave.vcd
```

If the layout file is unavailable, simply run:

```bash
gtkwave apb3_slave.vcd
```

---

# Simulation Flow

```
RTL

↓

Compile

↓

Simulation

↓

VCD Generation

↓

GTKWave

↓

Verification
```

---

# Expected Console Output

```
==========================================
 Parameterized APB3 Slave Peripheral
==========================================

[1/3] Compiling...

Compile Successful.

[2/3] Running Simulation...

...

Verification Summary

Total Tests : 40
Passed      : 40
Failed      : 0

RESULT : PASS

[3/3] Opening GTKWave...
```

---

# Waveform

The repository includes a pre-configured GTKWave layout.

Open using:

```bash
gtkwave -a default.gtkw apb3_slave.vcd
```

The layout displays:

- Clock and Reset
- APB Interface
- Internal Decoder Signals
- Access Control Signals
- Register Bank

---

# Generated Files

| File | Description |
|------|-------------|
| apb3_slave.out | Compiled simulation executable |
| apb3_slave.vcd | Waveform database |
| default.gtkw | GTKWave layout |

---

# Cleaning Generated Files

Generated simulation files may be removed manually.

Linux:

```bash
rm -f *.out *.vcd
```

Windows:

```cmd
del *.out
del *.vcd
```

---

# Troubleshooting

## GTKWave does not open

Verify that GTKWave is installed and available in the system PATH.

---

## VCD file not generated

Check for compilation or simulation errors before opening GTKWave.

---

## Compilation errors

Verify:

- Icarus Verilog is installed.
- All RTL and testbench files exist.
- Paths in `run.sh` or `run.bat` are correct.

---

# Supported Tools

| Tool | Purpose |
|------|---------|
| Icarus Verilog | Compilation and simulation |
| GTKWave | Waveform visualization |
| Git | Version control |

---

# Verification Status

```
Verification Result

Total Tests : 40

Passed : 40

Failed : 0

Overall Result : PASS
```

---

# Notes

- The design is fully parameterized.
- The verification environment is self-checking.
- The provided scripts automate the complete simulation flow.
- The included `default.gtkw` file provides a recommended waveform layout for debugging and analysis.