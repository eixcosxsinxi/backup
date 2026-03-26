bits	16
org		0

; Header: first 2 bytes = entry point offset
dw program_entry - $$

program_entry:
    mov ah, 0x0E
    mov al, 'H'
    int 0x10
    mov al, 'i'
    int 0x10
    ;int 0x08        ; your yield
    ;jmp program_entry
	.lp:
		int 0x08
		jmp	.lp
