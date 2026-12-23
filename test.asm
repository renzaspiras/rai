section .rodata
test: db "hello world", 10
test_len equ $ - test

martha: db "Hello Martha", 10
martha_len equ $ - martha

section .text
global _start

_start:
    mov eax, 1
    mov edi, 1
    mov rsi, test
    mov edx, test_len
    syscall

    mov eax, 1
    mov edi, 1
    mov rsi, martha
    mov edx, martha_len
    syscall
    
    mov eax, 60
    mov edi, 0
    syscall