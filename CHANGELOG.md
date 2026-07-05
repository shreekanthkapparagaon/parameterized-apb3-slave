# Changelog

All notable changes to this project will be documented in this file.

The format is inspired by **Keep a Changelog** and follows **Semantic Versioning (SemVer)**.

---

## [1.0.0] - 2026-07-06

### Added

- Initial release of the Parameterized APB3 Slave Peripheral
- Parameterized APB3 Slave RTL implementation
- Configurable data width
- Configurable address width
- Configurable register bank
- APB3 compliant read and write operations
- Address decoder
- Register bank implementation
- Invalid address detection using `PSLVERR`
- Zero wait-state operation

### Verification

- Parameterized APB Master Bus Functional Model (BFM)
- Self-checking testbench
- Automated pass/fail reporting
- Randomized verification
- Register persistence verification

### Documentation

- Complete README
- Architecture documentation
- Register map documentation
- Verification guide
- Simulation guide
- GTKWave waveform layout

### Simulation

- Linux (`run.sh`) simulation script
- Windows (`run.bat`) simulation script
- GTKWave configuration included

---

Future releases will be documented here.