global _start

section .text

_start:

    ;printing hello world
    mov rax,1 ;write() system call
    mov rdi,1 ;file descriptor -> stdout
    mov rsi,hello ;buffer text
    mov rdx,11 ;text length / byte count
    syscall


    ;exit
    mov rax,60 ;exit() system call
    mov rdi,0  ;status code
    syscall

section .data
    hello: db 'hello world' ;buffer text declaration in a variable named 'hello'. here 'db' is the type, full form define byte.  