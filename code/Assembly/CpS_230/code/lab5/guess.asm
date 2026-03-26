default rel

extern printf
extern scanf

extern random
extern srandom
extern time

section .data
	rand	dq	0

	limit	dq	100
	mgc_n	dq	42 ; change this number
	guess	dq	0

	count	dq	0

	prnt	db	"I'm thinking of a number between 1 and 100; what is it? ", 0
	scan	db	"%d", 0
	yes		db	"You guessed it! Thanks for playing...", 10, 0
	low		db	"Too low!", 10, 0
	high	db	"Too high!", 10, 0
	turns	db	"You guessed %d times.", 10, 0

section .text
	global main

	main:
		push	rbp
		mov		rbp, rsp

		mov		rdi, 0 ; move NULL as first arg
		call	time wrt ..plt ; call time

		mov		rdi, rax ; move result to be input for srandom
		call	srandom wrt ..plt ; seed random gen

		xor		rdx, rdx ; clear rdx for remainder
		call	random wrt ..plt ; calls random and result goes in rax
		mov		rcx, [limit] ; set up to do random % limit
		div		rcx ; do the modular division
		inc		rdx ; add 1 to result because it is zero indexed
		mov		[mgc_n], rdx ; move result into mgc_n

		;lea		rdi, [scan] ; these print the magic number
		;mov		rsi, rdx
		;call	printf wrt ..plt

		w1cmp:
			mov		r8, [guess] ; move variables into registers to compare
			mov		r9, [mgc_n]
			cmp		r8, r9 ; compare the two variables
			jne		w1strt
			jmp		w1end

		w1strt:	
			lea		rdi, [prnt]
			call	printf wrt ..plt

			lea		rdi, [scan]
			lea		rsi, [guess]
			call	scanf wrt ..plt

			inc		qword [count]

			mov		r8, [guess]
			mov		r9, [mgc_n]
			cmp		r8, r9

			je		if1 ; if equal, jmp to main if body
			jl		elseif1 ; if less than, jmp to else if body
			jmp		else1 ; otherwise jmp to the else body

			if1:
				lea		rdi, [yes] ; load the yes variable and print
				call	printf wrt ..plt

				lea		rdi, [turns]
				mov		rsi, [count]
				call	printf wrt ..plt

				jmp		if1end ; jmp to if end
			elseif1:
				lea		rdi, [low] ; load the low variable and print
				call	printf wrt ..plt
				jmp		if1end ; jmp to if end
			else1:
				lea		rdi, [high] ; load the high variable and print
				call	printf wrt ..plt
				jmp		if1end ; jmp to if end
			if1end:

			jmp		w1cmp
		w1end:

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

section .note.GNU-stack noalloc noexec nowrite progbits
