MEMORY
    {
        FLASH   (rx)    : ORIGIN = 0x08000000, LENGTH = 256K
        RAM     (rwx)   : ORIGIN = 0x20000000, LENGTH = 48K
    }

_estack = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS
    {
        .text :
        {
            KEEP(*(.isr_vector))        /* Interrupt vector table */
            *(.text*)                   /* Program code */
            *(.rodata*)                 /* Read-only data */
            . = ALIGN(4);
        } > FLASH

        _sidata = LOADADDR(.data);   /* Load address of initialized data in FLASH */
        .data :
        {
            _sdata = .;            /* Start address of initialized data in RAM */
            *(.data*)                   /* Initialized data */
            . = ALIGN(4);
            _edata = .;              /* End address of initialized data in RAM */
        } > RAM AT > FLASH

        .bss :
        {
            _sbss = .;             /* Start address of uninitialized data in RAM */
            *(.bss*)                    /* Uninitialized data */
            *(COMMON)
            . = ALIGN(4);
            _ebss = .;               /* End address of uninitialized data in RAM */
        } > RAM
    }

    ENTRY(Reset_Handler)                /* Entry point of the program */