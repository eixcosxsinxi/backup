#include <stdio.h>
#include <stdlib.h>

void print_contents(const char *file_name)
{
	FILE *file;
	char c;

	file = fopen(file_name, "r");
	
	if (file == NULL)
	{
		printf("Unable to open file %s", file_name);
	}
	
	while ((c = fgetc(file)) != EOF)
	{
		putchar(c);
	}
	
	fclose(file);
}

int main(int argc, char *argv[])
{
	if (argc == 1)
	{
		printf("Usage: %s filename\n", argv[0]);
		return 1;
	}

	if (argc >= 2)
	{
		if (argc == 2)
		{
			printf("Contents of %s:\n\n", argv[1]);
			print_contents(argv[1]);
			return 0;
		}
		
		else
		{
			printf("You found the secret.\n\n");
			
			int c;
			for (int i = 1; i < (argc - 1); i++)
			{
				c = i;
				printf("Contents of %s:\n\n", argv[i]);
				print_contents(argv[i]);
				printf("\n");
			}
			printf("Contents of %s:\n\n", argv[++c]);
			print_contents(argv[c]);

			return 0;
		}
	}
}
