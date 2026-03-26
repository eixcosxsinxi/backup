;nasm -f bin demo3.asm -o demo3.com

bits 16

org 0x100

section .text 

start:
    mov ah, 0
    mov al, 0xd
    int 0x10        ;set video mode to VGA

    mov bh, 0
    mov al, 0
    call fill_screen

    mov bh, 1
    mov al, 1
    call fill_screen

    mov bh, 2
    mov al, 2
    call fill_screen

    mov bh, 3
    mov al, 3
    call fill_screen


loop2:

    mov ah, 5
    mov al, 0
    int 0x10

    ;call sleepf

    ;mov ah, 5
    ;mov al, 1
    ;int 0x10

    ;call sleepf

    ;mov ah, 5
    ;mov al, 2
    ;int 0x10

    ;call sleepf

    ;mov ah, 5
    ;mov al, 3
    ;int 0x10

    ;call sleepf

    jmp loop2

fill_screen:
    push bp
    mov  bp, sp
    push ax
    push bx

    mov ah, 0x0c
    mov cx, 0
    mov dx, 0
    mov  si, 320
    mov  di, 220

loop0:
    loop1:
        int 0x10
        dec si
        inc cx
        cmp si, 0
        jg  loop1
    mov si, 320
    dec di
    inc dx
    mov cx, 0
    cmp di, 0
    jg  loop0

    pop bx
    pop ax
    pop bp
    ret

sleepf:
    push bp
    mov  bp, sp
    push ax
    push cx
    push dx
    push bx

    mov ah, 0
    int 0x1a
    mov di, dx
    add di, 0xa

loop3:
    int 0x1a
    cmp dx, di
    jl loop3

    pop bx
    pop dx
    pop cx
    pop ax
    pop bp
    ret

bresenham:

    push bp
    mov  bp, sp
    push ax
    push bx

    movzx si, ah - al
    movzx di, bh - bl
    

    pop bx
    pop ax
    pop bp
    ret    

section .data

    vd dw 0