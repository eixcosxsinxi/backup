#include <stdio.h>
#include <string.h>

#define MAXLEN 20

int main()
{
	char s[MAXLEN] = "Hello World";
	printf("%s\n", s);
	strcpy(s, "Howdy");
	printf("%s\n", s);
}
