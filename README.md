![Verilog](https://img.shields.io/badge/Language-Verilog-blue)
![Simulator](https://img.shields.io/badge/Simulator-Icarus_Verilog-orange)
![Waveform](https://img.shields.io/badge/Waveform-GTKWave-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

# Parameterized APB3 Slave Peripheral

A configurable **AMBA APB3 Slave Peripheral** implemented in Verilog with a parameterized register bank and a complete self-checking verification environment.

The project is designed for learning digital design fundamentals, AMBA APB3 protocol implementation, RTL development, and verification using **Icarus Verilog** and **GTKWave**.

---

## Features

- Parameterized APB3 Slave Peripheral
- Configurable data width
- Configurable address width
- Configurable number of registers
- 32-bit register bank
- APB3 compliant interface
- Zero wait-state operation
- Read and write support
- Invalid address detection using `PSLVERR`
- Self-checking verification environment
- Parameterized APB Master Bus Functional Model (BFM)
- GTKWave debug configuration included

---

## Project Structure

```
parameterized-apb3-slave/
│
├── rtl/
│   ├── apb_pkg.vh
│   └── apb3_slave.v
│
├── tb/
│   ├── apb_master_model.v
│   └── tb_apb3_slave.v
│
├── sim/
│   ├── run.sh
│   ├── run.bat
│   └── default.gtkw
│
├── docs/
│   ├── architecture.md
│   ├── register_map.md
│   ├── verification.md
│   └── simulation.md
│
├── images/
│   └── waveform.png
│
├── README.md
├── LICENSE
└── .gitignore
```

---

## Architecture

The APB3 Slave Peripheral consists of the following functional blocks.

```
                 APB Master
                      │
                      │
      PSEL PENABLE PWRITE
       PADDR   PWDATA
                      │
        ┌───────────────────────┐
        │      APB3 Slave       │
        │                       │
        │  Address Decoder      │
        │  Read Logic           │
        │  Write Logic          │
        │  Register Bank        │
        │  Error Generation     │
        └───────────────────────┘
                      │
                    PRDATA
```

For detailed architecture documentation, see:

➡ **[Architecture Documentation](docs/architecture.md)**

---

## Register Map

| Register | Address | Access |
|-----------|:------:|:------:|
| REG0 | 0x00 | RW |
| REG1 | 0x04 | RW |
| REG2 | 0x08 | RW |
| REG3 | 0x0C | RW |
| REG4 | 0x10 | RW |
| REG5 | 0x14 | RW |
| REG6 | 0x18 | RW |
| REG7 | 0x1C | RW |

Detailed register information:

➡ **[Register Map](docs/register_map.md)**

---

## Verification

The verification environment includes a reusable APB Master Model and a self-checking testbench.

### Implemented Test Cases

| Test Case | Status |
|-----------|:------:|
| Single Register Write / Read | ✅ |
| Sequential Register Writes | ✅ |
| Sequential Register Reads | ✅ |
| Register Overwrite | ✅ |
| Invalid Write Access | ✅ |
| Invalid Read Access | ✅ |
| Random Read / Write | ✅ |
| Register Persistence | ✅ |

### Verification Summary

```
Total Tests : 40
Passed      : 40
Failed      : 0

RESULT : PASS
```

Complete verification methodology:

➡ **[Verification Documentation](docs/verification.md)**

---

## Waveform

The repository includes a pre-configured GTKWave layout (`default.gtkw`).

After simulation, the waveform can be opened directly using the provided scripts.

![Waveform](images/waveform.png)

---

## Running the Simulation

### Linux / Git Bash

```bash
cd sim
./run.sh
```

### Windows

```bat
cd sim
run.bat
```

Both scripts will:

- Compile the RTL
- Run the simulation
- Generate the VCD
- Open GTKWave using the provided `default.gtkw` layout

Detailed simulation guide:

➡ **[Simulation Guide](docs/simulation.md)**

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Git
- GitHub

---

## Future Improvements

- APB Wait-State Support
- Byte Enable Support (APB4)
- Read-only and Write-only Registers
- Interrupt Generation
- GPIO Peripheral Example
- Timer Peripheral Example
- Functional Coverage
- SystemVerilog/UVM Verification Environment

---

## License

This project is licensed under the **MIT License**.

See the **LICENSE** file for details.

---

## Author

**Shreekant N.K.**

Electronics and Communication Engineering

Digital Design • RTL Design • Verification • FPGA • ASIC