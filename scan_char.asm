section .bss
    buffer_char resb 1    ; Espacio para almacenar el carácter leído

section .text
    global scan_char

scan_char:
    mov eax, 3            ; ID de la función sys_read
    mov ebx, 0            ; File Descriptor: STDIN (teclado)
    mov ecx, buffer_char  ; Dirección de memoria para guardar el dato
    mov edx, 1            ; Leer exactamente 1 byte
    int 0x80              ; Llamada al kernel

    ; Al terminar, ponemos el carácter en AL para devolverlo
    movzx eax, byte [buffer_char]   
    ret 