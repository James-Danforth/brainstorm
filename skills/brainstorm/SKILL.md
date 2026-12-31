---
name: brainstorm
description: Write, edit, test, or build Brainstorm (.bs) projects with the brainstorm CLI. Use for Brainstorm source files, brainstorm.toml, and Brainstorm project workflows.
---

# Brainstorm Agent Workflow

Brainstorm is a pure-by-default native LLVM language. Keep `core/` statically pure and declare I/O capabilities in `boundaries/` with `boundary allow { ... }` and in `brainstorm.toml`. Use the `brainstorm` CLI for graph inspection and batch edits.

Find the project directory containing `brainstorm.toml` and pass it explicitly with `--project`. For a new project, use the intended directory. Check `brainstorm --version` if CLI availability is uncertain. If the CLI is missing and the task includes setup, follow the [Brainstorm installation instructions](https://github.com/James-Danforth/brainstorm#install). Direct edits are available when the CLI is unavailable or the task calls for them. Report any checks you could not run.

## Recommended Paths

### 1. New project with a clear module layout
1. Plan the module graph around shared types, pure `core/*.bs` modules with co-located `example` tests, and a thin `boundaries/main.bs`.
2. Omit `use` imports between project modules (`apply` auto-wires them).
3. Save the `=== file brainstorm.toml ===` and source blocks as a UTF-8 batch file outside the project. Use `apply --file` to pass it to the CLI from any shell. Add `--run` when the task calls for building and executing the program.

### 2. Project that needs an architecture sketch
1. Sketch modules, types, signatures, and capabilities with `brainstorm --project "<dir>" map --apply --file "<map-file>" --json`. This validates the graph before generating `todo()` stubs.
2. Implement functions in batches with `=== put file::sym ===` blocks and `apply --file`. Use strict tests when the batch is ready for full verification.

### 3. Existing project
1. Run `brainstorm --project "<dir>" brief` (returns the map, `[todo]` items, failing test traces, and failing sources) or `brainstorm --project "<dir>" search "<query>"`.
2. Read only the symbols you need via `show <sym>` and `impact <sym>`.
3. Patch in one batch via `apply --file "<batch-file>" --strict --json` (`=== put file::sym ===`, `=== rename a b ===`, `=== rm sym ===`).

### 4. Verify the requested outcome
- Check the CLI exit status and diagnostics. A successful `apply --strict --run --json` already covers type checking, strict examples, and execution. Review the resulting diff and run any additional checks the task requires.
- When the CLI reports errors, use its diagnostics to target the next batch.

## Batch `apply` Format

Save this as the batch file:

```text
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
```

Run from your shell with actual paths:

```sh
brainstorm --project "<dir>" apply --file "<batch-file>" --strict --run --json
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

## References

- Read the [API reference](references/api.md) for built-in types, host capabilities, and `std.*` packages.
- Read the [CLI and manifest reference](references/cli.md) for packaging, dependencies, capabilities beyond `Cli`, and advanced verification.
- Read the [worked examples](references/examples.md) for larger `map --apply` graphs, web/database servers, or C-ABI libraries.
