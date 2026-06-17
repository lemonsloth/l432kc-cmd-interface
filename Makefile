CC = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
SIZE = arm-none-eabi-size

SRCS = src/main.c startup_stm32l432xx.S Drivers/CMSIS/Device/ST/STM32L4xx/Source/system_stm32l4xx.c
LINKER = STM32L432KC.ld

TARGET = firmware
BUILD_DIR = build

# CPU architecture flags
CFLAGS = -mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16

# Optimization flags
CFLAGS += -Og -g3 -nostartfiles --specs=nosys.specs

# Linker script flag
CFLAGS += -TSTM32L432KC.ld

# Include paths
CFLAGS += -IDrivers/CMSIS/Core/Include
CFLAGS += -IDrivers/CMSIS/Device/ST/STM32L4xx/Include
CFLAGS += -DSTM32L432xx

# Compiler Flags
EXTRA_CFLAGS = -Wall -Wextra -Werror

all: $(BUILD_DIR)/$(TARGET).elf

$(BUILD_DIR)/$(TARGET).elf:	$(SRCS) $(LINKER)
	mkdir -p $(BUILD_DIR)/
	$(CC) $(CFLAGS) $(EXTRA_CFLAGS) $(SRCS) -o $@
	$(OBJCOPY) -O binary $@ $(BUILD_DIR)/$(TARGET).bin
	$(SIZE) $@

clean:
	rm -rf $(BUILD_DIR)