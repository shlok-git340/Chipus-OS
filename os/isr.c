#include "include/types.h"
#include "include/io.h"

static char *video = (char*)0xB8000;
static int col   = 0;

static void putc(char c, char color) {
    video[(3 * 80 + col) * 2]     = c;
    video[(3 * 80 + col) * 2 + 1] = color;
    col++;
}

void isr_handler() {
    putc('!', 0x0C);
}

void irq_handler(uint32_t int_no) {
    if (int_no == 33) {
        inb(0x60);
        putc('K', 0x0B);
    } else {
        putc('T', 0x0A);
    }
    outb(0xA0, 0x20);
    outb(0x20, 0x20);
}
