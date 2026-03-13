section .bss
    buffer_string resb 100   ; Espacio para almacenar la cadena leída
section .text
    global scan_string

scan_string:
    push ebp
    mov ebp, esp
    ; Leer del teclado hacia el buffer
    mov eax, 3          ; sys_read
    mov ebx, 0          ; stdin
    mov ecx, buffer_string ; dirección del buffer
    mov edx, 100        ; tamaño máximo a leer
    int 0x80

    ; El resultado final queda en EAX (dirección del buffer)
    mov eax, buffer_string
    mov esp, ebp
    pop ebp
    ret

