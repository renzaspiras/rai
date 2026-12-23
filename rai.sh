nasm -f elf64 rai.asm -o rai.o
ld -e _start -o rai rai.o
./rai