#include <stdio.h>
#include <stdint.h>
#include "funcs.h"
#include "ops.h"

void HLT(uint16_t val) {
	/* printf("\nHLT\n"); */
}
void NOT(uint16_t val) {
	/* printf("inst is NOT\n"); */
	ACC = ~ACC;
	/* printf("ACC is 0x%04x\n\n", ACC); */
}
void SHL(uint16_t val) {
	ACC <<= val;
}
void SHR(uint16_t val) {
	ACC >>= val;
}
void INC(uint16_t val) {
	/* printf("inst is INC\n"); */
	/* printf("ACC is 0x%04x\n", ACC); */
	ACC += 1;
	/* printf("ACC is 0x%04x\n\n", ACC); */
}
void DEC(uint16_t val) {
	/* printf("inst is DEC\n"); */
	/* printf("ACC is 0x%04x\n", ACC); */
	ACC -= 1;
	/* printf("ACC is 0x%04x\n\n", ACC); */
}
void JMP(uint16_t val) {
	/* printf("PC is %d\n", PC); */
	PC = val - 2;
	/* printf("PC is %d\n\n", PC); */
}
void JAZ(uint16_t val) {
	/* printf("inst is JAZ(0x%03x)\n", val); */
	/* printf("ACC is 0x%04x\n", ACC); */
	if (ACC == 0) {
		printf("\n");
		JMP(val);
	}
	/* printf("PC is %d\n\n", PC); */
}
void LDA(uint16_t val) {
	/* printf("inst is LDA(0x%03x)\n", val); */
	/* printf("RAM[0x%04x] is 0x%04x\n", val, load(val)); */
	ACC = load(val);
	/* printf("ACC is 0x%04x\n", ACC); */
	/* printf("PC is %d\n\n", PC); */
}
void STA(uint16_t val) {
	/* printf("inst is STA(0x%03x)\n", val); */
	store(val, ACC);
	/* printf("RAM[0x%04x] is 0x%04x\n", val, load(val)); */
	/* printf("ACC is 0x%04x\n", ACC); */
	/* printf("PC is %d\n\n", PC); */
}
void ADD(uint16_t val) {
	/* printf("inst is ADD\n"); */
	/* printf("ACC is 0x%04x\n", ACC); */
	/* printf("RAM[0x%04x] is 0x%04x\n", val, load(val)); */
	ACC += load(val);
	/* printf("ACC is 0x%04x\n", ACC); */
	/* printf("PC is %d\n\n", PC); */
}
void AND(uint16_t val) {
	/* printf("inst is AND(0x%03x)\n", val); */
	/* printf("RAM[0x%04x] is 0x%04x\n", val, load(val)); */
	uint16_t tmp = load(val);
	ACC &= tmp;
	/* printf("ACC is 0x%04x\n", ACC); */
	/* printf("PC is %d\n\n", PC); */
}
void ORR(uint16_t val) {
	/* printf("inst is ORR(0x%03x)\n", val); */
	/* printf("RAM[0x%04x] is 0x%04x\n", val, load(val)); */
	uint16_t tmp = load(val);
	ACC |= tmp;
	/* printf("ACC is 0x%04x\n", ACC); */
	/* printf("PC is %d\n\n", PC); */
}
void XOR(uint16_t val) {
	/* printf("inst is ORR(0x%03x)\n", val); */
	/* printf("RAM[0x%04x] is 0x%04x\n", val, load(val)); */
	uint16_t tmp = load(val);
	ACC ^= tmp;
	/* printf("ACC is 0x%04x\n", ACC); */
	/* printf("PC is %d\n\n", PC); */
}
void OUT(uint16_t val) {
	/* printf("inst is OUT(%d)\n\n", val); */
	/* printf("OUT: "); */
	switch (val) {
		case 0x0000:
			printf("%04x", ACC);
			break;
		case 0x0001:
			printf("%d", ACC);
			break;
		case 0x0002:
			printf("%c", ACC);
			break;
	}
	/* printf("\n\n"); */
}
void IMP(uint16_t val) {
	/* printf("inst is IN(%d)\n\n", val); */
	/* printf("IN: "); */
	uint16_t* ptr = &ACC;
	switch (val) {
		case 0x0000:
			scanf("%04x", ptr);
			break;
		case 0x0001:
			scanf("%d", ptr);
			break;
		case 0x0002:
			scanf("%c", ptr);
			break;
	}
}
