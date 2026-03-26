#include <stdio.h>

int count = 0;
int primes[1000];
int isPrime = 1;

void main() {
	primes[count++] = 1;
	primes[count++] = 2;

	for (int i = 3; i <= 1000; i++) {
		isPrime = 1;

		for (int j = 2; j < i; j++) {
			if (i % j == 0)
				isPrime = 0;
		}
		if (isPrime == 1)
			primes[count++] = i;
	}

	for (int k = 0; k < 1000; k++) {
		printf("%d, ", primes[k]);
	}
}
