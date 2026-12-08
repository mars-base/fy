# fy - CLI translation tool

APP_NAME := fy
BUILD_DIR := build

.PHONY: dev
dev:
	@command -v CompileDaemon > /dev/null || { echo "CompileDaemon not found. Install it with:"; echo "  go install github.com/githubnemo/CompileDaemon@latest"; exit 1; }
	@echo "Starting development environment..."
	CompileDaemon \
		-graceful-kill=true \
		-exclude-dir=".git,build,target" \
		-pattern=".*\.rs" \
		-color=true \
		-build="cargo build --release" \
		-command="./target/release/$(APP_NAME)"

.PHONY: build
build:
	cargo build --release
	cp target/release/$(APP_NAME) $(BUILD_DIR)/$(APP_NAME)
	@command -v upx > /dev/null && upx --best $(BUILD_DIR)/$(APP_NAME) || echo "UPX not found, skipping compression."
	@echo "Build done: $(BUILD_DIR)/$(APP_NAME)"

DARWIN_X86_64_TARGET := x86_64-apple-darwin
DARWIN_ARM64_TARGET := aarch64-apple-darwin

.PHONY: darwin-intel
darwin-intel:
ifeq ($(shell uname -s),Darwin)
	cargo build --release --target $(DARWIN_X86_64_TARGET)
	cp target/$(DARWIN_X86_64_TARGET)/release/$(APP_NAME) $(BUILD_DIR)/$(APP_NAME)-darwin-amd64
	@echo "Darwin x86_64 build done: $(BUILD_DIR)/$(APP_NAME)-darwin-amd64"
else
	$(error darwin-intel target requires a macOS host. Use CI (GitHub Actions macos runner) for cross-platform builds)
endif

.PHONY: darwin-arm64
darwin-arm64:
ifeq ($(shell uname -s),Darwin)
	cargo build --release --target $(DARWIN_ARM64_TARGET)
	cp target/$(DARWIN_ARM64_TARGET)/release/$(APP_NAME) $(BUILD_DIR)/$(APP_NAME)-darwin-arm64
	@echo "Darwin arm64 build done: $(BUILD_DIR)/$(APP_NAME)-darwin-arm64"
else
	$(error darwin-arm64 target requires a macOS host. Use CI (GitHub Actions macos runner) for cross-platform builds)
endif

.PHONY: test
test:
	cargo test -- --nocapture

.PHONY: check
# Translations are only checked for coming back at all, not for matching a
# fixed string: CI runners often cannot reach Google Translate and fall back
# to MyMemory, which words the same sentence differently.
check: build
	@echo "=== Integration tests ==="
	@FAILED=0; \
	./$(BUILD_DIR)/$(APP_NAME) -h > /dev/null && echo "[PASS] help (-h)" || { echo "[FAIL] help (-h)"; FAILED=1; }; \
	for spec in "en|你好世界" "zh|Hello, how are you today?" "ja|你好" "de|你好世界"; do \
		lang="$${spec%%|*}"; text="$${spec#*|}"; \
		out="$$(./$(BUILD_DIR)/$(APP_NAME) "$$lang" "$$text" 2>/dev/null)"; \
		if [ -n "$$out" ] && [ "$$out" != "Translation failed" ]; then \
			echo "[PASS] $$lang: $$text"; \
		else \
			echo "[FAIL] $$lang: $$text (got: '$$out')"; FAILED=1; \
		fi; \
	done; \
	./$(BUILD_DIR)/$(APP_NAME) xx "hello" 2>&1 | grep -q "is not a supported language" \
		&& echo "[PASS] invalid language (xx)" || { echo "[FAIL] invalid language (xx)"; FAILED=1; }; \
	echo "=== Integration tests done ==="; \
	exit $$FAILED

.PHONY: clean
clean:
	cargo clean
	rm -rf $(BUILD_DIR)

.PHONY: install
install:
	sudo cp $(BUILD_DIR)/$(APP_NAME) /usr/local/bin/$(APP_NAME)
	@echo "$(APP_NAME) installed to /usr/local/bin/"
