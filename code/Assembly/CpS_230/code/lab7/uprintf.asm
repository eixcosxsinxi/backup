; CpS 230 Lab 7: Wesley B. Boudreau (wboud177)
;---------------------------------------------------
; micro-printf ("uprintf") function implementation.
;---------------------------------------------------
bits 64
default rel

; This is the only libc function we use
extern putchar

; Our helpers are written in C (also using only putchar)
extern uprintf_puts
extern uprintf_putx
extern uprintf_putu
extern uprintf_putd
extern uprintf_putb

section .text

global uprintf
; void uprintf(const char *fmt, ...)
; Supported format specifiers:
;	%s := 64-bit pointer to NUL-terminated ASCII string to print
;	%c := 64-bit DWORD containing ASCII char code to print [can just use putchar!]
;	%x := 64-bit DWORD to print in [unsigned] hexadecimal]
;	%u := 64-bit DWORD to print in [unsigned] decimal
;	%d := 64-bit DWORD to print in [signed] decimal
;	%b := 64-bit DWORD to print in [unsigned] binary
uprintf:
	; "reposition" return address to be _after_ we have pushed all the register-integer arguments
	pop		rax		; pop return-address into volatile register for later repositioning
	push	r9		; save argument 6 [RBP+0x38]; stack arguments start at [RBP+0x40]
	push	r8		; save argument 5 [RBP+0x30]
	push	rcx		; save argument 4 [RBP+0x28]
	push	rdx		; save argument 3 [RBP+0x20]
	push	rsi		; save argument 2 [RBP+0x18]
	push	rdi		; save argument 1 [RBP+0x10]
	push	rax		; putting return-address back on stack	 [RBP+0x08]
	push	rbp		; save FP
	mov		rbp, rsp	; set FP
	push	rbx		; save RBP (for use as next-char pointer) [RBP-0x08]
	sub		rsp, 24		; align RSP (8 + 16) 

	mov		byte [rbp - 24], 24 ; this will keep track of which param I am on

	; set up non-volatile registers as key "locals"
	mov		rbx, rdi	; rbx -> next character of format string
	
	; For each char in <fmt>
	xor		eax, eax	; zero out EAX/RAX
	.fmtLoop:
		mov		al, byte [rbx]	; al = fmt[rbx]
		inc		rbx		; ++rbx

		cmp		al, 0		; if char was NUL...
		je		.breakOut	; ...break out of the loop
		cmp		al, 37		; if char was '%'
		je		.test_fmt	; ...test for format
		jmp		.putc		; otherwise print char

		.test_fmt:
			mov		al, byte [rbx] ; al = fmt[rbx]
			inc		rbx			   ; ++rbx

			cmp		al, 37		   ; is the next char '%'
			je		.putc		   ; print it out
			cmp		al,	115		   ; is the next char 's'?
			je		.print_s	   ; print out as string
			cmp		al, 120		   ; is the char 'x'?
			je		.print_x	   ; print out as hex
			cmp		al, 117		   ; is the char 'u'?
			je		.print_u	   ; print out as unsigned decimal
			cmp		al, 100		   ; is the char 'd'?
			je		.print_d	   ; print out as signed decimal
			cmp		al, 98		   ; is the char 'b'?
			je		.print_b	   ; print out as binary
			jmp		.fmtLoop	   ; otherwise ignore

	; fall-through to print things out
	.putc:
		mov		rdi, rax
		call	putchar	wrt ..plt
		jmp	.fmtLoop	; back to top of loop
	
	.print_s:
		mov		r8b, [rbp - 24] ; r8b = param pointer
		mov		rdi, [rbp + r8] ; uprintf_puts(r8b)
		call	uprintf_puts
		add		r8b, 8 ; move param pointer up to next param
		mov		[rbp - 24], r8b
		jmp		.fmtLoop
	.print_x:
		mov		r8b, [rbp - 24] ; r8b = param pointer
		mov		rdi, [rbp + r8] ; uprintf_putx(r8b)
		call	uprintf_putx
		add		r8b, 8 ; move param pointer up to next param
		mov		[rbp - 24], r8b
		jmp		.fmtLoop
	.print_u:
		mov		r8b, [rbp - 24] ; r8b = param pointer
		mov		rdi, [rbp + r8] ; uprintf_putu(r8b)
		call	uprintf_putu
		add		r8b, 8 ; move param pointer up to next param
		mov		[rbp - 24], r8b
		jmp		.fmtLoop
	.print_d:
		mov		r8b, [rbp - 24] ; r8b = param pointer
		mov		rdi, [rbp + r8] ; uprintf_putd(r8b)
		call	uprintf_putd
		add		r8b, 8 ; move param pointer up to next param
		mov		[rbp - 24], r8b
		jmp		.fmtLoop
	.print_b:
		mov		r8b, [rbp - 24] ; r8b = param pointer
		mov		rdi, [rbp + r8] ; uprintf_putd(r8b)
		call	uprintf_putb
		add		r8b, 8 ; move param pointer up to next param
		mov		[rbp - 24], r8b
		jmp		.fmtLoop

	.breakOut:
		add		rsp, 24		; re-unalign RSP so we can...
		pop		rbx		; restore saved rbx
		pop		rbp		; restore old FP
		pop		rax		; grab the relocated return address into 
		add		rsp, 40		; skip over the saved register parameters; overwrite the last one with return address
		mov		[rsp], rax	; save the return address back onto the stack in its original slot
		ret			; RETURN!

section .note.GNU-stack noalloc noexec nowrite progbits
