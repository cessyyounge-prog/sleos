# =============================================================================
# SLeOS - Sierra Leone Operating System
# Build System (Makefile)
# Tested on Ubuntu 24.04 with: nasm, gcc-multilib, qemu-system-x86
# Install deps: sudo apt-get install nasm gcc-multilib qemu-system-x86 grub-pc-bin xorriso
# =============================================================================

CC      := gcc
AS      := nasm
LD      := ld

GCC_INCLUDES := $(shell gcc -print-file-name=include)

CFLAGS  := -m32 -ffreestanding -fno-stack-protector -fno-builtin \
           -nostdlib -Wall -Wextra -O2 \
           -I$(GCC_INCLUDES) -I.

ASFLAGS := -f elf32
LDFLAGS := -m elf_i386 -T linker.ld -nostdlib

KERNEL  := sleos.elf
ISO     := sleos.iso

ASM_SRC := boot/boot.asm
C_SRC   := kernel/kernel.c
ASM_OBJ := boot/boot.o
C_OBJ   := kernel/kernel.o
OBJS    := $(ASM_OBJ) $(C_OBJ)

all: $(KERNEL)
	@echo ""
	@echo "  Build successful! Run with:"
	@echo "  make run"
	@echo ""

boot/boot.o: boot/boot.asm
	$(AS) $(ASFLAGS) $< -o $@

kernel/kernel.o: kernel/kernel.c
	$(CC) $(CFLAGS) -c $< -o $@

$(KERNEL): $(OBJS)
	$(LD) $(LDFLAGS) -o $@ $^
	@echo "[LD] Kernel: $@ ($$(du -h $@ | cut -f1))"

iso: $(KERNEL)
	@mkdir -p iso/boot/grub
	cp $(KERNEL) iso/boot/sleos.elf
	cp grub.cfg  iso/boot/grub/grub.cfg
	grub-mkrescue -o $(ISO) iso 2>/dev/null
	@echo "[ISO] Created: $(ISO)"

run: $(KERNEL)
	qemu-system-x86_64 \
	  -kernel $(KERNEL) \
	  -m 64M \
	  -no-reboot \
	  -no-shutdown

run-iso: iso
	qemu-system-x86_64 \
	  -drive file=$(ISO),media=cdrom \
	  -m 64M \
	  -no-reboot

run-display: $(KERNEL)
	qemu-system-x86_64 \
	  -kernel $(KERNEL) \
	  -m 64M \
	  -display gtk \
	  -no-reboot \
	  -no-shutdown

debug: $(KERNEL)
	qemu-system-x86_64 \
	  -kernel $(KERNEL) \
	  -m 64M \
	  -s -S \
	  -no-reboot &
	gdb $(KERNEL) -ex "target remote :1234"

clean:
	rm -f $(OBJS) $(KERNEL) $(ISO)
	rm -rf iso/

.PHONY: all iso run run-iso run-display debug clean
