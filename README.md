# SLeOS – Sierra Leone Operating System
## A Minimal Bootable OS Prototype Using QEMU

**Course:** COMP 323 – Operating Systems  
**Institution:** Limkokwing University of Creative Technology, Sierra Leone  
**Faculty:** Faculty of Information and Communication Technology  
**Period:** March 2026 – July 2026  
**Examiner:** Billoh Gassama  

---

## Project Overview

SLeOS (Sierra Leone Operating System) is a minimal, bootable operating system kernel
built from scratch in C and x86 Assembly. It runs on QEMU (x86_64 emulator) and
addresses real-world computing challenges faced in Sierra Leone, including:

- **Low-resource computing** – designed to boot and run on minimal hardware (64 MB RAM)
- **Education access** – an open-source, locally built OS for academic learning
- **Digital inclusion** – demonstrates that OS development is achievable in developing contexts

### SDG Alignment
| SDG | Goal | How SLeOS Contributes |
|-----|------|-----------------------|
| SDG 4 | Quality Education | Open-source teaching tool for OS concepts |
| SDG 9 | Industry & Innovation | Local tech capability building |
| SDG 17 | Partnerships | Collaborative academic project |

---

## Features

### ✅ Core Requirements Met

| Feature | Status | Details |
|---------|--------|---------|
| Bootloader (GRUB Multiboot) | ✅ | `boot/boot.asm` – GRUB-compliant |
| Kernel Entry Point | ✅ | `kernel/kernel.c` – `kmain()` |
| Process Scheduler (FCFS) | ✅ | `scheduler/scheduler.h` |
| Process Scheduler (Round-Robin) | ✅ | `scheduler/scheduler.h` – configurable quantum |
| Context Switching Simulation | ✅ | PCB with full register state |
| Memory Manager (Paging) | ✅ | `memory/memory.h` – 4MB/64KB page bitmap |
| Memory Visual Output | ✅ | ASCII page map + allocation bar |
| File System (In-Memory) | ✅ | `fs/filesystem.h` – SLeFS |
| Interactive Shell | ✅ | `shell/shell.h` – SLeShell |
| VGA Text Mode Driver | ✅ | `drivers/vga.h` – 80×25 colour terminal |
| PS/2 Keyboard Driver | ✅ | `drivers/keyboard.h` – polling mode |

---

## Architecture

```
sleos/
├── boot/
│   └── boot.asm          # GRUB multiboot bootloader (Assembly)
├── kernel/
│   └── kernel.c          # kmain() – kernel entry + boot sequence
├── drivers/
│   ├── vga.h             # VGA text mode driver (80×25)
│   └── keyboard.h        # PS/2 keyboard driver (polling)
├── scheduler/
│   └── scheduler.h       # FCFS + Round-Robin process scheduler
├── memory/
│   └── memory.h          # Page-bitmap memory manager (4 MB)
├── fs/
│   └── filesystem.h      # SLeFS in-memory file system
├── shell/
│   └── shell.h           # Interactive SLeShell
├── linker.ld             # GNU ld linker script (load @ 1 MB)
├── grub.cfg              # GRUB bootloader menu config
├── Makefile              # Build system
└── README.md             # This file
```

---

## Build Instructions

### Prerequisites

```bash
sudo apt-get install nasm gcc-multilib qemu-system-x86 grub-pc-bin xorriso
```

### Build

```bash
make          # Compile and link kernel ELF
```

### Run in QEMU

```bash
make run      # Boot kernel directly via QEMU -kernel flag
```

### Create & Run Bootable ISO

```bash
make iso      # Create GRUB bootable ISO
make run-iso  # Boot from ISO in QEMU
```

### Manual QEMU Command (matches project brief spec)

```bash
qemu-system-x86_64 -kernel sleos.elf -m 64M -no-reboot -no-shutdown
```

---

## Shell Commands

Once booted, you will see the SLeShell prompt: `sleos@sl:~$`

| Command | Description |
|---------|-------------|
| `help` | Show all available commands |
| `uname` | Display system/kernel information |
| `about` | About SLeOS and SDG alignment |
| `clear` | Clear the screen |
| **Process Management** | |
| `ps` | List all processes (process table) |
| `fcfs` | Run FCFS scheduling demo (5 processes) |
| `rr` | Run Round-Robin scheduling demo |
| `spawn <name>` | Create a new process |
| `kill <name>` | Terminate a process by name |
| **Memory Management** | |
| `mem` | Show page map + allocation table |
| `malloc <name> <kb>` | Allocate KB of memory |
| `free <pid>` | Free all memory for a PID |
| **File System** | |
| `ls` | List files in SLeFS |
| `cat <file>` | Read/display file contents |
| `touch <file>` | Create a new empty file |
| `write <file> <content>` | Write text content to a file |
| `rm <file>` | Delete a file |

---

## OS Components – Technical Detail

### 1. Bootloader (`boot/boot.asm`)
- GRUB Multiboot-compliant header (magic `0x1BADB002`)
- Sets up 16 KB kernel stack
- Calls `kmain(magic, mboot_info)` in protected mode (32-bit)

### 2. Process Scheduler (`scheduler/scheduler.h`)
- **PCB (Process Control Block):** PID, name, state, burst time, waiting time, turnaround time, simulated registers (EAX, EBX, ECX, EDX, ESP, EIP)
- **FCFS:** Processes run to completion in arrival order; calculates waiting and turnaround times
- **Round-Robin:** Configurable time quantum (default: 3 ticks); preempts after quantum, cycles through ready queue
- **Context Switch:** Saves/restores simulated register state on each switch
- **Statistics:** Average waiting time, average turnaround time

### 3. Memory Manager (`memory/memory.h`)
- **4 MB** simulated RAM, divided into **64 KB pages** (64 pages total)
- **Bitmap allocator:** page_table[] tracks used/free pages with owner PID
- **First-fit algorithm:** finds contiguous free pages
- **Visual output:** ASCII page map (`K`=kernel, `P`=process, `.`=free) + utilisation bar

### 4. File System – SLeFS (`fs/filesystem.h`)
- **In-memory:** array of 16 file slots, 512 bytes max per file
- **Operations:** create, write, append, read, delete, list
- **Metadata:** filename, size, owner PID, read-only flag
- **Pre-seeded files:** `readme.txt`, `sysinfo.txt`, `sleos.conf`

### 5. Shell – SLeShell (`shell/shell.h`)
- Interactive command-line reading PS/2 keyboard input
- Backspace support, command parsing, argument handling
- Colour-coded prompt and output

---

## Deliverables Checklist

- [x] Bootable ELF (`sleos.elf`) – run with `qemu-system-x86_64 -kernel sleos.elf`
- [x] Source code (this repository)
- [x] 6–7 page report (Tahoma 12 font) – see `report/`
- [x] Live demonstration via QEMU: `make run`

---

## License

MIT License – Open Source  
© 2026 Limkokwing University of Creative Technology, Sierra Leone  
COMP 323 Group Project
