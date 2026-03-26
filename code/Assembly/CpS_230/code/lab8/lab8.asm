; CpS 230 Lab 8: Wesley B. Boudreau (wboud177)
;---------------------------------------------------
; Intro to DOS programming using direct BIOS calls.
;---------------------------------------------------
bits 16

; NECESSARY when creating "COM" files (simple DOS executables).
; (tells NASM take into account the fact that DOS loads
;  COM files at offset 0x100 in memory)
org	0x100

section	.text
; Execution starts at the beginning of the .text section
; (to indicate this, I'm putting a "start:" label here)
start:
	; print name
	mov		dx, name
	call	puts
	
	.do: ; will loop here if not ascii letter
	; Prompt the user to enter a string
;	xor		ax, ax
;	xor		bx, bx
;	xor		cx, cx
;	xor		dx, dx

	mov		dx, prompt
	call	puts
	
	; read an ASCII char from the keyboard using BIOS keyboard services (int 0x16)
	call	get
	push	ax

	mov		ah, 0x0e
	int		0x10


	; check to see if the character is an ASCII letter (A-Z, a-z); if not, re-prompt
	push	bx
	push	cx

	mov		bl, 65 ; 'A'
	mov		bh, 90 ; 'Z'
	mov		cl, 97 ; 'a'
	mov		ch, 122 ; 'z'

	cmp		al, bl
	jl		.nASCII
	cmp		al, ch
	jg		.nASCII

	cmp		al, bh
	jle		.ASCII
	cmp		al, cl
	jge		.ASCII
	jmp		.nASCII

	jmp		.ASCII

	.nASCII:
		mov		dx, reset
		call	puts
		mov		dx, nASCII
		call	puts
		jmp		.do
	.ASCII:
		mov		dl, al
		; continue with life
	
	pop		cx
	pop		bx

	; fill the screen with the user's favorite letter (hint: screen is 80x25 characters)
	push	dx
	mov		dx, reset
	call	puts
	pop		dx

	mov		byte [bp - 1], 0
	mov		bl, 0x0f
	.lp1_cnd:
		cmp		byte [bp - 1], 25
		jl		.lp1_start
		jmp		.lp1_end
	.lp1_start:
		push	cx
		push	dx

		mov		byte [bp - 2], 0

		add		bl, 0x70
		add		bl, 0x03

		mov		ch, bl
		mov		dh, bl
		
		and		ch, 0x0f
		shl		ch, 4

		and		dh, 0xf0

		cmp		ch, dh
		jne		.dont
		add		bl, 0x10
		.dont:

		pop		dx
		pop		cx

		.lp2_cnd:
			cmp		byte [bp - 2], 80
			jl		.lp2_start
			jmp		.lp2_end
		.lp2_start:
			call	put

			inc		byte [bp - 2]
			jmp		.lp2_cnd
		.lp2_end:

		inc		byte [bp - 1]
		jmp		.lp1_cnd
	.lp1_end:
	add		bl, 0x70

	mov		byte [bp - 3], 0
	.lp3_cnd:
		cmp		byte [bp - 3], 79
		jl		.lp3_start
		jmp		.lp3_end
	.lp3_start:
		call	put
		inc		byte [bp - 3]
		jmp		.lp3_cnd
	.lp3_end:

	.lastchar:
		mov		cl, bl
		mov		bl, al

		push	es
		mov		ax, 0xb800
		mov		es, ax
		mov		di, 0x0f9e ;(24*80+79)*2
		mov		al, bl
		mov		byte [es:di], al
		mov		bl, cl
		mov		byte [es:di+1], bl
		pop		es


	mov		ah, 0x02
	mov		dh, 0
	mov		dl, 0
	int		0x10

	; Tell DOS to unload us and go back to the command prompt
	mov		ah, 0x4c	; DOS function number (0x4c == exit program)
	mov		al, 0		; Exit status code (0 == success)
	int		0x21

get:
	mov		ah, 0x00	; function number to wait for keypress and read char
	int		0x16
	ret

; print NUL-terminated string from DS:DX to screen using BIOS (INT 10h)
; takes NUL-terminated string pointed to by DS:DX
; clobbers nothing
; returns nothing
puts:
	push	ax		; save ax/cx/si
	push	cx
	push	si

	mov		ah, 0x0e	; BIOS video services (int 0x10) function 0x0e: put char to screen
	
	mov		si, dx		; SI = pointer to string (offset only; segment assumed to be DS)
	.loop:	
		mov		al, [si]	; AL = current character
		inc		si		; advance SI to point at next character
		cmp		al, 0		; if (AL == 0), stop
		jz		.end
		int		0x10		; call BIOS via interrupt 0x10 (the ASCII char to print is in AL)
		jmp		.loop		; repeat
	.end:
	pop		si		; restore si/cx/ax (de-clobber)
	pop		cx
	pop		ax
	ret			; return to caller

put:
	mov		ah, 0x09
	int		0x10
	xor		ax, ax
	mov		al, dl
	mov		ah, 0x0e
	int		0x10
	ret


section	.data
	prompt	db	"What is your favorite letter? ", 0;13, 10, 0
	name	db	"CpS 230 Lab 8: Wesley B. Boudreau (wboud177)", 13, 10, 0
	nASCII	db	"Not an ASCII letter."
	reset	db	13, 10, 0
	return	db	13, 0
