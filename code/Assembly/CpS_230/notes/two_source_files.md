two_a.asm

global var_a1, fun_a2
extern var_b1

section .data
    var_a1 dd 42

section .text
    fun_a2:
        push ebp
        mov ebp, esp
        mov edx, [ebp+8]
        mov eax, [edx]
        add eax, [var_b1]
        mov [edx], eax
        leave
        ret

section .note.GNU-stack noalloc noexec nowrite progbits

two_b.asm

extern printf, var_a1, fun_a2
global main, var_b1

section .rodata
    fmt db "fmt str", 10, 0

section .data
    var_b1 dd 1
    var_b2 dd 0

section .text
    main:
        push ebp
        mov ebp, esp
        ...

