# Brainstorm CLI & Manifest Reference

## Commands

| Command | Purpose |
| :--- | :--- |
| `brainstorm init <dir>` | Scaffold a new project (`brainstorm.toml`, `core/`, `boundaries/main.bs`) |
| `brainstorm --project <dir> brief` | Compact project map + `[todo]` stubs + failing test traces + failing sources |
| `brainstorm --project <dir> map [--apply [--file p]] [--json]` | Print dependency/symbol map, or apply a map sketch to scaffold/validate modules |
| `brainstorm --project <dir> show <sym>` | Print a single symbol's source and callers |
| `brainstorm --project <dir> impact <sym>` | List transitive dependents affected by changing `<sym>` |
| `brainstorm --project <dir> search <query>` | Fast symbol/content search across the project |
| `brainstorm --project <dir> apply [--file p] [--strict] [--run] [--json]` | Atomic batch edit (`file`, `put`, `rename`, `rm`) + auto-imports + fmt + check + test + run |
| `brainstorm --project <dir> put <file>::<sym>` | Replace or add a single symbol from stdin |
| `brainstorm --project <dir> rename <old> <new>` | Project-wide symbol rename across definitions, imports, and call sites |
| `brainstorm --project <dir> rm <sym>` | Remove a symbol cleanly |
| `brainstorm --project <dir> fmt` | Format all `.bs` files |
| `brainstorm --project <dir> check [--json]` | Type-check, purity-check, and capability-check |
| `brainstorm --project <dir> test [--strict] [--json]` | Run all `example` tests (`--strict` fails if any `pub fn` lacks an `example` or has `todo()`) |
| `brainstorm --project <dir> build [--release] [--lib]` | Build native executable (`-O3` with `--release`) or C-ABI shared/static library (`--lib`) |
| `brainstorm --project <dir> run [--release] [--dry-run] [-- <args>]` | Build and run (`--dry-run` intercepts side effects without mutating disk/network) |
| `brainstorm --project <dir> pack [out.bspkg]` / `unpack <in.bspkg> [dir]` | Package or unpack a compressed `.bspkg` project archive |
| `brainstorm --project <dir> embed <asset> <out.bs> [sym]` | Embed a static file into a pure `.bs` byte constant |

## Batch `apply` Directives (Stdin or `--file`)

- `=== file <relpath> ===` — Create or overwrite a file (`brainstorm.toml`, `core/*.bs`, `boundaries/*.bs`).
- `=== put <relpath>::<symbol> ===` — Replace an existing function/type/enum/example or append if new.
- `=== rename <old_sym> <new_sym> ===` — Rename across the entire graph.
- `=== rm <symbol> ===` — Delete a symbol.

## `brainstorm.toml` Capability Keys

```toml
[package]
name = "my-app"
entry = "boundaries/main.bs"

[capabilities]
cli = true
clock = true
env = ["PORT", "API_KEY"]
fs_read = ["data/**"]
fs_write = ["out/**"]
http = ["https://api.example.com/*"]
net = ["127.0.0.1:8080"]
proc = ["git"]
```

Any capability omitted or not matching the allowlist fails at compile time (`E0301`–`E0304`) or aborts at runtime with exit code `101`.
