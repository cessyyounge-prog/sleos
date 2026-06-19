/* =============================================================================
 * SLeOS Linker Script
 * Links kernel at 1MB physical address (standard x86 convention)
 * ============================================================================= */

ENTRY(start)

SECTIONS {
    . = 0x100000;       /* Load at 1 MB */

    .multiboot ALIGN(4) : {
        *(.multiboot)
    }

    .text ALIGN(4096) : {
        *(.text*)
    }

    .rodata ALIGN(4096) : {
        *(.rodata*)
    }

    .data ALIGN(4096) : {
        *(.data*)
    }

    .bss ALIGN(4096) : {
        *(COMMON)
        *(.bss*)
    }
}
