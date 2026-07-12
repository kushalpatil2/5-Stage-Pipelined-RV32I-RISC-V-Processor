# 5-Stage Pipelined RV32I RISC-V Processor

A Classic In-Order Pipeline with Full Hazard Resolution

A single-issue, 32-bit RISC-V processor implementing the RV32I base integer instruction set with a 5-stage pipeline, data forwarding, load-use stall detection, and branch flush logic. Designed in Verilog and targeted for Xilinx FPGAs.

## Table of Contents
- [About The Project](#about-the-project)
- [Architecture Overview](#architecture-overview)
- [Hazard Handling](#hazard-handling)
- [Supported Instructions](#supported-instructions)
- [Repository Structure](#repository-structure)
- [Getting Started](#getting-started)
- [Simulation](#simulation)

## About The Project

This project is a from-scratch implementation of a 5-stage pipelined processor based on the RISC-V RV32I specification. The pipeline follows the classic IF-ID-EX-MEM-WB structure described in Patterson & Hennessy, with the addition of:

- Full data forwarding (EX-to-EX and MEM-to-EX paths) to eliminate most data stalls.
- A dedicated load-use hazard detector that inserts a 1-cycle bubble when a load result is consumed immediately.
- Branch flush logic that squashes incorrectly fetched instructions on taken branches, JAL, and JALR.

The design is fully synthesizable and has been verified through behavioral simulation in Vivado.

## Architecture Overview

The processor fetches one 32-bit instruction per cycle and processes it through the following stages:

```
IF ──> ID ──> EX ──> MEM ──> WB
```

- **IF (Instruction Fetch):** Reads the instruction from ROM using the current PC. Computes PC+4 as the default next address.
- **ID (Instruction Decode):** Decodes the opcode, reads source registers from the 32x32 register file, generates the sign-extended immediate, and produces all control signals (ALUOp, MemRead, MemWrite, RegWrite, Branch, etc.).
- **EX (Execute):** Performs the ALU operation. Forwarding muxes select between the register file output, the MEM-stage result, or the WB-stage result based on the hazard unit's forwarding signals.
- **MEM (Memory Access):** Handles data memory reads (LB, LH, LW, LBU, LHU) and writes (SB, SH, SW) with byte/half-word/word granularity.
- **WB (Write-Back):** Selects the final result (ALU output, memory read data, or PC+4 for link instructions) and writes it back to the register file.

Each stage is separated by pipeline registers (`IF_ID_reg`, `ID_EX_reg`, `EX_MEM_reg`, `MEM_WB_reg`) that propagate both data and control signals.

## Hazard Handling

### Data Forwarding

The `Hazard_Unit` implements two forwarding paths for each source operand:

| Forward Select | Source | Condition |
|---------------|--------|-----------|
| `2'b10` (EX-EX) | `alu_result_M` | MEM stage has a valid write to the same register |
| `2'b01` (MEM-EX) | `write_data_W` | WB stage has a valid write to the same register |
| `2'b00` (None) | Register file | No dependency detected |

Forwarding to `x0` is suppressed since `x0` is hardwired to zero.

### Load-Use Stall

When a load instruction is in the EX stage and the following instruction reads the same destination register, the pipeline cannot forward the result in time. The `Load_Use_Hazard` module detects this and:

1. Stalls the PC (holds the current value).
2. Stalls the IF/ID register (re-decodes the same instruction).
3. Inserts a bubble (NOP) into the ID/EX register.

### Branch Flushing

Branch resolution occurs in the EX stage. On a taken branch (BEQ), JAL, or JALR, the two instructions already fetched into the IF and ID stages are invalid. The hazard unit asserts flush signals on both the IF/ID and ID/EX pipeline registers, converting those instructions into NOPs.

## Supported Instructions

| Type | Instructions |
|------|-------------|
| R-type | ADD, SUB, SLL, SLT, XOR, SRL, SRA, OR, AND |
| I-type (ALU) | ADDI, SLTI, XORI, ORI, ANDI, SLLI, SRLI, SRAI |
| Load | LB, LH, LW, LBU, LHU |
| Store | SB, SH, SW |
| Branch | BEQ |
| Jump | JAL, JALR |

## Repository Structure

```
Single_issue_pipelined/
├── Single_issue_pipelined.srcs/
│   ├── sources_1/new/          # Core RTL
│   │   ├── TOP.v               # Top-level wrapper
│   │   ├── DataPath.v          # Main datapath (instantiates all modules)
│   │   ├── PC.v                # Program counter with stall support
│   │   ├── Instruction_Mem.v   # Instruction ROM (preloaded test program)
│   │   ├── Registers.v         # 32x32 register file (x0 = 0)
│   │   ├── Immediate.v         # Immediate generator (I/S/B/U/J formats)
│   │   ├── Control.v           # Main control decoder
│   │   ├── ALU_Control.v       # ALU operation selector
│   │   ├── ALU.v               # 32-bit ALU with N/C/Z/V flags
│   │   ├── Data_Mem.v          # Data memory (byte/half/word access)
│   │   ├── Hazard_Unit.v       # Forwarding + branch flush logic
│   │   ├── Load_Use_Hazard.v   # Load-use stall detection
│   │   ├── IF_ID_reg.v         # IF/ID pipeline register
│   │   ├── ID_EX_reg.v         # ID/EX pipeline register
│   │   ├── EX_MEM_reg.v        # EX/MEM pipeline register
│   │   ├── MEM_WB_reg.v        # MEM/WB pipeline register
│   │   ├── MUX.v               # 2:1 multiplexer
│   │   └── MUX_4_1.v           # 4:1 multiplexer
│   └── sim_1/new/
│       └── TOP_tb.v            # Main verification testbench
└── Single_issue_pipelined.xpr  # Vivado project file
```

## Getting Started

### Prerequisites
- Xilinx Vivado (2020.2 or later)

### Simulation
1. Open Vivado and load `Single_issue_pipelined.xpr`, or create a new project and add all `.v` files from `sources_1/new/` as design sources and `TOP_tb.v` from `sim_1/new/` as a simulation source.
2. Run **Behavioral Simulation**.
3. The testbench exercises the following scenarios and prints results via `$monitor`:

| Test | Description | What It Verifies |
|------|-------------|-----------------|
| 1 | Sequential ADDI to x1, x2, x3 | Basic register writes, no hazards |
| 2 | Back-to-back ADD depending on previous result | EX-to-EX forwarding |
| 3 | ADD with one instruction gap from producer | MEM-to-EX forwarding |
| 4 | LW followed immediately by dependent ADD | Load-use stall + bubble insertion |
| 5 | LW with NOP gap before dependent ADD | No stall needed (forwarding sufficient) |
| 6 | SUB operation | Subtraction correctness |
| 7 | BEQ with equal operands | Taken branch, IF/ID flush |
| 8 | BEQ with unequal operands | Not-taken branch, sequential execution |

Check the waveform and console output to verify each case produces the expected register values.

## Tools
- **HDL:** Verilog
- **Synthesis & Simulation:** Xilinx Vivado
