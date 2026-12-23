section .bss
digit: resb 1

section .rodata
long_name: db "Resilient Artificial Intelligence"
acronym: db "RAI"
acronym_len equ $ - acronym


section .text
global _start

add_numbers:
    add eax, esi
    ret

_start:
    ; mov eax, 1
    ; mov edi, 1
    ; mov rsi, acronym
    ; mov edx, acronym_len
    ; syscall

    ; jmp .end

    mov esi, 4
    mov eax, 3
    call add_numbers
    

    add al, '0'
    mov [rel digit], al

    mov eax, 1
    mov edi, 1
    mov rsi, digit
    mov edx, 1
    syscall
    jmp .end

.end:
    mov eax, 60
    mov edi, 0
    syscall