#include <stdio.h>
#include <stdint.h>
#include "funcs.h"

uint8_t RAM[4096];
int RAM_SIZE = sizeof(RAM)/sizeof(RAM[0]);
uint16_t ACC = 0;
int PC = 0;

void clear(uint8_t ram[], int SIZE) {
	for (int i = 0; i < SIZE; i++) {
		ram[i] = 0x00;
	}
}

uint16_t ctoh(char c) { // got from https://stackoverflow.com/questions/26839558/hex-char-to-int-conversion
	if (c >= '0' && c <= '9') return c - '0';
	if (c >= 'A' && c <= 'F') return c - 'A' + 10;
	if (c >= 'a' && c <= 'f') return c - 'a' + 10;
}

void store(int address, uint16_t val) {
	uint8_t first = val << 8 >> 8;
	uint8_t second = val >> 8;

	RAM[address] = first;
	RAM[address+1] = second;
}

uint16_t load(int address) {
	uint16_t val = (RAM[address+1] << 8) + RAM[address];
	return val;
}

void move_to_RAM(char string[], int string_SIZE) {
	int k = 0;
	uint16_t hex;

	for (int i = 0; i < string_SIZE - 1; i++) {
		hex = (ctoh(string[i])<<4)+(ctoh(string[++i])<<0)+(ctoh(string[++i])<<12)+(ctoh(string[++i])<<8);
		store(k, hex);
		k+=2;
	}
}

void file_to_RAM(char *filename) {
	// TODO: add more checks to make sure size is alright and file exists
	
	FILE* file = fopen(filename, "rb");
	fseek(file, 0, SEEK_END);

	long file_size = ftell(file);

	fseek(file, 0, SEEK_SET);
	
	fread(RAM, 1, file_size, file);
	
	fclose(file);
}

void dump() {
	int start, index, length, end, count = 16;
	printf("\033[A\033[2Cd ");
	scanf("%x %x", &start, &length);
	index = start;
	end = start + length;

	int remainder = start % 16;
	int line_number = start - remainder;

	while (index != end) {
		if (count == 16) {
			count = 0;
			printf("\n0x%03x     ", line_number);
			line_number += 16;
		}
		if (remainder != 0) {
			for (int i = 0; i < remainder; i++) {
				printf("-- ");
			}
			count = remainder;
			remainder = 0;
		}
		printf("%02x ", RAM[index]);
		index++;
		count++;
	}
	if (16-(end%16) != 16) remainder = 16 - (end%16);
	for (int j = 0; j < remainder; j++) printf("-- ");
	printf("\n");
}

void edit() {
	int address, val;
	printf("\033[A\033[2Ce ");
	scanf("%x %x", &address, &val);
	while (address < 0x000 || address > 0xfff || val < 0x00 || val > 0xff) {
		if (address < 0x000 || address > 0xfff) {
			printf("address out of bounds\n? e ");
			scanf("%x %x", &address, &val);
		}
		if (val < 0x00 || val > 0xff) {
			printf("value out of bounds\ne ");
			scanf("%x %x", &address, &val);
		}
	}
	RAM[address] = val;
}

int quit() {
	return 1;
}

void help() {
	printf("Usage: ./BigBoyComputer [OPTIONS] [FILE]\n\n");
	printf("Run or debug programs on the BigBoy computer architecture.\n\n");
	printf("OPTIONS:\n");
	printf("  -r, --run          Run the program without debugging\n");
	printf("  -d, --debug        Run in debug mode with interactive prompt\n");
	printf("  -h, --help         Display help message and exit\n\n");
	printf("ARGUMENTS:\n");
	printf("  FILE               Binary file containing the program to execute\n");
	printf("                     (if omitted, uses hardoded default program)\n\n");
	printf("DEBUG MODE COMMANDS:\n");
	printf("\nenter command first then enter any arguments.\n\n");
	printf("  s                  Step through one instruction\n");
	printf("  r                  Run program until halt\n");
	printf("  a                  Print value of accumulator and program counter\n");
	printf("  d <start> <len>    Dump memory from start address for length bytes\n");
	printf("  e <address> <val>  Edit memory at address setting to value\n");
	printf("  q                  Quit program debugger\n");
	printf("  h                  Show debug commands help\n");
	printf("\n");
}

void debug_help() {
	printf("DEBUG MODE COMMANDS:\n");
	printf("\nenter command first then enter any arguments.\n\n");
	printf("  s                  Step through one instruction\n");
	printf("  r                  Run program until halt\n");
	printf("  a                  Print value of accumulator and program counter\n");
	printf("  d <start> <len>    Dump memory from start address for length bytes\n");
	printf("  e <address> <val>  Edit memory at address setting to value\n");
	printf("  q                  Quit program debugger\n");
	printf("  h                  Show debug commands help\n");
	printf("\n");
}
