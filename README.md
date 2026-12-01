<div align="center">

# ⚡ 32-Bit MIPS Processor (Single-Cycle)

[![Language](https://img.shields.io/badge/Language-Verilog_HDL-blue.svg)](https://en.wikipedia.org/wiki/Verilog)
[![Architecture](https://img.shields.io/badge/Architecture-MIPS32_Single--Cycle-orange.svg)]()
[![Target](https://img.shields.io/badge/Target-Xilinx_Spartan--6-red.svg)]()
[![Status](https://img.shields.io/badge/Status-Completed-brightgreen.svg)]()

A clean, modular **32-bit Single-Cycle MIPS Processor** implementation in **Verilog HDL**, designed for digital logic synthesis, simulation, and FPGA prototyping.

</div>

---

## 📌 Overview

This repository contains the Register-Transfer Level (RTL) design and verification environment for a classic **32-bit MIPS Single-Cycle Architecture**. Each instruction (R-Type, I-Type, and J-Type) is fetched, decoded, executed, and written back within a single clock cycle.

> **Project Status:** Baseline RTL implementation is completed and verified through simulation. This project is optimized for academic purposes and synthesis on Spartan-6 FPGA.

---

## 🗂️ Repository Structure

The project follows an industry-standard directory layout for RTL design and verification:

```text
mips-32bit-processor/
├── doc/                        # Architecture specifications & datapath diagrams
├── rtl/                        # Synthesizable Verilog RTL source files
│   ├── Top_module.v            # Top-level processor integration (Datapath + Control)
│   ├── control_unit.v          # Main decoder and ALU control unit
│   ├── alu.v                   # 32-bit Arithmetic Logic Unit
│   ├── register_file.v         # 32x32-bit general-purpose register file
│   ├── Instruction_Memory.v    # ROM for instruction fetch (IMEM)
│   └── datamemory.v            # RAM for load/store operations (DMEM)
├── tb/                         # Verification testbenches
│   └── Testbench.v             # Main testbench for single-cycle execution
├── sim/                        # Simulation scripts and waveform configs
├── sw/                         # MIPS assembly test programs
└── build/                      # Synthesis & FPGA implementation artifacts
```

---

## 🧩 RTL Module Status

| Module | File Name | Description | Status |
| :--- | :--- | :--- | :---: |
| **Top Level** | `rtl/Top_module.v` | Complete Datapath & Control Unit integration | ✅ Finished |
| **Control Unit** | `rtl/control_unit.v` | Opcode & Funct decoder | ✅ Finished |
| **ALU** | `rtl/alu.v` | 32-bit arithmetic & logic operations | ✅ Finished |
| **Register File** | `rtl/register_file.v` | 32-bit registers (dual-read/single-write) | ✅ Finished |
| **Instruction Memory**| `rtl/Instruction_Memory.v` | Word-aligned ROM | ✅ Finished |
| **Data Memory** | `rtl/datamemory.v` | Synchronous write / asynchronous read RAM | ✅ Finished |
| **Testbench** | `tb/Testbench.v` | Functional verification | ✅ Finished |

---

## 🚀 Quick Start (Simulation)

### Using ModelSim / QuestaSim
1. Clone the repository:
   ```bash
   git clone https://github.com/mjrafieng-hub/mips-32bit-processor.git
   cd mips-32bit-processor
   ```
2. Compile the RTL and Testbench files:
   ```tcl
   vlib work
   vlog rtl/*.v tb/Testbench.v
   ```
3. Run the simulation:
   ```tcl
   vsim -voptargs=+acc work.Testbench
   add wave -r /*
   run -all
   ```

### Using Xilinx ISE (Synthesis)
1. Create a new project in **Xilinx ISE Design Suite** targeting your FPGA (e.g., **Spartan-6**).
2. Add all Verilog files from the `rtl/` directory as Design Sources.
3. Add `tb/Testbench.v` as a Simulation-only source for ISim verification.

---

## 🗺️ Development Roadmap

- [x] **Phase 0:** Repository structure setup & Git workflow
- [x] **Phase 1:** Baseline Single-Cycle RTL implementation
- [x] **Phase 2:** Functional verification and testbench debugging
- [ ] **Phase 3:** Timing analysis & hardware deployment (Spartan-6)
- [ ] **Phase 4:** Future expansion to Pipelined MIPS architecture

---

## 👤 Author

**Mohammad Javad Rafieian**  
*Electrical & Electronics Engineering — Shahid Bahonar University of Kerman*  
🔗 [GitHub Profile](https://github.com/mjrafieng-hub)

---

### 🎓 Academic Context
This project was developed as part of the **Digital System Design II** course.
- **University:** Shahid Bahonar University of Kerman (SBUK)
- **Instructor:** Dr. Ali Mahani
- **Semester:** Fall 1405 (2026)