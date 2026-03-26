#include <stdio.h>
#include <assert.h>

/* [Homework Problem 2.64]
 * Return 1 when any odd bit of x equals 1; 0 otherwise.
 * Assume w=32.
 */
int any_odd_one(unsigned x) {
	return((x&0xaaaaaaaa)>0);
}

/* [Homework Problem 2.68]
 * Mask with least significant <n> bits set to 1
 * Examples: n = 6 --> 0x3f, n = 17 --> 0x1ffff
 * Assume 1 <= n <= w
 */
int lower_one_mask(int x) {
	return((1<<x)-1);
}

/* [Homework problem 2.66]
 * Generate mask indicating leftmost 1 in x.  Assume w=32.
 * E.g., 0xff00 -> 0x8000, and 0x6600 -> 0x4000
 * If x = 0, then return 0.
 */
int leftmost_one(unsigned x) {
    /* TODO */
}

int main() {
    printf("CpS 230 Lab 3: YOUR NAME (yrlogin)\n");

    /* trivial 2.64 tests */
	/* printf("any_odd_one(1) is %d\n", any_odd_one(1)); */
    assert(any_odd_one(1) == 0);
	/* printf("any_odd_one(2) is %d\n", any_odd_one(2)); */
    assert(any_odd_one(2) == 1);
	
	/* printf("any_odd_one(0xa0000000) is %d\n", any_odd_one(0xa0000000)); */
	assert(any_odd_one(0xa0000000) == 1);
	/* printf("any_odd_one(0x55555555) is %d\n", any_odd_one(0x55555555)); */
	assert(any_odd_one(0x55555555) == 0);
    
    /* 2.68 tests from the book */
	/* printf("lower_one_mask(6) is 0x%x\n", lower_one_mask(6)); */
    assert(lower_one_mask(6) == 0x3f);
	/* printf("lower_one_mask(17) is 0x%x\n", lower_one_mask(17)); */
    assert(lower_one_mask(17) == 0x1ffff);

	/* printf("lower_one_mask(1) is 0x%x\n", lower_one_mask(1)); */
	assert(lower_one_mask(1) == 0x1);
	/* printf("lower_one_mask(31) is 0x%x\n", lower_one_mask(31)); */
	assert(lower_one_mask(31) == 0x7fffffff);
    
    /* 2.66 tests from the book */
    assert(leftmost_one(0xff00) == 0x8000);
    assert(leftmost_one(0x6600) == 0x4000);

	assert(leftmost_one(0x0000) == 0x0000);
	assert(leftmost_one(0xa000) == 0xa000);
    /* Be sure to add at least 2 new tests for each function--think about edge cases! */

    return 0;
}
