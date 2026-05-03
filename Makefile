SDK_PREFIX ?= arm-none-eabi-
CC       = $(SDK_PREFIX)gcc
OBJCOPY  = $(SDK_PREFIX)objcopy

QEMU     = qemu-system-arm
MACHINE  = mps2-an386
TARGET   = firmware
CPU_CC   = cortex-m4
TCP_ADDR = 1234

all: target

target:
	$(CC) -x assembler-with-cpp -c -O0 -g3 -mcpu=$(CPU_CC) -mthumb -Wall start.S -o start.o
	$(CC) -x assembler-with-cpp -c -O0 -g3 -mcpu=$(CPU_CC) -mthumb -Wall lab1.S -o lab1.o
	$(CC) start.o lab1.o -mcpu=$(CPU_CC) -mthumb -Wall --specs=nosys.specs -nostdlib -lgcc -T./lscript.ld -o $(TARGET).elf
	$(OBJCOPY) -O binary -F elf32-littlearm $(TARGET).elf $(TARGET).bin

qemu:
	$(QEMU) -M $(MACHINE) -kernel $(TARGET).elf \
		-nographic -d unimp,guest_errors -gdb tcp::$(TCP_ADDR) -S

clean:
	-rm *.o *.elf *.bin
