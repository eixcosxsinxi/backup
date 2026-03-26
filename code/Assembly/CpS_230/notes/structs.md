struct Person {
    char name[50];
    int age;
    int weight;
};

int main() {
    Person p;
    return 0;
}

p is size 58 bytes, 50 for name, 4 for age, 4 for weight

struct Cat {
    int legs;
    int unfriendliness;
    char liftsWeights;
    char name[50];
}

STRUC Cat
    .legs: resq 1
    .unfriendliness: resq 1
    .liftsWeights: resb 1
    .name: resb 50
    .size:
ENDSTRUC

this means you can create an array of Cats

section .bss
    cat_array:  resb    Cat.size * 500

section .data
    fmt1: db "Cat %s has %lld legs and %lld/10 unfriendly but ", 0
    fmt2 ...
    arthur: ISTRUC Cat
        AT Cat.legs,            dq  6
        AT Cat.unfriendliness,  dq  95
        AT Cat.liftWeights,     db  0
        AT Cat.name,            db  "Neco", 0
    IEND

section .text
    mov qword [cat_array+Cat.size*2+Cat.legs], 4 ; sets the second cat's legs in the array to 4
