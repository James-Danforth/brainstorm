# Brainstorm

**A 100% self-hosted, pure-by-default native LLVM programming language designed for high-speed AI & human software engineering.**

Brainstorm compiles directly to native machine code via LLVM (Perceus ARC memory management, zero GC pauses, incremental `.o` caching, capability-sandboxed I/O) and ships a **graph-first CLI** (`map`, `brief`, `apply`, `search`, `pack`, `embed`) plus **6 built-in native standard libraries**.

---

## Highlights

- **[Native MCP servers](docs/mcp.md)** — Run `brainstorm init demo --mcp`, edit typed `@tool` functions in `core/tools.bs`, then use `brainstorm mcp test` and `brainstorm build --release` in the project.

- **100% Self-Hosted Native LLVM:** Written in Brainstorm, compiled by Brainstorm (`-O3` via Clang/LLD), with a compact C99 runtime (`runtime/bs_rt.c`). Zero Rust/WASM/VM dependencies.
- **Pure-by-Default + Capability Sandbox:** All `core/` modules are statically enforced pure. Side effects (`Fs`, `Cli`, `Clock`, `Env`, `Http`, `Proc`, `Net`) are allowed only in `boundaries/` modules and explicitly whitelisted in `brainstorm.toml`.
- **Graph-First CLI:** Plan entire architectures with `brainstorm map --apply`, batch-edit with auto-wired imports via `brainstorm apply --strict --run`, and search large repos with **0 bytes decompressed** via `brainstorm search`.
- **Batteries-Included `std.*`:** Auto-resolved native libraries for compression (`std.bsc`), embedded SQL/LSM database (`std.db`), HTTP/1.1 web servers (`std.web`), SIMD vector search (`std.vec`), linear-time regex (`std.regex`), and ChaCha20 AEAD encryption (`std.crypto`).

---

## Install

**Using an AI Agent (Recommended):**

Give your agent this prompt:
```text
Setup brainstorm with this link: https://github.com/James-Danforth/brainstorm and use the brainstorm skill.
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.ps1 | iex
```

**macOS / Linux:**
```sh
curl -fsSL https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.sh | sh
```

**Build from Source (Bootstrap with just `clang`):**
```powershell
clang -O3 -Wno-override-module bootstrap/*.ll runtime/bs_rt.c -o brainstorm.exe
.\brainstorm.exe --project . build --release
```

*Requires [LLVM/Clang](https://llvm.org/) (`winget install LLVM.LLVM` / `brew install llvm` / `sudo apt install clang lld`).*

---

## Quick Example

```brainstorm
// core/math.bs (pure by default)
pub fn fib(n: int) -> int {
  if n <= 1 { return n }
  let mut a = 0
  let mut b = 1
  let mut i = 2
  while i <= n {
    let nxt = a + b
    a = b
    b = nxt
    i += 1
  }
  b
}

example fib {
  given 0 -> 0
  given 10 -> 55
}
```

```brainstorm
// boundaries/main.bs
boundary allow { Cli }
use core.math.fib

pub fn main() -> int {
  Cli.print("fib(10) = {fib(10)}")
  0
}
```

```powershell
brainstorm init my-app
brainstorm --project my-app test --strict
brainstorm --project my-app run --release
```

---

## Standard Library (`use std.<pkg>.*`)

| Package | Description | Tests |
|---|---|---:|
| **`std.bsc`** | 9-domain compression (Text, Code, JSON, CSV, Log, Image, Video, Audio, Binary) + 0-decode search + RFC 1952 GZIP/CRC32 | 48/48 |
| **`std.db`** | Crash-safe LSM-Tree + SHA-256 WAL + prefix-compressed SSTable + Mini-SQL (`CREATE`/`INSERT`/`SELECT`/`UPDATE`/`DELETE`) | 21/21 |
| **`std.web`** | HTTP/1.1 parser & serializer + `:param` Router + HMAC-SHA256 bearer auth + SSE streaming + concurrent TCP server | 29/29 |
| **`std.vec`** | Flat SIMD `FloatBuf` (`Simd.dot_f64`/`l2_f64`), 8-bit quantized rerank, and NSW graph ANN (99.2% Recall@5 @ 16 µs/query) | 18/18 |
| **`std.regex`** | Linear-time Thompson NFA regex engine (guaranteed O(N·M), zero ReDoS) | 42/42 |
| **`std.crypto`** | RFC 8439 ChaCha20 + Encrypt-then-MAC HMAC-SHA256 AEAD + RFC 7519 JWT HS256 & Base64URL | 26/26 |
| **`std.cli`** | Declarative CLI flag/option parser (`--opt`, `--opt=val`, `-f`, `--`) + auto-generated `--help` / `--version` | 22/22 |
| **`std.yaml`** | Pure YAML parser (nested mappings, sequences, comments, quotes), dot-path queries, JSON conversion & YAML dump | 19/19 |
| **`std.redis`** | Pure RESP2/RESP3 protocol encoder/decoder + Redis command builders (`GET`, `SET`, `SETEX`, `HSET`, `LPUSH`, `PUBLISH`) | 27/27 |
| **`std.pg`** | Pure PostgreSQL Wire Protocol v3 encoder/decoder (`Startup`, `Password`, `Query`, `RowDescription`, `DataRow`, `Error`) | 16/16 |
| **`std.media`** | Standard media codecs: RIFF/WAVE 16-bit PCM audio, 24-bit RGB BMP, and RFC 2083 PNG (CRC32 + zlib/DEFLATE + Paeth/Sub/Up/Avg unfiltering) | 24/24 |
| **`std.tui`** | ANSI terminal UI: styled text, ANSI-aware tables, boxes, dividers, progress bars, and line-by-line unified diffs | 39/39 |
| **`std.csv`** | RFC 4180 CSV/TSV parser & writer (quoted fields, `""` escapes, embedded newlines, header-keyed row maps, column extraction) | 33/33 |
| **`std.toml`** | General-purpose TOML parser & serializer (sections, nested sections, comments, escapes, typed getters, inline arrays, `toml_dump`) | 22/22 |
| **`std.time`** | UTC civil calendar (Howard Hinnant), ISO-8601/RFC-3339 format & parse, durations, and 5-field cron expression matching | 51/51 |
| **`std.log`** | Structured JSON & `key=value` logger with level filtering (`DEBUG`/`INFO`/`WARN`/`ERROR`), deterministic key order & escaping | 32/32 |
| **`std.tls`** | Pure-Brainstorm RFC 5869/8446 HKDF-SHA256, TLS 1.3 record framing, ClientHello SNI builder/parser, and AEAD record seal/open | 20/20 |

---

## Documentation

- **[Documentation Index](docs/README.md)**
- **[Getting Started](docs/getting-started.md)** — install, `brainstorm init`, pure `core/` + `example` tests, `boundaries/`, `--release`
- **[Language Reference](docs/language.md)** — full syntax, types, operator precedence, Perceus ARC `with`, exhaustive `match`, `?`/`??`, `example` tests
- **[CLI Reference](docs/cli.md)** — every subcommand, batch `apply` grammar, JSON schemas, and full diagnostic catalog (`E0201`–`E0304`)
- **[Graph-First Workflows](docs/workflows.md)** — 1-shot `apply`, `map --apply` sketching, refactoring playbooks, `.bspkg`, `embed`, `--lib` FFI, AI skills
- **[Standard Library Reference](docs/stdlib.md)** — built-in types (`StrBuf`, `BitSet`, `Arena`, `Map`, `IntMap`), `Simd`/`Par`/`Json`/`Crypto`, host capabilities, and all 17 `std.*` packages
- **[Security & Capabilities](docs/security.md)** — two-layer static + runtime sandboxing, `brainstorm.toml` policies, `--dry-run`, runtime hardening
- **[Compiler & Runtime Architecture](docs/architecture.md)** — 14-module self-hosted pipeline, Perceus ARC, entry-block `alloca` hoisting, `.o` cache, 4-target CI

---

## License

Licensed under the [MIT License](LICENSE).
