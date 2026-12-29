# Capabilities & Security Model

Brainstorm is designed around **least-privilege capability security** enforced at both **compile time** and **runtime**.

---

## 1. Two-Layer Enforcement

### Layer 1: Compile-Time Static Verification (`core/check.bs`)
Before a single line of LLVM IR is emitted, the typechecker enforces 4 capability invariants:

| Code | Rule |
|---|---|
| `E0301` | A module under `core/` cannot declare `boundary allow { ... }`. |
| `E0302` | A pure module cannot import a `boundaries/` module. |
| `E0303` | Every capability in `boundary allow { ... }` must be enabled in `brainstorm.toml`. |
| `E0304` | Every host call (`Fs.*`, `Cli.*`, `Clock.*`, `Env.*`, `Http.*`, `Net.*`, `Proc.*`) must be declared in the enclosing module's `boundary allow { ... }`. |

### Layer 2: Baked Runtime Policy (`bs_policy.ll` + `bs_rt.c`)
Even at runtime, `brainstorm.toml` is compiled into read-only LLVM global constants (`bs_policy.ll`) linked directly into the executable:
- `BS_POLICY_CLI`, `BS_POLICY_CLOCK`, `BS_POLICY_NET`
- `BS_POLICY_FS_READ[]`, `BS_POLICY_FS_WRITE[]`
- `BS_POLICY_ENV[]`, `BS_POLICY_HTTP[]`, `BS_POLICY_PROC[]`

Every host call in `bs_rt.c` checks these immutable globals before touching the OS. If a call is denied (e.g., reading a path outside `fs.read` globs, path traversal with `..`, or reading an undeclared environment variable):
1. The call fails safely (returns `Err("denied")` or `None`).
2. `g_security_denials` is incremented.
3. On exit, `main()` returns **exit code `101`** so CI/automation always detects policy violations.

---

## 2. Configuring `brainstorm.toml`

```toml
[package]
name = "service"
version = "0.1.0"
entry = "boundaries/main.bs"

[capabilities]
cli = true                                # Cli.print, Cli.arg, Cli.args, Cli.read_stdin
clock = true                              # Clock.now_unix, Clock.now_ms
net = true                                # Net.listen, Net.listen_addr, accept, read, write, close
env = ["PORT", "DATABASE_PATH"]           # Exact env var names allowed via Env.get
http = ["https://api.github.com/**"]      # Allowed outbound URL globs for Http.*
proc = ["git", "clang"]                   # Allowed executable names/globs for Proc.exec

[capabilities.fs]
read = ["./config/**", "./data/**"]       # Glob patterns allowed for Fs.read_text/read_bytes/exists/list_dir
write = ["./data/**"]                     # Glob patterns allowed for Fs.write_text/append_text/write_bytes/mkdir/remove
```

### Path Traversal & Glob Protection
- Backslashes (`\`) are normalized to `/` before glob matching on Windows.
- Any path containing `..` is unconditionally rejected by `path_allowed()`.
- Glob matching is step-bounded (`budget = 10,000`) to prevent ReDoS on crafted patterns.

---

## 3. Dry-Run Mode (`--dry-run`)

Run any Brainstorm program with `--dry-run` (or `BS_DRY_RUN=1`) to audit side effects without mutating disk:
```sh
brainstorm --project my-app run --dry-run
```
Calls to `Fs.write_text`, `Fs.append_text`, `Fs.write_bytes`, `Fs.mkdir`, and `Fs.remove` log `[dry-run] ...` to stdout and succeed without touching the filesystem.

---

## 4. Runtime Hardening Posture

`runtime/bs_rt.c` is audited with **Clang Static Analyzer** (`clang --analyze -Wall -Wextra -DBS_ENABLE_NET -DBS_ENABLE_HTTP`) and maintains **0 warnings, 0 errors**:
- **OS CSPRNG:** `Crypto.random_hex` uses Windows `RtlGenRandom` (`advapi32.dll!SystemFunction036`) and POSIX `/dev/urandom`, failing closed on OS entropy errors.
- **Bounds-Checked SIMD:** All `Simd.*` kernels (`dot_i64`, `dot_i8`, `sad_u8`, `add_i64`, `dot_f64`, `l2_f64`) validate `a_off`, `b_off`, and `n` against `BsHeader.meta` with overflow-safe subtraction.
- **Bounded JSON & HTTP:** `Json.is_valid` caps recursion at depth 64; HTTP requests reject CRLF header injection and enforce SSRF/host policy checks; `Net.listen(port)` binds `127.0.0.1` (loopback) by default (`Net.listen_addr("0.0.0.0", port)` is explicit opt-in).
- **Safe Process Execution:** Windows `Proc.exec` properly quotes arguments containing spaces/quotes without shell interpolation.
