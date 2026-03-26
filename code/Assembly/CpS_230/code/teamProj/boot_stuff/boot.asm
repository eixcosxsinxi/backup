; CpS 230 BETA: Timothy Cook (tcook548) & Wesley Boudreau (wboud177)
;---------------------------------------------------
; Combined bootloader/MBR source code with NASM
; preprocessor-fu to embed a pre-assembled "payload"
; second-stage program into a full 1.44MiB bootable
; floppy-disk image file.
;---------------------------------------------------
bits 16

; The BIOS will load us into memory at 0000:7C00h; NASM needs
; to know this so it can generate correct absolute data references.
org	0x7C00

; First instruction: jump over initial data and start executing code
start:	jmp	main

; Embedded data
boot_msg	db	"BETA: Timothy Cook (tcook548) & Wesley Boudreau (wboud177)", 13, 10,
			db	"Press any key to continue to KerbyOS:", 13, 10, 0
retry_msg	db	"Error reading payload from disk; retrying...", 13, 10, 0

boot_disk	db	0			; Variable to store the number of the disk we boot from
payload_size	db	__PAYLOAD_SECTORS	; to be populated by NASM's preprocessor once it knows how big the payload is

;payload_size: db KERNEL_SECTORS

main:
	mov		ax, cs
	mov		ds, ax
	mov		[boot_disk], dl
	mov		ax, 0x0800
	mov		ss, ax
	mov		sp, 0x0000
	mov		dx, boot_msg
	; into memory at 0800:0000h (retry on failure)

	.start:
	mov		ah, 0x02			; BIOS function 02h: Read Sectors
	mov		al, [payload_size]	; Number of sectors to read
	mov		ch, 0x00			; Cylinder number (0)
	mov		cl, 0x02			; Sector number (2 - start from sector 2)
	mov		dh, 0x00			; Head number (0)
	mov		dl, [boot_disk]		; Drive number (saved earlier)
	;mov		bx, 0x0100			; Offset within segment (ES:BX = 0x0800:0x0000)
	mov		bx, 0x0000
	
	; Set ES to 0x0800 (the segment we're loading into)
	push	ax
	mov		ax, 0x0800
	mov		es, ax
	pop		ax
	
	int		0x13				; Call BIOS disk interrupt
	jc		.retry				; If carry flag set, retry (error occurred)
	jmp		.retry_end
	
	.retry:
		push	dx
		mov		dx, retry_msg
		jmp		.start
		pop		dx
	.retry_end:

	mov		dx, boot_msg
	call	puts

	mov		ah, 0
	int		0x16

	; Finally, jump to address 0800h:0000h (sets CS == 0x0800 and IP == 0x0000)
	;jmp		0x0800:0x0100
	jmp		0x0800:0x0000


print_hex_byte:
    ; Print AL as 2 hex digits
    push ax
    push ax
    shr al, 4
    call print_hex_digit
    pop ax
    and al, 0x0F
    call print_hex_digit
    pop ax
    ret

print_hex_digit:
    ; Print low 4 bits of AL as hex
    cmp al, 10
    jl .digit
    add al, 'A' - 10
    jmp .print
	.digit:
    	add al, '0'
	.print:
    	mov ah, 0x0E
    	int 0x10
    	ret

; print NUL-terminated string from DS:DX to screen using BIOS (INT 10h)
; takes NUL-terminated string pointed to by DS:DX
; clobbers nothing
; returns nothing
puts:
	push	ax
	push	cx
	push	si
	
	mov	ah, 0x0e
	mov	cx, 1		; no repetition of chars
	
	mov	si, dx
	.loop:	mov	al, [si]
		inc	si
		cmp	al, 0
		jz	.end
		int	0x10
		jmp	.loop
	.end:
		pop	si
		pop	cx
		pop	ax
		ret

; NASM mumbo-jumbo to make sure the boot sector signature starts 510 bytes from our origin
; (logic: subtract the START_ADDRESS_OF_OUR_SECTION [$$] from the CURRENT_ADDRESS [$],
;	yielding the number of bytes of code/data in the section SO FAR; then subtract
;	this size from 510 to give us BYTES_OF_PADDING_NEEDED; finally, emit
;	BYTES_OF_PADDING_NEEDED zeros to pad out the section to 510 bytes)
	times	510 - ($ - $$)	db	0

; MAGIC BOOT SECTOR SIGNATURE (*must* be the last 2 bytes of the 512 byte boot sector)
	dw	0xaa55

; NASM magic to include a pre-assembled payload program, "payload.bin"
incbin	"kernel.bin"

; Calculate the size of the payload in 512-byte sectors
; (logic: subtract the START_ADDRESS_OF_OUR_SECTION [$$] from the CURRENT_ADDRESS [$],
;	yielding the number of bytes in the image SO FAR.  Round this value up to the
;	nearest multiple of 512 by _adding_ 511 and _masking_ the result by the bit-
;	inverse of 511.  Finally, divide this total by 512 to yield the number
;	of disk sectors that must be loaded to get the entire payload into memory.)
__PAYLOAD_SECTORS equ ((($ - $$) + 511) & ~511) / 512

; Fill out the rest of the image to 1.44MiB with 0 padding (same logic as the MBR padding)
	times	(1440 * 1024) - ($ - $$) db	0
