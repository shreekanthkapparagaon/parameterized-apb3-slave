# Contributing

Thank you for your interest in contributing to this project.

Contributions that improve the RTL, verification environment, documentation, or simulation workflow are welcome.

---

# Project Goals

This repository aims to provide a clean, educational, and reusable implementation of a Parameterized APB3 Slave Peripheral using Verilog.

The project focuses on:

- Clean RTL design
- Parameterized implementation
- Self-checking verification
- Readable documentation
- Compatibility with Icarus Verilog and GTKWave

---

# Coding Style

## RTL

- Use synthesizable Verilog.
- Keep modules parameterized whenever possible.
- Use meaningful signal names.
- Avoid unnecessary logic duplication.
- Keep combinational and sequential logic separate.

---

## Testbench

- Prefer reusable tasks.
- Keep the testbench self-checking.
- Print informative pass/fail messages.
- Add new test cases without modifying existing functionality whenever possible.

---

## Documentation

Documentation should be written in Markdown.

When adding new features, update:

- README.md
- Architecture documentation
- Register map (if required)
- Verification guide (if new tests are added)

---

# Commit Messages

Use clear and descriptive commit messages.

Examples:

```
Add APB read transaction support

Fix invalid address detection

Improve verification reporting

Update register map documentation
```

---

# Reporting Issues

If you encounter a problem, please include:

- Operating System
- Icarus Verilog version
- GTKWave version
- Error message
- Steps to reproduce the issue

Screenshots and waveform captures are appreciated when applicable.

---

# Feature Requests

Feature suggestions are welcome.

Possible future enhancements include:

- Wait-state support
- APB4 compatibility
- GPIO peripheral
- Timer peripheral
- Interrupt controller
- Functional coverage
- SystemVerilog verification

---

# Pull Requests

Before submitting a pull request:

- Ensure the design compiles successfully.
- Verify all test cases pass.
- Update relevant documentation.
- Keep changes focused on a single feature or bug fix.

---

# License

By contributing to this project, you agree that your contributions will be released under the project's MIT License.