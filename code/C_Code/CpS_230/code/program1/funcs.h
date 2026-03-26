#ifndef FUNCS_H
#define FUNCS_H

#include <stdint.h>

extern uint8_t RAM[4096];
extern int RAM_SIZE;
extern uint16_t ACC;
extern int PC;

void clear(uint8_t ram[], int SIZE);
uint16_t ctoh(char c);
void move_to_RAM(char string[], int string_SIZE);
void file_to_RAM(char* filename);
void store(int address, uint16_t val);
uint16_t load(int address);
void dump();
void edit();
int quit();
void help();
void debug_help();

#endif
