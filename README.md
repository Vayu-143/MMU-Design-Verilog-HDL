# 🧠 Memory Management Unit (MMU) Design using Verilog HDL

A synthesizable **Memory Management Unit (MMU)** implemented in **Verilog HDL** featuring virtual-to-physical address translation, modular page table architecture, memory protection, page fault handling, permission checking, statistics counters, verification using GTKWave, and FPGA synthesis readiness.

---

## 📌 Project Overview

Modern processors use virtual memory to provide security, process isolation, and efficient memory utilization. Programs generate **virtual addresses**, which must be translated into **physical addresses** before memory access.

This project implements a simplified yet industry-oriented **Memory Management Unit (MMU)** that performs:

* Virtual-to-Physical Address Translation
* Page Table Lookup
* Memory Protection
* Read/Write Permission Checking
* Page Fault Detection
* Protection Fault Detection
* Translation Statistics Collection

The design is modular, synthesizable, FPGA-ready, and verified through simulation and waveform analysis.

---

## 🚀 Features

✅ Virtual Address Translation

✅ Modular Page Table Design

✅ Packed Page Table Entry (PTE)

✅ Read Permission Checking

✅ Write Permission Checking

✅ Page Fault Handling

✅ Protection Fault Handling

✅ Translation Statistics Counters

✅ Simulation Verification

✅ GTKWave Waveform Analysis

✅ FPGA Synthesis Ready

---

## Documentation

- MMU Architecture & Address Translation Presentation
  - docs/MMU_Architecture_and_Addressing.pdf

- Design Specification
  - docs/Design_Specification.md

- Verification Report
  - docs/Verification_Report.md

- Project Report
  - docs/MMU_Project_Report.md

  ---

## 🏗️ MMU Architecture

![MMU Architecture](images/mmu_architecture.png)

### Translation Flow

Virtual Address → Page Number Extraction → Page Table Lookup → Valid Check → Permission Check → Frame Mapping → Physical Address

Fault Outputs:

* Page Fault
* Protection Fault

Statistics Outputs:

* Translation Count
* Page Fault Count
* Protection Fault Count

---

## 🧩 Module Architecture

![Module Diagram](images/module_diagram.png)

### RTL Modules

#### page_table.v

Stores page table entries containing:

* Valid Bit
* Read Permission
* Write Permission
* Physical Frame Number

#### mmu.v

Performs:

* Page Number Extraction
* Page Table Lookup
* Permission Checking
* Physical Address Generation
* Fault Detection
* Statistics Counting

---

## 📖 Address Translation

### Address Translation Flow

![Address Translation Flow](images/address_translation_flow.png)

### Virtual Address Format

```text
+---------+---------+
| Page No | Offset  |
+---------+---------+
15:8       7:0
```

### Physical Address Format

```text
+----------+--------+
| Frame No | Offset |
+----------+--------+
15:8         7:0
```

---

## 📋 Page Table Entry (PTE)

| Bit | Field            |
| --- | ---------------- |
| 10  | Valid            |
| 9   | Read Permission  |
| 8   | Write Permission |
| 7:0 | Frame Number     |

### Example Entries

| Page | Valid | Read | Write | Frame |
| ---- | ----- | ---- | ----- | ----- |
| 0x01 | 1     | 1    | 1     | 0x10  |
| 0x02 | 1     | 1    | 0     | 0x20  |
| 0x03 | 0     | 0    | 0     | 0x00  |

---

## 📂 Project Structure

```text
MMU-Design-Verilog-HDL/

├── constraints/
├── docs/
│   ├── Design_Specification.md 
    ├── MMU_Architecture_and_Addressing.pdf
│   ├── MMU_Project_Report.md
│   └── Verification_Report.md
│
├── images/
│   ├── address_translation_flow.png
│   ├── mmu_architecture.png
│   ├── module_diagram.png
│   └── project_structure.png
│
├── rtl/
│   ├── mmu.v
│   └── page_table.v
│
├── simulation/
│   └── terminal_simulation.png
│
├── tb/
│   └── mmu_tb.v
│
├── waveforms/
│   ├── full_waveform.png
│   ├── page_fault.png
│   ├── protection_fault.png
│   ├── statistics_counters.png
│   └── valid_translation.png
│
├── README.md
└── .gitignore
```

---

## 🧪 Verification Strategy

The MMU was verified using directed test cases.

| Test Case | Description        | Status |
| --------- | ------------------ | ------ |
| Test 1    | Valid Read Access  | ✅ PASS |
| Test 2    | Valid Write Access | ✅ PASS |
| Test 3    | Protection Fault   | ✅ PASS |
| Test 4    | Page Fault         | ✅ PASS |
| Test 5    | Boundary Address   | ✅ PASS |
| Test 6    | MMU Disabled       | ✅ PASS |

---

## 📊 Simulation Results

### Terminal Output

![Simulation Output](simulation/terminal_simulation.png)

---

### Complete Waveform

![Full Waveform](waveforms/full_waveform.png)

---

### Successful Address Translation

![Valid Translation](waveforms/valid_translation.png)

---

### Protection Fault Detection

![Protection Fault](waveforms/protection_fault.png)

---

### Page Fault Detection

![Page Fault](waveforms/page_fault.png)

---

### Statistics Counters

![Statistics Counters](waveforms/statistics_counters.png)

Counters Implemented:

* translation_count
* page_fault_count
* protection_fault_count

Final Results:

```text
Translations      = 3
Page Faults       = 1
Protection Faults = 1
```

---

## ⚙️ Simulation Setup

### Compile

```bash
iverilog -o mmu_sim rtl/page_table.v rtl/mmu.v tb/mmu_tb.v
```

### Run Simulation

```bash
vvp mmu_sim
```

### Open Waveform

```bash
gtkwave mmu.vcd
```

---

## 🛠 Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Visual Studio Code
* Git & GitHub

Optional:

* Xilinx Vivado
* ModelSim
* QuestaSim

---

## 🎯 Applications

* CPUs
* Microprocessors
* ARM-based Systems
* RISC-V Systems
* Operating Systems
* Embedded Systems
* FPGA Prototyping
* SoC Design
* Secure Computing

---

## 🔮 Future Improvements

* Translation Lookaside Buffer (TLB)
* Multi-Level Page Tables
* Cache Integration
* Dynamic Page Table Updates
* UVM Verification Environment
* RISC-V MMU Compatibility

---

## 👨‍💻 Author

### Vayunandan Mishra

Electronics & Communication Engineering (ECE)

Interests:

* VLSI Design
* RTL Design
* FPGA Development
* Computer Architecture
* Embedded Systems
* AI & IoT

GitHub Repository:

https://github.com/Vayu-143/MMU-Design-Verilog-HDL

---

## 📜 License

This project is intended for educational, research, and portfolio purposes.
