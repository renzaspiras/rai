section .bss

buffer: resb 32
buffer_len equ $ - buffer

section .rodata
test: db "Type Anything> "
test_len equ $ - test


section .text
global _start

_start:
    mov eax, 1
    mov edi, 1
    mov rsi, test
    mov edx, test_len
    syscall

    mov eax, 0 
    mov edi, 0
    mov rsi, buffer
    mov edx, buffer_len
    syscall

    mov rdx, rax
    cmp rax, 0
    
    jle .test

    mov eax, 1       ; Write
    mov edi, 1       ; Send to the terminal
    mov rsi, buffer  ; Where the typed text starts
    syscall

.test:
    mov eax, 1
    mov edi, 1
    mov rsi, test
    mov edx, test_len
    syscall
    
.done:
    mov eax, 60
    mov edi, 0
    syscall