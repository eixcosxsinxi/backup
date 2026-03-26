#include <stdio.h>

int main()
{
	int i;
	int array[] = {1,2,3,4,5,6,7,8,9,10};

	for (i = 0; i < 10; i = i + 2)
	{
		printf("%i\n", array[i]);
	}
}
