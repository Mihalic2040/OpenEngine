
# Makefile for open_engine

# Variables
BUILD_DIR := build
EXECUTABLE := $(BUILD_DIR)/open_engine

# Default target: build and run
.PHONY: all
all: build run

# Step 1: configure CMake if build dir doesn't exist
$(BUILD_DIR)/CMakeCache.txt:
	mkdir -p $(BUILD_DIR)
	cd $(BUILD_DIR) && cmake -DCMAKE_EXPORT_COMPILE_COMMANDS=ON ..

# Step 2: build executable
.PHONY: build
build: $(BUILD_DIR)/CMakeCache.txt
	cmake --build $(BUILD_DIR) -- -j$(nproc)

# Step 3: run executable
.PHONY: run
run: build
	$(EXECUTABLE)

# Clean build folder
.PHONY: clean
clean:
	rm -rf $(BUILD_DIR)

