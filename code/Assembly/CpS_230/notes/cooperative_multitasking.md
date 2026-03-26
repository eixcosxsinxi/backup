Multitasking
    run multiple programs concurrently

each core can only run one program (two if you use threads)

multitasking then is the kernel switching tasks really quickly

cooperative and preemptive are the two methods for multitasking

preemptive is the best method
    both for programmers and for efficient algorithms

when are processes preempted?
    by time
    by priority (focus windows or more important tasks)
    by I/O request
        since IO requests are slow, CPU is yielded (let other tasks run while it gets ready)

Implementation  
    preemptive:
        OS forcibly switches from one task to another
        processes are not aware
        enabled by hardware support (like timer interrupts)
    because it uses timer interrupts, we will use cooperative
        proccess explicitly give the yield in it to the other task

execution is managed through
    IP
    Registers
    Stack
    Flags
    Memory and resources

We will ignore memory and resources (similar to thread implementation)
We will define a "yield" function to manually swap registers, stack, and flags.

The Yield function
    save current process registers: pusha (push all registers)
    save current process flags: pushf (push flags)
    swap the current stack pointer with the stack pointer for the other process: xchg
        other stack?
        we will allocate memory and a variable to act as a second stack and sp
    restore incoming process flags: popf
    restore incoming process registers: popa
    return: change instruction pointer to other process's label (using ret)
