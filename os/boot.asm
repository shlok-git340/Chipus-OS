bits 16

global _start
extern kernel_main

section .text
_start:
    cli
    lgdt [gdt_descriptor - _start + 0x1000]

    ; protected mode
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp 0x08:(_pm_start - _start + 0x1000)

;GDT
gdt_null:
    dd 0, 0
gdt_code:
    dw 0xFFFF, 0x0000
    db 0x00, 10011010b, 11001111b, 0x00
gdt_data:
    dw 0xFFFF, 0x0000
    db 0x00, 10010010b, 11001111b, 0x00
gdt_descriptor:
    dw gdt_descriptor - gdt_null - 1
    dd gdt_null - _start + 0x1000

bits 32
_pm_start:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    mov esp, 0x90000
    call kernel_main
    cli
    hlt

global idt_load
idt_load:
    push ebp
    mov ebp, esp
    mov eax, [ebp+8]
    lidt [eax]
    pop ebp
    ret

%macro ISR_NOERR 1
global isr%1
isr%1:
    cli
    push dword 0
    push dword %1
    jmp isr_common
%endmacro

%macro ISR_ERR 1
global isr%1
isr%1:
    cli
    push dword %1
    jmp isr_common
%endmacro

%macro IRQ 2
global irq%1
irq%1:
    cli
    push dword 0
    push dword %2
    jmp irq_common
%endmacro

ISR_NOERR 0
ISR_NOERR 1
ISR_NOERR 2
ISR_NOERR 3
ISR_NOERR 4
ISR_NOERR 5
ISR_NOERR 6
ISR_NOERR 7
ISR_ERR   8
ISR_NOERR 9
ISR_ERR   10
ISR_ERR   11
ISR_ERR   12
ISR_ERR   13
ISR_ERR   14
ISR_NOERR 15
ISR_NOERR 16
IRQ 0, 32
IRQ 1, 33

extern isr_handler
isr_common:
    pusha
    call isr_handler
    popa
    add esp, 8
    iret

extern irq_handler
irq_common:
    pusha
    mov eax, [esp+32] 
    push eax            
    call irq_handler
    add esp, 4
    popa
    add esp, 8
    iret
