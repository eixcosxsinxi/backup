default rel

extern printf

section .text

global main

main:
	push	rbp
	mov		rbp, rsp

	lea		rdi, [text]
	xor		rdx, rdx
	call	printf wrt ..plt

	xor		rax, rax
	mov		rsp, rbp
	pop		rbp
	ret

section .data

text	db	"hello world", 10, 0

section .note.GNU-stack noalloc noexec nowrite progbits 
