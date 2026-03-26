### Context
- UNIX written in PDP-11 assembly in 1969
- BCPL (basic combined programming language)
- B written as an improvement of BCPL
- C written as an improvement of B
- UNIX re-written in C to be portable in 1973
- C and UNIX made available in 1975 and bought by universities
- massively influential
- still heavily used

### C as "Portable Assembly"
- can be compiled into any machine code
- some languages directly compile to C
- minimal abstractions

### Hello World

#include "stdio.h"

int main() {
    printf("hello world\n");
    return 0;
}

the pound sign (#) is a preprocessor directive that literally just copies and pastes the header file

- printf
- scanf

these two are funtions from the stdio header file. the f at the end stands for formatted

quotes ("") include from local directory, and <> include from the library directory

ampersand (&) means address of
star (*) goes to the address of and gets the value
therefore, *&x; the star and ampersand cancel out

there is no built in strings or booleans

strings are made as character arrays.
char name[80];
at the end of every string is the 'null' byte or '\0' or a bunch of 0's at the end

### Arrays
int numbers[7] creates space for 7 integers on the stack
numbers is filled with indeterminate numbers so you should fill it with 0's to start:

for (int i = 0; i < 7; i++) {
    numbers [i] = 0;
}

when you declare an array, the array variable (numbers) holds the address of the array so 'numbers = &numbers'

the first number of an array is at index 0 because you add 0 to the address to get the first element.

you can make a pointer variable int *ptr and set it equal to the pointer 'number' which then lets you use ptr in the loop instead of numbers[i]

### Strings
A C String is an array of characters terminated by a NULL byte

