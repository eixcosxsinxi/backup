;nasm -f bin demow.asm -o demow.com

bits    16
org 0x100

section .text

start:

    mov ah, 0
    mov al, 0xd
    int 0x10        ;set video mode to VGA

    mov ah, 5
    mov al, 4
    int 0x10

    mov bx, digits
    mov si, 0
    mov [si + bx], dword digit_0
    add si, 2
    mov [si + bx], dword digit_1
    add si, 2
    mov [si + bx], dword digit_2
    add si, 2
    mov [si + bx], dword digit_3
    add si, 2
    mov [si + bx], dword digit_4
    add si, 2
    mov [si + bx], dword digit_5
    add si, 2
    mov [si + bx], dword digit_6
    add si, 2
    mov [si + bx], dword digit_7
    add si, 2
    mov [si + bx], dword digit_8
    add si, 2
    mov [si + bx], dword digit_9

counter_loop:
    mov ax, [counter]
    inc ax
    mov [counter], ax
    mov [tmpax], ax
    mov cx, 300
.loop:
	mov	ax, [tmpax]
	xor dx, dx
	mov	bx, 10
	div bx
	mov	[tmpax], ax
	mov bx, digits
    mov si, dx
    shl si, 1
	mov ax, [bx + si]
    mov bx, ax
    mov dx, [texty]
    xor si, si
    xor di, di
    call function
    sub cx, 6
    cmp cx, 270
	jg	.loop
    ;call    sleepf
jmp counter_loop

sleepf:
    push bp
    mov  bp, sp
    pusha

    mov ah, 0
    int 0x1a
    mov di, dx
    add di, 0x1

loop3:
    int 0x1a
    cmp dx, di
    jl loop3

    popa
    pop bp
    ret

function:
    .loop0s:
        push    cx
        xor ax, ax
        .loop1s:    
            push    ax    
            mov al, [bx + si]
            mov ah, 0xc
            push    bx
            mov     bh, 4
            int 0x10
            pop bx
            inc si
            inc cx
            pop ax
            inc ax
            cmp ax, 5
            jl  .loop1s
        inc di
        inc dx
        pop cx
        cmp di, 9
        jl  .loop0s
        ret

section	.data
digits		dw  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
counter     dw  0
tmpax		dw  67
texty       dw  50
digit_0 db 00h,0Fh,0Fh,0Fh,00h,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,00h,0Fh,0Fh,0Fh,00h

digit_1 db 00h,00h,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,0Fh,0Fh,0Fh,00h

digit_2 db 00h,0Fh,0Fh,0Fh,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,0Fh,0Fh,0Fh,0Fh

digit_3 db 00h,0Fh,0Fh,0Fh,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,0Fh,0Fh,0Fh,00h,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,00h,0Fh,0Fh,0Fh,00h

digit_4 db 00h,00h,00h,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,0Fh,00h,0Fh,00h,0Fh,00h,00h,0Fh,00h,0Fh,0Fh,0Fh,0Fh,0Fh,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h

digit_5 db 0Fh,0Fh,0Fh,0Fh,0Fh,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,0Fh,0Fh,0Fh,00h,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,00h,0Fh,0Fh,0Fh,00h

digit_6 db 00h,00h,0Fh,0Fh,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,0Fh,0Fh,0Fh,00h,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,00h,0Fh,0Fh,0Fh,00h

digit_7 db 0Fh,0Fh,0Fh,0Fh,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h

digit_8 db 00h,0Fh,0Fh,0Fh,00h,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,00h,0Fh,0Fh,0Fh,00h,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,00h,0Fh,0Fh,0Fh,00h

digit_9 db 00h,0Fh,0Fh,0Fh,00h,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,0Fh,00h,00h,00h,0Fh,00h,0Fh,0Fh,0Fh,0Fh,00h,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h,0Fh,00h,00h,00h