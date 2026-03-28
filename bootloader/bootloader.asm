org 0x7c00
bits 16
jmp start
msg db "Hello", 0x0a,0
error_msg db "Disk error occured",0x0a,0

start:
mov si, msg
call print
load_kernel:
mov ax, 0x0000
mov es, ax
mov bx, 0x1000

mov ah, 0x02
mov al, 10
mov ch, 0
mov cl, 2
mov dh, 0
mov dl, 0
int 0x13
jc disk_error
jmp 0x0000: 0x1000
disk_error:
mov si, error_msg
call print
cli 
hlt
print:
mov al, [si]
cmp al, 0
je print_done
mov ah, 0x0e
mov bh, 0
mov bl, 0
int 0x10
inc si
jmp print
print_done:
ret
times 510- ($-$$) db 0
dw 0xAA55

