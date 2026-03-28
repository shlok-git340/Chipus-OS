set disassembly-flavor intel
set architecture i8086
target remote localhost:26000
b *0x7c00
