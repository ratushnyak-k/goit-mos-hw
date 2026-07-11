org 100h

mov al, [b]
sub al, [c]
add al, [a]

add al, '0'
mov [result], al

mov dx, msg
mov ah, 09h
int 21h

mov dl, [result]
mov ah, 02h
int 21h

mov ah, 4Ch
int 21h

a db 2
b db 7
c db 3
result db 0
msg db 'Result: $'