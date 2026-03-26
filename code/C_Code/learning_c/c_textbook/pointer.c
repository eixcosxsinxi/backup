#include <stdio.h>

int main(void)
{
// to test referencing and dereferencing
	int x = 3;

	int * a = &x;

	int b = *a;

	printf("%i\n%p\n%i\n", x, a, b);
	printf("\n");

	// to test apple = sizeof (int) * p; when p is not a pointer
	int apple;
	int p;
	printf("sizeof (int): %i\n", (int) sizeof(int));

	for (p = 0; p < 10; p++)
	{
		apple = sizeof (int) * p;
		printf("%i\n", apple);
	}

	// to test apple = sizeof (int) * p; when p is a pointer
	printf("\n");
	char ch = 'h';
	char * q = &ch;
	apple = sizeof (int) * q;
	printf("%i\n", apple);

	return 0;
}
