# Brainstorm Documentation

Welcome to the Brainstorm documentation.

## Guides

1. **[Language Reference](language.md)** — Types, control flow, enums, records (`with`), pipes (`|>`), `?`/`??`, string interpolation, `example` tests, pure `core/` vs capability-sandboxed `boundaries/`, and `brainstorm.toml`.
2. **[CLI & Graph Workflow Guide](cli.md)** — All CLI commands (`init`, `map`, `brief`, `show`, `impact`, `search`, `pack`, `unpack`, `embed`, `apply`, `put`, `rename`, `rm`, `fmt`, `check`, `test`, `build`, `run`), diagnostic codes (`E0201`–`E0304`), and AI-native map-first workflows.
3. **[Standard Library Reference](stdlib.md)** — Built-in types (`str`, `List`, `Map`, `IntMap`, `Bytes`, `ByteBuf`, `IntBuf`, `FloatBuf`), host capabilities (`Fs`, `Cli`, `Clock`, `Env`, `Http`, `Net`, `Proc`), `Simd` / `Par` / `Json` / `Crypto` / `Math`, and the 6 `std.*` packages (`std.bsc`, `std.db`, `std.web`, `std.vec`, `std.regex`, `std.crypto`).
4. **[Compiler & Runtime Architecture](architecture.md)** — Self-hosted compiler pipeline, LLVM IR generation, entry-block `alloca` hoisting, Perceus ARC memory management, incremental `.o` build cache, `--lib` C-ABI FFI, and the VS Code / Antigravity / Cursor IDE extension.

## Quickstart

```powershell
# 1. Create a new project
brainstorm init hello

# 2. Type-check and run strict unit tests
brainstorm --project hello check
brainstorm --project hello test --strict

# 3. Build an optimized native binary (-O3) and run it
brainstorm --project hello run --release
```
