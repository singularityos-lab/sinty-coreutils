BIN := sinty-coreutils
PREFIX ?= /usr
FOUNDATION ?= foundation
OUT ?= build
FOUNDATIONC ?= foundationc

.PHONY: all build test check install clean

all: build

build:
	$(FOUNDATION) build . -o $(OUT)/$(BIN)

test:
	$(FOUNDATION) test .

check:
	$(FOUNDATIONC) imports --check . && $(FOUNDATIONC) format --check . && $(FOUNDATIONC) lint .

install: build
	install -Dm755 $(OUT)/$(BIN) $(DESTDIR)$(PREFIX)/bin/$(BIN)

clean:
	rm -rf $(OUT)
