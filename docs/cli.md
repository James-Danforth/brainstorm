# Brainstorm CLI Reference

The `brainstorm` CLI is a unified, graph-aware toolchain that replaces separate build, format, test, lint, search, and packaging tools.

---

## Global Options

Pass global options before or after the subcommand:

| Flag | Description |
|---|---|
| `--project <dir>` | Target project directory containing `brainstorm.toml` (defaults to `.`) |
| `--json` | Emit structured JSON output (ideal for AI agents & CI scripts) |
| `--file <path>` | Read batch input from a file instead of `stdin` (recommended on Windows to avoid shell pipe limits) |
| `--code <str>` | Pass inline code string (for `put`) |
| `--strict` | Fail on any failing `example` test |
| `--run` | Build and run the binary after `apply` succeeds |
| `--release` | Compile with Clang `-O3` optimization (default is fast `-O0` dev builds) |
| `--lib` | Compile as a C-ABI shared library (`.dll`/`.so`) + generate a C `.h` header |
| `--dry-run` | Run with filesystem mutations intercepted & logged (sets `BS_DRY_RUN=1`) |
| `--check` | Check formatting without writing files (`fmt --check`) |
| `--apply` | Materialize a sketched map into files (`map --apply`) |
| `--version` / `-V` | Print Brainstorm compiler version |
| `--help` / `-h` | Print CLI command summary |

---

## Subcommands

### `brainstorm init <name>`
Scaffolds a new project in `./<name>` with `brainstorm.toml`, `core/lib.bs`, and `boundaries/main.bs`.

```sh
brainstorm init billing-svc
```

---

### `brainstorm map [--apply [--file <path>]] [--json]`
- **Read mode (`brainstorm map`):** Prints every module (`[pure]` or `[boundary: ...]`) and all types, enums, and function signatures — without reading full bodies.
- **Sketch mode (`brainstorm map --apply`):** Reads a map sketch from `--file` or `stdin` and materializes every missing module with stubbed `type`/`enum` declarations and `todo()` function bodies.

```text
core/types.bs [pure]
  pub type Order
  pub enum OrderState
core/pricing.bs [pure]
  pub fn total_cents(o: Order) -> int
boundaries/main.bs [boundary: Cli]
  pub fn main() -> int
```

JSON output (`--apply --json`):
```json
{"ok":true,"created":3}
```

---

### `brainstorm inspect [--json]`
Runs type, purity, and capability checks (`E0301`–`E0304`) and emits the verified project contract: package metadata, `core` vs `boundary` modules, declared `[capabilities]` allowlists, AST-parsed public `entrypoints`, and any `diagnostics`. Exits non-zero if checks fail.

```sh
brainstorm --project my-app inspect --json
```

---

### `brainstorm <plugin> [args...]`
Any external CLI binary named `brainstorm-<plugin>` installed in `~/.brainstorm/bin` (or on `PATH`) is automatically dispatched when `<plugin>` is not a built-in compiler command, forwarding all remaining arguments verbatim (e.g., `brainstorm cell build ...` invokes `brainstorm-cell build ...`).

---

### `brainstorm brief [--json]`
Combines `map` + `check` into a single compact report showing the full module/symbol graph alongside any current compiler diagnostics. Designed as the 1-call entry point when resuming work on an existing codebase.

---

### `brainstorm show <query> [--json]`
Displays the exact source code and signature of a symbol (`fn_name` or `core/mod.bs::fn_name`) without reading the whole file.

```sh
brainstorm --project my-app show parse_sql
```

---

### `brainstorm impact <symbol> [--json]`
Lists every module and function across the project that references `<symbol>`. Run before refactoring a function signature or type layout.

```sh
brainstorm --project my-app impact DbState
```

---

### `brainstorm search <query> [--json]`
Performs **zero-decompression search** across the entire codebase using `.brainstorm/index.bsc` (built automatically if missing). Returns `file:line (matched_term)` hits with **0 bytes of source files read or decompressed**.

```sh
brainstorm --project my-app search emit_module_ll
```
JSON output:
```json
{"ok":true,"hits":3,"index_bytes":38240,"bytes_decompressed":0,"results":"..."}
```

---

### `brainstorm apply [--file <path>] [--strict] [--run] [--json]`
The primary batch editing command. Executes multiple operations atomically, **auto-wires `use` imports** between local modules, formats modified files, runs `check`, runs `test --strict` (if `--strict`), and builds + runs the binary (if `--run`).

#### Batch Grammar
```text
=== file brainstorm.toml ===
[package]
name = "demo"
entry = "boundaries/main.bs"
[capabilities]
cli = true

=== file core/calc.bs ===
pub fn square(x: int) -> int { x * x }

example square {
  given 4 -> 16
}

=== put core/calc.bs::square ===
pub fn square(x: int) -> int { x * x }

=== rename old_symbol new_symbol ===
=== rm core/calc.bs::unused_helper ===
```

| Operation | Behavior |
|---|---|
| `=== file <rel_path> ===` | Creates or overwrites `<rel_path>` (auto-wires missing local `use` imports on `.bs` files) |
| `=== put <rel_path>::<sym> ===` | Replaces an existing function/type/enum in place, or appends it if new |
| `=== rename <old> <new> ===` | Word-boundary-safe rename across every `.bs` file in the project |
| `=== rm <rel_path>::<sym> ===` | Removes the symbol declaration from `<rel_path>` |

JSON output (`--strict --run --json`):
```json
{"ok":true,"passed":4,"failed":0,"cached":0}
{"ok":true,"applied":3,"run":"output..."}
```

---

### `brainstorm put <file::sym> [--file <p> | --code <s>]`
Single-symbol shorthand for `apply` with `=== put ===`.

### `brainstorm rename <old> <new>`
Single-command shorthand for project-wide `=== rename ===`.

### `brainstorm rm <file::sym>`
Refuses to delete `<sym>` if `count_callers(sym) > 0`; otherwise removes it cleanly.

### `brainstorm fmt [--check]`
Formats all `.bs` files in the project. `--check` exits `1` if any file needs formatting (ideal for CI).

### `brainstorm check [--json]`
Runs full static type checking, enum match exhaustiveness checking, and capability sandbox validation without compiling object files.

### `brainstorm test [filter_sym] [--strict] [--json]`
Extracts all `example` blocks, verifies every target is `pub fn` (`E0209`), compiles a native test harness, and executes every test case natively. Pass an optional `filter_sym` to test a single function.

### `brainstorm build [out_path] [--release] [--lib] [--json]`
Compiles the project into a standalone native binary (`dist/<name>.exe` / `dist/<name>`) using SHA-256-keyed incremental `.o` caching in `.brainstorm/self_obj/`.
- `--release`: Clang `-O3` optimizations (recommended for benchmarks & production).
- `--lib`: Emits a shared library (`.dll` / `.so`) and generates a C `.h` header file exporting all `pub fn` symbols + runtime FFI helpers.

### `brainstorm run [--release] [--dry-run] [-- <args>...]`
Builds and immediately executes the project binary, forwarding any user arguments (`Cli.arg(0)` is the first user argument).

### `brainstorm pack [out.bspkg]` & `brainstorm unpack <in.bspkg> [dest_dir]`
Packs all project files (`brainstorm.toml` + `core/*.bs` + `boundaries/*.bs`) into a single LZ77-compressed, SHA-256-verified `.bspkg` archive, and unpacks it bit-for-bit losslessly.

### `brainstorm embed <asset_path> <out_bs_path> [sym_name]`
Compresses any file (JSON, CSV, images, audio, binary weights) and emits a pure Brainstorm module containing the compressed byte array plus an inline decoder (`pub fn <sym_name>_bytes() -> Bytes`), letting you compile assets directly into standalone executables.

---

## Diagnostic Reference (`E0201`–`E0304`)

| Code | Category | Meaning & Fix |
|---|---|---|
| `E0201` | Type | Unknown function call (includes fuzzy suggestion). Define the function or import it. |
| `E0202` | Type | Wrong number of arguments passed to function. |
| `E0203` | Type | Argument type mismatch (`expected X, got Y`). |
| `E0204` | Type | Return expression type does not match function return annotation. |
| `E0205` | Mutability | Reassigned an immutable `let` binding. Declare as `let mut`. |
| `E0206` | Record | Unknown record type or nonexistent field (includes suggestion). |
| `E0207` | Scope | Unknown identifier. |
| `E0208` | Match | Non-exhaustive `match` on enum — lists each missing variant. Add the missing arm(s) or a `_` wildcard. |
| `E0209` | Testing | `example` block targets a private `fn`. Mark the function `pub fn`. |
| `E0301` | Purity | Module under `core/` declared `boundary allow`. Move I/O to `boundaries/`. |
| `E0302` | Purity | Pure module imported a `boundaries/` module. Invert the dependency so `boundaries/` calls `core/`. |
| `E0303` | Security | Capability in `boundary allow { ... }` is not enabled in `brainstorm.toml`. |
| `E0304` | Security | Host call (`Fs.*`, `Net.*`, etc.) used without declaring that capability in `boundary allow { ... }`. |
