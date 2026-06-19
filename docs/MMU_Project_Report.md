# Memory Management Unit (MMU) Design using Verilog HDL

## Project Overview

This project implements a Memory Management Unit (MMU) using Verilog HDL. The MMU performs virtual-to-physical address translation using a page table and enforces memory protection through valid bits and access permissions.

The design is modular, synthesizable, FPGA-ready, and verified using simulation and waveform analysis.

---

# Objectives

- Design an MMU using Verilog HDL
- Implement virtual-to-physical address translation
- Create a page table structure
- Implement valid bit checking
- Implement read/write permission checking
- Generate page faults
- Generate protection faults
- Verify functionality using GTKWave
- Demonstrate computer architecture concepts

---

# What is an MMU?

A Memory Management Unit (MMU) is a hardware block used in processors to translate virtual addresses into physical addresses.

Functions of an MMU:

- Address Translation
- Memory Protection
- Permission Checking
- Page Fault Generation
- Virtual Memory Support

---

# MMU Architecture

Virtual Address
|
v
Page Number Extraction
|
v
Page Table Lookup
|
v
Valid Bit Check
|
v
Permission Check
|
v
Frame Mapping
|
v
Physical Address

Outputs:

- Physical Address
- Page Fault
- Protection Fault
- Translation Valid

---

# Address Format

## Virtual Address (16-bit)

+---------+---------+
| Page No | Offset  |
+---------+---------+
15:8       7:0

---

## Physical Address (16-bit)

+----------+--------+
| Frame No | Offset |
+----------+--------+
15:8         7:0

---

# Page Table Entry Format

| Bit | Description |
|------|-------------|
| 10 | Valid |
| 9 | Read Permission |
| 8 | Write Permission |
| 7:0 | Frame Number |

---

# Modules

## page_table.v

Responsible for storing page table entries.

Stores:

- Valid Bit
- Read Permission
- Write Permission
- Frame Number

---

## mmu.v

Performs:

- Page extraction
- Permission checking
- Address translation
- Fault generation
- Statistics collection

---

# Statistics Counters

Implemented counters:

- translation_count
- page_fault_count
- protection_fault_count

These counters help analyze MMU behavior.

---

# Test Cases

| Test Case | Description |
|------------|------------|
| Test 1 | Valid Read |
| Test 2 | Valid Write |
| Test 3 | Protection Fault |
| Test 4 | Page Fault |
| Test 5 | Boundary Address |
| Test 6 | MMU Disabled |

---

# Results

Successful Address Translations = 3

Page Faults = 1

Protection Faults = 1

---

# Applications

- CPUs
- Microprocessors
- Embedded Systems
- ARM Processors
- RISC-V Systems
- Operating Systems
- SoC Design

---

# Future Improvements

- Translation Lookaside Buffer (TLB)
- Multi-Level Page Tables
- Cache Integration
- UVM Verification
- RISC-V MMU Integration

---

# Conclusion

The MMU successfully translated virtual addresses into physical addresses, enforced memory protection policies, generated page faults and protection faults, and demonstrated important concepts in VLSI Design and Computer Architecture.