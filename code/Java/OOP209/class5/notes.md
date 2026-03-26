## PNG

##### File Types
- Text files are files you can store text in
    Text can be encoded in either ASCII (1 byte codes) or Unicode (ASCII + extra.)
    1234 is stored as 4 bytes, one character each
- Binary files are everything else
    Numbers in binary files are usually either 1, 2, 4, or 8 bytes
    Big envian is to store the most significant bits first
    Little envian is to store the least significant bits first
    PNG is one type of binary file
###### PNG
format is Signiture folowed by a list of chuncks
18 possible different types of chuncks including
- IHDR (start chunck)
- IDAT (image data)
- tEXt (metadata)
- IEND (end chunk)

Chunks have structure:
- Length (4 byte int)
- Chunk type (4 byte ASCII)
- Chunk data ("length" bytes of data)
- CRC (4 bytes of checksum)

tEXt chunks have metadata
each chunk has data section containing two items:
- Keyword
- Value
separated by a null byte (0)
