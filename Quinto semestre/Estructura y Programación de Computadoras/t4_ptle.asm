title "Fibonacci x22"
	.model small
	.386
	.stack 64
	.data
msg		db "Serie Fibonacci (22 terminos):", 0Dh, 0Ah, "$"
coma	db ", $"

	.code
inicio:
	mov ax, @data
	mov ds, ax

	; Imprimir titulo
	lea dx, [msg]
	mov ah, 09h
	int 21h

	; ax = termino actual, bx = siguiente, cx = contador
	mov ax, 0
	mov bx, 1
	mov cx, 22d

ciclo:
	push ax
	push bx
	push cx

	call imprimir_numero

	pop cx
	pop bx
	pop ax

	; Si no es el ultimo termino, imprimir coma
	cmp cx, 1
	je sin_coma

	lea dx, [coma]
	mov ah, 09h
	int 21h

sin_coma:
	; Calcular siguiente termino (ax, bx = bx, ax + bx)
	mov dx, ax
	mov ax, bx
	add bx, dx

	loop ciclo

salir:
	mov ax, 4c00h
	int 21h

; Rutina para imprimir numero en AX en base 10
imprimir_numero proc
	push ax
	push bx
	push cx
	push dx

	mov bx, 10d
	xor cx, cx

dividir:
	xor dx, dx
	div bx
	push dx
	inc cx
	cmp ax, 0
	jne dividir

mostrar:
	pop dx
	add dl, "0"
	mov ah, 02h
	int 21h
	loop mostrar

	pop dx
	pop cx
	pop bx
	pop ax
	ret
imprimir_numero endp

	end inicio