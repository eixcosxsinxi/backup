#include <stdio.h>
//#include <string.h>

#define MAX 129

char str[MAX];
int vals[MAX];
int stack[MAX];
int vars[26];

int top = 0;

int strlen(s)
	const char *s;
{
    int len = 0;
    while (*s++) len++;
    return len;
}

void uprintf_putx (number) // TODO: implement in Assembly
	int number;
{
	//static const char hex_digits[16] = "0123456789abcdef";

	static const char hex_digits[16] = {
    '0','1','2','3','4','5','6','7',
    '8','9','a','b','c','d','e','f'
	};

	static char output[17];// = {0};
	int i;
	for (i = 15; i >= 0 && number > 0; --i) {
		output[i] = hex_digits[number % 16];
		number /= 16;
	}
	for (++i; i < 16; ++i) {
		putchar(output[i]);
	}
}

int getval(c) 
	char c;
{
	switch (c) {
		case '0':
			return 0;
		case '1':
			return 1;
		case '2':
			return 2;
		case '3':
			return 3;
		case '4':
			return 4;
		case '5':
			return 5;
		case '6':
			return 6;
		case '7':
			return 7;
		case '8':
			return 8;
		case '9':
			return 9;
		case 'A':
			return 10;
		case 'B':
			return 11;
		case 'C':
			return 12;
		case 'D':
			return 13;
		case 'E':
			return 14;
		case 'F':
			return 15;
		case 'G':
			return 16;
		case 'H':
			return 17;
		case 'I':
			return 18;
		case 'a':
			return vars[0];
		case 'b':
			return vars[1];
		case 'c':
			return vars[2];
		case 'd':
			return vars[3];
		case 'e':
			return vars[4];
		case 'f':
			return vars[5];
		case 'g':
			return vars[6];
		case 'h':
			return vars[7];
		case 'i':
			return vars[8];
		case 'j':
			return vars[9];
		case 'k':
			return vars[10];
		case 'l':
			return vars[11];
		case 'm':
			return vars[12];
		case 'n':
			return vars[13];
		case 'o':
			return vars[14];
		case 'p':
			return vars[15];
		case 'q':
			return vars[16];
		case 'r':
			return vars[17];
		case 's':
			return vars[18];
		case 't':
			return vars[19];
		case 'u':
			return vars[20];
		case 'v':
			return vars[21];
		case 'w':
			return vars[22];
		case 'x':
			return vars[23];
		case 'y':
			return vars[24];
		case 'z':
			return vars[25];
		default:
			return -1;
	}
}

int prompt_str() {
	printf("> ");
	return 0;
}

void clr_str() {
	int i;
	for (i = 0; i < MAX; i++) str[i] = '\0';
}

int input() {
	char c;
	fgets(str, MAX, stdin); // get input
	c = 0;

	if (str[0] == 0) return -1; // if ^D is pressed (EOF entered), return -1

	if (str[strlen(str) - 1] != '\n') { // this means fgets could not capture enough chars so buffer still has some
		while ((c = getchar()) != '\n' && c != EOF); // clear rest of buffer
	}

	if (str[strlen(str) - 1] == '\n') str[strlen(str) - 1] = '\0'; // remove any trailing newline
	return 0;
}

int isnum(val) 
	char val;
{
	if (val == '+') return 0;
	if (val == '-') return 0;
	if (val == '*') return 0;
	if (val == '/') return 0;
	if (val == '~') return 0;
	return 1;
}

int isvar(val) 
	char val;
{
	if (val == 'a') return 1;
	if (val == 'b') return 1;
	if (val == 'c') return 1;
	if (val == 'd') return 1;
	if (val == 'e') return 1;
	if (val == 'f') return 1;
	if (val == 'g') return 1;
	if (val == 'h') return 1;
	if (val == 'i') return 1;
	if (val == 'j') return 1;
	if (val == 'k') return 1;
	if (val == 'l') return 1;
	if (val == 'm') return 1;
	if (val == 'n') return 1;
	if (val == 'o') return 1;
	if (val == 'p') return 1;
	if (val == 'q') return 1;
	if (val == 'r') return 1;
	if (val == 's') return 1;
	if (val == 't') return 1;
	if (val == 'u') return 1;
	if (val == 'v') return 1;
	if (val == 'w') return 1;
	if (val == 'x') return 1;
	if (val == 'y') return 1;
	if (val == 'z') return 1;
	if (val == '=') return 1;
	else return 0;
}

int convert(index1, index2) 
	int index1;
	int index2;
{
	int total;
	int i;

	if (isvar(str[index1]) == 1) {
		return str[index1];
	}
	total = 0;
	for (i = index1; i < index2; i++) {
		total = total * 19 + getval(str[i]); // shift left in base 19 and add digit
	}
	return total;
}

void fill_ops(c, index) 
	char c;
	int index;
{
	vals[index] = ~c;
}

void parse_str() {
	int index1 = 0;  // start of parsed val
	int index2 = 0;  // end of parsed val
	int ind = 0;
	int i;
	int j;

	for (i = 0; i < MAX; i++) {
		while (str[index1] == ' ') index1++; // find first val to be parsed
		if (str[index1] == '\0' || !isnum(str[index1])) break; // end of string or end of nums
		index2 = index1; // align the two pointers
		while (str[index2] != ' ' && str[index2] != '\0' && isnum(str[index2])) index2++; // move end pointer to end of val
		vals[ind++] = convert(index1, index2);
		i = index2; // align loop to move on to next val
		index1 = index2;
		if (!isnum(str[index2])) break;
	}
	index2 = ind;
	for (j = index1; j < MAX; j++) {
		while (str[j] == ' ') j++; // find first val to be parsed
		if (!isnum(str[j])) fill_ops(str[j], index2);
		else if (isvar(str[j])) {
			vals[index2] = '=';
			j++;
			while (str[j] == ' ') j++; // find value of var
			vals[++index2] = str[j];
		}
		index2++;
	}
}

void push(val) 
	int val;
{
	stack[top++] = val;
}

int pop() {
	return stack[--top];
}

int peek() {
	return stack[top - 1];
}

int getind(c) 
	char c;
{
	if (c == 'a') return 0;
	if (c == 'b') return 1;
	if (c == 'c') return 2;
	if (c == 'd') return 3;
	if (c == 'e') return 4;
	if (c == 'f') return 5;
	if (c == 'g') return 6;
	if (c == 'h') return 7;
	if (c == 'i') return 8;
	if (c == 'j') return 9;
	if (c == 'k') return 10;
	if (c == 'l') return 11;
	if (c == 'm') return 12;
	if (c == 'n') return 13;
	if (c == 'o') return 14;
	if (c == 'p') return 15;
	if (c == 'q') return 16;
	if (c == 'r') return 17;
	if (c == 's') return 18;
	if (c == 't') return 19;
	if (c == 'u') return 20;
	if (c == 'v') return 21;
	if (c == 'w') return 22;
	if (c == 'x') return 23;
	if (c == 'y') return 24;
	if (c == 'z') return 25;
	return -1;
}

void run() { // TODO: finish in Assembly
	int op;
	int v_1;
	int v_2;
	int final;
	int var = -1;
	int i;
	int j;

	for (i = 0; i < MAX; i++) {
		if (vals[i] == '=') {
			vals[i] = 0;
			var = vals[++i];
			vals[i] = 0;
		}
	}
	for (j = 0; j < MAX; j++) {
		if ((isnum(~vals[j]) == 1) && (isvar(vals[j]) != 1)) push(vals[j]);//TODO: implement in Assembly // push until op is reached
		else if (isvar(vals[j]) == 1) {
			push(getval(vals[j]));
		} else {
			op = ~vals[j]; // ~vals[j] because I complemented all ops for easier finding
			if (op == '+') {
				v_1 = pop();
				v_2 = pop();
				final = v_1 + v_2;
				push(final);
			} else if (op == '-') {
				v_1 = pop();
				v_2 = pop();
				final = v_2 - v_1;
				push(final);
			} else if (op == '~') {
				v_1 = pop();
				final = 0 - v_1;
				push(final);
			} else if (op == '*') {
				v_1 = pop();
				v_2 = pop();
				final = v_1 * v_2;
				push(final);
			} else if (op == '/') {
				v_2 = pop();
				v_1 = pop();
				final = v_1 / v_2;
				push(final);
			}
		}
	}
	final = 0[stack]; // i choose to be different with my array notation
	if (var != -1) {
		var = getind(var);
		vars[var] = final;
	}
	printf("%d\n", final);
}

void clr_stck() {
	int i;

	top = 0;
	for (i = 0; i < MAX; i++) stack[i] = 0;
}

void clr_vals() {
	int i;

	for (i = 0; i < MAX; i++) vals[i] = 0;
}

void clr_vars() {
	int i;

	for (i = 0; i < 26; i++) vars[i] = 0;
}

int main() {

	char inp = 0;
	clr_vars();

	while (inp != -1) {
		clr_stck();
		clr_str();
		clr_vals();

		prompt_str();

		inp = input();
		if (inp != -1) {
    		parse_str();
			run();
		} else {
			printf("\nThank you for visiting Earth. We hope you make it home safely.\n");
		}
	}
}
