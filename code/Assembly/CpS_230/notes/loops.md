## Control Register

OF (Overflow flag)
indicates overflow of numbers

ZF (zero flag)
indicates whether an operation result is 0.

jmp
requires a target
- usually a label
- can be an address in a register

conditional jumps
- based on flag values
- flags change during ALU operations
- some operations exist to modify flags
    - cmp dst, src sets the same flags set as sub dst, src without subtracting.
    - test dst, src sets the same flags set as and dst, src without doing and
    - clc/stc explicitly modify the carry flag

flags
- OF set when arithmetic operation results in two's complement overflow
- CF 
- ZF if accumulator is 0
- TF allows setting the operation of the processor in single-step (debug) mode
- SF shows the sign of the result of an arithmetic operation

unlike add/sub, inc/dec will not modify the carry flag
