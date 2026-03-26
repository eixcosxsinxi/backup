#include <stdio.h>

extern long add_numbers(long a, long b);

int main() {
	long result = add_numbers(2, 3);
	printf("number is %ld\n", result);
	return 0;
}
