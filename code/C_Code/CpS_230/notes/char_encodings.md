## ASCII
Chars between [1, 127] -> 7 bits, stored in signed chars

## UTF-8
Range [U+000000, U+10FFFF]

## UTF-16
16-bit blocks
More efficient for international characters
Since there are 2 butes, byte order matters
-> Little Endian simplifies addition and subtraction
-> Done from LSB to MSB
Endianness is specified by a preceding Nyte Order Mark (BOM)
-> U+FEFF (BE)
-> U+FFFE (LE)
