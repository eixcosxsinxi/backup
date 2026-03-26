you have to specify which assembly language you need
intel x86 variable length machine instructions (1-15 bytes each)
instructinos interact with memory registers

x86 registers are complex because backwards compatibility
GPRs (general purpose registers) have special features/roles
in general, operations are sized to their source/destination registers

## Registers
#### 8-bit
AH
BH
CH
DH

AL
BL
CL
DL
#### 16-bit
AX
BX
CX
DX
SP
BP
Rn
SI
DI
IP
#### 32
...

### RIP (Instruction Pointer Register)
instruction pointer
stores the offset address of the next instruction

### RSP (Stack Pointer Register)
stack pointer
stores the top of the stack
### RBP (Base Pointer Register)
tracks moveable pointer that points to stuff in stack
tracks stack locations

### AX
primary accumulator
### BX
used in indexed addressing
### CX
store the loop count in iterative operations
### DX 
...


## ISA (Instruction Set Architecture)
processors have an instruction set architecture (ISA)
CISC: Complex Instruction Set Computer
RISC: Reduced Instruction Set Computer
- a design philosophy that uses fewer instructions than you would find on a regular desktop processor like the x86
ARM: Advanced RISC Machine (closed source ISA)
RISC-V: open source RISC

# Assembly
line oriented (not block or expression oriented)
there are assembler directives, instructions, data statements

## Hello World

default reg ; registerless instructions are RIP (register instruction pointer) relative -- basically configuration for the assembler

section .data ; data section (global and static variables)
extern printf ; printf is somewhere else

section .rodata ; read only data (constants)
fmt_string db "hello, world", 0xa, 0 ; define byte (8 bits) defines "hello, world", a newline char (0xa) and the null byte (0)
; dw (define word (16 bits)), dd (define double word (32 bits)), dq (define quad (64 bits))

global main ; makes main visible to the linker
section .text ; text section is where executable code goes
main: ; where main starts

xor rax, rax ; makes rax 0 and rax is where return values tipically go

call printf wrt ..plt ; printf is position dependent so you need the wrt ..plt to make it position independant
sectoin .note.GNU-stack noalloc noexec nowrite progbits ; make stack not executable for security

lea rdi, [fmt_string] ; load effective address loads the address of fmt_string to register destination index because printf expects string in rdi

push rbp ; push a copy of the base pointer to the stack
mov rbp, rsp ; make rbp point to the base of the stack
pop rbp ; pop the copy of the base pointer off the stack


### Operands

stuff you put with operations

immediate (same as literal)
a number embedded in the instruction
mov eax, 0 ; 0 is the immediate

register
name of a register
can be a source or a destination
the size of the register (usually) implies the size of the operation
