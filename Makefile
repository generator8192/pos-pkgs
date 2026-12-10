CC = python3 tools/compiler.py
BIN_DIR = bin

SRCS := $(shell find . -type f -name '*.py' \
	-not -path './$(BIN_DIR)/*' \
	-not -path './tools/*' \
	-not -path './.git/*' \
	! -name 'start.py')

VPATH := $(sort $(dir $(SRCS)))

BINS := $(addprefix $(BIN_DIR)/,$(notdir $(SRCS:.py=.epp)))

.PHONY: all clean

all: $(BINS)

$(BIN_DIR)/%.epp: %.py
	@mkdir -p $(BIN_DIR)
	$(CC) $< -o $@

clean:
	rm -rf $(BIN_DIR)/*
