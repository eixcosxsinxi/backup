interface between human user and electronic hardware:
    GUI
        the user uses special hardware to simulate tactile interaction with pictorial simulations/icons
    CLI
        software uses primitive teletype-like hardware device (text-in/text-out)
        teletype is when we remote to the server and it does the work
        to prompt the user for command words in an artificial language
        defined by the system designer and parsed/executed by the software itself
layers of software abstraction
hello world programs call printf or other similar libc functions
these invoke system calls (e.g. a syscall instruction on x86-64 Linux)
the system call invokes OS code to perforem I/O on behalf of your code

Privilege Levels

Modern CPUs
    have support for privilege levels or modes taht allow modern OSs to work:
        Kernel mode
        User mode
        Mechanisms for safely switching between them.

User -> Shell (C Shell, K Shell, Borne Shell, Borne Again SHell) -> Kernel -> Hardware

Any operation that is in the purview of the OS must be in kernel mode
    IO, Storage, CPU usage (threads and processes), Communication (network, Bluetooth), Miscellaneous (time)

The CPU defines mechanisms for switching safely between the two by using syscalls

How to program without an OS:
a.k.a. embedded systems, kernel programming, device drivers, firmware

without any kind of OS which would provide protection and isolation

MS-DOS provides OS-like features (file system, command shell) but no protections or isolations

Registers in 8086 Assembly
AX
BX
CX
DX
SI
DI
SP
BP

File Format:
    raw binary file: no linker
    COM format
    just a hunk of code/data loaded into memory and executed starting at offset 0
    must have an org 0x100 statement to properly align addresses in the generated file
    this is to account for the PSP (program-segment prefix)
IO
    MS-DOS routines (invoked with int 0x21 and others)
    direct hardware access
        via in/out instructions
        or memory-mapped I/O
        no restrictions
        no guarentee that the hardware is there
        (dosbox-x does guarantee the common hardware)
Running/Debugging
    must mount your project directories inside the simulated dos filesystem
    can debug using debugbox

segments come from registers

CS (Code Segment) registers that use it are IP
SS (Stack Segment) registers that use it are SP, BP
DS (Data Segment) registers that use it are SI (likely AX, BX, CX, DX)
ES (Extra Segment) registers that use it are DI

Segment registers can be accessed via
    push/pop
    mov to/from a 16-bit register/memory-operand
    no direct move of an immediate
Segments are assumed
    mov ax, [var1] will load a word from DS:var1
    mov ax, [bx+8] loads from DS:[BX+8]
    mov ax, [bp+8] loads from SS:BP+8
you can manually override the active segment to use for a memory operand
    mov ax, es:[var1] will load it from ES:[var1] instead

in com files on startup, CS = DS = SS
we have a maximum of 64KiB total memory in code, data, and stack
    64KiB = 64 * 1024 = 65,536
    2^16
we can access all locations in our code with 16-bit offsets
we need code segments for access outside of our program

CGA text mode video memory is at location 0xb8000 which is segment 0xb800

8086 memory models (ideas we are glad to leave in the 80s)
ASM programmers can directly manipulate segment registers
    works great for good programmers
C programmers cannot
    they tell the compiler what they want
The C compilers could not just have pointers
    "near" pointers (offset only) -> void near * ptr_name
    "far" pointers (segment + offset) -> void far * ptr_name
    unpleasnt syntax extensions let programmers specify which

memory model today means keeping memory consistency for concurrent threads/programs
