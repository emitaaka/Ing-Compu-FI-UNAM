title "Ejercicio 7: Invertir caso respetando simbolos"
.model small
.386
.stack 64

.data
    ; Cadena de prueba con mayúsculas, minúsculas, espacios, números y símbolos
    cadena db "Hola, MUNDO! 123 #$%..."
    tam    equ ($ - cadena)

.code
Inicio:
    mov ax, @data
    mov ds, ax

    mov cx, tam             ; Número de caracteres a procesar
    mov si, 0               ; Índice inicial

Invertir:
    mov al, [cadena + si]

    ; Validar mayúscula ('A' <= AL <= 'Z')
    cmp al, 'A'
    jb no_es_letra
    cmp al, 'Z'
    jbe cambiar_caso

    ; Validar minúscula ('a' <= AL <= 'z')
    cmp al, 'a'
    jb no_es_letra
    cmp al, 'z'
    jbe cambiar_caso
    jmp no_es_letra

cambiar_caso:
    xor al, 20h
    mov [cadena + si], al

no_es_letra:
    inc si
    loop Invertir

Salir:
    mov ax, 4C00h
    int 21h
end Inicio