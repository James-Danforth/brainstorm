# Brainstorm Standard Library Index

Import the symbols you use with `use std.<package>.<module>.{name, other_name}`. The installed package and compiler determine which signatures are available. Use the index to pick a package, then ask the CLI for the needed declaration.

```powershell
$pkg = Join-Path $env:USERPROFILE '.brainstorm/stdlib/csv'
brainstorm --project $pkg show csv_parse
# If you know the package but need to discover its exports:
brainstorm --project $pkg map | Select-String '^core/|^  pub '
```

On POSIX, use `$HOME/.brainstorm/stdlib/csv`. In a compiler checkout, use `stdlib/csv` as the project. Substitute the package and symbol you need. Run `show` against the package root with the unqualified symbol name. A `show` response containing `Symbol not found` is a lookup miss even if the JSON envelope says `"ok": true`. The package's `core/<module>.bs` entries determine the import path. Its `boundaries/` entries are package programs or demos.

| Package | Modules | Use for |
| --- | --- | --- |
| `std.bsc` | `binpack`, `codec`, `container`, `dct`, `entropy`, `gzip`, `ingest_audio`, `ingest_binary`, `ingest_code`, `ingest_csv`, `ingest_image`, `ingest_json`, `ingest_log`, `ingest_text`, `ingest_video`, `rangecoder`, `router`, `search`, `types` | Domain compression, archive search, GZIP |
| `std.cli` | `parser` | Argument specs, flags, options, help, version |
| `std.crypto` | `aead`, `chacha20`, `jwt` | Authenticated encryption, ChaCha20, JWT HS256 |
| `std.csv` | `csv` | CSV/TSV, header-keyed records, serialization |
| `std.db` | `sql`, `sstable`, `types`, `wal` | Embedded LSM database and Mini-SQL |
| `std.log` | `log` | Structured logging and level filtering |
| `std.media` | `bmp`, `png`, `wav` | Image and audio codecs |
| `std.pg` | `wire` | PostgreSQL wire framing and rows |
| `std.redis` | `resp` | Redis wire values and command builders |
| `std.regex` | `nfa` | Compiled patterns, search and replacement |
| `std.time` | `datetime`, `duration` | UTC calendar, ISO-8601, durations, cron |
| `std.tls` | `hkdf`, `record` | HKDF, TLS record framing, ClientHello helpers |
| `std.toml` | `toml` | TOML parsing, typed lookups, serialization |
| `std.tui` | `ansi`, `layout` | Terminal styles, boxes, tables, diffs |
| `std.vec` | `graph_ann`, `index`, `math_vec` | Vector similarity and approximate nearest neighbors |
| `std.web` | `auth`, `http`, `router`, `sse` | HTTP messages, routing, token helpers, SSE |
| `std.yaml` | `parser` | YAML parsing, dot-path queries, JSON export |

Use [runtime.md](runtime.md) for implicit types and namespaces, [host.md](host.md) for capability-gated APIs, and [cli.md](cli.md) for external dependencies.
