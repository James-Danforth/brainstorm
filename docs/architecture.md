# Compiler & Runtime Architecture

Brainstorm is a **100% self-hosted native LLVM compiler** (14 Brainstorm modules) paired with a hardened, zero-warning C99 runtime (`runtime/bs_rt.c`).

---

## 1. Compiler Modules (`core/` & `boundaries/`)

| Module | Role |
|---|---|
| `core/tokens.bs`, `core/lexer.bs` | UTF-8 tokenizer (keywords, literals, 2-char operators including `..`, `+=`, `\|>`, `??`) |
| `core/ast.bs`, `core/full_parser.bs` | Recursive-descent parser producing `ModuleAst` (records, enums, functions, statements, expressions) |
| `core/parser.bs`, `core/graph.bs` | Lightweight summary parser & project dependency map renderer (`brainstorm map`) |
| `core/manifest.bs` | `brainstorm.toml` parser & capability whitelist model |
| `core/check.bs` | Static typechecker, enum match exhaustiveness (`E0208`), and capability enforcer (`E0301`–`E0304`) |
| `core/llvm_policy.bs` | Emits read-only `bs_policy.ll` capability globals and runtime C declarations |
| `core/llvm_ir.bs` | LLVM IR emitter: Perceus ARC retain/release, entry-block `alloca` hoisting, expression interpolation, SIMD/Par/Net/Json lowering |
| `core/editor.bs` | Batch `apply` parser, symbol splicing (`put`/`rm`/`rename`), auto-import wiring, map materializer, formatter |
| `core/test_gen.bs` | `example` extractor & native test harness generator |
| `core/bsc_index.bs` | Built-in `.brainstorm/index.bsc` zero-decode search index, `.bspkg` packer, and `embed` generator |
| `boundaries/main.bs` | CLI router, `std.<pkg>.*` auto-loader, SHA-256 incremental `.o` build cache, cross-platform Clang/LLD linker |

---

## 2. Heap Layout & Perceus ARC (`runtime/bs_rt.c`)

Every heap-allocated object begins with a 16-byte header:

```c
typedef struct {
    int64_t  rc;    // >= 1 heap-owned, -1 immortal static literal
    uint32_t kind;  // STR=1, BYTES=2, INTBUF=3, FLOATBUF=4, LIST=5, RECORD=6, ENUM=7, MAP=8, BYTEBUF=9, INTMAP=10
    uint32_t meta;  // byte/element length, field count, or variant tag
} BsHeader;
```

- **Zero GC pauses:** `llvm_ir.bs` inserts `bs_inc_rc` on borrows/copies and `bs_dec_rc` at block exit, freeing objects deterministically when `rc == 0`.
- **In-place record reuse:** `r with { field: v }` calls `bs_record_reuse(r, n_fields)` which mutates `r` in place whenever `rc == 1`.
- **Entry-block `alloca` hoisting:** After emitting a function's IR, `emit_module_ll` hoists every `= alloca` instruction to the top of `entry:`, guaranteeing constant stack usage in arbitrarily deep nested `while`/`for` loops and unlocking LLVM `mem2reg` SSA register promotion.

---

## 3. Incremental Build Cache & Linking

- Each module's LLVM IR is hashed (`SHA-256(opt_flag + ll)`) and compiled to `.brainstorm/self_obj/<mod>_<hash>.o`.
- Unchanged modules are **0 ms cached** across rebuilds.
- **Cross-platform linking:**
  - Windows (`x86_64`): uses `lld-link` (`-fuse-ld=lld`) when available, plus `-lws2_32` (`net = true`) and `-lwinhttp` (`http = [...]`).
  - Linux (`x86_64`, `arm64`) & macOS (`arm64`): links `-lm -lpthread`.

---

## 4. Target-Neutral Bootstrapping (`bootstrap/*.ll`)

Brainstorm emits target-triple-free, datalayout-free LLVM IR. The 14 `.ll` files in `bootstrap/` allow any machine with `clang` to build Stage-0 from pure text with **zero prebuilt binaries**, then self-host Stage-1:

```sh
# Stage-0 from pure text IR
clang -O3 -Wno-override-module bootstrap/*.ll runtime/bs_rt.c -o stage0

# Stage-1 self-hosted release build
./stage0 --project . build --release
```

GitHub Actions (`.github/workflows/release.yml`) runs this exact bootstrap + self-host + 152-test verification pipeline natively across **4 targets** on every `v*` tag:
- `windows-x86_64` (`windows-latest`)
- `linux-x86_64` (`ubuntu-latest`)
- `linux-arm64` (`ubuntu-24.04-arm`)
- `macos-arm64` (`macos-latest`)
