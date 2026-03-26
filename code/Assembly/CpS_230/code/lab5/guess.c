#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int magic_number = 42; // change this number
int your_guess = 0;
int count = 0;

int main() {

	srandom(time(NULL));

	magic_number = (random() % 100) + 1;

	while (your_guess != magic_number) {
		printf("I'm thinking of a number between 1 and 100; what is it? ");
		scanf("%d", &your_guess);
		count++;

		if (your_guess == magic_number) {
			printf("You guessed it! Thanks for playing...\n");
		} else if (your_guess < magic_number) {
			printf("Too low!\n");
		} else {
			printf("Too high!\n");
		}
	}

	return 0;
}
