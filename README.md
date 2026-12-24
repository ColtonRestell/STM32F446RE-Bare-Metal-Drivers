# STM32F446RE Bare-Metal Starter

A minimal register-level STM32F446RE project. It blinks the Nucleo-F446RE onboard user LED (LD2, PA5).

## Toolchain

- Arm GNU Toolchain (`arm-none-eabi-gcc`, `arm-none-eabi-objcopy`)
- GNU Make
- OpenOCD
- NUCLEO-F446RE board

No STM32 HAL or Arduino framework is used.

## Project layout

```text
STM32F446RE_BareMetal_Starter/
├── drivers/
│   ├── gpio.c
│   └── gpio.h
├── linker/
│   └── STM32F446RE.ld
├── src/
│   └── main.c
├── startup/
│   └── startup_stm32f446xx.s
├── .vscode/
│   ├── launch.json
│   └── tasks.json
├── Makefile
└── README.md
```

## Build

Open this folder in VS Code. In a terminal where GNU Make is installed, run:

```sh
make
```

The build outputs are placed in `build/`:
- `firmware.elf`: ELF executable, used for debugging and programming
- `firmware.bin`: raw binary image
- `firmware.hex`: Intel HEX image
- `firmware.map`: linker memory map

## Flash

The Makefile has a `flash` target. It assumes `openocd` is on PATH and that the OpenOCD scripts directory is discoverable. If your xPack OpenOCD installation does not find its scripts automatically, set `OPENOCD_SCRIPTS` in the Makefile to the full path to its `scripts` directory.

```sh
make flash
```

The flash target uses the ST-Link SWD interface and the STM32F4 target configuration. It includes the reset-under-connect configuration that allowed your board to be examined successfully.

You can also run OpenOCD manually from PowerShell (adjust paths if you moved the xPack folder):

```powershell
& "C:\Users\ctres\Tools\xpack-openocd-0.12.0-7-win32-x64\xpack-openocd-0.12.0-7\bin\openocd.exe" `
  -s "C:\Users\ctres\Tools\xpack-openocd-0.12.0-7-win32-x64\xpack-openocd-0.12.0-7\openocd\scripts" `
  -f interface/stlink.cfg `
  -c "transport select swd" `
  -f target/stm32f4x.cfg `
  -c "adapter speed 100" `
  -c "reset_config srst_only srst_nogate connect_assert_srst" `
  -c "program build/firmware.elf verify reset exit"
```

## Debug

The `.vscode/launch.json` is a starting configuration for Cortex-Debug. Install the **Cortex-Debug** VS Code extension and ensure `arm-none-eabi-gdb` and `openocd` are available. The launch configuration starts OpenOCD with reset-under-connect enabled.

## Important notes

- This is a learning starter, not a complete STM32 vendor startup package.
- The vector table contains the core exception slots and 96 default external IRQ slots. All handlers except `Reset_Handler` currently fall back to `Default_Handler`. Add named IRQ vector entries when you begin using peripheral interrupts.
- The startup code initializes `.data` and `.bss`; it does not configure the system clock. The MCU therefore starts from its reset clock configuration (HSI).
- The linker script targets the STM32F446RE's 512 KiB Flash and 128 KiB main SRAM. CCM RAM is not used.
- The delay loop is not a calibrated timing function. Its blink rate can change with compiler optimization and clock configuration.
- Confirm the exact board is NUCLEO-F446RE before using the PA5 onboard LED pin mapping.
# STM32F446RE-Bare-Metal-Drivers
