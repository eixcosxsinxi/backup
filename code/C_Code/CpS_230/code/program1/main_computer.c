#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include "ops.h"
#include "funcs.h"

void (*ops[16])(uint16_t val);

void init_ops(void) {
	ops[0] = HLT;
	ops[1] = NOT;
	ops[2] = SHL;
	ops[3] = SHR;
	ops[4] = INC;
	ops[5] = DEC;
	ops[6] = JMP;
	ops[7] = JAZ;
	ops[8] = LDA;
	ops[9] = STA;
	ops[10] = ADD;
	ops[11] = AND;
	ops[12] = ORR;
	ops[13] = XOR;
	ops[14] = OUT;
	ops[15] = IMP;
}

uint16_t fetch() {
	return load(PC);
}

int execute(uint16_t inst) {
	uint16_t op = inst, val = inst;

	op &= 0xF000; // To bitmask the first hex val
	op >>= 12; // to shift that hex val over to least bit

	val &= 0x0FFF; // to bitmask the operand
	
	ops[op](val);

	return 0;
}

int step() {
	uint16_t inst = fetch();
	execute(inst); // i couldn't find a way to write a seperate decode function
	
	PC += 2; // each inst is 2 RAM slots
	return 0;
}

int run() {
	while (load(PC) != 0x0000) { // until it reaches a hlt
		if (PC > 4095) { // out of bounds
			return -1;
		}

		step();

	}

	return 0;
}

void printRAM() {
	for (int i = 0; i < RAM_SIZE; i++) {
		printf("%02x ", RAM[i]);
	}
	printf("\n\n");
}

int scan_input() {
	char c;
	int q = 0;

	printf("> ");
	scanf(" %c", &c);

	switch (c) {
		case 'd':
			dump();
			break;
		case 'e':
			edit();
			break;
		case 'a':
			printf("ACC is 0x%04x and PC is 0x%03x\n", ACC, PC);
			break;
		case 's':
			step();
			break;
		case 'r':
			run();
			break;
		case 'q':
			q = quit();
			break;
		case 'h':
			debug_help();
			break;
		default:
			break;
	}

	return q;
}

void set_default() {
	char string[] = "1c801ec00690000020b0167002e01c8000401c90006000004142430018000080ff00";
	int string_SIZE = sizeof(string)/sizeof(string[0]);

	move_to_RAM(string, string_SIZE);
}

void debug() {
	int quit = 0;
	while (!quit) {
		quit = scan_input();
	}
}

int main(int argc, char* argv[]) {
	clear(RAM, RAM_SIZE);
	init_ops();
	
	if ((argc == 1) || ((argc == 2) && (argv[1][0] == '-'))) {
		set_default();
	} else {
		char* filename = NULL;
		if (argc == 2) filename = argv[1];
		else if (argc == 3) filename = argv[2];
		file_to_RAM(filename);
	}

	if ((argc == 1) || ((argc == 2) && (argv[1][0] != '-'))) {
		run();
		return 0; // program ran all good :)
	} else {
		if (argv[1][1] == '-') {
			if (strcmp(argv[1], "--run") == 0) {
				run();
				return 0; // program ran all good :)
			} else if (strcmp(argv[1], "--debug") == 0) {
				debug();
				return 0; // program ran all good :)
			} else if (strcmp(argv[1], "--help") == 0) {
				help();
				return 0; // program ran all good :)
			} else {
				fprintf(stderr, "Error: Invalid option\n");
				fprintf(stderr, "Try '%s --help' for more information.\n", argv[0]);
				return 1;
			}
		} else {
			switch (argv[1][1]) {
				case 'r':
					run();
					return 0; // program ran all good :)
					break;
				case 'd':
					debug();
					return 0; // program ran all good :)
					break;
				case 'h':
					help();
					return 0; // program ran all good :)
					break;
				default:
					fprintf(stderr, "Error: Invalid option\n");
					fprintf(stderr, "Try '%s --help' for more information.\n", argv[0]);
					return 1;
					break;
			}
		}
	}
}
