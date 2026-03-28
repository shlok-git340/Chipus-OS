BUILD_DIR=../build/os
CFLAGS=-m32 -ffreestanding -fno-pic -nostdlib -nostdinc -Iinclude

all: $(BUILD_DIR)/kernel.o

$(BUILD_DIR)/kernel.o: boot.asm kernel.c idt.c isr.c pic.c io.c
	nasm -f elf32 boot.asm -o $(BUILD_DIR)/boot.o
	gcc $(CFLAGS) -c kernel.c -o $(BUILD_DIR)/kernel_c.o
	gcc $(CFLAGS) -c idt.c    -o $(BUILD_DIR)/idt.o
	gcc $(CFLAGS) -c isr.c    -o $(BUILD_DIR)/isr.o
	gcc $(CFLAGS) -c pic.c    -o $(BUILD_DIR)/pic.o
	gcc $(CFLAGS) -c io.c     -o $(BUILD_DIR)/io.o
	ld -m elf_i386 -T link.ld -nostdlib \
		$(BUILD_DIR)/boot.o \
		$(BUILD_DIR)/kernel_c.o \
		$(BUILD_DIR)/idt.o \
		$(BUILD_DIR)/isr.o \
		$(BUILD_DIR)/pic.o \
		$(BUILD_DIR)/io.o \
		-o $(BUILD_DIR)/kernel.o

clean:
	rm -f $(BUILD_DIR)/*

