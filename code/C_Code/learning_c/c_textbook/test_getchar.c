#include <stdio.h>

struct token
{
	char type;
	char string[10];
};

struct token this;
int (main) (void)
{
	char * p = this.string;
	int index = 0;

	while ((p[index++] = getchar()) != ' ');
	printf("%s\n", p);
	printf("%s\n", this.string);
	
	return 0;
}
