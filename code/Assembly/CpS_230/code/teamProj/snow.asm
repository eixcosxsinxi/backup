;nasm -f bin snow.asm -o snow.com

bits 16

org 0x100

section .text 

start:
    mov ah, 0
    mov al, 0xd
    int 0x10        ;set video mode to VGA

    mov bh, 4
    mov al, 0
    call fill_screen

    mov al, 4
    mov dx, 0xa
    mov cx, 0xa
    mov bh, 4
    call draw_array

    mov ah, 5
    mov al, 4
    int 0x10

loop2:
    mov ah, 01h
    int 16h
    jz  end_keys
    cmp al, 'w'
    je  up_arrow
    cmp al, 's'
    je  down_arrow
    cmp al, 'a'
    je  left_arrow
    cmp al, 'd'
    je  right_arrow
    cmp al, 'e'
    je  inc_color
    cmp al, 'q'
    je  dec_color
    jmp end_keys

inc_color:
    mov al, [color]
    cmp al, 0xf
    je  .one
    inc al
    mov [color], al
    jmp end_keys
.one:
    mov al, 1
    mov [color], al
    jmp end_keys

dec_color:
    mov al, [color]
    cmp al, 0x1
    je  .one
    dec al
    mov [color], al
    jmp end_keys
.one:
    mov al, 0xf
    mov [color], al
    jmp end_keys

up_arrow:
    mov dx, [snoy]
    sub dx, 3
    mov [snoy], dx
    jmp end_keys
down_arrow:
    mov dx, [snoy]
    add dx, 3
    mov [snoy], dx
    jmp end_keys
left_arrow:
    sub cx, 3
    mov [snox], cx
    jmp end_keys
right_arrow:
    add cx, 3
    mov [snox], cx
    jmp end_keys

end_keys:

    push ax                 
.more:
    mov ah, 01h             
    int 16h                 
    jz .done                

    mov ah, 00h             
    int 16h                 
    jmp .more
.done:
    pop ax

    push dx
    pop dx
    mov  bh, 4
    mov cx, [snox]
    mov dx, [snoy]
    call draw_array

    jmp loop2


draw_array:
    push    bp
    mov     bp, sp
    push    ax
    push    bx

    mov     ah, 0x0c
    mov     al, [color]
    mov     si, 6
    mov     di, 6

    mov     [scx], cx
    mov     [ssi], si

loop0s:
    loop1s:
        mov     ah, 0x0c
        int 0x10
        dec si
        inc cx
        cmp si, 0
        jg  loop1s
    mov si, [ssi]
    dec di
    inc dx
    mov cx, [scx]
    cmp di, 0
    jg  loop0s

    pop bx
    pop ax
    pop bp
    ret


fill_screen:
    push bp
    mov  bp, sp
    push ax
    push bx

    mov ah, 0x0c
    mov cx, 0
    mov dx, 0
    mov  si, 320
    mov  di, 200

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
    add di, 0x1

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

    

section .data
    snox dw 0xa
    snoy dw 0xa
    scx dw  0
    ssi dw  0
    color   dw  0
    pac_man0 db 0, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0
    pac_manb db 0, 0, 0xe, 0xe, 0xe, 0xe, 0, 0, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0xf, 0xf, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xf, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0, 0, 0xe, 0xe, 0xe, 0xe, 0, 0
    pac_blac times 64 db 0