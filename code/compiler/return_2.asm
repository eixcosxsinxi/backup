
.globl	main

main:
	push	rbp
	mov	rbp, rsp
	mov	eax, 2
	pop	rbp
	ret

.section	.note.GNU-stack,"",@progbits
