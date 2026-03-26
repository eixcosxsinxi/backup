;Final Project CPS230 - 12/10/2025
;Timothy Cook and Wesley Boudreau
;run with 'nasm -f bin kernel.asm -o kernel.com'

bits	16						; 16 bit mode for BIOS

org			0x0100			; to test on dosbox-x (bootloader won't work)
;org			0x0000				; to test on qemu (for bootloader and floppy.img)

IVT8_OFFSET_SLOT	equ	4 * 8			; Each IVT entry is 4 bytes; this is the 8th
IVT8_SEGMENT_SLOT	equ	IVT8_OFFSET_SLOT + 2	; Segment after Offset

MAX_TASKS			equ 16
MAX_PROGRAMS		equ 10
STACK_SIZE			equ 512

section	.text

start:
	call	init_memory

	mov		dx, success_msg
	call	puts

	mov		ax, cs
	mov		ds, ax
	mov		es, ax

	; Set ES=0x0000 (segment of IVT)
	push	es
	mov		ax, 0x0000
	mov		es, ax
	
	; 0. disable interrupts (so we can't be...INTERRUPTED...)
	cli
	; 1. save current INT 8 handler address (segment:offset) into ivt8_offset and ivt8_segment
	mov		ax, [es:IVT8_OFFSET_SLOT]
	mov		[ivt8_off], ax
	mov		ax, [es:IVT8_SEGMENT_SLOT]
	mov		[ivt8_seg], ax
	; 2. set new INT 8 handler address (OUR code's segment:offset)
	mov		ax, p_yield
	mov		[es:IVT8_OFFSET_SLOT], ax
	mov		ax, cs
	mov		[es:IVT8_SEGMENT_SLOT], ax
	; 3. reenable interrupts (GO!)
	sti
	pop		es

	; call stack init function
	call	init
	; call first task (shell) which will call other tasks
	call	shell

; each init will give each task a section of stack
; and place starting values into each stack
init_0:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*0], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 0*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*0], ax				; move into task0's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*0]	; move to task0's stack

	push	task0				; load the starting label for task0 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*0], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_1:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*1], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 1*STACK_SIZE 		; make room for next stack
	add		ax, 1024
	mov		[sp_n + 2*1], ax				; move into task1's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*1]	; move to task1's stack

	push	task1				; load the starting label for task1 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*1], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_2:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*2], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 2*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*2], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*2]	; move to task2's stack

	push	task2				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*2], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_3:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*3], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 3*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*3], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*3]	; move to task2's stack

	push	task3				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*3], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_4:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*4], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 4*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*4], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*4]	; move to task2's stack

	push	task4				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*4], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_5:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*5], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 5*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*5], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*5]	; move to task2's stack

	push	task5				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*5], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_6:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*6], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 6*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*2], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*6]	; move to task2's stack

	push	task6				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*6], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_7:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*7], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 7*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*7], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*7]	; move to task2's stack

	push	task7				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*7], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_8:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*8], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 8*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*8], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*8]	; move to task2's stack

	push	task8				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*8], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_9:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*9], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 9*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*9], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*9]	; move to task2's stack

	push	task9				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*9], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_10:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*10], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 10*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	mov		[sp_n + 2*10], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*10]	; move to task2's stack

	push	task10				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*10], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init_shell:
	push	ax
	push	bx

	; set not-dead
	mov		[alive + 2*3], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		bx, sp

	; set where each task's stack starts ;
	mov		ax, stack_n + 3*STACK_SIZE 		; make room for next stack
	add		ax, 1024
	mov		[sp_n + 2*3], ax				; move into task2's sp

	; place return addresses ;
	mov		sp, [sp_n + 2*3]	; move to task3's stack

	push	shell				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	mov		[sp_n + 2*3], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, bx

	pop		bx
	pop		ax
	ret

init:
	;call	init_0
	;call	init_1
	;call	init_2
	call	init_shell
	ret

; yield will pause a first task by saving all registers for that task 
; and start second task by loading all registers for that task
yield:
	.pushes:
		; save current stack frame

		pusha		; push general registers
		pushf		; push flags

		push	ds	; push data segment register
		push	es	; push extra segment register

		.switch_task:
			xor		ax, ax
			mov		al, [task_n]
			mov		di, ax
			add		di, di
			mov		[sp_n + di], sp			; save current task's return address

			inc		byte [task_n]
			.find_next:

				.lp0_cnd:
					.if0_cnd:
						cmp		byte [task_n], MAX_TASKS
						jae		.if0_start
						jmp		.if0_end
					.if0_start:
						mov		byte [task_n], 0
					.if0_end:

					xor		ax, ax
					mov		al, [task_n]
					mov		di, ax
					add		di, di
					cmp		word [alive + di], 0
					je		.lp0_start
					jmp		.lp0_end
				.lp0_start:
					inc		byte [task_n]
					jmp		.lp0_cnd
				.lp0_end:

			xor		ax, ax
			mov		al, [task_n]
			mov		si, ax
			add		si, si
			mov		sp, [sp_n + si]

			jmp		.pops

	.pops:
		;load next stack frame
		pop		es	; pop extra segment register
		pop		ds	; pop data segment register

		popf
		popa

	ret

; this is the preemptive yield function
p_yield:

	pushf
	call	far [cs:ivt8_off]	; Use CS as the segment here, since who knows what DS is now
	call	yield
	iret

task0:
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

	call	init_1		;start up the ghost!!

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
    mov [bx + si], byte 0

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
    mov [bx + si], byte 0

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
    mov [bx + si], byte 0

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
    mov [bx + si], byte 0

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

task1:			;task1 runs the ghost
.loop2:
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
    je  .gup
    cmp dx, 1
    je  .gdown
    cmp dx, 2
    je  .gleft
    cmp dx, 3
    je .gright
    inc dword [ghostd]
    jmp .end_move

.gleft:
    mov     ax, [ghost_idx]
    push    ax
    dec     ax
    mov [ghost_idx], ax
    mov [ghostd], dword 2
    jmp .end_move

.gright:
    mov     ax, [ghost_idx]
    push    ax
    inc     ax
    mov [ghost_idx], ax
    mov [ghostd], dword 3
    jmp .end_move
    
.gup:
    mov     ax, [ghost_idx]
    push    ax
    sub ax, 28
    mov [ghost_idx], ax
    mov [ghostd], dword 0
    jmp .end_move

.gdown:
    mov     ax, [ghost_idx]
    push    ax
    add ax, 28
    mov [ghost_idx], ax
    mov [ghostd], dword 1
    jmp .end_move

.end_move:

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

    mov cx, [ghostx]
    mov dx, [ghosty]
    add cx, 0xa

    xor di, di
    xor si, si
    mov bx, ghost_p
    .loopgg:
        push    cx
        xor ax, ax
        .loopggs:    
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
            jl  .loopggs
        inc di
        inc dx
        pop cx
        cmp di, 6
        jl  .loopgg    

    call    sleepf
    jmp .loop2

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
	

;task2 will load a program from the disk to memory and start it.
task2:
	; TODO: make sure no other programs are running and also pause shell
	push	ax
	jmp		.arr_lp_end

	mov		ax, MAX_TASKS		; ax will be task counter
	.arr_lp_cnd:
		cmp		ax, 0
		je		.arr_lp_end
	.arr_lp_start:
		.if_a_cnd:
			mov		di, ax
			add		di, di		; multiply by 2 by adding to itself
			cmp		[alive + di], dword 1
			je		.if_a_do
			jmp		.if_a_end
		.if_a_do:
			mov		ah, 0x0f
			int		0x10
			mov		dx, running
			call	puts
			jmp		.idle
		.if_a_end:
		dec		ax
		jmp		.arr_lp_cnd
	.arr_lp_end:

	pop		ax
	; TODO: prompt for program name
	; TODO: load file from disk to memory (call find_file returns segment to ax or error)
	; this will require a filesystem likely fat12 because that is what dosbox-x uses

	; read entry point from file header (make sure all files have this header)
	;mov		cs, [es:0]			; first 2 bytes = entry offset
	;mov		dx, es				; DX = segment (for dynamic_init)

	; TODO: call dynamic_init
	; mov		ax, [task_count]
	; cmp		ax, MAX_TASKS
	; jmp		.too_many_tasks

	; call		dynamic_init
	; inc		byte [task_count]
	; TODO: start shell task again
	jmp		.end_idle

	.error:
		jmp		.end_idle

	.idle:
		mov		ax, 5535
		.lp0:
			cmp		ax, 0
			je		.lp_end
			jmp		.lp_do
		.lp_do:
			dec		ax
			jmp		.lp0
		.lp_end:

		mov		ah, 0x0f
		int		0x10
		mov		dx, spaces
		call	puts

	.end_idle:
		mov		[alive + 2*2], dword 0
		.lp1:
			jmp	.lp1

;tasks 3 and 4 will load a real-mode compiled C file probably grok
task3:

task4:

task5:

task6:

task7:

task8:

task9:

task10:

shell: ; TODO: make shell display console like prompt. Make needShellGone variable that turns shell off when running
	.idle:
		mov		ah, 0x00
		int		0x16
		jz		.idle

		.if_cmp:
			cmp 	al, 27      ; ESC key
			je		.end
		.else_1:
			cmp		al, 48		; '0' key
			je		.task0
		.else_2:
			cmp		al, 49		; '1' key
			je		.task1
		.else_3:
			cmp		al, 50		; '2' key
			je		.task2
		.else:
			jmp		.idle

	.end:
		cli
	
		mov		ax, [ivt8_off]
		mov		[es:IVT8_OFFSET_SLOT], ax
		mov		ax, [ivt8_seg]
		mov		[es:IVT8_SEGMENT_SLOT], ax

		sti
	
		; Quit to DOS, cleanly
		mov	ah, 0x4c
		mov	al, 0
		int	0x21

	.task0:
		call	init_0
		jmp		.idle

	.task1:
		call	init_1
		jmp		.idle

	.task2:
		call	init_2
		jmp		.idle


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

; find_file: Load a file from a FAT12 filesystem
; Input: SI = pointer to filename (e.g., "HELLO.BIN" as regular string)
; Output: ES = segment where file loaded (0x2000)
;         CF = clear on success, set on error
find_file:
	push	bx
	push	cx
	push	dx
	push	si
	push	di
	
	; Convert filename to FAT12 format (8.3 -> "NAME    EXT" 8 bytes, 3 bytes)
	mov		di, FAT_buffer
	call	conv_to_FAT

	; Load root directory to 0x1000:0
	mov		ax, 0x1000
	mov		es, ax
	xor		bx, bx

	; Read root directory (starts at sector 19, 14 sectors)
	mov		ah, 0x02		; int 13h, offset 0x02
	mov		al, 1;4			; go for 14 sectors
	;xor		ch, ch			; cylinder 0
	mov		ch, 0
	mov		cl, 2;1			; start sector 1
	mov		dh, 1;0			; head 0
	mov		dl, 0x01		; drive A: first floppy drive
	int		0x13			; BIOS read
	jc		.error

	; Search for file in root directory
	mov		cx, 224			; MAX 224 entries
	xor		di, di			; use now as pointer inside of directory

	.search_entry:
		; Check if entry is empty (first byte = 0x00)
		cmp		byte [es:di], 0x00
		je		.not_found

		; Check if entry is deleted (first byte = 0xE5)
		cmp		byte [es:di], 0xe5
		je		.next_entry

		; Compare filename (11 bytes)
		push	cx
		push	si
		push	di

		push ds

		push ax
		mov ax, cs              ; or whatever segment FAT_buffer is in
		mov ds, ax
		pop ax

		; Compare each bit of [es:di] entry with stored FAT_buffer
		mov si, FAT_buffer
		mov cx, 11
		repe cmpsb

		pop ds

		pop		di
		pop		si
		pop		cx
		je		.file_found

	.next_entry:
		add		di, 32
		dec		cx
		jnz		.search_entry		; jmp if we haven't reached the last entry (cx != 0)
		jmp		.not_found			; cx = 0 and no file was found

	.not_found:
		mov		dx, debug
		call	puts

		jmp		.error
	
	.file_found:
		; Get starting cluster (at offset 26 in directory entry)
		mov		ax, [es:di + 26]

		; Allocate memory for this program
		push	ax
		call	allocate_memory
		test	ax, ax
		jz		.error					; AX = 0 means no memory
		mov		bx, ax					; BX = allocated segment
		pop		ax						; AX = starting cluster
		
		; Read file cluster by cluster
		mov		es, bx				; es is destination segment
		xor		bx, bx				; bx is destination offset
		call	read_clusters
		jc		.error

		clc							; make sure carry flag is not set for no error
		jmp		.done

	.error:
; Print error code from AH
    push ax
    mov ah, 0x0E
    mov al, 'E'
    int 0x10
    mov al, ':'
    int 0x10
    pop ax
    
    ; Print AH (error code) as hex
    push ax
    mov al, ah
    call print_hex_byte  ; use the hex printer from earlier
    pop ax
    
    ; Hang here so we can see it
.hang:
    hlt
    jmp .hang
		stc							; set carry flag for error
		jmp		.done

	.done:
		pop		di
		pop		si
		pop		dx
		pop		cx
		pop		bx

		ret

; Add this helper function somewhere:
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

print_hex_word:
    ; Print AX as 4 hex digits
    push ax
    
    ; Print high byte (AH)
    mov al, ah
    call print_hex_byte
    
    ; Print low byte (AL)
    pop ax
    push ax
    call print_hex_byte
    
    pop ax
    ret



; allocate_memory - Simple sequential allocator
; Input: None (allocates a fixed chunk, e.g., 8KB per task)
; Output: AX = segment address (0 if no memory)
; Destroys: Nothing
allocate_memory:
    push    bx
    push    dx

	; Print the value
    call print_hex_word
    
    ; Check if we're out of memory (before 640KB conventional memory limit)
    ; 640KB = 0xA0000 bytes = 0xA000 segment
    cmp     ax, 0xA000
    jae     .no_memory

	; Print 'OK' if we passed the check
    mov ah, 0x0E
    mov al, 'O'
    int 0x10
    mov al, 'K'
    int 0x10
    
    ; Reserve 8KB (512 paragraphs) for this task
    ; 8KB = 8192 bytes = 512 paragraphs (each paragraph = 16 bytes)
    mov     dx, ax
    add     dx, 512             ; Add 8KB in paragraphs
    mov     [next_alloc_segment], dx
    
    ; Return allocated segment in AX
    jmp     .done

	.no_memory:
	mov ah, 0x0E
    mov al, 'X'         ; X for no memory
    int 0x10
    	xor     ax, ax			; Return 0 on failure

	.done:
    	pop     dx
    	pop     bx
    	ret

init_memory:
    push ax
    mov ax, 0x5000      ; Safe starting point
    mov [next_alloc_segment], ax
    pop ax
    ret

    ;push    ax
    ;push    bx
    
    ; Calculate where kernel ends
    ; Kernel starts at 0x0800, kernel_end is the end label
    ;mov     ax, kernel_end
    ;add     ax, 15              ; Round up to next paragraph
    ;shr     ax, 4               ; Convert to paragraphs
    ;add     ax, 0x0800          ; Add kernel start segment
    
    ; Add some padding (e.g., 1KB = 64 paragraphs) for safety
    ;add     ax, 64
    
    ;mov     [next_alloc_segment], ax

    ;pop     bx
    ;pop     ax
    ;ret

; Read file clusters from FAT12
; Input: AX = starting cluster number
;        ES:BX = destination buffer (0x2000:0)
; Output: CF set on error
read_clusters:
	push	ax
	push	bx
	push	cx
	push	dx
    
	.read_cluster:
		; Convert cluster to sector
		; Formula: sector = 33 + (cluster - 2)
		push	ax
		sub		ax, 2
		add		ax, 33

		; Read one sector (cluster = 512 bytes on floppy)
		mov		cl, al          ; sector number
		mov		ah, 0x02        ; BIOS read
		mov		al, 1           ; 1 sector
		mov		ch, 0           ; cylinder
		mov		dh, 0           ; head
		mov		dl, 0x00        ; drive
		push	bx
		int		0x13
		pop		bx
		pop		ax
		jc		.read_error

		; Move to next cluster in buffer
		add		bx, 512
		
		; Get next cluster from FAT
		push	bx
		call	get_next_cluster
		pop		bx
		
		; Check if end of file (0xFF8 - 0xFFF in FAT12)
		cmp		ax, 0xFF8
		jge		.done_reading
		
		; Check for bad cluster (0xFF7)
		cmp		ax, 0xFF7
		je		.read_error
		
		jmp		.read_cluster
    
	.done_reading:
		clc
		jmp		.read_done
    
	.read_error:
		stc
		jmp		.read_done
    
	.read_done:
		pop		dx
		pop		cx
		pop		bx
		pop		ax
		ret

; Get next cluster from FAT table
; Input: AX = current cluster number
; Output: AX = next cluster number
get_next_cluster:
	push	bx
	push	cx
	push	dx
	push	es
    
	; Load FAT sector (starts at sector 1)
	; Each cluster entry is 12 bits (1.5 bytes)
    
	; Calculate FAT offset: offset = cluster * 1.5 = cluster + (cluster / 2)
	mov		bx, ax
	shr		bx, 1           ; BX = cluster / 2
	add		bx, ax          ; BX = cluster + cluster/2 = cluster * 1.5
    
	; Calculate which FAT sector: sector = 1 + (offset / 512)
	mov		dx, bx
	shr		dx, 9           ; DX = offset / 512
	inc		dx              ; sector = 1 + (offset / 512)
    
	; Calculate offset within sector: offset % 512
	and		bx, 0x1FF       ; BX = offset % 512
    
	; Load FAT sector to 0x0500:0 (temporary location)
	push	ax
	mov		ax, 0x0500
	mov		es, ax
	xor		bx, bx
	mov		cl, dl          ; sector number
	mov		ah, 0x02
	mov		al, 2           ; read 2 sectors to be safe
	mov		ch, 0
	mov		dh, 0
	mov		dl, 0x00
	int		0x13
	pop		ax
    
	; Calculate offset again for reading
	mov		bx, ax
	shr		bx, 1
	add		bx, ax
	and		bx, 0x1FF
    
	; Read 12-bit value
	mov		dx, [es:bx]     ; read 16 bits
    
	; Check if cluster is even or odd
	test	ax, 1
	jz		.even_cluster
    
	.odd_cluster:
		; Odd cluster: take high 12 bits
		shr		dx, 4
		jmp		.done_fat
    
	.even_cluster:
		; Even cluster: take low 12 bits
		and		dx, 0x0FFF
    
	.done_fat:
		mov		ax, dx
		
		pop		es
		pop		dx
		pop		cx
		pop		bx
		ret

; Convert "HELLO.BIN" to "HELLO   BIN"
; Input: SI = source string
; Output: DI = destination buffer (fat_filename_buffer)
conv_to_FAT:
	push	ax
	push	cx
	push	si
	push	di
    
	; Clear buffer with spaces
	mov		cx, 11
	mov		al, ' '
	rep		stosb ; TODO: replace
    
	; Reset DI to start of buffer
	mov		di, FAT_buffer
    
	; Copy filename (up to 8 chars or '.')
	mov		cx, 8
	.copy_name:
		lodsb ; TODO: replace
		cmp		al, 0           ; null terminator?
		je		.done_convert
		cmp		al, '.'         ; extension separator?
		je		.copy_ext
		stosb ; TODO: replace
		loop	.copy_name ; TODO: replace
    
	; Skip to extension if filename was 8+ chars
	.skip_to_dot:
		lodsb ; TODO: replace
		cmp		al, 0
		je		.done_convert
		cmp		al, '.'
		jne		.skip_to_dot
    
	.copy_ext:
		; Copy extension (3 chars)
		mov		di, FAT_buffer + 8
		mov		cx, 3
		.copy_ext_loop:
			lodsb ; TODO: replace
			cmp		al, 0
			je		.done_convert
			cmp		al, '.'
			je		.copy_ext_loop   ; skip extra dots
			stosb ; TODO: replace
			loop		.copy_ext_loop ; TODO: replace
    
	.done_convert:
		pop		di
		pop		si
		pop		cx
		pop		ax
		ret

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

section	.data
	success_msg	db "Successfully booted KerbyOS!", 10, 13, 0

	ivt8_off	dw 0
	ivt8_seg	dw 0

	sp_n:		times MAX_TASKS dw 0	; array of stack pointers
	alive:		times MAX_TASKS dw 0	; array of isAlive indicators

	running:	db "There are tasks running. ", 13, 0
	spaces:		db "                         ", 10, 13, 0
	filename:	db "HELLO.BIN"
	debug:		db "not empt or del", 10, 13, 0

	task_n		db 0					; current task

	FAT_buffer:	times 11 db ' '

    scx dw  0	;save cx
    ssi dw  0	;save si
    index dw 0	;index position in array of colors
    array dw 0	;array of colors

	ghost_p db  0, 5, 5, 5, 5, 0, 5, 0xf, 5, 5, 0xf, 5, 5, 0, 5, 5, 0, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 0, 5, 5, 0, 5

    ghost_idx   dw  350
    ghostx  dw  84
    ghosty  dw  72
    ghostd  dw  2
    IMPORTANT_MEM_BUFF  dw  0, 0, 0, 0

	pacx dw 6	;pacman's x position
    pacy dw 6	;pacman's y position
    counter dw  0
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
    bitmaze db  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0	;bitmask for all possible ghost moves.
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

section .bss
	stack_n: times MAX_TASKS resb STACK_SIZE

next_alloc_segment: resw 1	; Next available segment (initialized by init_memory)
kernel_end:
