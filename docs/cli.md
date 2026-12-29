# Brainstorm CLI & Graph Workflow Guide

Brainstorm ships a single native CLI (`brainstorm`) built for both human developers and AI coding agents.

---

## 1. Command Reference

| Command | Description |
|---|---|
| `brainstorm init <name>` | Scaffold a new project (`brainstorm.toml`, `core/`, `boundaries/main.bs`) |
| `brainstorm map [--json]` | Print the project's symbol/module dependency map |
| `brainstorm map --apply [--file <path>]` | Materialize a sketched map into module files & `todo()` stubs |
| `brainstorm brief [--json]` | Combined project map + current compiler diagnostics |
| `brainstorm show <sym>` | Show full source & signature of a symbol |
| `brainstorm impact <sym>` | Show all callers/dependents of a symbol |
| `brainstorm search <query>` | **Zero-decompression search** via `.brainstorm/index.bsc` (0 B of source read) |
| `brainstorm apply [--file <p>] [--strict] [--run] [--json]` | Batch create/edit/rename/delete files & symbols, auto-wire `use` imports, format, type-check, test, build, and optionally run in one turn |
| `brainstorm put <file::sym>` | Replace or insert a single symbol |
| `brainstorm rename <old> <new>` | Project-wide identifier rename |
| `brainstorm rm <file::sym>` | Safely remove a symbol (refuses if callers still reference it) |
| `brainstorm fmt [--check]` | Format all `.bs` files |
| `brainstorm check [--json]` | Run static type, capability, and exhaustiveness checks |
| `brainstorm test [sym] [--strict] [--json]` | Compile & execute native `example` tests |
| `brainstorm build [--release] [--lib]` | Build native executable (`-O0` dev / `-O3` release) or shared C-ABI `.dll`/`.so` + `.h` header |
| `brainstorm run [--release] [--dry-run] [-- args...]` | Build and run the project (`--dry-run` logs writes without mutating disk) |
| `brainstorm pack [out.bspkg]` | Compress project sources into a SHA-256 verified `.bspkg` archive |
| `brainstorm unpack <in.bspkg> [dir]` | Losslessly extract a `.bspkg` archive |
| `brainstorm embed <asset> <out.bs> [sym]` | Compress any asset file into a pure `.bs` module (`pub fn <sym>_bytes() -> Bytes`) |

Pass `--project <dir>` before any subcommand to target a project directory.

---

## 2. Batch `apply` Format

Write edits to a `.batch` file (recommended for large edits on Windows via `--file`) or pipe via stdin:

```text
=== file brainstorm.toml ===
[package]
name = "app"
entry = "boundaries/main.bs"
[capabilities]
cli = true

=== file core/calc.bs ===
pub fn double(x: int) -> int { x * 2 }
example double { given 21 -> 42 }

=== put core/calc.bs::double ===
pub fn double(x: int) -> int { x * 2 }

=== rename old_name new_name ===
=== rm core/calc.bs::unused_fn ===
```

Run in one shot:
```powershell
brainstorm --project my-app apply --file changes.batch --strict --run --json
```

---

## 3. Map-First Workflow (Recommended for Multi-File Projects)

1. Sketch your modules, types, and function signatures in `arch.map`:
   ```text
   core/types.bs [pure]
     pub type Config
   core/engine.bs [pure]
     pub fn process(c: Config) -> int
   boundaries/main.bs [boundary: Cli]
     pub fn main() -> int
   ```
2. Materialize the skeleton:
   ```powershell
   brainstorm --project my-app map --apply --file arch.map --json
   ```
3. Fill in implementations and run tests + binary in one command:
   ```powershell
   brainstorm --project my-app apply --file impl.batch --strict --run --json
   ```

---

## 4. Compiler Diagnostic Codes

| Code | Meaning |
|---|---|
| `E0201` | Unknown function call (includes fuzzy suggestion) |
| `E0202` | Wrong argument count |
| `E0203` | Argument type mismatch |
| `E0204` | Return type mismatch |
| `E0205` | Assignment to immutable binding (`let` without `mut`) |
| `E0206` | Unknown record type or missing field (includes suggestion) |
| `E0207` | Unknown identifier |
| `E0208` | Non-exhaustive `match` on enum (lists each missing variant) |
| `E0209` | `example` block targets a private `fn` (must be `pub fn`) |
| `E0301` | `core/` module illegally declared `boundary allow` |
| `E0302` | Pure module illegally imported a `boundaries/` module |
| `E0303` | Capability not whitelisted in `brainstorm.toml` |
| `E0304` | Function used a host capability not listed in `boundary allow { ... }` |
