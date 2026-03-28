OUTPUT_FORMAT("binary")

SECTIONS
{
    . = 0x1000;

    .text : {
	*boot.o(.text)
        *(.text)
    }

    .data : {
        *(.data)
        *(.rodata)
    }

    .bss : {
        *(.bss)
    }
}
