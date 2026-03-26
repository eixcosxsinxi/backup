#include <stdio.h>
#include <string.h>
#include <ctype.h>
#include <stdlib.h>
#define MAXTOKENLEN 64
#define MAXTOKENS 100

enum type_tag {IDENTIFIER, QUALIFIER, TYPE};

struct token
{
	char type;
	char string[MAXTOKENLEN];
};

struct token stack[MAXTOKENS];
struct token this;

int top = -1;

#define push(s) stack[++top] = s;

/* This figures out the type of the identifier and returns it
 * in the form of the type_tag enum */
enum type_tag classify_string(void)
{
	char *s = this.string;
	if (!strcmp(s, "const"))
	{
		strcpy(s, "read-only");
		return QUALIFIER;
	}
	if (!strcmp(s, "volatile")) return QUALIFIER;
	if (!strcmp(s, "restrict")) return QUALIFIER;
	if (!strcmp(s, "void")) return TYPE;
	if (!strcmp(s, "char")) return TYPE;
	if (!strcmp(s, "int")) return TYPE;
	if (!strcmp(s, "signed")) return TYPE;
	if (!strcmp(s, "unsigned")) return TYPE;
	if (!strcmp(s, "short")) return TYPE;
	if (!strcmp(s, "long")) return TYPE;
	if (!strcmp(s, "double")) return TYPE;
	if (!strcmp(s, "float")) return TYPE;
	if (!strcmp(s, "struct")) return TYPE;
	if (!strcmp(s, "enum")) return TYPE;
	if (!strcmp(s, "union")) return TYPE;
	return IDENTIFIER;
}

/* This grabs the next token */
void gettoken(void)
{
	char *p = this.string;

	while ((*p = getchar()) == ' '); /* reads past any spaces */
	if (isalnum(*p)) /* It starts with an alpha-numeric value */
	{
		/* checks each subsequent letter in identifier
		 * and adds null character to end of p */
		while (isalnum(*++p=getchar()));
		ungetc(*p, stdin);
		*p = '\0';
		this.type = classify_string();
		return;
	}
	/* to check if type is a pointer because '*' can be difficult */
	if (*p == '*')
	{
		strcpy(this.string, "pointer to");
		this.type = '*';
		return;
	}
	/* by this point, all multiple character identifiers will have been 
	 * identified and the remaining types will be single characters */
	this.string[1] = '\0';
	this.type = *p;
	return;
}
/* the actual parser */
void read_to_first_identifier()
{
	gettoken();
	while (this.type != IDENTIFIER)
	{
		push(this);
		gettoken();
	}
	printf("%s is ", this.string);
	gettoken();
}

void deal_with_arrays()
{
	while (this.type == '[')
	{
		printf("array ");
		gettoken();
		/* can be either a digit or number */
		if (isdigit(this.string[0]))
		{
			printf("0..%d ", atoi(this.string)-1);
			gettoken(); /* will read to the ']' */
		}
		gettoken(); /* will read past the ']' */
		printf("of ");
	}
}

void deal_with_func_args()
{
	//char arr[MAXTOKENLEN];
	//char* contents = arr;
	//int count = 0;

	while (this.type != ')')
	{
		//contents[count++] = this.type;
		gettoken();
	}
	gettoken();
	printf("function returning ");
}

void deal_with_pointers()
{
	while (stack[top].type == '*')
	{
		printf("%s ", stack[top--].string);
	}
}

/* this will parse any possible array or function after the identifier */
void deal_with_declarator()
{
	switch (this.type)
	{
		case '[':
			deal_with_arrays();
			break;
		case '(':
			deal_with_func_args();
	}
	deal_with_pointers();

	/* identify tokens that were stacked in the process of
	 * finding identifier */
	while (top >= 0)
	{
		if (stack[top].type == '(')
		{
			top--;
			gettoken(); /* to read past ')' */
			deal_with_declarator();
		}
		else
		{
			printf("%s ", stack[top--].string);
		}
	}
}

int main()
{
	read_to_first_identifier();
	deal_with_declarator();
	printf("\n");
	return 0;
}
