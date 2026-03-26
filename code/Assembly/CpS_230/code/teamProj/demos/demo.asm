;nasm -f bin demo.asm -o demo.com

bits 16

org 0x100

section .text 

start:
    mov ah, 0
    mov al, 0x13
    int 0x10
    mov al, 0
    mov cx, 0
    mov dx, 0

label:
    add al, 0x1
    mov ah, 0x0c
    mov bh, 0x06
    mov si, 320
    mov di, 220
    mov dx, 0
horizontal:
    int 0x10
    inc cx
    dec si
    cmp si, 0
    jg  horizontal
vertical:
    inc dx
    dec di
    mov cx, 0
    mov si, 320
    cmp di, 0
    jg  horizontal
    push ax
    push cx
    push dx
    mov ah, 0
    int 0x1a
    mov di, dx
    add di, 0x1
sleepf:
    int 0x1a
    cmp dx, di
    jl sleepf
    pop dx
    pop cx
    pop ax
    jmp label