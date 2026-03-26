#include <stdio.h>
#include <stdint.h>

int main(int argc, char *argv[])
{
//0x7e921f9f

	/*
	union {
		uint32_t b;
		float f;
	} pi;
	*/

	uint32_t bit_sequence = 0x40490fcf;

	float* ptr = (float*)&bit_sequence;

	printf("%f\n", *ptr);

	//pi.b = bit_sequence;

	//printf("%f\n", pi.f);

	return 0;
}
