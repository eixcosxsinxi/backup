CFLAGS = -g -Wall -Wextra 

ASMFLAGS = -g -f elf64

C_OBJS = demo_uprintf.o \
	uhelpers.o

ASM_OBJS = uprintf.o

all: demo_uprintf

$(C_OBJS):%.o:%.c
	gcc $(CFLAGS) -c -o $@ $^

$(ASM_OBJS):%.o:%.asm
	nasm $(ASMFLAGS) -o $@ $^

demo_uprintf: $(C_OBJS) $(ASM_OBJS)
	gcc $(CFLAGS) -o $@ $^

clean:
	rm -f demo_uprintf $(C_OBJS) $(ASM_OBJS)
