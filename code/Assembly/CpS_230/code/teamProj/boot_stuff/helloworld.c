int main() {
#asm
    mov ah, 0x0E
    mov al, 0x48   ; H
    int 0x10
    mov al, 0x69   ; i
    int 0x10
    mov al, 0x0D   ; CR
    int 0x10
    mov al, 0x0A   ; LF
    int 0x10
#endasm
    return 0;
}
