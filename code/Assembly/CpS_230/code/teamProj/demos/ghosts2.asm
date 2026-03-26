;nasm -f bin ghosts.asm -o ghosts.com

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

loop2:
    mov ax, [ghostd]
    cmp ax, 0
    je  .mov_up
    cmp ax, 1
    je  .mov_down
    cmp ax, 2
    je  .mov_left
    cmp ax, 3
    je  .mov_right

.mov_up:
    mov bx, bitmaze         ;the ghost checks which moves are legal by consulting the bitmaze bitmap
    mov si, [ghost_idx]     ;the bitmaze bitmap contains a 4-bit value specifying the legal moves
    mov al, [si + bx]
    and al, 1101b           ;get the bitmaze value and eliminate any options to go down
    jmp     .TESTS


.mov_down:
    mov bx, bitmaze         ;the ghost checks which moves are legal by consulting the bitmaze bitmap
    mov si, [ghost_idx]     ;the bitmaze bitmap contains a 4-bit value specifying the legal moves
    mov al, [si + bx]
    and al, 0111b           ;get the bitmaze value and eliminate any options to go up
    jmp     .TESTS

    
.mov_left:
    mov bx, bitmaze         ;the ghost checks which moves are legal by consulting the bitmaze bitmap
    mov si, [ghost_idx]     ;the bitmaze bitmap contains a 4-bit value specifying the legal moves
    mov al, [si + bx]
    and al, 1011b           ;get the bitmaze value and eliminate any options to go right
    jmp     .TESTS

    
.mov_right:
    mov bx, bitmaze         ;the ghost checks which moves are legal by consulting the bitmaze bitmap
    mov si, [ghost_idx]     ;the bitmaze bitmap contains a 4-bit value specifying the legal moves
    mov al, [si + bx]
    and al, 1110b           ;get the bitmaze value and eliminate any options to go left
    jmp     .TESTS


.TESTS:
    mov     bx, 4096

    test    al, 1000b       ;check how short the distance up is if applicable
    jz      .no_up
    mov     cx, [ghost_idx]
    sub     cx, 28
    call    get_min
    mov     bx, cx
    mov     dx, 0
.no_up:
    test    al, 0010b       ;check how short the distance down is if applicable
    jz      .no_down
    mov     cx, [ghost_idx]
    add     cx, 28
    call    get_min
    cmp     cx, bx
    jg      .no_down
    mov     bx, cx
    mov     dx, 1
.no_down:
    test    al, 0100b       ;check how short the distance right is if applicable
    jz      .no_right
    mov     cx, [ghost_idx]
    inc     cx
    call    get_min
    cmp     cx, bx
    jg      .no_right
    mov     bx, cx
    mov     dx, 3
.no_right:
    test    al, 0001b
    jz      .move
    mov     cx, [ghost_idx]
    dec     cx
    call    get_min
    cmp     cx, bx
    jg      .move
    mov     bx, cx
    mov     dx, 2
    jmp     .move
   
.move:
    cmp dx, 0
    je  gup
    cmp dx, 1
    je  gdown
    cmp dx, 2
    je  gleft
    cmp dx, 3
    je gright
    inc dword [ghostd]
    jmp end_move

gleft:
    mov     ax, [ghost_idx]
    push    ax
    dec     ax
    mov [ghost_idx], ax
    mov [ghostd], dword 2
    jmp end_move

gright:
    mov     ax, [ghost_idx]
    push    ax
    inc     ax
    mov [ghost_idx], ax
    mov [ghostd], dword 3
    jmp end_move
    
gup:
    mov     ax, [ghost_idx]
    push    ax
    sub ax, 28
    mov [ghost_idx], ax
    mov [ghostd], dword 0
    jmp end_move

gdown:
    mov     ax, [ghost_idx]
    push    ax
    add ax, 28
    mov [ghost_idx], ax
    mov [ghostd], dword 1
    jmp end_move

end_move:

mov cx, [ghostx]
mov dx, [ghosty]
add cx, 0xa
xor di, di

lea     bx, maze
pop     si
mov     al, [bx + si]
cmp     al, 0
je      .black
mov bx, maz_pt
xor si, si
jmp     .loop0s

.black:
    mov bx, pac_blac
    xor si, si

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
        cmp ax, 6
        jl  .loop1s
    inc di
    inc dx
    pop cx
    cmp di, 6
    jl  .loop0s

    xor dx, dx
    mov ax, [ghost_idx]
    mov bx, 28
    div bx
    mov bx, 6
    mul bx
    mov [ghosty], ax
    mov ax, [ghost_idx]
    mov bx, 28
    div bx
    mov ax, dx
    mov bx, 6
    mul bx
    mov [ghostx], ax

graphics_gp:

    mov cx, [ghostx]
    mov dx, [ghosty]
    add cx, 0xa

    xor di, di
    xor si, si
    mov bx, ghost_p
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
            cmp ax, 6
            jl  .loop1s
        inc di
        inc dx
        pop cx
        cmp di, 6
        jl  .loop0s    

    call    sleepf
    inc     dword   [pac_idx]
    mov     ax, [pac_idx]
    cmp     ax, 868
    jl      loop2
    mov [pac_idx], dword 0

    jmp loop2

;get min : input cx - tile location
;output cx : distance between that tile and pacman
get_min:
    push    bp
    mov     bp, sp
    push    ax

    mov ax, [pac_idx]       ;put pacman's index/location into ax
    sub cx, ax              ;check how far away pacman is
    jns .pos
    neg cx
.pos:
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
    jmp     .blank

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
    add di, 0x2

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

    index dw 0
    array dw 0
    ghost_p db  0, 5, 5, 5, 5, 0, 5, 0xf, 5, 5, 0xf, 5, 5, 0, 5, 5, 0, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 0, 5, 5, 0, 5
    pac_blac times 64 db 0
    maz_whit times 64 db 0xf
    maz_pt   db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xf, 0xf, 0, 0, 0, 0, 0xf, 0xf, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

    ghost_idx   dw  350
    pac_idx dw  30
    ghostx  dw  84
    ghosty  dw  72
    ghostd  dw  2
    IMPORTANT_MEM_BUFF  dw  0, 0, 0, 0
    

    maze_idx    dw  0

    maze    db  2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 0, 2, 2, 0, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 0, 2, 2, 0, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 0, 0, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2
    ;maze    times 868 db 0  ;'2D' array of tiles. 28w x 31h
    bitmaze db  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
db  0, 6, 5, 5, 5, 5, 7, 5, 5, 5, 5, 5, 3, 0, 0, 6, 5, 5, 5, 5, 5, 7, 5, 5, 5, 5, 3, 0
db  0, 10, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 10, 0
db  0, 10, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 10, 0
db  0, 10, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 10, 0
db  0, 14, 5, 5, 5, 5, 15, 5, 5, 7, 5, 5, 13, 5, 5, 13, 5, 5, 7, 5, 5, 15, 5, 5, 5, 5, 11, 0
db  0, 10, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 10, 0
db  0, 10, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 10, 0
db  0, 12, 5, 5, 5, 5, 11, 0, 0, 12, 5, 5, 3, 0, 0, 12, 5, 5, 9, 0, 0, 14, 5, 5, 5, 5, 9, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 6, 5, 5, 13, 7, 7, 13, 5, 5, 3, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 10, 10, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 6, 5, 9, 12, 5, 3, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  4, 5, 5, 5, 5, 5, 15, 5, 5, 11, 0, 10, 0, 0, 0, 0, 10, 0, 14, 5, 5, 15, 5, 5, 5, 5, 5, 1
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 12, 5, 5, 5, 5, 9, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 14, 5, 5, 5, 5, 5, 5, 5, 5, 11, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0
db  0, 6, 5, 5, 5, 5, 15, 5, 5, 13, 5, 5, 3, 0, 0, 6, 5, 5, 13, 5, 5, 15, 5, 5, 5, 5, 3, 0
db  0, 10, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 10, 0
db  0, 10, 0, 0, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 10, 0
db  0, 12, 5, 3, 0, 0, 14, 5, 5, 7, 5, 5, 13, 5, 5, 13, 5, 5, 7, 5, 5, 11, 0, 0, 6, 5, 9, 0
db  0, 0, 0, 10, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 10, 0, 0, 0
db  0, 0, 0, 10, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 10, 0, 0, 0
db  0, 6, 5, 13, 5, 5, 9, 0, 0, 12, 5, 5, 3, 0, 0, 6, 5, 5, 9, 0, 0, 12, 5, 5, 13, 5, 3, 0
db  0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0
db  0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0, 0, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 0
db  0, 12, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 13, 5, 5, 13, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 9, 0
db  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0