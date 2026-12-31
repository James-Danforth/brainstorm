---
name: brainstorm
description: Use to write Brainstorm (.bs) code or run the brainstorm CLI. Activate when creating/editing .bs files, brainstorm.toml, or working in a Brainstorm project.
---

# Brainstorm Agent Workflow

Brainstorm is a pure-by-default native LLVM language (`core/` is statically pure; `boundaries/` declares `boundary allow { ... }` capabilities). Always drive edits through the `brainstorm` CLI instead of reading/writing files one by one.

## Recommended Paths

### 1. Greenfield Project (clear spec, <=12 modules) — Plan & 1-Shot Batch Apply
1. Plan your module graph: shared types, pure `core/*.bs` modules with co-located `example` tests, and a thin `boundaries/main.bs`.
2. Omit `use` imports between project modules (`apply` auto-wires them).
3. Pipe `=== file brainstorm.toml ===` + all `=== file ... ===` blocks into:
   ```powershell
   brainstorm --project <dir> apply --strict --run --json
   ```
   One command writes all files, auto-wires imports, formats, type-checks, runs `--strict` `example` tests, compiles natively, and executes the binary.

### 2. Large or Ambiguous Architecture (15+ modules) — Map-First, Then Put
1. Sketch modules, types, signatures, and capabilities first with `brainstorm --project <dir> map --apply --json` (validates cycles, purity, capabilities, and types before generating `todo()` stubs).
2. Implement functions in batches using `=== put file::sym ===` blocks piped to `brainstorm --project <dir> apply --strict --run --json`.

### 3. Existing Repository — Brief, Target, Patch
1. Run `brainstorm --project <dir> brief` (returns the map, `[todo]` items, failing test traces, and failing sources) or `brainstorm --project <dir> search <query>`.
2. Read only the symbols you need via `show <sym>` and `impact <sym>`.
3. Patch in one batch via `apply --strict --json` (`=== put file::sym ===`, `=== rename a b ===`, `=== rm sym ===`).

### 4. Trust the CLI
- If `apply --strict --run --json` returns `"ok": true`, **stop and report**. Never re-read files or re-run `check`/`test`/`run` to double-check.
- Fix all reported diagnostics in one `apply` batch. Never use `--code '...'` or `print()` debugging.

## Batch `apply` Format

```powershell
@'
=== file brainstorm.toml ===
[package]
name = "app"
entry = "boundaries/main.bs"
[capabilities]
cli = true
=== file core/types.bs ===
pub enum Mode { Fast, Safe }
pub type Cfg { mode: Mode, n: int }
=== file core/calc.bs ===
pub fn score(c: Cfg) -> int {
  match c.mode { Mode.Fast => c.n * 2, Mode.Safe => c.n }
}
example score {
  given Cfg { mode: Mode.Fast, n: 5 } -> 10
  given Cfg { mode: Mode.Safe, n: 5 } -> 5
}
=== file boundaries/main.bs ===
boundary allow { Cli }
pub fn main() -> int {
  let c = Cfg { mode: Mode.Fast, n: 5 }
  Cli.print("n={c.n} score={score(c)}")
  0
}
'@ | brainstorm --project <dir> apply --strict --run --json
```

## Syntax Gotchas (Write This | Not)

| Write | Not |
| :--- | :--- |
| `int`, `float`, `bool`, `str`, `Unit` | `i64`, `f64`, `String`, `void` |
| `Enum.Variant`, `Enum.Variant(x)` | `Enum::Variant` |
| `let mut i = 0`; `i += 1` (`+=`, `-=`, `*=`) | `i++` |
| `r = r with { k: v }` | `r.k = v` |
| `xs = xs.push(v)`; `m = m.set(k, v)` | `xs.push(v)` discarded; `m[k] = v` |
| `x.to_float()`, `f.to_int()` | `x as float`, `int(x)` |
| `"{x}"`, `"{s.field}"`, `"{a + b}"` (JSON `{"k": 1}` is literal) | `f"{x}"`, `$x` |
| `todo()` / `todo("msg")`; `break`; `continue` | `todo!()`, `loop {}` |
| `\|x\| e` or `x => e`; `a \|> f(b)`; `x?`; `x ?? fb` | `lambda`, `unwrap()` |
| `Cli.arg(0)` = 1st user arg | `argv[0]` = exe name |

## References (Skip Unless Needed)

**Do NOT read these files for standard `core/` + `Cli` projects** — everything needed for pure modules, records, enums, `example` tests, `Cli.print`, and 1-shot `apply` is above. Only open a reference if your task specifically requires it:
- **`references/api.md`** — Only when calling `std.*` packages (`std.bsc`, `std.db`, `std.web`, `std.vec`, `std.regex`, `std.crypto`), `Simd`/`Par`/`Json`/`Crypto`/`Math`, `Bytes`/`ByteBuf`/`IntBuf`/`FloatBuf`, or `Fs`/`Http`/`Net`/`Proc`/`Clock`/`Env`.
- **`references/cli.md`** — Only when using `pack`, `unpack`, `embed`, `build --lib`, `run --dry-run`, or non-CLI `[capabilities]` in `brainstorm.toml`.
- **`references/examples.md`** — Only when sketching 15+ module `map --apply` graphs, writing a live `std.web` + `std.db` server, or exporting a `--lib` C-ABI library.
