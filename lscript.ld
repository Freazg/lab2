/* Скрипт лінкера для QEMU mps2-an386 (ARM Cortex-M4) */
MEMORY
{
    FLASH ( rx )  : ORIGIN = 0x00000000, LENGTH = 256K
    RAM   ( rxw ) : ORIGIN = 0x20000000, LENGTH = 4M
}

__stack_start = ORIGIN(RAM) + LENGTH(RAM); /* кінець RAM = початок стеку */
