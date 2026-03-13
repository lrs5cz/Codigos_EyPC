section .bss
    buffer_string resb 100   ; Espacio para almacenar la cadena leída
section .text
    global print_string
print_string:
    push ebp
    mov ebp, esp
    ; La dirección de la cadena a imprimir viene en el stack (ebp + 8)
    mov eax, 4 ; syscall: sys_write
    mov ebx, 1 ; file descriptor: stdout
    lea ecx, [ebp + 8] ; Tomamos la dirección del valor en el stack
    ; Para calcular la longitud de la cadena, podemos usar un bucle simple
    mov edx, 0 ; Contador de longitud

.long_loop:
    mov al, byte [ecx + edx] ; Leemos un byte de la cadena
    cmp al, 0 ; Comparamos con el carácter nulo (fin de cadena)
    je .end_loop ; Si es nulo, terminamos el bucle
    inc edx ; Incrementamos el contador de longitud
    jmp .long_loop ; Repetimos el proceso

.end_loop:
    int 0x80
    mov esp, ebp
    pop ebp
    ret
