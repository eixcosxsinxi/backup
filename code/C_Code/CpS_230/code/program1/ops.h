#ifndef OPS_H
#define OPS_H

#include <stdint.h>

void HLT(uint16_t val);
void NOT(uint16_t val);
void SHL(uint16_t val);
void SHR(uint16_t val);
void INC(uint16_t val);
void DEC(uint16_t val);
void JMP(uint16_t val);
void JAZ(uint16_t val);
void LDA(uint16_t val);
void ADD(uint16_t val);
void STA(uint16_t val);
void AND(uint16_t val);
void ORR(uint16_t val);
void XOR(uint16_t val);
void OUT(uint16_t val);
void IMP(uint16_t val);

#endif // !OPS_H
