section .bss
    buffer_int resb 12

section .text
    global scan_int

scan_int:
    push ebp
    mov ebp, esp

    ; Leer del teclado hacia el buffer
    mov eax, 3          ; sys_read
    mov ebx, 0          ; stdin
    mov ecx, buffer_int ; dirección del buffer
    mov edx, 12         ; tamaño máximo a leer
    int 0x80

    mov esi, buffer_int
    xor eax, eax        ; Aquí acumularemos el número final
    xor ebx, ebx        ; EBX será nuestra bandera de signo (0 = pos, 1 = neg)

    ; Revisar si el primer carácter es '-'
    cmp byte [esi], '-'
    jne .loop_char      ; Si no es '-', empezamos la conversión normal
    mov ebx, 1          ; Si es '-', marcamos EBX como 1 (negativo)
    inc esi             ; Avanzamos el puntero para saltar el '-'

.loop_char:
    movzx ecx, byte [esi] ; Movemos el carácter con extensión de cero a ECX
    
    cmp cl, 0x0A        ; ¿Es el salto de línea (Enter)?
    je .listo
    cmp cl, 0           ; ¿Es el fin de cadena?
    je .listo
    
    ; Convertir de ASCII a valor numérico
    sub cl, '0'
    imul eax, 10        ; Multiplicar lo acumulado por 10
    add eax, ecx        ; Sumar el nuevo dígito
    
    inc esi
    jmp .loop_char

.listo:
    cmp ebx, 1          ; ¿Teníamos bandera de negativo?
    jne .salir
    neg eax             ; Si sí, aplicamos el complemento a dos

.salir:
    ; El resultado final queda en EAX
    mov esp, ebp
    pop ebp
    ret