NASM    ?= nasm
CC      ?= gcc
OBJDUMP ?= objdump

NASMFLAGS_WIN64 = -f win64
NASMFLAGS_ELF64 = -f elf64
BUILD_DIR       = build

# По умолчанию под Windows x64 (как в методичке).
# Для Linux/macOS можно переопределить: make FORMAT=elf64
FORMAT ?= win64

ifeq ($(FORMAT),win64)
	NASMFLAGS = $(NASMFLAGS_WIN64)
	EXT = .exe
else
	NASMFLAGS = $(NASMFLAGS_ELF64)
	EXT =
endif

.PHONY: all run disasm clean

all: $(BUILD_DIR)/hello$(EXT) $(BUILD_DIR)/sum$(EXT) $(BUILD_DIR)/max.o

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/%.o: src/%.asm | $(BUILD_DIR)
	$(NASM) $(NASMFLAGS) $< -o $@

$(BUILD_DIR)/hello$(EXT): $(BUILD_DIR)/hello.o
	$(CC) $< -o $@

$(BUILD_DIR)/sum$(EXT): $(BUILD_DIR)/sum.o
	$(CC) $< -o $@

$(BUILD_DIR)/max.o: src/max.c | $(BUILD_DIR)
	$(CC) -c -O2 $< -o $@

run: all
	@echo "=== hello ==="
	./$(BUILD_DIR)/hello$(EXT)
	@echo "=== sum ==="
	./$(BUILD_DIR)/sum$(EXT)

disasm: all
	@echo "=== objdump hello.o ==="
	$(OBJDUMP) -d -M intel $(BUILD_DIR)/hello.o
	@echo "=== objdump max.o ==="
	$(OBJDUMP) -d -M intel $(BUILD_DIR)/max.o

clean:
	rm -rf $(BUILD_DIR)
