CC			?= gcc
CFLAGS		?= -O3

SRCDIR		?= src
BUILD		?= build

.PHONY: all clean

# build all different algorithms
all: $(BUBBLE_EXEC)

# ========= bubble sort =========

BUBBLE_EXEC		?= $(BUILD)/bubble
BUBBLE_SRC		?= $(SRCDIR)/bubble/main

$(BUBBLE_EXEC): $(BUBBLE_SRC).c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -o $@ $<

c_bubble: $(BUBBLE_EXEC)
	./$<

$(BUILD)/bubble_slow: $(BUBBLE_SRC).c
	@mkdir -p $(@D)
	$(CC) -O0 -o $@ $<

c_bubble_slow: $(BUILD)/bubble_slow
	./$<

clean:
	rm -rf $(BUILD)

bun_bubble.js:
	bun run $(BUBBLE_SRC).js
bun_bubble.ts:
	bun run $(BUBBLE_SRC).ts
node_bubble.js:
	node $(BUBBLE_SRC).js
node_bubble.ts:
	node $(BUBBLE_SRC).ts

go_bubble:
	go run ./src/bubble

lua_bubble:
	lua src/bubble/main.lua

python_bubble:
	python -m src.bubble
python_uv_bubble:
	uv run bubble

rust_bubble:
	cargo run --release --bin bubble

zig_bubble:
	zig build bubble -Doptimize=fast

# ========= select sort =========

SELECT_EXEC		?= $(BUILD)/select
SELECT_SRC		?= $(SRCDIR)/select/main

$(SELECT_EXEC): $(SELECT_SRC).c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -o $@ $<

c_select: $(SELECT_EXEC)
	./$<

# bun_bubble.js:
# 	bun run $(BUBBLE_SRC).js
# bun_bubble.ts:
# 	bun run $(BUBBLE_SRC).ts
# node_bubble.js:
# 	node $(BUBBLE_SRC).js
# node_bubble.ts:
# 	node $(BUBBLE_SRC).ts

# go_bubble:
# 	go run ./src/bubble

lua_select:
	lua src/select/main.lua

# python_bubble:
# 	python -m src.bubble
# python_uv_bubble:
# 	uv run bubble

rust_select:
	cargo run --bin select --release

# zig_bubble:
# 	zig build bubble -Doptimize=fast

# ========= select sort =========

MERGE_EXEC		?= $(BUILD)/merge
MERGE_SRC		?= $(SRCDIR)/merge/main

$(MERGE_EXEC): $(MERGE_SRC).c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -o $@ $<

c_merge: $(MERGE_EXEC)
	./$<

# bun_bubble.js:
# 	bun run $(BUBBLE_SRC).js
# bun_bubble.ts:
# 	bun run $(BUBBLE_SRC).ts
# node_bubble.js:
# 	node $(BUBBLE_SRC).js
# node_bubble.ts:
# 	node $(BUBBLE_SRC).ts

# go_bubble:
# 	go run ./src/bubble

# lua_select:
# 	lua src/select/main.lua

# python_bubble:
# 	python -m src.bubble
# python_uv_bubble:
# 	uv run bubble

rust_merge:
	cargo run --bin merge --release

# zig_bubble:
# 	zig build bubble -Doptimize=fast
