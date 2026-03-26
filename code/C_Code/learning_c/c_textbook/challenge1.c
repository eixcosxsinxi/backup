#include <time.h>
#include <stdio.h>

int main(void)
{
	time_t max = (time_t) -1;
	max >>= 1;
	char *string = ctime(&max);
	printf("%s", string);
	return 0;
}
