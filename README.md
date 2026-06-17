# STM32L432KC Command Interface

Sends and receives packets through COM port to Python script. On successful receive, executes command to configure hardware as determined by script. Status returned to script. Handles error cases.

## Project Structure
 
```
l432kc-cmd-interface/
├── src/
│   └── main.c          # Application code
├── Makefile
└── .vscode/
    ├── tasks.json
    ├── launch.json
    └── c_cpp_properties.json
```
 
## Prerequisites
 
- MCU: STM32L432KC (ARM Cortex-M4, 80MHz max, 256KB Flash, 64KB SRAM)
- Debug probe: ST-Link V2 (onboard)
- Compiler: arm-none-eabi-gcc 15.2
- Debugger: OpenOCD + Cortex-Debug (VS Code)
- Build: GNU Make

## How to Build, Flash, and Debug
 
```bash
make
```

Output goes to `build/firmware.elf` and `build/firmware.bin`.
 
Connect the Nucleo board via USB and press F5 in VS Code. OpenOCD flashes the binary and halts at the entry point of main.
 
To clean build artifacts:
 
```bash
make clean
```
 
## Notes
