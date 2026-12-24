TARGET = firmware

CC      = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
SIZE    = arm-none-eabi-size

BUILD_DIR = build

C_SOURCES = \
    src/main.c \
    drivers/gpio.c

ASM_SOURCES = \
    startup/startup_stm32f446xx.s

INCLUDES += -Idrivers -Ihardware

CPU = -mcpu=cortex-m4 -mthumb

CFLAGS = $(CPU) -std=c11 -O0 -g3 -Wall -Wextra \
         -ffunction-sections -fdata-sections $(INCLUDES)

ASFLAGS = $(CPU) -g3

LDFLAGS = $(CPU) -T linker/STM32F446RE.ld \
          -nostdlib \
          -Wl,--gc-sections \
          -Wl,-Map=$(BUILD_DIR)/$(TARGET).map \
          -Wl,--print-memory-usage

C_OBJECTS = $(patsubst %.c,$(BUILD_DIR)/%.o,$(C_SOURCES))
ASM_OBJECTS = $(patsubst %.s,$(BUILD_DIR)/%.o,$(ASM_SOURCES))
OBJECTS = $(C_OBJECTS) $(ASM_OBJECTS)

# Override these on the make command line if your installation differs.
OPENOCD ?= openocd
OPENOCD_SCRIPTS ?=

.PHONY: all clean flash size

all: $(BUILD_DIR)/$(TARGET).elf $(BUILD_DIR)/$(TARGET).hex $(BUILD_DIR)/$(TARGET).bin size

$(BUILD_DIR)/$(TARGET).elf: $(OBJECTS) linker/STM32F446RE.ld
	$(CC) $(LDFLAGS) $(OBJECTS) -lgcc -o $@
	$(SIZE) $@

$(BUILD_DIR)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/%.o: %.s
	@mkdir -p $(dir $@)
	$(CC) $(ASFLAGS) -c $< -o $@

$(BUILD_DIR)/$(TARGET).hex: $(BUILD_DIR)/$(TARGET).elf
	$(OBJCOPY) -O ihex $< $@

$(BUILD_DIR)/$(TARGET).bin: $(BUILD_DIR)/$(TARGET).elf
	$(OBJCOPY) -O binary $< $@

size: $(BUILD_DIR)/$(TARGET).elf
	$(SIZE) $<

flash: $(BUILD_DIR)/$(TARGET).elf
	$(OPENOCD) $(if $(OPENOCD_SCRIPTS),-s "$(OPENOCD_SCRIPTS)") \
		-f interface/stlink.cfg \
		-c "transport select hla_swd" \
		-f target/stm32f4x.cfg \
		-c "adapter speed 100" \
		-c "reset_config srst_only srst_nogate connect_assert_srst" \
		-c "program $< verify reset exit"

clean:
	rm -rf $(BUILD_DIR)
