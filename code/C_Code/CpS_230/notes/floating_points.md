## Floats
-> Sign
-> Exponent
-> Mantissa

Exponents get stored as exponent + 1023 for double and 127 for single float
-> all exponents are biased by 0x3FF
    -> exponent of 0 is 3FF, exponent of 1 is 400, ... exponent of 8 is 407

0x7FF in exponent is infinity

0 in exponent and 0 in mantissa is 0
0 in exponent and !0 in mantissa is NaN

floats take 32 bits and doubles take 64 bits
-> precision (matissa) is 23 + 1 (implicit) bits for floats and 52 + 1 for doubles
-> bias for floats is 7F and 3FF for doubles
