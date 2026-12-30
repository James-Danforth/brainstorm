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
| `brainstorm --project <dir> deps [--frozen\|--update]` | Resolve transitive `[dependencies]` (path, git, `.bspkg` URL + SHA-256), write/verify `brainstorm.lock` |
| `brainstorm upgrade` | Upgrade `brainstorm`, `bs_rt.c`, and `stdlib/*` to the latest GitHub release |

## Batch `apply` Directives (Stdin or `--file`)

- `=== file <relpath> ===` — Create or overwrite a file (`brainstorm.toml`, `core/*.bs`, `boundaries/*.bs`).
- `=== put <relpath>::<symbol> ===` — Replace an existing function/type/enum/example or append if new.
- `=== rename <old_sym> <new_sym> ===` — Rename across the entire graph.
- `=== rm <symbol> ===` — Delete a symbol.

## `brainstorm.toml` Capability Keys

```toml
[package]
name = "my-app"
version = "0.1.0"
entry = "boundaries/main.bs"

[capabilities]
cli = true
clock = true
net = true
env = ["PORT", "API_KEY"]
http = ["https://api.example.com/*"]
proc = ["git"]

[capabilities.fs]
read = ["data/**"]
write = ["out/**"]

[dependencies]
dag = { git = "https://github.com/James-Danforth/brainstorm-dag", tag = "v0.1.0" }
mylib = { path = "c:/path/to/mylib" }
fast_pkg = { url = "https://github.com/user/repo/releases/download/v0.1.0/pkg.bspkg", sha256 = "9f86d0..." }
```

- **Filesystem capabilities** use `[capabilities.fs]` with `read = [...]` and `write = [...]` (path traversal `..` is rejected by the runtime sandbox).
- **External dependency naming:** Dependency keys in `[dependencies]` must be valid Brainstorm identifiers (lowercase, no hyphens, e.g. `dag`), imported as `use dag.<mod>.{...}`. Dependencies resolve transitively (with diamond deduplication), load **only pure `core/*.bs` modules** (ignoring `boundaries/`), and are SHA-256 verified against `brainstorm.lock` on every build (`--frozen` for strict CI, `--update` to refresh).

## Enhanced Verification (`example` / `forall` / `verify`)

- `forall x in -50..50 => abs_val(x) >= 0` inside `example <fn> { ... }` runs native property checks and reports counterexamples.
- `verify my_suite { let ...; assert(cond) }` (unquoted identifier) runs multi-step tests (stripped from `build --release`).
- Any helper function referenced inside `example` or `verify` must be `pub fn` (`E0209`/`E0210`).
- Set `BS_TEST_TIMEOUT_MS=5000` to enforce a watchdog timeout (exits `124` on infinite loops).

Any capability omitted or not matching the allowlist fails at compile time (`E0301`–`E0304`) or aborts at runtime with exit code `101`. (`Env.version()` is exempt and requires no capability.)
