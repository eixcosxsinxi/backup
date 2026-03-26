default rel

extern printf
extern scanf
extern fgets
extern stdin
extern strlen
extern getchar

%define MAX 129

section .data
	str:	times	MAX db 0 ; array of size MAX chars to hold the string
	vals:	times	MAX dd 0 ; array of size MAX ints to hold parsed vals
	stack:	times	MAX dd 0 ; stack of size MAX ints to run exp
	vars:	times	26 dd 0 ; array of size 26 to hold variable values

	top		dd		0 ; top of stack

	newl	db		10, 0
	prompt	db		"> ", 0
	outd	db		"%d", 0
	outc	db		"%c", 0
	spce	db		" ", 0
	eof		db		10, "Thank you for visiting Earth. We hope you make it home safely.", 10, 0
	debug	db		" val is %d ", 0
	debug_fmt db	"vals contains %d values", 10, 0

section .text

	global	main

	main:
		push	rbp
		mov		rbp, rsp

		sub		rsp, 16 ; char inp; out;
		mov		byte [rbp - 1], 0 ; inp = 0;

		call	clr_vars

		; while (inp != -1)
		.whl1_cmp:
			cmp		byte [rbp - 1], -1
			jne		.whl1_start
			jmp		.whl1_end
		.whl1_start:
			call	clr_stck ; clr_stck();
			call	clr_str ; clr_str();
			call	clr_vals ; clr_vals();

			call	prompt_str ; prompt_str();
			call	input ; inp = input();
			mov		[rbp - 1], rax
			; if (inp != -1)
			cmp		byte [rbp - 1], 0
			je		.val_is
			cmp		byte [rbp - 1], -1
			je		.eof
			.val_is:
				call	parse_str ; parse_str();
				call	run ; run();

				jmp		.whl1_cmp
			.eof:
				lea		rdi, [eof] ; rdi = "end of file";
				call	printf wrt ..plt ; printf(rdi);
				jmp		.whl1_cmp
		.whl1_end:

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret
	
	run:
		push	rbp
		mov		rbp, rsp
		sub		rsp, 32

		mov		dword [rbp - 4], 0 ; set i = 0 to [rbp - 4]
		mov		dword [rbp - 8], 0 ; set op = 0 to [rbp - 8]
		mov		dword [rbp - 12], 0 ; set v_1 = 0 to [rbp - 12]
		mov		dword [rbp - 16], 0 ; set v_2 = 0 to [rbp - 16]
		mov		dword [rbp - 20], 0 ; set final = 0 to [rbp - 20]
		mov		dword [rbp - 24], -1 ; set var = -1 to [rbp - 24]

		; for (int i = 0; i < MAX; i++)
		mov		dword [rbp - 4], 0 ; set i to 0
		.lp1_cnd:
			cmp		dword [rbp - 4], MAX
			jl		.lp1_start
			jmp		.lp1_end
		.lp1_start:

			lea		r8, [vals] ; r8 = vals;
			mov		r9d, [rbp - 4] ; r9 = i;
			cmp		[r8 + r9*4], 61 ; is vals[i] == '=';
			je		.if_start
			jmp		.if_end
			.if_start:
				mov		dword [r8 + r9*4], 0 ; vals[i] = 0;
				inc		dword [rbp - 4] ; ++i;
				mov		r9d, [rbp - 4] ; r9 = ++i;
				mov		edi, [r8 + r9*4] ; edi = vals[++i];
				mov		[rbp - 24], edi ; var = vals[++i];
				mov		[r8 + r9*4], 0 ; vals[i] = 0;
			.if_end:
			
			inc		dword [rbp - 4]
			jmp		.lp1_cnd
		.lp1_end:

		; for (int i = 0; i < MAX; i++)
		mov		dword [rbp - 4], 0 ; set i to 0
		.lp2_cnd:
			cmp		dword [rbp - 4], MAX
			jl		.lp2_start
			jmp		.lp2_end
		.lp2_start:
			; if (isnum(~vals[i]) == 1) push(vals[i]); // push until op is reached
			.if1_cmp:
				lea		r8, [vals] ; r8 = vals;
				mov		r9d, [rbp - 4] ; r9 = i;
				mov		edi, [r8 + r9*4] ; edi = vals[i];
				not		edi ; edi = ~edi;
				call	isnum ; isnum(edi);
				cmp		eax, 1 ; isnum(~vals[i]) == 1?
				je		.if1_start
				jmp		.else11_start
			.if1_start:
				lea		r8, [vals] ; r8 = vals;
				mov		r9d, [rbp - 4] ; r9 = i;
				mov		edi, [r8 + r9*4] ; edi = vals[i]
				call	_push ; push(edi);
				jmp		.if1_end
			.else11_cnd:
				lea		r8, [vals] ; r8 = vals;
				mov		r9d, [rbp - 4] ; r9 = i;
				mov		edi, [r8 + r9*4] ; edi = vals[i];
				call	isvar
				cmp		eax, 1 ; isvar(vals[i]) == 1;
				je		.else11_start
				jmp		.else12_start
			.else11_start:
				lea		r8, [vals] ; r8 = vals;
				mov		r9d, [rbp - 4] ; r9 = i;
				mov		edi, [r8 + r9*4] ; edi = vals[i];
				call	getval
				push	rax

				lea		rdi, [newl]
				call	printf wrt ..plt
				lea		rdi, [outd]
				mov		esi, eax
				call	printf wrt ..plt
				lea		rdi, [newl]
				call	printf wrt ..plt

				pop		rax
				mov		edi, eax
				call	_push

				jmp		.if1_end
			.else12_start:
				; op is found
				; op = ~vals[i] // ~vals[i] because I complemented all ops for easier finding
				lea		r8, [vals] ; r8 = vals
				mov		r9d, [rbp - 4] ; r9 = i
				mov		edx, [r8 + r9*4] ; edx = vals[i]
				not		edx ; edx = ~edx;
				mov		[rbp - 8], edx ; op = edx = ~vals[i];

				; if (op == '+')
				.if21_cnd:
					cmp		dword [rbp - 8], 43 ; cmp op to '+'
					je		.if21_start
					jmp		.else22_cnd
				.if21_start:
					call	_pop ; pop();
					mov		r10d, eax ; v_1 = pop();

					call	_pop ; pop();
					mov		r11d, eax ; v_2 = pop();

					add		r11d, r10d ; v_2 = v_2 + v_1 = final;
					mov		edi, r11d ; edi = final;
					call	_push ; push(final);

					jmp		.if2_end
				.else22_cnd:
					cmp		dword [rbp - 8], 45 ; cmp op to '-'
					je		.else22_start
					jmp		.else23_cnd
				.else22_start:
					call	_pop ; pop();
					mov		r10d, eax ; v_1 = pop();

					call	_pop ; pop();
					mov		r11d, eax ; v_2 = pop();

					sub		r11d, r10d ; v_2 = v_2 - v_1 = final;
					mov		edi, r11d ; edi = final;
					call	_push ; push(final);

					jmp		.if2_end
				.else23_cnd:
					 cmp	dword [rbp - 8], 126 ; cmp op to '~'
					 je		.else23_start
					 jmp	.else24_cnd
				.else23_start:
					call	_pop ; pop();
					mov		r10d, eax ; v_1 = pop();
					neg		r10d

					mov		edi, r10d
					call	_push ; push(final);

					jmp		.if2_end
				.else24_cnd:
					cmp		dword [rbp - 8], 42 ; cmp op to '*'
					je		.else24_start
					jmp		.else25_cnd
				.else24_start:
					call	_pop ; pop(); and already stored in eax
					mov		r10d, eax

					call	_pop ; pop();
					mov		r11d, eax ; v_2 = pop();

					mov		eax, r10d
					imul	r11d ; v_1 = v_1 * v_2 = final;
					mov		edi, eax ; edi = final;
					call	_push ; push(final);

					jmp		.if2_end
				.else25_cnd:
					cmp		dword [rbp - 8], 47 ; cmp op to '/'
					je		.else25_start
					jmp		.if2_end
				.else25_start:
					call	_pop ; pop(); and already stored in eax
					mov		r11d, eax

					call	_pop ; pop();
					mov		r10d, eax ; v_2 = pop();

					mov		eax, r10d
					mov		edx, 0
					mov		ebx, r11d
					idiv	ebx ; v_1 = v_1 / v_2 = final;
					mov		edi, eax ; edi = final;
					call	_push ; push(final);

					jmp		.if2_end

				.if2_end:
			.if1_end:

			inc		dword [rbp - 4]
			jmp		.lp2_cnd
		.lp2_end:

		mov		edi, [stack] ; edi = *stack;
		mov		[rbp - 20], edi ; final = edi = *stack = stack[0];

		.if3_cnd:
			cmp		dword [rbp - 24], -1 ; var != -1;
			jne		.if3_start
			jmp		.if3_end
		.if3_start:
			mov		edi, [rbp - 24] ; edi = var;
			call	getind
			mov		[rbp - 24], eax ; var = getind(var);

			lea		r8, [vars] ; r8 = vars;
			mov		r9d, [rbp - 24] ; r9 = var;
			mov		edi, [r8 + r9*4] ; edi = vars[var];
			mov		[rbp - 20], edi ; vars[var] = final;
		.if3_end:

		lea		rdi, [outd]
		mov		esi, [stack]
		call	printf wrt ..plt

		lea		rdi, [newl]
		call	printf wrt ..plt
		
		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

	_peek:
		push	rbp
		mov		rbp, rsp

		; return stack[top - 1];
		lea		r8, [stack] ; r8 = stack;
		mov		r9d, [top] ; r9 = top;
		dec		dword r9d ; r9 = r9 - 1 = top - 1;
		mov		ecx, [r8 + r9*4] ; ecx = stack[top - 1];
		mov		eax, ecx ; eax = stack[top - 1];

		mov		rsp, rbp
		pop		rbp
		ret

	_pop:
		push	rbp
		mov		rbp, rsp

		; return stack[--top];
		lea		r8, [stack] ; r8 = stack;
		dec		dword [top] ; top--;
		mov		r9d, [top] ; r9 = top;

		mov		edi, [r8 + r9*4] ; edi = stack[--top];
		mov		eax, edi ; eax = stack[--top];

		mov		rsp, rbp
		pop		rbp
		ret

	_push:
		push	rbp
		mov		rbp, rsp
		
		; stack[top++] = val;
		lea		r8, [stack] ; r8 = stack;
		mov		r9d, [top] ; r9 = top;

		mov		[r8 + r9*4], edi ; stack[top] = val;

		inc		dword [top] ; top++;

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

	parse_str: ; TODO: make sure it works
		push	rbp
		mov		rbp, rsp
		sub		rsp, 32 ; int index1, index2, i, ind, j;

		mov		dword [rbp - 4], 0 ; index1 = 0;
		mov		dword [rbp - 8], 0 ; index2 = 0;
		mov		dword [rbp - 12], 0 ; i = 0;
		mov		dword [rbp - 16], 0 ; ind = 0;

		; for (int i = 0; i < MAX; i++)
		.lp1_cnd:
			cmp		dword [rbp - 12], MAX ; i - MAX
			jl		.lp1_start
			jmp		.lp1_end
		.lp1_start:

			; while (str[index1] == ' ') index1++;
			.whl1_cmp:
				lea		r8, [str] ; r8 = str
				mov		r9d, [rbp - 4] ; r9 = index1
				cmp		byte [r8 + r9], 32 ; is str[r9] = ' '
				je		.whl1_start
				jmp		.whl1_end
			;.end_whl3_cmp ; not strictly necessary
			.whl1_start:
				inc		dword [rbp - 4] ; index1++
				jmp		.whl1_cmp
			.whl1_end:

			; if (str[index1] == '\0') break;
			lea		r8, [str] ; r8 = str
			mov		r9d, [rbp - 4] ; r9 = index1
			cmp		byte [r8 + r9], 0 ; is str[r9] = '\0'
			je		.lp1_end ; break;

			; if (!isnum(str[index1])) break;
			lea		r8, [str]
			mov		r9d, [rbp - 4]
			mov		dil, [r8 + r9]
			call	isnum ; isnum(str[index1]);
			cmp		eax, 1 ; !isnum();
			jne		.lp1_end ; break;
			
			mov		r8d, [rbp - 4]
			mov		[rbp - 8], r8d ; index2 = index1;

			; while (str[index2] != ' ' && str[index2] != '\0')
			.whl2_cmp:
				lea		r8, [str] ; r8 = str
				mov		r9d, [rbp - 8] ; r9 = index2
				cmp		byte [r8 + r9], 32 ; is str[r9] = ' '
				je		.whl2_end
				cmp		byte [r8 + r9], 0 ; is str[r9] = '\0'
				je		.whl2_end

				mov		dil, [r8 + r9]
				call	isnum ; isnum(str[index1]);
				cmp		eax, 1 ; !isnum();
				jne		.whl2_end ; break;

				jmp		.whl2_start
			.whl2_start:
				inc		dword [rbp - 8] ; index2++
				jmp		.whl2_cmp
			.whl2_end:

			mov 	edi, [rbp - 4] ; pass in parameters
			mov		esi, [rbp - 8]
			call	convert ; call convert(index1, index2);

			lea		r8, [vals]
			mov		r9d, [rbp - 16] ; r9 = ind
			mov		[r8 + r9*4], eax ; store 4 byte int into nums: nums[ind] = eax;

			inc		dword [rbp - 16] ; ind++;

			mov		r8d, [rbp - 8]
			mov		[rbp - 12], r8d ; i = index2;

			mov		r8d, [rbp - 8]
			mov		[rbp - 4], r8d ; index1 = index2;

			; if(!isnum(str[index2])) break;
			lea		r8, [str]
			mov		r9d, [rbp - 8]
			mov		dil, [r8 + r9]
			call	isnum ; isnum(str[index2]);
			cmp		eax, 1 ; !isnum();
			jne		.lp1_end ; break;


			inc		dword [rbp - 12] ; dec i for the loop
			jmp		.lp1_cnd
		.lp1_end:

		mov		r8d, [rbp - 16]
		mov		[rbp - 12], r8d ; set index2 to 0

		; for (int j = index1; j < MAX; j++)
		mov		r8d, [rbp - 4] ; set r8d to index1 to use next line
		mov		[rbp - 20], r8d ; set j to index1
		.lp2_cnd:
			cmp		dword [rbp - 20], MAX
			jl		.lp2_start
			jmp		.lp2_end
		.lp2_start:

			; while (str[j] == ' ') j++;
			.whl3_cmp:
				lea		r8, [str] ; r8 = str
				mov		r9d, [rbp - 20] ; r9 = j
				cmp		byte [r8 + r9], 32 ; is str[r9] = ' '
				je		.whl3_start
				jmp		.whl3_end
			.whl3_start:
				inc		dword [rbp - 20] ; j++;
				jmp		.whl3_cmp
			.whl3_end:

			lea		r8, [str] ; r8 = str;
			mov		r9d, [rbp - 20] ; r9 = j;

			.if1_cmp:
				mov		dil, [r8 + r9] ; dil = str[j];
				call	isnum ; isnum(str[j]);
				cmp		eax, 0 ; !isnum(str[j]);
				je		.if1_start
				jmp		.else11_cnd
			.if1_start:
				mov		dil, [r8 + r9] ; dil = str[j];
				mov		esi, [rbp - 12] ; esi = index2;
				call	fill_ops
			.else11_cnd: ; TODO: check
				mov		dil, [r8 + r9] ; dil = str[j];
				call	isvar ; isvar(str[j]);
				cmp		eax, 1 ; isvar(str[j]);
				je		.else11_start
				jmp		.if1_end
			.else11_start:
				lea		r8, [vals] ; r8 = vals;
				mov		r9d, [rbp - 12] ; r9d = index2;
				mov		dword [r8 + r9*4], 61; vals[index2] = '=';
				inc		dword [rbp - 20] ; j++;

				; while (str[j] == ' ') j++;
				.whl4_cmp:
					lea		r8, [str] ; r8 = str;
					mov		r9d, [rbp - 20] ; r9 = j;
					cmp		byte [r8 + r9], 32 ; is str[r9] = ' ';
					je		.whl4_start
					jmp		.whl4_end
				.whl4_start:
					inc		dword [rbp - 20] ; j++;
					jmp		.whl4_cmp
				.whl4_end:

				inc		dword [rbp - 12] ; ++index2;

				lea		r8, [str] ; r8 = str;
				mov		r9d, [rbp - 20] ; r9 = j;
				mov		dil, [r8 + r9] ; dil = str[j];
				lea		r8, [vals] ; r8 = vals;
				mov		r9d, [rbp - 12] ; r9 = index2;
				mov		[r8 + r9*4], esi ; vals[index2] = esi = str[j];

			.if1_end:

			inc		dword [rbp - 12] ; index2++;

			inc		dword [rbp - 20]
			jmp		.lp2_cnd
		.lp2_end:

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

	fill_ops:
		push	rbp
		mov		rbp, rsp

		; vals[index] = ~c;
		lea		r8, [vals] ; load ops array
		mov		r9d, esi ; mov index into r9

		movzx	edi, dil ; edi = zeroed out dil;
		not		edi ; edi = ~edi;
		mov		[r8 + r9*4], edi ; mov char into ops[r9] // vals[index] = ~c;

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

	isnum:
		push	rbp
		mov		rbp, rsp

		cmp		dil, 43 ; is val == '+' ; dil is the lower byte of rdi
		je		.ret_0
		cmp		dil, 45 ; is val == '-'
		je		.ret_0
		cmp		dil, 42 ; is val == '*'
		je		.ret_0
		cmp		dil, 47 ; is val == '/'
		je		.ret_0
		cmp		dil, 126 ; is val == '~'
		je		.ret_0

		mov		rax, 1 ; return 1;
		mov		rsp, rbp
		pop		rbp
		ret

		.ret_0:
		mov		rax, 0 ; return 0;
		mov		rsp, rbp
		pop		rbp
		ret

	isvar: ; TODO: make sure it works
		push	rbp
		mov		rbp, rsp

		.cmps:
			cmp		dil, 97 ; is dil 'a'?
			je		.ret_1	
			cmp		dil, 98  ; is dil 'b'?
			je		.ret_1
			cmp		dil, 99 ; is dil 'c'?
			je		.ret_1
			cmp		dil, 100 ; is dil 'd'?
			je		.ret_1
			cmp		dil, 101 ; is dil 'e'?
			je		.ret_1
			cmp		dil, 102 ; is dil 'f'?
			je		.ret_1
			cmp		dil, 103 ; is dil 'g'?
			je		.ret_1
			cmp		dil, 104 ; is dil 'h'?
			je		.ret_1
			cmp		dil, 105 ; is dil 'i'?
			je		.ret_1
			cmp		dil, 106 ; is dil 'j'?
			je		.ret_1
			cmp		dil, 107 ; is dil 'k'?
			je		.ret_1
			cmp		dil, 108 ; is dil 'l'?
			je		.ret_1
			cmp		dil, 109 ; is dil 'm'?
			je		.ret_1
			cmp		dil, 110 ; is dil 'n'?
			je		.ret_1
			cmp		dil, 111 ; is dil 'o'?
			je		.ret_1
			cmp		dil, 112 ; is dil 'p'?
			je		.ret_1
			cmp		dil, 113 ; is dil 'q'?
			je		.ret_1
			cmp		dil, 114 ; is dil 'r'?
			je		.ret_1
			cmp		dil, 115 ; is dil 's'?
			je		.ret_1
			cmp		dil, 116 ; is dil 't'?
			je		.ret_1
			cmp		dil, 117 ; is dil 'u'?
			je		.ret_1
			cmp		dil, 118 ; is dil 'v'?
			je		.ret_1
			cmp		dil, 119 ; is dil 'w'?
			je		.ret_1
			cmp		dil, 120 ; is dil 'x'?
			je		.ret_1
			cmp		dil, 121 ; is dil 'y'?
			je		.ret_1
			cmp		dil, 122 ; is dil 'z'?
			je		.ret_1
			cmp		dil, 61 ; is dil '='?
			je		.ret_1
			jmp		.ret_0

		.ret_1:
			;mov		rsi, rdi
			;not		rdi
			;lea		rdi, [outc]
			;call	printf wrt ..plt
			;lea		rdi, [newl]
			;call	printf wrt ..plt

			mov		eax, 1
			mov		rsp, rbp
			pop		rbp
			ret

		.ret_0:
			xor		rax, rax
			mov		rsp, rbp
			pop		rbp
			ret

	convert: ; TODO: check
		; convert(int index1, int index2);
		push	rbp
		mov		rbp, rsp

		sub		rsp, 16 ; int index1, index2, total, i;

		mov		[rbp - 4], edi ; [rbp - 4] = index1;
		mov		[rbp - 8], esi ; [rbp - 8] = index2;

		.if1_cnd:
			lea		r8, [str]
			mov		r9d, [rbp - 4]
			mov		dil, [r8 + r9] ; str[index1]
			call	isvar ; isvar(str[index1])
			cmp		eax, 1
			je		.if1_start
			jmp		.if1_end
		.if1_start:
			lea		r8, [str]
			mov		r9d, [rbp - 4]
			; DEBUG ;
			;mov		dil, [r8 + r9]
			;call	getval
			;mov		esi, eax
			;lea		rdi, [debug]
			;call	printf wrt ..plt
			
			movzx	eax, byte [r8 + r9]
			mov		rsp, rbp
			pop		rbp
			ret
		.if1_end:

		mov		dword [rbp - 12], 0 ; [rbp - 12] = total = 0;
		mov		edi, [rbp - 4] ; edi = index1;
		mov		[rbp - 16], edi ; i = index1

		.lp1_cnd:
			; for (int i = index1; i < index2; i++)
			mov		r9d, [rbp - 16] ; r9d = i;
			cmp		r9d, [rbp - 8]
			jl		.lp1_start 
			jmp		.lp1_end
		.lp1_start:
			; total = total*19 + getval(str[i]);
			mov		eax, [rbp - 12]
			imul	eax, 19 ; total *= 19;
			mov		[rbp - 12], eax ; total = total * 19;

			lea		r8, [str]
			mov		r9d, [rbp - 16] ; r9d = i;
			mov		dil, [r8 + r9] ; getval(str[i]);
			call	getval

			mov		r8d, eax ; getval(str[i])

			add		[rbp - 12], r8d ; total = total*19 + getval(str[i]);

			inc		dword [rbp - 16]
			jmp		.lp1_cnd
		.lp1_end:

		mov		rax, [rbp - 12]

		mov		rsp, rbp
		pop		rbp
		ret
	
	getval:
		push	rbp
		mov		rbp, rsp

		mov		r8b, dil ; move last byte of first arg into r8b
		.switch:
			cmp		r8b, 48 ; is c = '0'
			je		.case_0
			cmp		r8b, 49 ; is c = '1'
			je		.case_1
			cmp		r8b, 50 ; is c = '2'
			je		.case_2
			cmp		r8b, 51 ; is c = '3'
			je		.case_3
			cmp		r8b, 52 ; is c = '4'
			je		.case_4
			cmp		r8b, 53 ; is c = '5'
			je		.case_5
			cmp		r8b, 54 ; is c = '6'
			je		.case_6
			cmp		r8b, 55 ; is c = '7'
			je		.case_7
			cmp		r8b, 56 ; is c = '8'
			je		.case_8
			cmp		r8b, 57 ; is c = '9'
			je		.case_9
			cmp		r8b, 65 ; is c = 'A'
			je		.case_10
			cmp		r8b, 66 ; is c = 'B'
			je		.case_11
			cmp		r8b, 67 ; is c = 'C'
			je		.case_12
			cmp		r8b, 68 ; is c = 'D'
			je		.case_13
			cmp		r8b, 69 ; is c = 'E'
			je		.case_14
			cmp		r8b, 70 ; is c = 'F'
			je		.case_15
			cmp		r8b, 71 ; is c = 'G'
			je		.case_16
			cmp		r8b, 72 ; is c = 'H'
			je		.case_17
			cmp		r8b, 73 ; is c = 'I'
			je		.case_18
			cmp		r8b, 97 ; is c = 'a'
			je		.case_19
			cmp		r8b, 98 ; is c = 'b'
			je		.case_20
			cmp		r8b, 99 ; is c = 'c'
			je		.case_21
			cmp		r8b, 100 ; is c = 'd'
			je		.case_22
			cmp		r8b, 101 ; is c = 'e'
			je		.case_23
			cmp		r8b, 102 ; is c = 'f'
			je		.case_24
			cmp		r8b, 103 ; is c = 'g'
			je		.case_25
			cmp		r8b, 104 ; is c = 'h'
			je		.case_26
			cmp		r8b, 105 ; is c = 'i'
			je		.case_27
			cmp		r8b, 106 ; is c = 'j'
			je		.case_28
			cmp		r8b, 107 ; is c = 'k'
			je		.case_29
			cmp		r8b, 108 ; is c = 'l'
			je		.case_30
			cmp		r8b, 109 ; is c = 'm'
			je		.case_31
			cmp		r8b, 110 ; is c = 'n'
			je		.case_32
			cmp		r8b, 111 ; is c = 'o'
			je		.case_33
			cmp		r8b, 112 ; is c = 'p'
			je		.case_34
			cmp		r8b, 113 ; is c = 'q'
			je		.case_35
			cmp		r8b, 114 ; is c = 'r'
			je		.case_36
			cmp		r8b, 115 ; is c = 's'
			je		.case_37
			cmp		r8b, 116 ; is c = 't'
			je		.case_38
			cmp		r8b, 117 ; is c = 'u'
			je		.case_39
			cmp		r8b, 118 ; is c = 'v'
			je		.case_40
			cmp		r8b, 119 ; is c = 'w'
			je		.case_41
			cmp		r8b, 120 ; is c = 'x'
			je		.case_42
			cmp		r8b, 121 ; is c = 'y'
			je		.case_43
			cmp		r8b, 122 ; is c = 'z'
			je		.case_44
			jmp		.default
		.cases:
			.case_0:
				mov		eax, 0
				jmp		.end_case
			.case_1:
				mov		eax, 1
				jmp		.end_case
			.case_2:
				mov		eax, 2
				jmp		.end_case
			.case_3:
				mov		eax, 3
				jmp		.end_case
			.case_4:
				mov		eax, 4
				jmp		.end_case
			.case_5:
				mov		eax, 5
				jmp		.end_case
			.case_6:
				mov		eax, 6
				jmp		.end_case
			.case_7:
				mov		eax, 7
				jmp		.end_case
			.case_8:
				mov		eax, 8
				jmp		.end_case
			.case_9:
				mov		eax, 9
				jmp		.end_case
			.case_10:
				mov		eax, 10
				jmp		.end_case
			.case_11:
				mov		eax, 11
				jmp		.end_case
			.case_12:
				mov		eax, 12
				jmp		.end_case
			.case_13:
				mov		eax, 13
				jmp		.end_case
			.case_14:
				mov		eax, 14
				jmp		.end_case
			.case_15:
				mov		eax, 15
				jmp		.end_case
			.case_16:
				mov		eax, 16
				jmp		.end_case
			.case_17:
				mov		eax, 17
				jmp		.end_case
			.case_18:
				mov		eax, 18
				jmp		.end_case
			.case_19:
				lea		r8, [vars]
				mov		r9d, 0 ; vars[0]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_20:
				lea		r8, [vars]
				mov		r9d, 1 ; vars[1]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_21:
				lea		r8, [vars]
				mov		r9d, 2 ; vars[2]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_22:
				lea		r8, [vars]
				mov		r9d, 3 ; vars[3]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_23:
				lea		r8, [vars]
				mov		r9d, 4 ; vars[4]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_24:
				lea		r8, [vars]
				mov		r9d, 5 ; vars[5]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_25:
				lea		r8, [vars]
				mov		r9d, 6 ; vars[6]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_26:
				lea		r8, [vars]
				mov		r9d, 7 ; vars[7]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_27:
				lea		r8, [vars]
				mov		r9d, 8 ; vars[8]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_28:
				lea		r8, [vars]
				mov		r9d, 9 ; vars[9]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_29:
				lea		r8, [vars]
				mov		r9d, 10 ; vars[10]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_30:
				lea		r8, [vars]
				mov		r9d, 11 ; vars[11]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_31:
				lea		r8, [vars]
				mov		r9d, 12 ; vars[12]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_32:
				lea		r8, [vars]
				mov		r9d, 13 ; vars[13]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_33:
				lea		r8, [vars]
				mov		r9d, 14 ; vars[14]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_34:
				lea		r8, [vars]
				mov		r9d, 15 ; vars[15]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_35:
				lea		r8, [vars]
				mov		r9d, 16 ; vars[16]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_36:
				lea		r8, [vars]
				mov		r9d, 17 ; vars[17]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_37:
				lea		r8, [vars]
				mov		r9d, 18 ; vars[18]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_38:
				lea		r8, [vars]
				mov		r9d, 19 ; vars[19]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_39:
				lea		r8, [vars]
				mov		r9d, 20 ; vars[20]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_40:
				lea		r8, [vars]
				mov		r9d, 21 ; vars[21]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_41:
				lea		r8, [vars]
				mov		r9d, 22 ; vars[22]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_42:
				lea		r8, [vars]
				mov		r9d, 23 ; vars[23]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_43:
				lea		r8, [vars]
				mov		r9d, 24 ; vars[24]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.case_44:
				lea		r8, [vars]
				mov		r9d, 25 ; vars[25]
				mov		eax, [r8 + r9*4]
				jmp		.end_case
			.default:
				mov		eax, -1
			.end_case:

		mov		rsp, rbp
		pop		rbp
		ret

	getind:
		push	rbp
		mov		rbp, rsp

		.cmps:
			cmp		dil, 97 ; is dil 'a'?
			je		.ret_0	
			cmp		dil, 98  ; is dil 'b'?
			je		.ret_1
			cmp		dil, 99 ; is dil 'c'?
			je		.ret_2
			cmp		dil, 100 ; is dil 'd'?
			je		.ret_3
			cmp		dil, 101 ; is dil 'e'?
			je		.ret_4
			cmp		dil, 102 ; is dil 'f'?
			je		.ret_5
			cmp		dil, 103 ; is dil 'g'?
			je		.ret_6
			cmp		dil, 104 ; is dil 'h'?
			je		.ret_7
			cmp		dil, 105 ; is dil 'i'?
			je		.ret_8
			cmp		dil, 106 ; is dil 'j'?
			je		.ret_9
			cmp		dil, 107 ; is dil 'k'?
			je		.ret_10
			cmp		dil, 108 ; is dil 'l'?
			je		.ret_11
			cmp		dil, 109 ; is dil 'm'?
			je		.ret_12
			cmp		dil, 110 ; is dil 'n'?
			je		.ret_13
			cmp		dil, 111 ; is dil 'o'?
			je		.ret_14
			cmp		dil, 112 ; is dil 'p'?
			je		.ret_15
			cmp		dil, 113 ; is dil 'q'?
			je		.ret_16
			cmp		dil, 114 ; is dil 'r'?
			je		.ret_17
			cmp		dil, 115 ; is dil 's'?
			je		.ret_18
			cmp		dil, 116 ; is dil 't'?
			je		.ret_19
			cmp		dil, 117 ; is dil 'u'?
			je		.ret_20
			cmp		dil, 118 ; is dil 'v'?
			je		.ret_21
			cmp		dil, 119 ; is dil 'w'?
			je		.ret_22
			cmp		dil, 120 ; is dil 'x'?
			je		.ret_23
			cmp		dil, 121 ; is dil 'y'?
			je		.ret_24
			cmp		dil, 122 ; is dil 'z'?
			je		.ret_25

		.rets:
			.ret_0:
				mov		eax, 0
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_1:
				mov		eax, 1
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_2:
				mov		eax, 2
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_3:
				mov		eax, 3
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_4:
				mov		eax, 4
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_5:
				mov		eax, 5
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_6:
				mov		eax, 6
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_7:
				mov		eax, 7
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_8:
				mov		eax, 8
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_9:
				mov		eax, 9
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_10:
				mov		eax, 10
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_11:
				mov		eax, 11
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_12:
				mov		eax, 12
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_13:
				mov		eax, 13
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_14:
				mov		eax, 14
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_15:
				mov		eax, 15
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_16:
				mov		eax, 16
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_17:
				mov		eax, 17
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_18:
				mov		eax, 18
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_19:
				mov		eax, 19
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_20:
				mov		eax, 20
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_21:
				mov		eax, 21
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_22:
				mov		eax, 22
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_23:
				mov		eax, 23
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_24:
				mov		eax, 24
				mov		rsp, rbp
				pop		rbp
				ret
			.ret_25:
				mov		eax, 25
				mov		rsp, rbp
				pop		rbp
				ret

		.ret_bad:
			mov		eax, -1
			mov		rsp, rbp
			pop		rbp
			ret
	
	prompt_str:
		push	rbp
		mov		rbp, rsp

		; printf("> ");
		lea		rdi, [prompt]
		call	printf wrt ..plt

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret
	
	input:
		push	rbp ; function prologue
		mov		rbp, rsp

		; fgets(str, 6, stdin);
		lea		rdi, [str]
		mov		rsi, MAX
		mov		rax, [stdin wrt ..got]
		mov		rdx, [rax]
		call	fgets wrt ..plt

		; if (str[0] == 0) return -1; // eof
		lea		rdi, [str]
		cmp		byte [rdi], 0 ; compare that str[0] == 0
		jne		.ret_zero ; if it doesn't, jmp to next cond
		mov		rax, -1 ; otherwise, return -1

		mov		rsp, rbp
		pop		rbp
		ret
		.ret_zero:

		; if (str[strlen(str)-1] != '\n') {
		; 	while((c = getchar()) != '\n' && c != EOF);
		; }
		lea		rdi, [str]
		call	strlen wrt ..plt
		lea		rdi, [str]
		dec		rax ; index of last char
		cmp		byte [rdi + rax], 10 ; compare str[length - 1] with \n
		je		.whl1_end
		jmp		.whl1_start

		.whl1_start: ; while loop
			call	getchar wrt ..plt
			cmp		rax, 10
			je		.whl1_end
			cmp		rax, -1
			je		.whl1_end
			jmp		.whl1_start
		.whl1_end:

		; fgets will include an extra newline if the num of chars read is less than max
		; if (str[strlen(str)-1] != '\n') str[strlen(str)-1] = '\0';
		lea		rdi, [str]
		call	strlen wrt ..plt
		lea		rdi, [str]
		dec		rax ; index of last char
		cmp		byte [rdi + rax], 10 ; compare str[length - 1] with \n
		jne		.no_newline ; if not equal, jump past next inst
		inc		rax ; true length
		cmp		rax, 1 ; is len == 1
		je		.no_newline
		dec		rax ; back to index notation
		mov		byte [rdi + rax], 0 ; otherwise clear the newline
		.no_newline:

		; if (str[0] == '\n' && strlen(str) == 1) str[0] = '\0';
		lea		rdi, [str]
		call	strlen wrt ..plt
		lea		rdi, [str]
		cmp		byte [rdi], 10
		jne		.not_enter
		cmp		rax, 1
		jne		.not_enter
		mov		byte [rdi], 0
		.not_enter:
		
		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

	clr_stck:
		push	rbp
		mov		rbp, rsp
		sub		rsp, 16 ; int i;

		mov		dword [rbp - 4], 0 ; i = 0

		; top = 0;
		mov		dword [top], 0

		; for (int i = 0; i < MAX; i++) stack[i] = 0;
		.lp1_cnd:
			cmp		dword [rbp - 4], MAX ; compare i to MAX
			jl		.lp1_start
			jmp		.lp1_end
		.lp1_start:
			lea		r8, [stack] ; r8 = stack
			mov		r9d, [rbp - 4] ; r9 = i;

			mov		dword [r8 + r9*4], 0 ; stack[i] = 0;

			inc		dword [rbp - 4]
			jmp		.lp1_cnd
		.lp1_end:

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

	clr_str:
		push	rbp
		mov		rbp, rsp
		sub		rsp, 16 ; int i

		mov		dword [rbp - 4], 0 ; i = 0

		; for (int i = 0; i < MAX; i++) str[i] = '\0';
		.lp1_cnd:
			cmp		dword [rbp - 4], 6 ; is i < 6
			jl		.start_lp1
			jmp		.end_lp1
		.start_lp1:
			lea		r8, [str] ; r8 = str;
			mov		r9d, [rbp - 4] ; r9 = i;
			mov		byte [r8 + r9], 0 ; str[i] = '\0';

			inc		dword [rbp - 4]
			jmp .lp1_cnd
		.end_lp1:

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

	clr_vals:
		push	rbp
		mov		rbp, rsp
		sub		rsp, 16 ; int i;

		mov		dword [rbp - 4], 0 ; i = 0

		; for (int i = 0; i < MAX; i++) vals[i] = 0;
		.lp1_cnd:
			cmp		dword [rbp - 4], MAX ; compare i to MAX
			jl		.lp1_start
			jmp		.lp1_end
		.lp1_start:
			lea		r8, [vals] ; r8 = vals;
			mov		r9d, [rbp - 4] ; r9 = i;

			mov		dword [r8 + r9*4], 0 ; vals[i] = 0;

			inc		dword [rbp - 4]
			jmp		.lp1_cnd
		.lp1_end:

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

	clr_vars:
		push	rbp
		mov		rbp, rsp
		sub		rsp, 16

		mov		dword [rbp - 4], 0 ; i = 0 = [rbp - 4];

		; for (int i = 0; i < 26; i++) vars[i] = 0;
		.lp_cnd:
			cmp		dword [rbp - 4], 26
			jl		.lp_start
			jmp		.lp_end
		.lp_start:
			lea		r8, [vars] ; r8 = vars;
			mov		r9d, [rbp - 4] ; r9 = i;
			mov		dword [r8 + r9*4], 0 ; vars[i] = 0;
			
			inc		dword [rbp - 4] ; i++;
			jmp		.lp_cnd
		.lp_end:

		xor		rax, rax
		mov		rsp, rbp
		pop		rbp
		ret

section .note.GNU-stack noalloc noexec nowrite progbits
