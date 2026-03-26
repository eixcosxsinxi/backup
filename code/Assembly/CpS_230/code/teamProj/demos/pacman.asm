;nasm -f bin pacman.asm -o pacman.com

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

    mov ah, 5
    mov al, 4
    int 0x10

    call    create_maze

    lea     dx, pac_manb
    mov     [array], dx
    mov     bh, 4
    mov     si, 6
    mov     di, 6
    mov     cx, [pacx]
    add     cx, 0xa
    mov     dx, [pacy]
    call    draw_array

loop2:
    
    mov ah, 01h
    int 16h
    jz  loop2
    cmp al, 'w'
    je  up_arrow
    cmp al, 's'
    je  down_arrow
    cmp al, 'a'
    je  left_arrow
    cmp al, 'd'
    je  right_arrow
    jmp end_key

up_arrow:
    mov si, [pac_idx]
    cmp si, 28
    jl  end_key
    mov bx, maze

    sub si, 28      ;check above pacman
    mov al, [bx + si]
    cmp al, 2
    je  end_key
    add [points], al
    mov [pac_idx], si

    jmp end_key

down_arrow:
    mov si, [pac_idx]
    cmp si, 840
    jg  end_key
    mov bx, maze

    add si, 28      ;check below pacman
    mov al, [bx + si]
    cmp al, 2
    je  end_key
    add [points], al
    mov [pac_idx], si

    jmp end_key

left_arrow:
    mov si, [pac_idx]
    cmp si, 0
    je  end_key
    mov bx, maze

    dec si      ;check behind pacman
    mov al, [bx + si]
    cmp al, 2
    je  end_key
    add [points], al
    mov [pac_idx], si

    jmp end_key

right_arrow:
    mov si, [pac_idx]
    cmp si, 868
    je  end_key
    mov bx, maze

    inc si      ;check in front of pacman
    mov al, [bx + si]
    cmp al, 2
    je  end_key
    add [points], al
    mov [pac_idx], si

    jmp end_key

end_key:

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

    ;mov     ax, [pac_idx]
    ;inc     ax
    ;mov     [pac_idx], ax

    lea     dx, pac_blac
    mov     [array], dx
    mov     bh, 4
    mov     si, 6
    mov     di, 6
    mov     cx, [pacx]
    add     cx, 0xa
    mov     dx, [pacy]
    call    draw_array

    call    graphics

    jmp loop2

graphics:
    push    bp
    mov     bp, sp
    push    ax
    push    dx

    xor dx, dx
    mov ax, [pac_idx]
    mov bx, 28
    div bx
    mov bx, 6
    mul bx
    mov [pacy], ax
    mov ax, [pac_idx]
    mov bx, 28
    div bx
    mov ax, dx
    mov bx, 6
    mul bx
    mov [pacx], ax

    jmp display_pac


display_pac:

    mov ax, [counter]
    inc ax
    mov [counter], ax
    shl ax, 15
    shr ax, 15
    cmp ax, 0
    je  .closed
    jmp .open

.closed:
    lea     dx, pac_manb
    mov     [array], dx
    jmp     .run

.open:
    lea     dx, pac_mano
    mov     [array], dx
    jmp     .run

.run:
    mov     bh, 4
    mov     si, 6
    mov     di, 6
    mov     cx, [pacx]
    add     cx, 0xa
    mov     dx, [pacy]
    call    draw_array

pac_end:
    pop     dx
    pop     ax
    pop     bp
    ret

create_maze:
    push    bp
    mov     bp, sp
    
maze_loop:
    lea     bx, maze
    mov     si, [maze_idx]

    mov     al, [bx + si]
    cmp     si, 868
    jg      create_maze_end

    cmp     al, 1
    je      .point
    cmp     al, 0
    jl      .blank
    cmp     al, 2
    je      .wall
    ;jmp     maze_loop

.point:
    lea     dx, maz_pt
    mov     [array], dx
    jmp     .check

.blank:
    lea     dx, pac_blac
    mov     [array], dx
    jmp     .check

.wall:
    lea     dx, maz_whit
    mov     [array], dx
    jmp     .check

.check:
    xor dx, dx
    mov ax, [maze_idx]
    mov bx, 28
    div bx
    mov bx, 6
    mul bx
    mov di, ax
    mov ax, [maze_idx]
    mov bx, 28
    div bx
    mov ax, dx
    mov bx, 6
    mul bx
    mov si, ax

draw:
    mov     bh, 4
    mov     cx, si
    add     cx, 0xa
    mov     dx, di
    mov     si, 6
    mov     di, 6
    call    draw_array

inc:
    mov     si, [maze_idx]
    inc     si
    mov     [maze_idx], si
    jmp     maze_loop

create_maze_end:
    pop     bp
    ret


draw_array:
    push    bp
    mov     bp, sp
    push    ax
    push    bx

    mov     ah, 0x0c

    mov     [scx], cx
    mov     [sdx], dx
    mov     [ssi], si
    mov     ax, 0
    mov     [index], ax

loop0s:
    loop1s:
        push bx
        push dx
        mov bx, [array]
        mov dx, [index]
        add bx, dx
        mov al, [bx]
        pop dx
        pop bx
        mov ah, 0xc
        int 0x10
        dec si
        inc cx
        mov ax, [index]
        inc ax
        mov [index], ax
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
    pacx dw 6
    pacy dw 6
    scx dw  0
    sdx dw  0
    ssi dw  0
    counter dw  0
    index dw 0
    array dw 0
    pac_man0 db 0, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0
    pac_manb db  0, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0
    pac_mano db   0, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0, 0, 0xe, 0xe, 0xe, 0, 0, 0, 0xe, 0xe, 0xe, 0, 0, 0, 0xe, 0xe, 0xe, 0xe, 0, 0, 0, 0xe, 0xe, 0xe, 0xe, 0
    pac_blac times 64 db 0
    maz_whit times 64 db 0xf
    maz_pt   db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xf, 0xf, 0, 0, 0, 0, 0xf, 0xf, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

    pac_idx dw  29
    points  db  0

    maze_idx    dw  0

    maze    db  2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 0, 2, 2, 0, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 0, 2, 2, 0, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 0, 0, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2
    ;maze    times 868 db 0  ;'2D' array of tiles. 28w x 31h