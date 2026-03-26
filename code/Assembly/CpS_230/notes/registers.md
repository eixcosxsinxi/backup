#### local variable locations
- subtract from RSP the multiple of 16 bytes needed for local variables
- access locations using RBP minus offset (stack grows down)
    - offsets are based on data size
- restore by popping off all locals (or by copying over from RBP)

#### Function Stack Frame
- functions must maintain the "stack frame" e.g. RBP
- RBP is a fixed location inside the function
- the stack has
    - parameters
    - return address
    - original stack pointer
    - saved non-volatile registers
    - local variables
    - saved volatile registers

#### Stack Example: Recursive Multiply

- when you do int num1, num2 in C, it does sub  rsp, 8 twice to allocate space for the two ints.
