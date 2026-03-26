CFLAGS = -g
ASMFLAGS = -g -f elf64

C_OBJS = prototype.o
ASM_OBJS = RPNCalc.o

all: RPNCalc prototype

RPNCalc: $(ASM_OBJS)
	gcc $(CFLAGS) -o $@ $^

prototype: $(C_OBJS)
	gcc $(CFLAGS) -o $@ $^ 

$(C_OBJS): %.o: %.c
	gcc -c $(CFLAGS) -o $@ $^

$(ASM_OBJS): %.o: %.asm
	nasm $(ASMFLAGS) -o $@ $^

clean:
	rm -f RPNCalc prototype $(C_OBJS) $(ASM_OBJS)
