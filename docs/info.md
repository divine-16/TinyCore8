<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

# TinyCore8

## How it works


TinyCore8 is an 8-bit educational CPU implemented in Verilog and integrated into the Tiny Tapeout framework.
The processor consists of the following hardware modules:

- Program Counter (PC)
- Program ROM
- Instruction Decoder
- Control Unit
- Register File (R0–R3)
- Arithmetic Logic Unit (ALU)

The CPU supports the following instructions:

- NOP
- MOVI
- ADD
- SUB
- AND
- OR
- BEQZ (bonus conditional branch)

Instructions are stored in an internal Program ROM. During execution, the Program Counter fetches each instruction, the Instruction Decoder extracts the opcode and operands, the Control Unit generates the required control signals, the Register File supplies operands to the ALU, and the ALU computes the result. Results are written back into the destination register.

The BEQZ instruction compares a register with zero. If the register equals zero, the Program Counter branches to the specified address; otherwise, execution continues sequentially.

The Tiny Tapeout output pins display the value stored in register **R2**, allowing the arithmetic result to be observed externally.

---

## How to test

The design was verified using a Verilog testbench and Tiny Tapeout cocotb test.

The verification includes:

- Reset verification
- MOVI instruction
- ADD instruction
- SUB instruction
- AND instruction
- OR instruction
- BEQZ (branch taken)
- BEQZ (branch not taken)
- NOP instruction
- CPU output verification

Simulation waveforms confirm correct instruction execution, register updates, ALU operation, Program Counter sequencing, and conditional branching.

---

## External hardware

No external hardware is required.

The processor uses the Tiny Tapeout clock and reset inputs. The output pins display the value stored in register R2.
