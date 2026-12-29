
.model small
.stack 100h

.data

msg1 db 13,10,'===== CURRENCY CONVERTER =====$'
msg2 db 13,10,'1. USD to PKR$'
msg3 db 13,10,'2. PKR to USD$'
msg4 db 13,10,'3. USD to EUR$'
msg5 db 13,10,'4. EUR to USD$'
msg6 db 13,10,'5. Exit$'
msg7 db 13,10,'Enter your choice: $'
msg8 db 13,10,'Enter amount: $'
msg9 db 13,10,'Converted Amount: $'
msg10 db 13,10,'Invalid Choice!$'
msg11 db 13,10,'Invalid Amount!$'
msg12 db 13,10,'Thank you for using Currency Converter!$'

result dw ?

.code

main proc

    mov ax, @data
    mov ds, ax

menu:

    lea dx, msg1
    mov ah, 09h
    int 21h

    lea dx, msg2
    mov ah, 09h
    int 21h

    lea dx, msg3
    mov ah, 09h
    int 21h

    lea dx, msg4
    mov ah, 09h
    int 21h

    lea dx, msg5
    mov ah, 09h
    int 21h

    lea dx, msg6
    mov ah, 09h
    int 21h

    lea dx, msg7
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h

    cmp al, '1'
    je usd_pkr

    cmp al, '2'
    je pkr_usd

    cmp al, '3'
    je usd_eur

    cmp al, '4'
    je eur_usd

    cmp al, '5'
    je exit_program

    lea dx, msg10
    mov ah, 09h
    int 21h

    jmp menu


; USD TO PKR

usd_pkr:

    lea dx, msg8
    mov ah, 09h
    int 21h

    call input_number

    cmp ax, 200
    ja invalid_amount

    mov bx, 280
    mul bx

    mov result, ax

    jmp display_result


; PKR TO USD

pkr_usd:

    lea dx, msg8
    mov ah, 09h
    int 21h

    call input_number

    cmp ax, 56000
    ja invalid_amount

    mov bx, 280
    xor dx, dx
    div bx

    mov result, ax

    jmp display_result


; USD TO EUR

usd_eur:

    lea dx, msg8
    mov ah, 09h
    int 21h

    call input_number

    cmp ax, 200
    ja invalid_amount

    mov bx, 92
    mul bx

    mov bx, 100
    xor dx, dx
    div bx

    mov result, ax

    jmp display_result


; EUR TO USD

eur_usd:

    lea dx, msg8
    mov ah, 09h
    int 21h

    call input_number

    cmp ax, 600
    ja invalid_amount

    mov bx, 100
    mul bx

    mov bx, 92
    xor dx, dx
    div bx

    mov result, ax

    jmp display_result


; INVALID AMOUNT

invalid_amount:

    lea dx, msg11
    mov ah, 09h
    int 21h

    jmp menu


; DISPLAY RESULT

display_result:

    lea dx, msg9
    mov ah, 09h
    int 21h

    mov ax, result
    call print_number

    jmp menu


; EXIT PROGRAM

exit_program:

    lea dx, msg12
    mov ah, 09h
    int 21h

    mov ah, 4ch
    int 21h

main endp


; INPUT NUMBER PROCEDURE

input_number proc

    xor bx, bx

read_digit:

    mov ah, 01h
    int 21h

    cmp al, 13
    je input_done

    cmp al, '0'
    jb read_digit

    cmp al, '9'
    ja read_digit

    sub al, '0'

    mov ah, 0
    push ax

    mov ax, bx
    mov cx, 10
    mul cx

    mov bx, ax

    pop ax
    add bx, ax

    jmp read_digit

input_done:

    mov ax, bx
    ret

input_number endp


; PRINT NUMBER PROCEDURE

print_number proc

    mov bx, 10
    xor cx, cx

convert_loop:

    xor dx, dx
    div bx

    push dx
    inc cx

    cmp ax, 0
    jne convert_loop

print_loop:

    pop dx

    add dl, '0'

    mov ah, 02h
    int 21h

    loop print_loop

    ret

print_number endp

end main





