//---------------------------------------------------
// Helper functions for uprintf.  Logic to print
// various kinds of output using nothing from the
// standard library except `putchar()`.
//---------------------------------------------------
#include <stdint.h>

// All we will use from this is `putchar()`
#include <stdio.h>

// Print all the characters from the string pointed to by <string>
void uprintf_puts(const char *string) {
    while (*string != '\0') {
        putchar(*string++);
    }
}

// Print <number> in hexadecimal
// E.g., uprintf_putx(42) --> 2a
void uprintf_putx(uint64_t number) {
    const char hex_digits[16] = "0123456789abcdef";
    char output[17] = { 0 };
	int i;
    for (i = 15; i >= 0 && number > 0; --i) {
        output[i] = hex_digits[number % 16];
        number /= 16;
    }
    for (++i; i < 16; ++i) {
        putchar(output[i]);
    }
}

// Prints <number> in decimal (assuming unsigned semantics)
// E.g., uprintf_putu(42) --> 42
void uprintf_putu(uint64_t number) {
	const char hex_digits[10] = "0123456789";
    char output[21] = { 0 };
	int i;
    for (i = 19; i >= 0 && number > 0; --i) {
        output[i] = hex_digits[number % 10];
        number /= 10;
    }
    for (++i; i < 20; ++i) {
        putchar(output[i]);
    }
}

// Print <number> in decimal (assuming signed semantics)
// E.g., uprintf_putd(-42) --> -42
void uprintf_putd(int64_t number) {
    if (number < 0) {
        putchar('-');
        number *= -1;
    }
    uprintf_putu(number);
}

// Print <number> as binary digits ('0' or '1')
// E.g., uprintf_putb(42) --> 101010
void uprintf_putb(uint64_t number) {
	const char hex_digits[2] = "01";
    char output[65] = { 0 };
	int i;
    for (i = 63; i >= 0 && number > 0; --i) {
        output[i] = hex_digits[number % 2];
        number /= 2;
    }
    for (++i; i < 64; ++i) {
        putchar(output[i]);
    }

}
