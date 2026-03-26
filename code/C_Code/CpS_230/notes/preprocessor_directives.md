## directives
- #include includes header files
- #define defines a macro that substitutes the name with the value.
    you can define methods #define ABS(a) (((a) > 0) ? (a) : -(a))
- function prototypes: double area(double r) -> the naming of the double to be r is optional, only double area(double) is necessary
suround all header files with #ifndef NAME_HERE_H and #define NAME_HERE_H and close with #endif

the header file only defines prototypes and is kind of like a "trust me, the implementation is in another file."

## structs
a struct is a collection of one or more variables under one name

struct point {
    int x, y;
};

now to use it,
struct point p1, p2l
p1.x = 5;
p1.y = 13;
p2.x = 13;
p2.y = -21

can return a struct from a func

struct point make_point(int x, int y) {
    struct point pt;
    pt.x = x;
    pt.y = y;
    return pt;
}

can make a struct pointer

struct point p1, *p2;
p1.x = 5;
p1.y = 8;

p2 = &p1;

(*p2).x = 13;

or for line 41,

p2->y = 21; // syntactic sugar

can do an array of structures

srand(time(NULL)); // seeded random number


## unions

a variable that may hold at different times different variables of different types and sizes

// union.h
#ifndef UNION_H
#define UNION_H

union one {
    int i;
    float f;
    char c;
    char *str;
}

#endif

can be used for polymorphism

#include "union.h"

union one x;
char str[] = "hello, world!";

x.i = 0x59.
x.f = 42.0f
x.c = '@';
x.str = str;

can print as each different type after each setting because the union acts like each different type


## typedef

in the union.h,

typedef union one fun;

basically acts like a macro for types.

## built-in types

// implicit/ambiguous-size interger types
char
unsigned char
short
unsigned short
int
unsigned int
long
unsigned long
long long
unsigned long long

// explicit size interger types (must include stdint.h)
// boolean type (must include stdbool.h)

## bit-wise operations
