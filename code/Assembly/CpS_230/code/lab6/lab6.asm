default rel

extern	printf
extern	scanf

section .data
	scnf	db		"%d", 0
	inp		db		"How many disks do you want to play with? ", 0
	err		db		"Uh-oh, I couldn't understand that... No towers of Hanoi for you!", 10, 0
	mov1	db		"Move disk 1 from %d to %d", 10, 0
	movm	db		"Move disk %d from %d to %d", 10, 0
	debug	db		"val is %d", 0

section .text

	global main
	
	main:
		push	rbp
		mov		rbp, rsp
		sub		rsp, 16 ; int num_disks;
		
		; printf("How many disks do you want to play with? ");
		lea		rdi, [inp]
		call	printf wrt ..plt

		; scanf("%d", &num_disks);
		lea		rdi, [scnf]
		lea		rsi, [rbp - 4] ; &num_disks
		call	scanf wrt ..plt

		; hanoi(num_disks, 1, 2, 3);
		mov		rdi, [rbp - 4]
		mov		rsi, 1
		mov		rdx, 2
		mov		rcx, 3
		call	hanoi

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret


	
	hanoi: ; hanoi(int disk, int src, int dst, int tmp);
		push	rbp
		mov		rbp, rsp
		and		rsp, -16 ; force 16 byte align
		sub		rsp, 16

		;mov		r9, rdi
		;lea		rdi, [debug]
		;mov		rsi, r9
		;call	printf wrt ..plt

		; store params on stack
		mov		[rbp - 4], edi ; disk
		mov		[rbp - 8], esi ; src
		mov		[rbp - 12], edx ; dst
		mov		[rbp - 16], ecx ; tmp

		;lea		rdi, [debug]
		;mov		esi, [rbp - 4]
		;call	printf wrt ..plt
		
		; if (disk == 1) printf("Move disk 1 from %d to %d\n", src, dst);
		.ifcnd1:
			cmp		edi, 1
			je		.ifstrt1
			jmp		.else1
		.ifstrt1:
			; printf("Move disk 1 from %d to %d\n", src, dst);
			lea		rdi, [mov1]
			mov		esi, [rbp - 8]
			mov		edx, [rbp - 12]
			call	printf wrt ..plt
			jmp		.endif1
		.else1:
			; hanoi(disk - 1, src, tmp, dst);
			mov		edi, [rbp - 4] ; param1 = disk;
			dec		edi ; param1--; 
			mov		esi, [rbp - 8] ; param2 = src;
			mov		edx, [rbp - 16] ; param3 = tmp;
			mov		ecx, [rbp - 12] ; param4 = dst;
			call	hanoi

			; printf("Move disk %d from %d to %d\n", disk, src, dst);
			lea		rdi, [movm]
			mov		rsi, [rbp - 4]
			mov		rdx, [rbp - 8]
			mov		rcx, [rbp - 12]
			call	printf wrt ..plt

			; hanoi(disk - 1, tmp, dst, src);
			mov		edi, [rbp - 4] ; param1 = disk;
			dec		edi ; param1--; 
			mov		esi, [rbp - 16] ; param2 = tmp;
			mov		edx, [rbp - 12] ; param3 = dst;
			mov		ecx, [rbp - 8] ; param4 = src;
			call	hanoi
		.endif1:


		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret







section .note.GNU-stack noalloc noexec nowrite progbits
