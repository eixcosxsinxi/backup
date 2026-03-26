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
	mov		ax, cs
	mov		ds, ax

	mov		es, ax

	call	init_memory

	mov		dx, success_msg
	call	puts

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

	mov		ax, ds
	mov		es, ax
	
	; call stack init function
	call	init
	; call first task (shell) which will call other tasks
	call	shell

; each init will give each task a section of stack
; and place starting values into each stack
init_0:
	inc		[task_count]
	push	ax
	push	bx
	push	cx

	;mov ax, [task_count]
    ;mov bx, ax
    ;shl bx, 1

	; set not-dead
	;mov		[alive + bx], dword 1
	mov		[alive + 2*0], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		cx, sp

	; set where each task's stack starts ;
	;shr		bx, 1
	;mov		ax, STACK_SIZE
	;mul		bx
	;add		ax, stack_n
	mov		ax, stack_n + 0*STACK_SIZE		; get current stack pointer
	;shl		bx, 1
	add		ax, 1024
	;mov		[sp_n + bx], ax				; move into task0's sp
	mov		[sp_n + 2*0], ax				; move into task0's sp

	; place return addresses ;
	;mov		sp, [sp_n + bx]	; move to task0's stack
	mov		sp, [sp_n + 2*0]	; move to task0's stack

	push	task0				; load the starting label for task0 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	;mov		[sp_n + bx], sp	; set new stack pointer
	mov		[sp_n + 2*0], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, cx

	pop		cx
	pop		bx
	pop		ax
	ret

init_1:
	inc		word [task_count]
	push	ax
	push	bx
	push	cx

	;mov ax, [task_count]
    ;mov bx, ax
    ;shl bx, 1

	; set not-dead
	;mov		[alive + bx], dword 1
	mov		[alive + 2*1], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		cx, sp

	; set where each task's stack starts ;
	;shr		bx, 1
	;mov		ax, STACK_SIZE
	;mul		bx
	;add		ax, stack_n
	mov		ax, stack_n + 1*STACK_SIZE 		; make room for next stack
	;shl		bx, 1
	add		ax, 1024
	;mov		[sp_n + bx], ax				; move into task1's sp
	mov		[sp_n + 2*1], ax				; move into task1's sp

	; place return addresses ;
	;mov		sp, [sp_n + bx]	; move to task1's stack
	mov		sp, [sp_n + 2*1]	; move to task1's stack

	push	task1				; load the starting label for task1 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	;mov		[sp_n + bx], sp	; set new stack pointer
	mov		[sp_n + 2*1], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, cx

	pop		cx
	pop		bx
	pop		ax
	ret

init_2:
	inc		[task_count]
	push	ax
	push	bx
	push	cx

	;mov ax, [task_count]
    ;mov bx, ax
    ;shl bx, 1

	; set not-dead
	;mov		[alive + bx], dword 1
	mov		[alive + 2*2], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		cx, sp

	; set where each task's stack starts ;
	;shr		bx, 1
	;mov		ax, STACK_SIZE
	;mul		bx
	;add		ax, stack_n
	;shl		bx, 1
	mov		ax, stack_n + 2*STACK_SIZE		; get current stack pointer
	add		ax, 1024
	;mov		[sp_n + bx], ax				; move into task2's sp
	mov		[sp_n + 2*2], ax				; move into task2's sp

	; place return addresses ;
	;mov		sp, [sp_n + bx]	; move to task2's stack
	mov		sp, [sp_n + 2*2]	; move to task2's stack

	push	task2				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	;mov		[sp_n + bx], sp	; set new stack pointer
	mov		[sp_n + 2*2], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, cx

	pop		cx
	pop		bx
	pop		ax
	ret

init_3:
	inc		[task_count]
	push	ax
	push	bx
	push	cx

	mov ax, [task_count]
    mov bx, ax
    shl bx, 1

	; set not-dead
	;mov		[alive + bx], dword 1
	mov		[alive + 2*3], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		cx, sp

	; set where each task's stack starts ;
	;shr		bx, 1
	;mov		ax, STACK_SIZE
	;mul		bx
	;add		ax, stack_n
	mov		ax, stack_n + 3*STACK_SIZE		; get current stack pointer
	;shl		bx, 1
	add		ax, 1024
	;mov		[sp_n + bx], ax				; move into task2's sp
	mov		[sp_n + 2*3], ax				; move into task2's sp

	; place return addresses ;
	;mov		sp, [sp_n + bx]	; move to task2's stack
	mov		sp, [sp_n + 2*3]	; move to task2's stack

	push	task3				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	;mov		[sp_n + bx], sp	; set new stack pointer
	mov		[sp_n + 2*3], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, cx

	pop		cx
	pop		bx
	pop		ax
	ret

init_4:
	inc		[task_count]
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
	inc		[task_count]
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
	inc		[task_count]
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
	inc		[task_count]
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
	inc		[task_count]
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
	inc		[task_count]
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
	inc		[task_count]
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

; ============================================================================
; DYNAMIC TASK INITIALIZATION - Complete Working Version
; ============================================================================

; ----------------------------------------------------------------------------
; dynamic_init: Initialize a dynamically loaded task
; Input: 
;   ES = segment where program is loaded
;   [task_count] = current task number to use
; Output: Task initialized and ready to run
; ----------------------------------------------------------------------------
dynamic_init:
	inc		[task_count]
    push    ax
    push    bx
    push    cx
    push    dx
    push    si
    
    ; === DEBUG: Entry ===
    mov     ah, 0x0E
    mov     al, 13
    int     0x10
    mov     al, 10
    int     0x10
    mov     al, '['
    int     0x10
    mov     al, 'I'
    int     0x10
    mov     al, 'N'
    int     0x10
    mov     al, 'I'
    int     0x10
    mov     al, 'T'
    int     0x10
    mov     al, ']'
    int     0x10
    
    ; Get task number
    mov     ax, [task_count]
    mov     si, ax              ; Save task number in SI
    
    ; === DEBUG: Print task number ===
    mov     ah, 0x0E
    mov     al, ' '
    int     0x10
    mov     al, 'T'
    int     0x10
    mov     al, 'a'
    int     0x10
    mov     al, 's'
    int     0x10
    mov     al, 'k'
    int     0x10
    mov     al, '='
    int     0x10
    mov     al, [task_count]
    add     al, '0'
    int     0x10
    
    ; Calculate array index
    mov     bx, si
    shl     bx, 1               ; BX = task_num * 2
    
    ; Set task as alive
    mov     word [alive + bx], 1
    
    ; === DEBUG: Alive flag ===
    mov     ah, 0x0E
    mov     al, ' '
    int     0x10
    mov     al, 'A'
    int     0x10
    mov     al, '='
    int     0x10
    mov     ax, [alive + bx]
    call    print_hex_word
    
    ; Read program segment and offset BEFORE doing anything else
    push    es                  ; Save ES
    mov     cx, es              ; CX = program segment
    mov     di, [es:0]          ; DI = program offset (entry point)
    pop     es                  ; Restore ES
    
    ; Store them in global vars immediately
    mov     [task_segment_store], cx
    mov     [task_offset_store], di
    
    ; === DEBUG: Program info ===
    mov     ah, 0x0E
    mov     al, ' '
    int     0x10
    mov     al, 'S'
    int     0x10
    mov     al, 'e'
    int     0x10
    mov     al, 'g'
    int     0x10
    mov     al, '='
    int     0x10
    mov     ax, cx
    call    print_hex_word
    
    mov     ah, 0x0E
    mov     al, ' '
    int     0x10
    mov     al, 'O'
    int     0x10
    mov     al, 'f'
    int     0x10
    mov     al, 'f'
    int     0x10
    mov     al, '='
    int     0x10
    mov     ax, di
    call    print_hex_word
    
    ; Save current stack pointer
    mov     dx, sp
    
    ; Calculate this task's stack location
    mov     ax, si              ; task number
    push    cx                  ; Save CX
    push    di                  ; Save DI
    mov     cx, STACK_SIZE
    mul     cx                  ; AX = task_num * STACK_SIZE
    add     ax, stack_n
    add     ax, STACK_SIZE      ; Point to top of stack
    mov     [sp_n + bx], ax     ; Save as task's initial SP
    pop     di                  ; Restore DI
    pop     cx                  ; Restore CX
    
    ; === DEBUG: Stack location ===
    mov     ah, 0x0E
    mov     al, ' '
    int     0x10
    mov     al, 'S'
    int     0x10
    mov     al, 'P'
    int     0x10
    mov     al, '='
    int     0x10
    mov     ax, [sp_n + bx]
    call    print_hex_word
    
    ; Switch to new task's stack
    mov     sp, [sp_n + bx]
    
    ; Now push everything to the stack for the task
    ; Stack layout (top to bottom):
    ;   - Return address to task_trampoline (for yield's ret)
    ;   - Registers (for yield's popa)
    ;   - Flags (for yield's popf) 
    ;   - DS (for yield's pop ds)
    ;   - ES (for yield's pop es)
    
    ; Push the trampoline address (what yield will return to)
    push    word task_trampoline
; Push CS:IP for far return (CX=segment, DI=offset from earlier)
;push    cx              ; CS = program segment
;push    di              ; IP = entry offset
    
    ; Push initial register values (all zeros is fine)
    xor     ax, ax
    push    ax      ; DI
    push    ax      ; SI
    push    ax      ; BP
    push    ax      ; SP (ignored by popa)
    push    ax      ; BX
    push    ax      ; DX
    push    ax      ; CX
    push    ax      ; AX
    
    ; Push initial flags
    pushf
    
    ; Push segment registers (task's segment for both)
	mov		ax, cx
    push    ax              ; DS = program segment
    push    ax              ; ES = program segment
    
    ; === DEBUG: What we stored ===
    mov     ah, 0x0E
    mov     al, ' '
    int     0x10
    mov     al, 'S'
    int     0x10
    mov     al, 't'
    int     0x10
    mov     al, 'o'
    int     0x10
    mov     al, 'r'
    int     0x10
    mov     al, 'e'
    int     0x10
    mov     al, '='
    int     0x10
    mov     ax, [task_segment_store]
    call    print_hex_word
    mov     al, ':'
    int     0x10
    mov     ax, [task_offset_store]
    call    print_hex_word
    
    ; Save the final stack pointer
    push    bx
    mov     bx, si
    shl     bx, 1
    mov     [sp_n + bx], sp
    pop     bx
    
    ; === DEBUG: Final SP ===
    mov     ah, 0x0E
    mov     al, ' '
    int     0x10
    mov     al, 'F'
    int     0x10
    mov     al, 'S'
    int     0x10
    mov     al, 'P'
    int     0x10
    mov     al, '='
    int     0x10
	push    bx
	mov     bx, si
	shl     bx, 1
	mov     ax, [sp_n + bx]
	call    print_hex_word
	pop     bx

    ; Restore original stack pointer
    mov     sp, dx
    
    mov     ah, 0x0E
    mov     al, ' '
    int     0x10
    mov     al, 'O'
    int     0x10
    mov     al, 'K'
    int     0x10
    
    pop     si
    pop     dx
    pop     cx
    pop     bx
    pop     ax
    ret

; ----------------------------------------------------------------------------
; task_trampoline: Trampoline to jump to dynamically loaded task
; This is called when yield returns to a dynamic task
; ----------------------------------------------------------------------------
task_trampoline:
    ; === DEBUG: Trampoline entry ===
    mov     ah, 0x0E
    mov     al, 13
    int     0x10
    mov     al, 10
    int     0x10
    mov     al, '['
    int     0x10
    mov     al, 'T'
    int     0x10
    mov     al, 'R'
    int     0x10
    mov     al, 'A'
    int     0x10
    mov     al, 'M'
    int     0x10
    mov     al, 'P'
    int     0x10
    mov     al, ']'
    int     0x10
    mov     al, ' '
    int     0x10
    
    ; Print what we're jumping to
    mov     ax, [task_segment_store]
    call    print_hex_word
    mov     al, ':'
    int     0x10
    mov     ax, [task_offset_store]
    call    print_hex_word
    mov     al, ' '
    int     0x10
    
    ; Set up segments for the task
    mov     ax, [task_segment_store]
    mov     ds, ax
    mov     es, ax
    
    ; Do far jump to the task
    push    word [task_segment_store]
    push    word [task_offset_store]
    retf

init_shell:
	inc		word [task_count]
	push	ax
	push	bx
	push	cx

	;mov ax, [task_count]
    ;mov bx, ax
    ;shl bx, 1

	; set not-dead
	;mov		[alive + bx], dword 1
	mov		[alive + 2*3], dword 1

	; save stack pointer because I will be moving around in the stack ;
	mov		cx, sp

	; set where each task's stack starts ;
	;shr		bx, 1
	;mov		ax, STACK_SIZE
	;mul		bx
	;add		ax, stack_n
	mov		ax, stack_n + 3*STACK_SIZE 		; make room for next stack
	;shl		bx, 1
	add		ax, 1024
	;mov		[sp_n + bx], ax				; move into task2's sp
	mov		[sp_n + 2*3], ax				; move into task2's sp

	; place return addresses ;
	;mov		sp, [sp_n + bx]	; move to task3's stack
	mov		sp, [sp_n + 2*3]	; move to task3's stack

	push	shell				; load the starting label for task2 as return address

	pusha						; push all registers
	pushf						; push flags

	push	ds					; push data segment
	push	es					; push extra segment

	;mov		[sp_n + bx], sp	; set new stack pointer
	mov		[sp_n + 2*3], sp	; set new stack pointer

	; return stack pointer ;
	mov		sp, cx

	pop		cx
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
					;.lp0_start:
    					;inc byte [task_n]

						; Check for wrap-around
						;cmp byte [task_n], MAX_TASKS
						;jb .no_wrap
						;mov byte [task_n], 0
							;.no_wrap:

    						;jmp .lp0_cnd
				.lp0_start:
					inc		byte [task_n]
					jmp		.lp0_cnd
				.lp0_end:

	; Print which task we're switching to
    ;mov ah, 0x0E

	;mov	al, ' '
	;int	0x10
    ;mov al, 'T'
    ;int 0x10
    ;mov al, [task_n]
    ;add al, '0'
    ;int 0x10
    ;mov al, ' '
    ;int 0x10

			xor		ax, ax
			mov		al, [task_n]
			;mov [current_task], al      ; Save which task we're switching to
			mov		si, ax
			add		si, si
			mov		sp, [sp_n + si]

			jmp		.pops

	.pops:
		;load next stack frame
		pop		es	; pop extra segment register
		pop		ds	; pop data segment register
		;mov		ax, es
		;mov		cs, ax
		;mov		ds, ax

		popf
		popa

	; Check if this is a dynamic task (task number >= 3)
    ;cmp byte [task_n], 3
    ;jae .far_return
    
    ret         ; Near return for hardcoded tasks
    
	;.far_return:
		;push ax
	    ;mov ah, 0x0E
		;mov	al, ' '
		;int	0x10
    	;mov al, 'F'
    	;int 0x10
		;mov	al, ' '
		;int	0x10
    	;pop ax
    	;retf        ; Far return for dynamic tasks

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
	call fill_screen	;fill the screen with black

	lea dx, pac_manb
	mov [array], dx
	mov dx, 0x20
	mov cx, 0x20
	mov bh, 4
	mov  si, 8
	mov  di, 8
	call draw_array	;display pac-man on the screen

	mov ah, 5
	mov al, 4
	int 0x10	;switch the video page to display the one that contains pac-man (page 4)

	call	init_1	;call init1 to launch the ghost task

	.loop2:		;this is pac-man's operation loop that controls all his movement
		push dx
		lea  dx, pac_blac
		mov  [array], dx
		pop  dx
		mov  bh, 4
		mov  si, 8
		mov  di, 8
		mov cx, [pacx]
		mov dx, [pacy]
		call draw_array	;display an 8x8 square of clack to cover up where pac-man has been already

		mov ah, 01h
		int 16h			;read keyboard status
		jz  .end_key 	;if no key is pressed, display pac-man and restart loop2
		cmp al, 'w' 	;check for 'w' or 'up'
		je  .up_arrow	
		cmp al, 's'		;check for 's' or down
		je  .down_arrow
		cmp al, 'a'		;check for 'a' or left
		je  .left_arrow
		cmp al, 'd'		;check for 'd' or right
		je  .right_arrow
		jmp .end_key

	.up_arrow:
		mov ah, 0xd		;check for walls
		mov dx, [pacy]
		mov cx, [pacx]
		dec dx
		int 0x10
		cmp al, 0xf
			je	.loop2
		mov dx, [pacy]
		sub dx, 3		;move pacman 3 pixels up by changing the Y coordinence by 3
		mov [pacy], dx
		jmp .end_key
	.down_arrow:
		mov ah, 0xd		;check for walls
		mov dx, [pacy]
		mov cx, [pacx]
		add dx, 9
		int 0x10
		cmp al, 0xf
			je	.loop2
		mov dx, [pacy]
		add dx, 3		;move pacman 3 pixels down by changing the Y coordinence by -3
		mov [pacy], dx
		jmp .end_key
	.left_arrow:
		mov ah, 0xd		;check for walls
		mov dx, [pacy]
		mov cx, [pacx]
		dec cx
		int 0x10
		cmp al, 0xf
			je	.loop2
		sub cx, 3		;move pacman 3 pixels left by changing the Y coordinence by -3
		mov [pacx], cx
		jmp .end_key
	.right_arrow:
		mov ah, 0xd		;check for walls
		mov dx, [pacy]
		mov cx, [pacx]
		add cx, 9
		int 0x10
		cmp al, 0xf
			je	.loop2
		add cx, 3		;move pacman 3 pixels right by changing the Y coordinence by 3
		mov [pacx], cx
		jmp .end_key

	.end_key:			;the end_key section clears the keyboard cache and displays pac-man

		push ax                 
		.more:
			mov ah, 01h    	;read the keyboard buffer to check for characters        
			int 16h                 
			jz .done        ;if there are no more characters, we are done and have cleared the buffer. 

		mov ah, 00h             
		int 16h        	;read from the keyboard buffer to clear a character         
		jmp .more		;jmp to the top of the loop to check for more characters

		.done:
			pop ax

			push dx
			lea dx, pac_manb
			mov [array], dx
			pop dx
			mov  bh, 4
			mov  si, 8
			mov  di, 8
			mov cx, [pacx]
			mov dx, [pacy]
			call draw_array		;display pac-man

		.delay:					;delay loop to prevent flashing
			mov	cx, 15000		;this loop does nothing 15,000 times
		.delay_loop:
			nop
			nop
			dec	cx
			jnz	.delay_loop

		jmp .loop2				; repeat task

task1:			;task1 runs the ghost
	lea dx, white
	mov [array2], dx
	mov dx, 0x9
	mov cx, 0xa
	mov bh, 4
	mov  si, 4
	mov  di, 182
	call draw_array2 	;wall part 1 display

	lea dx, white
	mov [array2], dx
	mov dx, 0x9
	mov cx, 0x100
	mov bh, 4
	mov  si, 4
	mov  di, 182
	call draw_array2	;wall part 2 display

	lea dx, white
	mov [array2], dx
	mov dx, 0x9
	mov cx, 0xa
	mov bh, 4
	mov  si, 246
	mov  di, 4
	call draw_array2	;wall part 3 display

	lea dx, white
	mov [array2], dx
	mov dx, 187
	mov cx, 0xa
	mov bh, 4
	mov  si, 246
	mov  di, 4
	call draw_array2   ;wall part 4 display

	lea dx, ghost
	mov [array2], dx
	mov dx, 0x1a
	mov cx, 0x1a
	mov bh, 4
	mov  si, 8
	mov  di, 8
	call draw_array2	;display the ghost (not super necessary but tells us the function is running)

	.loopg:
		push dx
		lea  dx, pac_blac
		mov  [array2], dx
		pop  dx
		mov  bh, 4
		mov  si, 8
		mov  di, 8
		mov cx, [ghostx]
		mov dx, [ghosty]
		call draw_array2	;display a black square over where the ghost was last to 'erase' it

		.changeD:				;changeD changes the ghosts direction if the ghost is touching a wall.
			mov ah, 0xd
			mov dx, [ghosty]
			mov cx, [ghostx]
			sub cx, 1
			int 0x10
			cmp al, 0xf
			jne .go_left
			mov ah, 0xd
			mov dx, [ghosty]
			mov cx, [ghostx]
			add dx, 9
			int 0x10
			cmp al, 0xf
			jne .go_down
			mov ah, 0xd
			mov dx, [ghosty]
			mov cx, [ghostx]
			dec dx
			int 0x10
			cmp al, 0xf
			jne .go_up
			mov ah, 0xd
			mov dx, [ghosty]
			mov cx, [ghostx]
			add cx, 9
			int 0x10
			cmp al, 0xf
			jne .go_right

		.go_right:
			mov [ghostD], byte 'F'	;set the ghost's direction to 'F' or forward/right
			jmp .go

		.go_left:
			mov [ghostD], byte 'B' 	;set the ghost's direction to 'B' or backwards/left
			jmp .go

		.go_down:
			mov [ghostD], byte 'D'	;set the ghost's direction to 'D' or down
			jmp .go

		.go_up:
			mov [ghostD], byte 'U'	;set the ghost's direction to 'U' or up
			jmp .go

		.go:					;read the ghost's position and move accordingly
			mov al, [ghostD]
			cmp al, 'F'
			je  .ghost_right
			cmp al, 'B'
			je  .ghost_left
			cmp al, 'U'
			je  .ghost_up
			cmp al, 'D'
			je  .ghost_down

		;self explainatory ghost coordinence changing functions:
		.ghost_up:
			mov dx, [ghosty]
			sub dx, 1
			mov [ghosty], dx
			jmp .g_end_key
		.ghost_down:
			mov dx, [ghosty]
			add dx, 1
			mov [ghosty], dx
			jmp .g_end_key
		.ghost_left:
			sub cx, 1
			mov [ghostx], cx
			jmp .g_end_key
		.ghost_right:
			add cx, 1
			mov [ghostx], cx
			jmp .g_end_key

		.g_end_key:
			push dx
			lea dx, ghost
			mov [array2], dx
			pop dx
			mov  bh, 4
			mov  si, 8
			mov  di, 8
			mov cx, [ghostx]
			mov dx, [ghosty]
			call draw_array2	;display the ghost

			call sleepf			;wait a bit to prevent flashing

			jmp .loopg

;task2 will load a program from the disk to memory and start it.
task2:
	mov ax, cs
    mov ds, ax
    mov es, ax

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
	mov		si, filename
	call	find_file
	jc .error                   ; Check if file loaded successfully


	; TODO: call dynamic_init
	; ES now contains segment where program is loaded
	; Initialize the task
	mov ax, [task_count]
	cmp ax, MAX_TASKS
	jge .too_many_tasks

	call dynamic_init

	; Print success
	mov dx, success_msg
	call puts

	jmp .end_idle                   ; Loop

	.too_many_tasks:
		mov dx, too_many
    	call puts
		jmp		.end_idle

	; TODO: start shell task again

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
		mov al, [current_task]
		xor ah, ah
		mov bx, ax
		shl bx, 1
		mov word [alive + bx], 0

		;mov		bx, [task_n]
		;shl		bx, 1
		;mov		[alive + bx], dword 0
		;dec		[task_count]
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
	inc		[task_count]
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
		mov		[alive + 3*2], 0
		dec		[task_count]
	
		; Quit to DOS, cleanly
		;mov	ah, 0x4c
		;mov	al, 0
		;int	0x21

		.lp:
			jmp		.lp

	.task0:
		call	init_0
		jmp		.idle

	.task1:
		call	init_1
		jmp		.idle

	.task2:
		call	init_2
		jmp		.idle

draw_array2:
    push    bp
    mov     bp, sp
    push    ax
    push    bx

    mov     ah, 0x0c
    mov     [scx2], cx
    mov     [sdx2], dx
    mov     [ssi2], si
    mov     ax, 0
    mov     [index2], ax

	.loop0s:
    	.loop1s:
    	    push bx
    	    push dx
    	    mov bx, [array2]
    	    mov dx, [index2]
    	    add bx, dx
    	    mov al, [bx]
    	    pop dx
    	    pop bx
    	    mov ah, 0xc
    	    int 0x10
    	    dec si
    	    inc cx
    	    mov ax, [index2]
    	    inc ax
    	    mov [index2], ax
    	    cmp si, 0
    	    jg  .loop1s
    	mov si, [ssi2]
    	dec di
    	inc dx
    	mov cx, [scx2]
    	cmp di, 0
    	jg  .loop0s

    pop bx
    pop ax
    pop bp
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

	.loop0s:
    	.loop1s:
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
        	jg  .loop1s
    	mov si, [ssi]
    	dec di
    	inc dx
    	mov cx, [scx]
    	cmp di, 0
    	jg  .loop0s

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

	.loop0:
    	.loop1:
        	int 0x10
        	dec si
        	inc cx
        	cmp si, 0
        	jg  .loop1
    	mov si, 320
    	dec di
    	inc dx
    	mov cx, 0
    	cmp di, 0
    	jg  .loop0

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

	.loop3:
	    int 0x1a
	    cmp dx, di
	    jl .loop3

    pop bx
    pop dx
    pop cx
    pop ax
    pop bp
    ret

prnd:
	push    bp
    mov     bp, sp

	imul	dx, dx
	shr		dx, 2

    
	pop bp
    ret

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

		push	ds

		push	ax
		mov		ax, cs              ; or whatever segment FAT_buffer is in
		mov		ds, ax
		pop		ax

		; Compare each bit of [es:di] entry with stored FAT_buffer
		mov		si, FAT_buffer
		mov		cx, 11
		repe	cmpsb

		pop		ds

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
    	push	ax
    	mov		ah, 0x0E
    	mov		al, 'E'
    	int		0x10
		mov		al, ':'
    	int		0x10
    	pop		ax

		;Print AH (error code) as hex
    	push	ax
    	mov		al, ah
    	call	print_hex_byte
    	pop		ax
    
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

; ----------------------------------------------------
; print_hex:
;   Prints AX in 4-digit hexadecimal (e.g. "1AF3")
;   Uses BIOS int 10h / AH=0Eh to print characters
;   Clobbers: AX, BX, CX, DX
; ----------------------------------------------------

print_hex_word:
    push ax         ; save original AX (optional if not needed afterward)
	push bx
	push cx
	push dx

    mov bx, ax      ; BX = input value
    mov cx, 4       ; we need 4 hex digits

	.hex_loop:
    	rol bx, 4       ; rotate high nibble into low nibble
    	mov al, bl
    	and al, 0Fh     ; AL = low nibble (0..15)

    	cmp al, 10
    	jl .digit_is_0_9
    	add al, 'A' - 10
    	jmp .print_digit

	.digit_is_0_9:
    	add al, '0'

	.print_digit:
    	mov ah, 0Eh
    	int 10h         ; print AL

    	loop .hex_loop

		pop	dx
		pop	cx
		pop	bx
    	pop ax          ; restore original AX
    	ret

; allocate_memory - Simple sequential allocator
; Input: None (allocates a fixed chunk, e.g., 8KB per task)
; Output: AX = segment address (0 if no memory)
; Destroys: Nothing
allocate_memory:
    push    bx
    push    dx

	mov		ax, next_alloc_segment
    ; Check if we're out of memory (before 640KB conventional memory limit)
    ; 640KB = 0xA0000 bytes = 0xA000 segment
    cmp     ax, 0xA000
    jae     .no_memory

	; Reserve 8KB (512 paragraphs) for this task
    ; 8KB = 8192 bytes = 512 paragraphs (each paragraph = 16 bytes)
    mov     dx, ax
    add     dx, 512             ; Add 8KB in paragraphs
    mov     [next_alloc_segment], dx
    
    ; Return allocated segment in AX
    jmp     .done

	.no_memory:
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

; lba_to_chs: Convert LBA sector to CHS
; Input: AX = LBA sector
; Output: CH = cylinder, CL = sector, DH = head
lba_to_chs:
    push ax
    push bx
    push dx
    
    xor dx, dx
    mov bx, 18              ; sectors per track
    div bx                  ; AX = track, DX = sector-1
    inc dx                  ; DX = sector (1-based)
    mov cl, dl              ; CL = sector
    
    xor dx, dx
    mov bx, 2               ; heads
    div bx                  ; AX = cylinder, DX = head
    mov ch, al              ; CH = cylinder
    mov dh, dl              ; DH = head
    
    pop dx
    pop bx
    pop ax
    ret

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

		call	lba_to_chs         ; Convert AX to CHS in CH,CL,DH

    	mov		ah, 0x02
    	mov		al, 1
    	mov		dl, 0x01            ; drive B: (not 0x00!)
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

	; DX has the LBA sector number, convert to CHS
	mov		ax, dx              ; AX = LBA sector
	call	lba_to_chs         ; Returns CH=cyl, CL=sec, DH=head

	mov		ah, 0x02
	mov		al, 2               ; read 2 sectors
	mov		dl, 0x01            ; drive B: !!!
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

section	.data
	success_msg	db "Successfully booted KerbyOS!", 10, 13, 0

	ivt8_off	dw 0
	ivt8_seg	dw 0

	;task_segment_temp: dw 0
	;task_offset_temp: dw 0
task_segment_store: dw 0
task_offset_store: dw 0

	sp_n:		times MAX_TASKS dw 0	; array of stack pointers
	alive:		times MAX_TASKS dw 0	; array of isAlive indicators
	current_task: db 0
	task_count	dw -1;3

	running:	db "There are tasks running. ", 13, 0
	too_many:	db "Too many tasks running. ", 13, 0
	spaces:		db "                         ", 10, 13, 0
	debug:		db "not empt or del", 10, 13, 0

	filename:	db "HELLO.BIN"


	task_n		db 0					; current task

	FAT_buffer:	times 11 db ' '

	seed dw 0	;seed value for the PRNG

    scx dw  0	;save cx
    sdx dw  0	;save dx
    ssi dw  0	;save si
    index dw 0	;index position in array of colors
    array dw 0	;array of colors

	scx2 dw  0	;save cx
    sdx2 dw  0	;save dx
    ssi2 dw  0	;save si
    index2 dw 0 ;index position in array of colors
    array2 dw 0 ;array of colors

	pacx dw 0x20	;pac man x position
    pacy dw 0x20 	;pac man y position
    pac_manb db 0, 0, 0xe, 0xe, 0xe, 0xe, 0, 0, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0xf, 0xf, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xf, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0xe, 0xe, 0xe, 0xe, 0xe, 0xe, 0, 0, 0, 0xe, 0xe, 0xe, 0xe, 0, 0
    pac_blac times 64 db 0

	ghostx dw 0x1a	;ghost x position
    ghosty dw 0x1a	;ghost y position
    ghostD db 'F'	;ghost direction
    ghost db 0, 0, 5, 5, 5, 5, 0, 0, 0, 5, 5, 5, 5, 5, 5, 0, 5, 0xf, 0xf, 5, 5, 0xf, 0xf, 5, 5, 0xf, 0, 5, 5, 0xf, 0, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 0, 5, 5, 0, 5, 5, 5, 5, 0, 5, 5, 0, 5, 5,
    white times 2042 db 0xf

section .bss
	stack_n: times MAX_TASKS resb STACK_SIZE
	next_alloc_segment: resw 1	; Next available segment (initialized by init_memory)

kernel_end:
