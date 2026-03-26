#include <stdio.h>
#include <stdint.h>
#include <assert.h>
#include "ops.h"
#include "funcs.h"

/*************/
/*  Test Ops */
/*************/

void test_NOT() {
	uint16_t acc = 0x39b2;
	uint16_t val = 0x1408;
	int pc = 35;

	NOT(val);

	printf("val is 0x%04x\n", val);
	printf("~(val -> acc) is 0x%04x\n\n", acc);
	assert(acc == 0xebf7);
}

void test_SHL() {
	uint16_t acc = 0x1eb2;
	uint16_t val = 0x0004;
	int pc = 35;

	printf("ACC is 0x%04x before shift\n", acc);
	SHL(val);
	printf("ACC is 0x%04x after shift\n\n", acc);

	assert(acc == 0xeb20);
}

void test_SHR() {
	uint16_t acc = 0x1eb2;
	uint16_t val = 0x0004;
	int pc = 35;

	printf("ACC is 0x%04x before shift\n", acc);
	SHR(val);
	printf("ACC is 0x%04x after shift\n\n", acc);

	assert(acc == 0x01eb);
}

void test_INC() {
	uint16_t acc = 0x1eb2;
	uint16_t val = 0x0004;
	int pc = 35;

	printf("ACC is 0x%04x before inc\n", acc);
	INC(val);
	printf("ACC is 0x%04x after inc\n\n", acc);

	assert(acc == 0x1eb3);
}

void test_DEC() {
	uint16_t acc = 0x1eb2;
	uint16_t val = 0x0004;
	int pc = 35;

	printf("ACC is 0x%04x before dec\n", acc);
	DEC(val);
	printf("ACC is 0x%04x after dec\n\n", acc);

	assert(acc == 0x1eb1);
}

void test_JMP() {
	uint16_t acc = 0x1eb2;
	uint16_t val = 0x0004;
	int pc = 0x0035;

	printf("PC is 0x%04x before jmp\n", pc);
	JMP(val);
	printf("PC is 0x%04x after jmp\n\n", pc);

	assert(pc == 0x0004);
}

void test_JAZ() {
	uint16_t acc = 0x1eb2;
	uint16_t val = 0x0004;
	int pc = 0x0035;

	printf("ACC is 0x%04x and PC is 0x%04x before jmp\n", acc, pc);
	JAZ(val);
	printf("PC is 0x%04x after jmp\n", pc);

	assert(pc == 0x0035);
	
	acc = 0x0000;

	printf("ACC is 0x%04x and PC is 0x%04x before jmp\n", acc, pc);
	JAZ(val);
	printf("PC is 0x%04x after jmp\n\n", pc);

	assert(pc == 0x0004);
}

void test_LDA() {
	uint16_t acc = 0x1eb2;
	uint16_t val = 0x0f04;
	int pc = 0x0035;

	printf("ACC is 0x%04x before lda\n", acc);
	LDA(val);
	printf("ACC is 0x%04x after lda\n\n", acc);

	assert(acc == 0x0f04);
}

void test_STA() {
	uint16_t acc = 0x1eb2;
	uint16_t val = 0x0f04;
	int pc = 0x0035;

	printf("val is 0x%04x before sta\n", val);
	STA(val);
	printf("val is 0x%04x after sta\n\n", val);

	assert(val == 0x1eb2);
}

void test_AND() {
	uint16_t acc = 0x1eb2; // 0001 1110 1011 0010
	uint16_t val = 0x0f04; // 0000 1111 0000 0100
	int pc = 0x0035;

	printf("ACC is 0x%04x before AND\n", acc);
	AND(val); // 0000 1110 0000 0000
	printf("ACC is 0x%04x after AND\n\n", acc);

	assert(acc == 0x0e00);
}

void test_ORR() {
	uint16_t acc = 0x1eb2; // 0001 1110 1011 0010
	uint16_t val = 0x0f04; // 0000 1111 0000 0100
	int pc = 0x0035;

	printf("ACC is 0x%04x before ORR\n", acc);
	ORR(val); // 0001 1111 1011 0110
	printf("ACC is 0x%04x after ORR\n\n", acc);

	assert(acc == 0x1fb6);
}

void test_XOR() {
	uint16_t acc = 0x1eb2; // 0001 1110 1011 0010
	uint16_t val = 0x0f04; // 0000 1111 0000 0100
	int pc = 0x0035;

	printf("ACC is 0x%04x before XOR\n", acc);
	XOR(val); // 0001 0001 1011 0110
	printf("ACC is 0x%04x after XOR\n\n", acc);

	assert(acc == 0x11b6);
}

void test_OUT() {
	uint16_t acc = 0x002a;
	uint16_t val = 0x0000;
	int pc = 0x0035;

	printf("OUT is 0x%04x for hex\n", acc);
	OUT(val);
	printf("\n");

	val += 1;
	printf("OUT is %d for dec\n", acc);
	OUT(val);
	printf("\n");

	val += 1;
	printf("OUT is %c for char\n", acc);
	OUT(val);
	printf("\n");
}

/**************/
/* Test Funcs */
/**************/

void test_RAM_SIZE() {
	printf("RAM_SIZE is %d\n\n", RAM_SIZE);
	assert(RAM_SIZE == 4096);
}

void test_ACC() {
	printf("ACC is %d\n\n", ACC);
	assert(ACC == 0);
}

void test_PC() {
	printf("PC is %d\n\n", PC);
}

void test_clear() {
	uint8_t ram[] = {0x01, 0xff, 0x00, 0x2b, 0xe4};
	int SIZE = sizeof(ram)/sizeof(ram[0]);

	printf("before clear ram is ");
	for (int i = 0; i < SIZE; i++) {
		printf("%02x ", ram[i]);
	}
	printf("\n");

	clear(ram, SIZE);

	printf("after clear ram is ");
	for (int i = 0; i < SIZE; i++) {
		printf("%02x ", ram[i]);
	}
	printf("\n\n");

	for (int k = 0; k < SIZE; k++) {
		assert(ram[k] == 0x00);
	}
}

void test_c_to_h() {
	char c = 'f';

	uint8_t hex = ctoh(c);
	printf("char is %c and hex is 0x%02x\n", c, hex);

	assert(hex == 0x0f);

	c = '0';
	hex = ctoh(c);
	printf("char is %c and hex is 0x%02x\n", c, hex);

	assert(hex == 0x00);

	printf("\n\n");
}
void test_move_RAM() {
	clear(RAM, RAM_SIZE);

	char string[] = {'1', 'c', '8', '0', '\0'};
	//char string[] = {'1', 'c', '8', '0'};

	int string_SIZE = sizeof(string)/sizeof(string[0]);

	printf("string is ");
	for (int i = 0; i < string_SIZE - 1; i++) {
		printf("%c", string[i]);
	}
	printf("\n");

	move_to_RAM(string, string_SIZE);

	printf("RAM is ");
	for (int j = 0; j < (string_SIZE-1)/2; j++) {
		printf("0x%02x ", RAM[j]);
	}
	printf("\n\n");
	
	assert(RAM[0] == 0x1c);
	assert(RAM[1] == 0x80);
	assert(RAM[2] == 0x00);

	clear(RAM, RAM_SIZE);
}

void test_store() {
	clear(RAM, RAM_SIZE);
	printf("storing BE 0x801c at RAM[0]\n");
	printf("RAM[0] before store is 0x%02x%02x\n", RAM[0], RAM[1]);
	store(0, 0x801c);
	printf("RAM[0] after store is 0x%02x%02x\n\n", RAM[0], RAM[1]);
	assert(RAM[0] == 0x1c);
	assert(RAM[1] == 0x80);
	clear(RAM, RAM_SIZE);
}

void test_load() {
	clear(RAM, RAM_SIZE);
	store(0, 0x801c);
	uint16_t val = load(0);
	printf("val at RAM[0] is 0x%04x\n\n", val);
	assert(val == 0x801c);
}

int main() {
	printf("\n");

	/* test ops */
	test_NOT();
	test_SHL();
	test_SHR();
	test_INC();
	test_DEC();
	test_JMP();
	test_JAZ();
	test_LDA();
	test_STA();
	test_AND();
	test_ORR();
	test_XOR();
	test_OUT();

	/* test funcs */
	test_RAM_SIZE();
	test_ACC();
	test_PC();
	test_clear();
	test_c_to_h();
	test_move_RAM();
	test_store();
	test_load();

	return 0; // tests ran all well :)
}
