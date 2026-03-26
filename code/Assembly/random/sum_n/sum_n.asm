default rel

extern printf
extern scanf

section .data
	str_prmpt	db		"Enter int: ", 0
	str_frmt	db		"%ld", 0
	str_out		db		"Sum is: ", 0

	int_num		dq		0
	sum_num		dq		0

section .text

global main

; rdi is first arg, rsi is second arg

main:
	push	rbp						; add base pointer to stack
	mov		rbp, rsp				; set stack pointer to base pointer
	sub		rsp, 16

	mov		r10, qword [sum_num]		; set sum to data register

	xor		rax, rax
	lea		rdi, [str_prmpt]	; printf("Enter int: ");
	call	printf wrt ..plt

	xor		rax, rax
	lea		rdi, [str_frmt]	; scanf("%d", &int);
	;lea		rsi, [int_num]
	lea		rsi, [rbp - 8]
	call	scanf wrt ..plt

	xor		rax, rax
	lea		rdi, [str_frmt]
	;lea		rsi, [int_num]
	lea		rsi, [rbp - 8]
	call	printf wrt ..plt

	xor		r10, r10

	mov		rcx, [rbp - 8]

	loop_start:
		cmp		qword [int_num], 0
		jle		loop_end

		add		r10, qword [int_num]
		dec		qword [int_num]

		jmp		loop_start
	loop_end:

	xor		rax, rax
	lea		rdi, [str_out]
	call	printf wrt ..plt

	xor		rax, rax
	lea		rdi, [str_frmt]
	mov		rsi, r10
	call	printf wrt ..plt

	xor		rax, rax
	mov		rsp, rbp				; set stack pointer back
	pop		rbp						; remove base pointer
	ret								; return rax

section .note.GNU-stack noalloc noexec nowrite progbits 


;default rel
;extern printf
;extern scanf

;section .data
;    fmt db "%ld", 0

;section .text
;global main

;main:
;    push rbp
;    mov rbp, rsp
;    sub rsp, 16
    
;    lea rdi, [fmt]
;    lea rsi, [rbp-8]
;    xor eax, eax
;    call scanf
    
;    lea rdi, [fmt]
;    mov rsi, [rbp-8]
;    xor eax, eax
;    call printf
    
;    leave
;    xor eax, eax
;    ret
