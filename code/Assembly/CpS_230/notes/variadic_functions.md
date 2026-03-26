variadic functinos in Java
int max(int ... nums) -> variable number of int params

printf has special handling so that modern compilers will spot a mismatch of codes and parameters for printf and scanf

for lab7, we will write our own variadic printf but it won't have mismatch handling cause that is too complicated

section .bss ;(block starting symbol)
array: resq 10 ; request a quad, and 10 of them. simply an uninitialized int arr[10];

pop return address usually into rax
then you can push all the registers onto the stack in the reverse order
then you can push rax back onto the stack. basically this just works.
then do normal function prologue stuff: push rbp, mov rbp, rsp, and sub rsp, x
