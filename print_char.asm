section .text
    global print_char

print_char:
    push ebp
    mov ebp, esp
    ; El caracter viene en el stack (ebp + 8)
    mov eax, 4 ; syscall: sys_write
    mov ebx, 1 ; file descriptor: stdout
    lea ecx, [ebp + 8] ; Tomamos la dirección del valor en el stack
    mov edx, 1
    int 0x80
    pop ebp
    ret