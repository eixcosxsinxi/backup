// CpS 230 Lab 7: Official test program (do not modify in any way)
// (c) 2016, Bob Jones University
//------------------------------------------------

// Declaration/prototype for externally defined uprintf function
void uprintf(const char *fmt, ...);

int main() {
    uprintf("hello, world!\n");
    
    uprintf("message with escaped %% chars!\n");
    
    uprintf("printing ascii 0x41...: %c\n", 0x41);
    
    uprintf("printing my name with %%s: %s\n", "Mr. J");
    
    uprintf("printing [not] my age in hex: %x\n", 969);
    
    uprintf("printing [not] my age in binary: %b\n", 969);
    
    uprintf("printing [not] my age in unsigned decimal: %u\n", 969);
    
    long long int negative_one = -1;
    uprintf("printing -1 in unsigned decimal: %u\n", negative_one);
    
    uprintf("printing [not] my age in signed decimal: %d\n", 969);
    
    uprintf("printing -1 in signed decimal: %d\n", negative_one);
    
    long long int one = 1;
    long long int two = 2;
    long long int three = 3;
    uprintf("%s: it's as easy as %b, %x, %d!\n", "printf", one, two, three);
    
    long long int four = 4;
    long long int five = 5;
    long long int six = 6;
    long long int seven = 7;
    long long int eight = 8;
    long long int nine = 9;
    long long int ten = 10;
    uprintf("Count to 10: %d, %d, %d, %d, %d, %d, %d, %d, %d, %d\n", one, two, three, four, five, six, seven, eight, nine, ten);

    return 0;
}
