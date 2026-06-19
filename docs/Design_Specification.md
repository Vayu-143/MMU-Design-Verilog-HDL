# MMU Design Specification

## Project Name

Memory Management Unit (MMU) Design using Verilog HDL

---

# Design Parameters

| Parameter | Value |
|------------|---------|
| Virtual Address Width | 16-bit |
| Physical Address Width | 16-bit |
| Page Number Width | 8-bit |
| Offset Width | 8-bit |
| Number of Pages | 256 |
| PTE Width | 11-bit |

---

# Inputs

| Signal | Width | Description |
|----------|---------|-------------|
| clk | 1 | Clock |
| rst | 1 | Reset |
| enable | 1 | MMU Enable |
| access_type | 1 | Read/Write |
| virtual_addr | 16 | Virtual Address |

---

# Outputs

| Signal | Width | Description |
|----------|---------|-------------|
| physical_addr | 16 | Physical Address |
| page_fault | 1 | Invalid Page |
| protection_fault | 1 | Access Violation |
| translation_valid | 1 | Successful Translation |

---

# Statistics Outputs

| Signal | Width |
|----------|---------|
| translation_count | 32 |
| page_fault_count | 32 |
| protection_fault_count | 32 |

---

# Address Translation

Virtual Address:

+---------+---------+
| Page No | Offset  |
+---------+---------+

Page Number = VA[15:8]

Offset = VA[7:0]

---

# Physical Address

Physical Address:

+----------+--------+
| Frame No | Offset |
+----------+--------+

Physical Address = {Frame Number, Offset}

---

# Page Table Entry Format

| Bit | Field |
|------|--------|
| 10 | Valid |
| 9 | Read |
| 8 | Write |
| 7:0 | Frame Number |

---

# Page Table Contents

## Entry 1

Valid = 1

Read = 1

Write = 1

Frame = 0x10

---

## Entry 2

Valid = 1

Read = 1

Write = 0

Frame = 0x20

---

## Entry 3

Valid = 0

Frame = 0x00

---

# Fault Conditions

## Page Fault

Generated when:

Valid Bit = 0

---

## Protection Fault

Generated when:

Write Request && Write Permission = 0

or

Read Request && Read Permission = 0

---

# Design Flow

Virtual Address
→ Page Number Extraction
→ Page Table Lookup
→ Valid Check
→ Permission Check
→ Frame Mapping
→ Physical Address Generation
