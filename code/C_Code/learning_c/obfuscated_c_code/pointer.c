#include <stdio.h>

int main() {
	long a = 5, b = 7, c = 12, d = 19;

	long* p = &a;

	for (int i = 0; i < 4; i++) {
		*p += *(p+i);
	}

	printf("sum is %ld\n", (*p) - d);

	return 0;
}
