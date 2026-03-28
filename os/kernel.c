#include "include/idt.h"

void pic_remap();

void putchar(char c, int x, int y, char color) {
    char *video = (char *)0xB8000;
    video[(y * 80 + x) * 2]     = c;
    video[(y * 80 + x) * 2 + 1] = color;
}

void print(const char *str, int x, int y, char color) {
    int i = 0;
    while (str[i]) { putchar(str[i], x+i, y, color); i++; }
}

void kernel_main() {
    print("Chipus OS - Protected Mode!", 0, 0, 0x0A);
    print("Kernel written in C on bare metal.", 0, 1, 0x0F);

    pic_remap();
    idt_init();
    __asm__ volatile("sti");

    print("Interrupts enabled!", 0, 2, 0x0E);

    while (1) {}
}
