section .data
    newline_char db 0x0A ; Carácter de salto de línea ('\n')
section .text
    global newline

newline:
    push ebp
    mov ebp, esp
    
    ; Se imprime un salto de línea (carácter '\n')
    mov eax, 4 ; syscall: sys_write
    mov ebx, 1 ; file descriptor: stdout
    mov ecx, newline_char ; Dirección del salto de línea
    mov edx, 1 ; Longitud del salto de línea (1 byte)
    int 0x80
    pop ebp
    ret