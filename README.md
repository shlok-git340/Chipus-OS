Chipus OS is a bare metal x86 Operating System written from scratch in x86 Assembly and C
I built this as a learning project following a book "Operating Systems: From 0 to 1" by Tu Do Hoang

## What it does till now

The OS boots on an emulated x86 machine (QEMU) where the bootloader loads the kernel from a floppy disk , CPU switches from 16-bit real to 32-bit protected mode, then the C kernel runs without any standard library on bare metal and handles the timer and keyboard hardware interrupts

I am not a professional so I've just attempted my best and will keep on adding more features in future

## Process Flow

1. BIOS loads the bootloader from sector 0 of the floppy disk into memory at 0x7c00 memory address
2. Bootloader prints "Hello" and reads the kernel from disk using BIOS Interrupts
3. Kernel entry sets up the GLobal Descriptor Table(GDT) and switches CPU to 32-bit Protected Mode
4. C kernel_main() runs with no OS underneath, no standard library
5. (Programmable INterrupt Controller) PIC is remapped and (Interrupt Descriptor Table) IDT is  initialised with 256 interrupt handlers
6. Timer interrupt (IRQ0) fires continuously 
7. Keyboard interrupt (IRQ1) fires on keypress

## Key Concepts Implemented

1. **Bootloader** — 512-byte MBR bootloader with boot signature (0x55AA as last bytes)
2. **GDT** — Global Descriptor Table with null, code and data segment descriptors
3. **Protected Mode** — CR0 bit 0 set and then far jump to flush CPU pipeline
4. **IDT** — Interrupt Descriptor Table with handlers for all 256 interrupts
5. **PIC** — 8259 PIC remapped so hardware IRQs start at interrupt 32
6. **Video Memory** — Direct write to 0xB8000 (VGA text mode)
7. **IO Ports** — inb/outb for hardware communication

## Project Structure
```
 bootloader/
    bootloader.asm    # 512-byte x86 bootloader
    Makefile
 os/
    boot.asm          # Kernel entry, GDT, Protected Mode switch, ISR stubs
    kernel.c          # Main kernel, video output
    idt.c             # IDT setup
    isr.c             # Interrupt handlers
    pic.c             # PIC remapping
    io.c              # IO port functions
    include/          # Header files
    Makefile
 build/                # Compiled binaries
 disk.img              # Bootable floppy disk image
 Makefile              # Top-level build system
```


### Requirements
- nasm
- gcc
- qemu-system-x86
- gdb

### Build
```bash
make
```

### Run
```bash
# Terminal 1
make qemu

# Terminal 2
gdb
(gdb) continue
(gdb) continue
```


## References

- "Operating Systems: From 0 to 1" by Tu Do Hoang
- Intel Software Developer's Manual
- Intel Q35 Chipset Datasheet
- System V ABI Documentation
- OSDev Wiki (https://wiki.osdev.org)
