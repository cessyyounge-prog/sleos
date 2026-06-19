# SLeOS – Sierra Leone Operating System
**COMP 323 – Operating Systems | Limkokwing University, Sierra Leone**

---

## Quick Start (Ubuntu / WSL2)

### 1 – Install dependencies (run once)
```bash
sudo apt-get update
sudo apt-get install nasm gcc-multilib qemu-system-x86
```

### 2 – Build
```bash
make
```

### 3 – Run in QEMU
```bash
make run
```

That's it. The OS will boot and drop you into the SLeShell prompt.

---

## Shell Commands

| Command | Description |
|---------|-------------|
| `help` | Show all commands |
| `about` | SDG goals + project info |
| `uname` | Kernel/system info |
| `ps` | Process table |
| `fcfs` | Run FCFS scheduling demo |
| `rr` | Run Round-Robin demo |
| `mem` | Memory map + allocation table |
| `ls` | List files |
| `cat readme.txt` | Read a file |
| `touch myfile.txt` | Create a file |
| `write myfile.txt Hello SL` | Write to a file |
| `rm myfile.txt` | Delete a file |
| `spawn MyProc` | Spawn a process |
| `kill MyProc` | Kill a process |
| `malloc App 256` | Allocate 256 KB |
| `free 5` | Free memory for PID 5 |
| `clear` | Clear screen |

---

## SDG Alignment

| SDG | Goal | How SLeOS Contributes |
|-----|------|-----------------------|
| 4 | Quality Education | Free open-source OS for teaching |
| 9 | Industry & Innovation | Local OS development capacity |
| 10 | Reduced Inequalities | Runs on 64 MB RAM – accessible to all |
| 17 | Partnerships | Collaborative academic group project |

---

## Project Structure

```
sleos/
├── boot/boot.asm          # GRUB multiboot bootloader
├── kernel/kernel.c        # kmain() + boot sequence + SDG welcome
├── drivers/vga.h          # VGA 80x25 text driver
├── drivers/keyboard.h     # PS/2 keyboard driver
├── scheduler/scheduler.h  # FCFS + Round-Robin process scheduler
├── memory/memory.h        # Bitmap page memory manager (4MB)
├── fs/filesystem.h        # SLeFS in-memory file system
├── shell/shell.h          # Interactive SLeShell
├── linker.ld              # GNU ld linker script
├── grub.cfg               # GRUB boot menu config
├── Makefile               # Build system
└── README.md              # This file
```

---

## Deliverables

- `sleos.elf` – Bootable ELF kernel (run with `make run`)
- Source code in this repository
- 6–7 page report: `SLeOS_Report.docx`
- Live demo: `make run` → type commands

---

## License
MIT License – Open Source  
© 2026 Limkokwing University of Creative Technology, Sierra Leone
