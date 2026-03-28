#include "include/idt.h"

static struct idt_entry idt[256];
static struct idt_ptr   idtp;

extern void idt_load(struct idt_ptr*);

extern void isr0();  extern void isr1();  extern void isr2();
extern void isr3();  extern void isr4();  extern void isr5();
extern void isr6();  extern void isr7();  extern void isr8();
extern void isr9();  extern void isr10(); extern void isr11();
extern void isr12(); extern void isr13(); extern void isr14();
extern void isr15(); extern void isr16();
extern void irq0();  extern void irq1();

static void idt_set(uint8_t n, uint32_t handler) {
    idt[n].base_low  = handler & 0xFFFF;
    idt[n].base_high = (handler >> 16) & 0xFFFF;
    idt[n].selector  = 0x08;
    idt[n].zero      = 0;
    idt[n].flags     = 0x8E;
}

void idt_init() {
    idtp.limit = sizeof(idt) - 1;
    idtp.base  = (uint32_t)&idt;

    int i;
    for (i = 0; i < 256; i++) idt_set(i, 0);

    idt_set(0,  (uint32_t)isr0);
    idt_set(1,  (uint32_t)isr1);
    idt_set(2,  (uint32_t)isr2);
    idt_set(3,  (uint32_t)isr3);
    idt_set(4,  (uint32_t)isr4);
    idt_set(5,  (uint32_t)isr5);
    idt_set(6,  (uint32_t)isr6);
    idt_set(7,  (uint32_t)isr7);
    idt_set(8,  (uint32_t)isr8);
    idt_set(9,  (uint32_t)isr9);
    idt_set(10, (uint32_t)isr10);
    idt_set(11, (uint32_t)isr11);
    idt_set(12, (uint32_t)isr12);
    idt_set(13, (uint32_t)isr13);
    idt_set(14, (uint32_t)isr14);
    idt_set(15, (uint32_t)isr15);
    idt_set(16, (uint32_t)isr16);
    idt_set(32, (uint32_t)irq0);
    idt_set(33, (uint32_t)irq1);

    idt_load(&idtp);
}
