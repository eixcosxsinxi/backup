#include <stdio.h>

int main() {

	char c1, c2;

	printf("? ");
	if (scanf("%c %c", &c1, &c2) != 1 && c2 >= c1) {
		for (int i = 0; i < c2-c1+1; i++) {
			printf("%c: %3d (0x%02x)\n", c1+i, c1+i, c1+i);
		}
	} else {
		printf("error\n");
	}

	return 0;
}
