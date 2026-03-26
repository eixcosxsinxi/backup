; CpS 230 Lab 4: Wesley B. Boudreau (wboud177)
;---------------------------------------------------
; Warm-up lab exercise to introduce the basics of
; writing, building, and running AMD64 assembly code
; programs on Linux (or other System V ABI systems).
;---------------------------------------------------

; make all variable references RIP-relative by default
default rel

; We use these functions (printf and scanf) from an external library
extern printf
extern scanf

; Begin the "code" section of our output OBJ file
section .text

; Mark the label "main" as an exported/global symbol
global main

; "main" marks the spot where our code actually is (i.e., calling "main()" takes you here)
main:
    ; Boilerplate "function prologue"
    push    rbp ; moves a copy of base pointer onto the stack
    mov     rbp, rsp ; sets the base pointer to the stack pointer

	lea		rdi, [str_name]
	call	printf wrt ..plt
    
    ; Prompt for input [C: printf("Please enter an integer: ");]
    lea     rdi, [str_prompt]          ; address of format string "Please enter..."
    call    printf wrt ..plt
    
    ; Read input without checking for input errors [C: scanf("%d", &int_number);]
    lea     rsi, [int_number]          ; address of QWORD sized variable int_number
    lea     rdi, [str_pattern]         ; address of format string "%lld"
    call    scanf wrt ..plt
    
    ; Add number to itself [C: int_number += int_number;]
    mov     rax, qword [int_number]          ; <rax> = int_number
    add     qword [int_number], rax          ; int_number += <rax>
    
    ; Print modified number [C: printf("Your number added to itself is: %d\n", int_number);]
    mov     rsi, qword [int_number]    ; VALUE, not address, of variable int_number
    lea     rdi, [str_output]          ; address of format string "Your number..."
    call    printf wrt ..plt
    
    ; Put our return value in the <rax> register [C: return 0;]
    mov     rax, 0
    
    ; Boilerplate "function epilogue"/return
    mov     rsp, rbp
    pop     rbp
    ret

; Begin the "data" section of our output OBJ file
section .data

    ; Reserve memory for various 0-terminated strings and mark their starting points in memory with labels
    str_prompt   	db   	"Please enter an integer: ", 0
    str_pattern  	db   	"%lld", 0
    str_output   	db   	"Your number added to itself is: %lld", 10, 0

	str_name		db		"CpS 230 Lab 3: Wesley B. Boudreau (wboud177)", 10, 0

    ; Reserve a QWORD (8 bytes) for an integer variable; mark its starting point in memory with the label "int_number"
    int_number    dq    0

; security: tells linker to make stack non-executable.
section .note.GNU-stack noalloc noexec nowrite progbits 
