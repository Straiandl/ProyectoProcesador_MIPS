# MIPS Pipelined Processor — Verilog

A fully functional 32-bit MIPS processor with a classic 5-stage pipeline, implemented in Verilog. Designed as a final project for a computer architecture course.

---

## Architecture Overview

The processor follows the standard MIPS pipeline with five stages:

```
IF  →  ID  →  EX  →  MEM  →  WB
```

| Stage | Name | Description |
|---|---|---|
| IF | Instruction Fetch | Fetches instruction from instruction memory using the PC |
| ID | Instruction Decode | Decodes the instruction, reads registers, extends immediate |
| EX | Execute | ALU performs the operation; branch/jump target computed |
| MEM | Memory Access | Reads or writes data memory |
| WB | Write Back | Writes result back to the register file |

Each stage is separated by a pipeline register (IF/ID, ID/EX, EX/MEM, MEM/WB) that holds intermediate signals between clock cycles.

---

## Supported Instructions

### R-Type
| Instruction | Operation |
|---|---|
| `ADD` | Register addition |
| `SUB` | Register subtraction |
| `AND` | Bitwise AND |
| `OR` | Bitwise OR |
| `SLT` | Set on less than |
| `SGT` | Set on greater than |

### I-Type
| Instruction | Operation |
|---|---|
| `ADDI` | Add immediate |
| `LW` | Load word from memory |
| `SW` | Store word to memory |
| `BEQ` | Branch if equal |

### J-Type
| Instruction | Operation |
|---|---|
| `J` | Unconditional jump |

---

## Module Structure

```
MIPS.v                  ← Top-level module (ISA)
│
├── PC.v                ← Program Counter with stall and reset support
├── ADD.v               ← PC+4 adder
├── ADDSL.v             ← Branch target adder (PC + sign_ext << 2)
├── MemInstruccion.v    ← Instruction memory (ROM)
├── RAMDatos.v          ← Data memory with read/write enable
│
├── UnidadControl.v     ← Main control unit (decodes opcode)
├── ALUControl.v        ← ALU control (decodes funct field)
├── ALU.v               ← 32-bit ALU (AND, OR, ADD, SUB, SLT, SGT)
│
├── BancoRegitro.v      ← 32×32 register file
├── Extencion_Signo.v   ← 16-to-32 bit sign extender
├── ShiftLeft.v         ← Left shift by 2 (for branch offset)
├── Branch.v            ← Branch control (AND of Zero + Branch signal)
├── JumpA.v             ← Jump address calculator
│
├── IF_ID.v             ← Pipeline register: Fetch → Decode
├── IF_EX.v             ← Pipeline register: Decode → Execute (ID/EX)
├── EX_MEM.v            ← Pipeline register: Execute → Memory
├── MEM_WB.v            ← Pipeline register: Memory → Write Back
│
├── MUX_ADD_ALU.v       ← MUX: selects PC+4 or branch target for PC
├── MUX_ALU_Banco.v     ← MUX: selects ALU result or memory data (MemToReg)
├── MUX_Banco_ALU.v     ← MUX: selects register or immediate (ALUSrc)
├── MUX_Ins_Banco.v     ← MUX: selects rt or rd as destination register (RegDst)
│
├── ISA_Prueba.v        ← Prototype / single-cycle reference implementation
└── MIPS_TB.v           ← Testbench
```

---

## Control Signals

The control unit generates the following signals from the instruction opcode:

| Signal | Description |
|---|---|
| `BR_En` | Enables writing to the register file |
| `AluC[2:0]` | ALU operation selector passed to ALU Control |
| `EnW` | Memory write enable |
| `EnR` | Memory read enable |
| `Mux3_Src` | ALU source — register vs. sign-extended immediate |
| `Mux2_RegDst` | Destination register — `rt` vs. `rd` |
| `Mux4` | Write-back source — ALU result vs. memory data |
| `Branch` | Enables conditional branch logic |
| `Jump[1:0]` | Enables unconditional jump |

---

## Simulation & Testbench

The testbench (`MIPS_TB.v`) exercises the full pipeline with:

- **Clock period:** 12 ns (6 ns high / 6 ns low)
- **Reset:** Active for the first 6 ns to initialize all pipeline registers
- **Stall injection:** Stall is asserted after ~48 ns and held for ~36 ns to validate pipeline freeze behavior
- **Simulation window:** 200 ns total

To run the simulation in ModelSim or any compatible Verilog simulator:

```bash
# Compile all source files
vlog *.v

# Run simulation
vsim MIPS_Testbech

# View waveforms
add wave -r /MIPS_Testbech/*
run 200ns
```

---

## Key Design Decisions

- **Stall support:** The PC and IF/ID register can be frozen via the `stall` signal, allowing external hazard detection to pause the pipeline without corrupting state.
- **Branch resolution in MEM stage:** The branch outcome is resolved after the EX/MEM pipeline register, using the `Zero` flag from the ALU combined with the `Branch` control signal.
- **Jump address calculation:** The jump target is computed from the lower 26 bits of the instruction concatenated with the upper 4 bits of the current PC.
- **Separate ALU and ALU Control:** Keeps the datapath clean — the main control unit produces a 3-bit `ALUOp` code, and the ALU Control module maps this plus the `funct` field to the final 4-bit ALU operation.

---

## Tools

- **Language:** Verilog (IEEE 1364)
- **Timescale:** `1ns / 1ns`
- **Simulator:** ModelSim / Vivado / any Verilog-compatible simulator

---

## Project Structure at a Glance

```
ProyectoFinal_Fase2/
├── *.v          (24 Verilog source files)
└── MIPS_TB.v    (testbench)
```
