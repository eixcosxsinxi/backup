#include <stdio.h>
#include <string.h>

// un-comment exactly one of these:
//---------------------------------
#define BITFIELD unsigned	// use unsigned bitfield integers
//#define BITFIELD 			// use _signed_ bitfield integers

struct bitty {
	BITFIELD int ape : 4;
	BITFIELD int bat : 4;
	BITFIELD int cat : 8;
	BITFIELD int dog : 16;
};

int main(int argc, char **argv) {
	struct bitty bb;
	unsigned int uu; 
	printf("a struct bitty is %zu bytes long\n", sizeof(struct bitty));
	
	uu = 0xdeadbeef;	// try 0x12345678 as an alternative here...
	printf("uu = 0x%08x\n", uu);

	memcpy(&bb, &uu, sizeof bb);
	printf("bb.ape = 0x%1$x (%1$d)\n", bb.ape);
	printf("bb.bat = 0x%1$x (%1$d)\n", bb.bat);
	printf("bb.cat = 0x%1$x (%1$d)\n", bb.cat);
	printf("bb.dog = 0x%1$x (%1$d)\n", bb.dog);

	return 0;
}
