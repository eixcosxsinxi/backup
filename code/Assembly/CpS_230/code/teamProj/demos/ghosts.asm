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

    xor     ax, ax
    push    ax

loop2:
    pop ax
    inc ax
    cmp ax, 6
    jne move
    xor ax, ax
    push ax

    mov ax, [pacx]          ;put pacman's x coordinate into ax
    mov bx, [ghostx]        ;mov the ghost's x coord into bx
    cmp bx, ax              ;check how far away pacman is (is pacman behind us?)
    jl  .chl                ;if so, go ahead and move left
    jg  .chr                ;if not, move right
    je  .chy

.chl:
    mov ax, [pacy]
    mov bx, [ghosty]
    cmp ax, bx
    jl  .chul
    je  .chlu
    jg  .chdl

    .chul:
        mov [ghostd], dword 4
        jmp move
    .chlu:
        mov [ghostd], dword 44
        jmp move
    .chdl:
        mov [ghostd], dword 2
        jmp move

.chr:
    mov ax, [pacy]
    mov bx, [ghosty]
    cmp ax, bx
    jl  .chur
    je  .chru
    jg  .chdr

    .chur:
        mov [ghostd], dword 6
        jmp move
    .chru:
        mov [ghostd], dword 66
        jmp move
    .chdr:
        mov [ghostd], dword 0
        jmp move

.chy:
    mov ax, [pacy]
    mov bx, [ghosty]
    cmp ax, bx
    jl  .chul
    jg  .chdr

move:
    push ax
    mov ax, [ghostd]
    cmp ax, 0
    je  .dr
    cmp ax, 2
    je  .dl
    cmp ax, 4
    je  .ul
    cmp ax, 6
    je  .ur
    cmp ax, 66
    je  .ru
    cmp ax, 44
    je  .lu

.dl:
    call    .down
    call    .left
    call    .right

.dr:
    call    .down
    call    .right
    call    .left

.ul:
    call    .up
    call    .right
    call    .left

.ur:
    call    .up
    call    .right
    call    .left

.ru:
    call    .right
    call    .up
    call    .down

.lu:
    call    .left
    call    .up
    call    .down


.left:
    push    bp
    mov     bp, sp
    mov si, [ghost_idx]
    mov bx, maze
    dec si      ;check behind the ghost
    mov al, [bx + si]
    cmp al, 2
    je  .lend
    mov [ghost_idx], si 
    add sp, 2
    jmp end_move
.lend:
    pop     bp
    ret

.right:
    push    bp
    mov     bp, sp
    mov si, [ghost_idx]
    mov bx, maze
    inc si      ;check the right
    mov al, [bx + si]
    cmp al, 2
    je  .rend
    mov [ghost_idx], si
    add sp, 2
    jmp end_move
.rend:
    pop     bp
    ret
    
.up:
    push    bp
    mov     bp, sp
    mov bx, maze
    mov si, [ghost_idx]
    sub si, 28          ;check above the ghost
    mov al, [bx + si]
    cmp al, 2
    je  .uend
    mov [ghost_idx], si
    add sp, 2
    jmp end_move
.uend:
    pop     bp
    ret

.down:
    mov bx, maze
    mov si, [ghost_idx]
    add si, 28          ;check below the ghost
    mov al, [bx + si]
    cmp al, 2
    je  .dend
    mov [ghost_idx], si
    add sp, 2
    jmp end_move
.dend:
    pop     bp
    ret

end_move:

mov cx, [ghostx]
mov dx, [ghosty]
add cx, 0xa

xor di, di
xor si, si
mov bx, pac_blac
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

    index dw 0
    array dw 0
    ghost_p db  0, 5, 5, 5, 5, 0, 5, 0xf, 5, 5, 0xf, 5, 5, 0, 5, 5, 0, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 0, 5, 5, 0, 5
    pac_blac times 64 db 0
    maz_whit times 64 db 0xf
    maz_pt   db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xf, 0xf, 0, 0, 0, 0, 0xf, 0xf, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

    ghost_idx   dw  29
    pac_idx dw  462
    ghostx  dw  6
    ghosty  dw  6
    ghostd  dw  44

    maze_idx    dw  0

    maze    db  2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 0, 2, 2, 0, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 0, 2, 2, 0, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 0, 0, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 0, 2, 2, 2, 2, 2, 2, 2, 2, 0, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2
    ;maze    times 868 db 0  ;'2D' array of tiles. 28w x 31h