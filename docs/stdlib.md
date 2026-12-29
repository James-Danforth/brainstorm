# Brainstorm Standard Library Reference

Brainstorm provides two tiers of standard functionality:
1. **Built-in runtime types & host capabilities** (always available, zero imports required).
2. **17 native `std.*` packages** (489 strict tests) installed under `~/.brainstorm/stdlib/` and auto-resolved whenever a module writes `use std.<pkg>.*`.

---

## Part 1: Built-In Runtime Types & Functions

### `str` (Immutable UTF-8 String)
| Method | Return | Description |
|---|---|---|
| `.len()` | `int` | Byte length |
| `.byte_at(i: int)` | `int` | Unsigned byte (`0..255`) at index `i` |
| `.index_of(sub: str)` | `int` | First byte index of `sub`, or `-1` |
| `.last_index_of(sub: str)` | `int` | Last byte index of `sub`, or `-1` |
| `.slice(start: int, end: int)` | `str` | Half-open byte slice `[start, end)` |
| `.replace(old: str, new: str)` | `str` | Replace all occurrences |
| `.trim()` / `.to_upper()` / `.to_lower()` | `str` | Whitespace trim / ASCII case conversion |
| `.split(sep: str)` / `.lines()` | `List<str>` | Split by delimiter or newlines (`\n` / `\r\n`) |
| `.contains(s)` / `.starts_with(s)` / `.ends_with(s)` | `bool` | Substring/prefix/suffix tests |
| `.to_int()` | `Option<int>` | Parse base-10 signed integer |

### `List<T>`
| Operation | Return | Description |
|---|---|---|
| `[a, b, c]` | `List<T>` | List literal |
| `xs[i]` | `T` | Element at index `i` |
| `xs.len()` | `int` | Number of elements |
| `xs = xs.push(v)` | `List<T>` | Append element (returns updated list) |
| `xs.join(sep: str)` | `str` | Join `List<str>` with separator |
| `xs.map(\|x\| expr)` | `List<U>` | Transform elements (supports outer captures) |
| `xs.filter(\|x\| cond)` | `List<T>` | Keep elements matching predicate |

### `Map<str, T>` & `IntMap` (O(1) Open-Addressing Hash Tables)
- **`Map<str, T>`:** FNV-1a 64-bit hash table with Perceus `rc == 1` in-place mutation (`m = m.set(k, v)`) and lazy empty allocation: `Map.new()`, `.set(k: str, v: T) -> Map`, `.remove(k: str) -> Map`, `.get(k: str) -> Option<T>`, `.has(k: str) -> bool`, `.len() -> int`, `.keys() -> List<str>`.
- **`IntMap`:** Fast splitmix64 integer-keyed `int -> int` hash table with zero string conversion: `IntMap.new()`, `.set(k: int, v: int) -> IntMap`, `.remove(k: int) -> IntMap`, `.get(k: int) -> Option<int>`, `.has(k: int) -> bool`, `.len() -> int`, `.keys() -> List<int>`.

### Flat Buffers, `StrBuf`, `BitSet` & `Arena`
- **`Bytes`:** `Bytes.alloc(n)`, `Bytes.from_str(s)`, `Bytes.from_hex(h)`, `.get(i) -> int`, `.set(i, v)`, `.len() -> int`, `.slice(s, e) -> Bytes`, `.append(other) -> Bytes`, `.read_i32(off) -> int`, `.write_i32(off, val)`, `.to_str() -> str`, `.to_hex() -> str`.
- **`ByteBuf`:** Mutable growable byte writer (ideal for binary encoders): `ByteBuf.new()`, `.push(b: int)`, `.push_bytes(bs: Bytes)`, `.len() -> int`, `.to_bytes() -> Bytes`, `.to_list() -> List<int>`.
- **`StrBuf`:** Mutable contiguous string builder (O(1) amortized, zero intermediate string allocations): `StrBuf.new()`, `.push(s: str)`, `.push_line(s: str)`, `.push_int(n: int)`, `.push_byte(b: int)`, `.len() -> int`, `.to_str() -> str`, `.clear()`.
- **`BitSet`:** Packed 64-bit word bit array (**64× less memory** than `List<int>`/`IntBuf`): `BitSet.alloc(n_bits)`, `.set(i: int)`, `.clear(i: int)`, `.test(i: int) -> bool`, `.count() -> int` (popcount), `.reset()`, `.len() -> int`.
- **`Arena`:** Scoped thread-local bump-pointer allocator (64 KB slabs, 0 ARC traffic, O(1) bulk reset): `Arena.begin()`, `Arena.end()`, `Arena.used() -> int`, `Arena.persist_str(s: str) -> str`, `Arena.persist_bytes(b: Bytes) -> Bytes`.
- **`IntBuf`:** Contiguous `i64` buffer: `IntBuf.alloc(n)`, `IntBuf.from([1, 2, 3])`, `.get(i) -> int`, `.set(i, v)`, `.len() -> int`.
- **`FloatBuf`:** Contiguous `f64` buffer: `FloatBuf.alloc(n)`, `FloatBuf.from([1.0, 2.5])`, `.get(i) -> float`, `.set(i, v)`, `.len() -> int`.

### `Simd` & `Par` (Vectorization & Multi-Core Parallelism)
All `Simd.*` kernels are bounds-checked against `BsHeader.meta` and auto-vectorized by LLVM `-O3`:
- `Simd.dot_i64(a: IntBuf, b: IntBuf, a_off: int, b_off: int, n: int) -> int`
- `Simd.dot_i8(a: Bytes, b: Bytes, a_off: int, b_off: int, n: int) -> int` (packed signed `int8_t`)
- `Simd.sad_u8(a: Bytes, b: Bytes, a_off: int, b_off: int, n: int) -> int` (sum of absolute differences)
- `Simd.add_i64(a: IntBuf, b: IntBuf, out: IntBuf, n: int) -> Unit`
- `Simd.dot_f64(a: FloatBuf, b: FloatBuf, a_off: int, b_off: int, n: int) -> float`
- `Simd.l2_f64(a: FloatBuf, b: FloatBuf, a_off: int, b_off: int, n: int) -> float` (squared L2 distance)
- `Par.num_cpus() -> int`
- `Par.map_int(xs: List<int>, worker_fn) -> List<int>` (multi-core worker pool up to 8 threads)

### `Math`, `Json` & `Crypto`
- **`Math`:** `Math.sqrt(x)`, `Math.abs(x)`, `Math.ln(x)`, `Math.log2(x)`, `Math.exp(x)` (`float -> float`).
- **`Json`:**
  - `Json.is_valid(s: str) -> bool` (full recursive structural JSON validator, max depth 64)
  - `Json.escape(s: str) -> str`
  - `Json.get_str(s: str, path: str) -> Option<str>` (supports dot-paths like `"user.name"`, unescapes `\"`/`\n`/`\\`/`\t`)
  - `Json.get_int(s, path) -> Option<int>`, `Json.get_bool(s, path) -> Option<bool>`, `Json.get_list(s, path) -> Option<List<str>>`
- **`Crypto`:**
  - `Crypto.sha256(s: str) -> str` (64-char hex)
  - `Crypto.hmac_sha256(key: str, msg: str) -> str` (RFC 2104 HMAC-SHA256)
  - `Crypto.kdf_sha256(passphrase: str, salt: str, rounds: int) -> Bytes` (midstate-cached zero-alloc iterative HMAC-SHA256 KDF)
  - `Crypto.random_hex(n_bytes: int) -> str` (OS CSPRNG via `RtlGenRandom` / `/dev/urandom`)

### Capability-Gated Host Modules (`boundaries/` Only)
- **`Cli`:** `Cli.print(s)` (UTF-8 auto-flushed), `Cli.arg(i) -> Option<str>` (`0` = first user arg), `Cli.args() -> List<str>`, `Cli.read_stdin() -> str`.
- **`Clock`:** `Clock.now_unix() -> int`, `Clock.now_ms() -> int` (QPC on Windows, `CLOCK_MONOTONIC` on Unix).
- **`Env`:** `Env.get(k: str) -> Option<str>`.
- **`Fs`:** `Fs.read_text(p) -> Result<str, str>`, `Fs.read_bytes(p) -> Result<Bytes, str>`, `Fs.write_text(p, s)`, `Fs.append_text(p, s)`, `Fs.write_bytes(p, b)`, `Fs.exists(p) -> bool`, `Fs.is_dir(p) -> bool`, `Fs.list_dir(p) -> Result<List<str>, str>`, `Fs.mkdir(p)`, `Fs.remove(p)`.
- **`Http`:** `Http.get(url) -> Result<str, str>`, `Http.post_json(url, body) -> Result<str, str>`, `Http.request(method, url, headers: Map<str, str>, body) -> Result<str, str>`.
- **`Net`:** `Net.listen(port) -> Result<int, str>` (`127.0.0.1`), `Net.listen_addr(host, port) -> Result<int, str>`, `Net.accept(fd) -> Result<int, str>`, `Net.connect(host, port) -> Result<int, str>`, `Net.serve(server_fd, handler_fn) -> int` (multi-threaded accept loop), `Net.read(fd, n) -> Result<str, str>`, `Net.write(fd, s) -> Result<Unit, str>`, `Net.read_bytes(fd, n) -> Result<Bytes, str>`, `Net.write_bytes(fd, b: Bytes) -> Result<Unit, str>`, `Net.close(fd)`.
- **`Proc`:** `Proc.exec(cmd: str, args: List<str>) -> Result<str, str>`, `Proc.exec_batch(cmd: str, arg_lists: List<List<str>>) -> Result<str, str>` (parallel work-stealing pool up to 16 workers).

---

## Part 2: Auto-Resolved `std.*` Packages

### 1. `std.bsc` — 9-Domain Compression, Zero-Decode Search & GZIP (48 tests)
Compresses `Text`, `Code`, `Json`, `Csv`, `Log`, `Image`, `Video`, `Audio`, and `Binary` using domain-specialized algorithms (32-bit CABAC, `8×8` integer DCT + `I/B/P` video frames + half-pel motion + deblocking, Welch-windowed LPC-8 & 256-pt DCT + Intensity Stereo audio, LZ77 + Canonical Huffman), supports searching compressed archives with **0 bytes decompressed**, and includes standard RFC 1952 GZIP/CRC32 (`std.bsc.gzip.{crc32_bytes, gzip_compress, gzip_decompress}`).

```brainstorm
use std.bsc.container.{compress_document, decompress_archive, deserialize_bsc, serialize_bsc}
use std.bsc.search.search_compressed

let arc = compress_document("events.log", log_text, 256)
let wire = serialize_bsc(arc)
let arc2 = deserialize_bsc(wire)?
let hits = search_compressed(arc2, "timeout_expired") // 0/N chunks decompressed!
```

### 2. `std.db` — Embedded Crash-Safe LSM-Tree & Mini-SQL (21 tests)
In-memory LSM MemTable + tombstones + per-record SHA-256 Write-Ahead Log (safely ignores corrupted tail writes on crash recovery) + prefix-compressed SSTable compaction + Mini-SQL (`CREATE TABLE`, `INSERT`, `SELECT ... WHERE ... LIMIT`, `UPDATE ... SET ... WHERE`, `DELETE`).

```brainstorm
use std.db.types.db_new
use std.db.sql.exec_sql

let r0 = exec_sql(db_new(), "CREATE TABLE users (id, name, role)")
let r1 = exec_sql(r0.state, "INSERT INTO users VALUES (1, 'Ada', 'eng')")
let r2 = exec_sql(r1.state, "SELECT * FROM users WHERE role = 'eng' LIMIT 10")
```

### 3. `std.web` — Native HTTP/1.1 Server, Router, HMAC Auth & SSE (29 tests)
HTTP/1.1 parser & `StrBuf` serializer, `:param` path routing, JSON/HTML/text/static response helpers, Server-Sent Events (`std.web.sse.{SseEvent, ok_sse_headers, format_sse_event, parse_sse_stream}`), and constant-time HMAC-SHA256 bearer token auth (`sign_token`, `verify_token`, `extract_bearer`, `generate_session_id`).

```brainstorm
use std.web.http.{ok_html, ok_json, err_json, parse_http_request, format_http_response}
use std.web.router.{Route, match_route}
use std.web.auth.{sign_token, verify_token}

let routes: List<Route> = [
  Route { method: "GET", pattern: "/users/:id", handler_name: "get_user" }
]
let m = match_route(routes, "GET", "/users/42")
```

### 4. `std.vec` — SIMD Vector Search & NSW Graph ANN (18 tests)
Contiguous `FloatBuf` SIMD cosine & L2 distance, 8-bit scalar quantization with 2-stage coarse-filter + exact float64 rerank, and Navigable Small-World (NSW) greedy graph search (**99.2% Recall@5 at 16 µs/query** on 2,000×64-d vectors).

```brainstorm
use std.vec.index.{index_new, index_add, search_top_k_cosine}
use std.vec.graph_ann.{build_nsw_graph, search_nsw_top_k}

let mut idx = index_new(1000, 64)
idx = index_add(idx, "doc-1", emb_vec)
let graph = build_nsw_graph(idx, 24, 64)
let hits = search_nsw_top_k(idx, graph, query_vec, 5, 96)
```

### 5. `std.regex` — Linear-Time Thompson NFA Regex (42 tests)
Guaranteed $O(N \cdot M)$ Thompson NFA regex engine — immune to catastrophic backtracking (ReDoS). Supports one-shot helpers and pre-compiled reusable `Nfa` objects (`regex_compile`, `regex_exec_is_match`, `regex_exec_find`, `regex_exec_find_all`, `regex_exec_replace_all`), plus `.`, `*`, `+`, `?`, `{n}`, `{n,}`, `{n,m}`, `|`, `(...)`, `[a-z]`/`[^0-9]`, `\d`/`\D`, `\w`/`\W`, `\s`/`\S`, `^`, `$`.

```brainstorm
use std.regex.nfa.{regex_compile, regex_exec_replace_all, regex_find_all}

let email_re = regex_compile("[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]+")
let clean = regex_exec_replace_all(email_re, text, "[REDACTED]")
let tags = regex_find_all("#[a-zA-Z0-9_]+", text)
```

### 6. `std.crypto` — RFC 8439 ChaCha20, AEAD & JWT HS256 (26 tests)
Official RFC 8439 test-vector verified ChaCha20 stream cipher + Encrypt-then-MAC `ChaCha20-HMAC-SHA256` authenticated encryption + native midstate-cached `Crypto.kdf_sha256` + RFC 7519 JWT HS256 & Base64URL (`std.crypto.jwt.{b64url_encode, b64url_decode, jwt_sign_hs256, jwt_verify_hs256}`).

```brainstorm
use std.crypto.aead.{seal_text, open_text}
use std.crypto.jwt.{jwt_sign_hs256, jwt_verify_hs256}

let sealed = seal_text("my-passphrase", "secret payload", "doc:1")
let opened = open_text("my-passphrase", sealed, "doc:1")?
let tok = jwt_sign_hs256("{\"sub\":\"ada\"}", "jwt-secret")
```

### 7. `std.cli` — Declarative CLI Parser & Auto Help (22 tests)
`std.cli.parser.{CliSpec, ParsedCli, cli_spec, add_flag, add_opt, parse_cli, cli_get_str, cli_get_int, cli_get_bool, render_help, render_version}` — handles `--opt`, `--opt=val`, `-f`, combined short flags, `--` positional separator, and auto-rendered help/version output.

### 8. `std.yaml` — Pure YAML Parser, Queries & JSON Conversion (19 tests)
`std.yaml.parser.{YamlDoc, yaml_parse, yaml_get_str, yaml_get_int, yaml_get_bool, yaml_get_list, yaml_to_json, yaml_dump}` — indentation-aware nested mappings, sequences, comments, quoted scalars, dot-path lookups, and JSON export.

### 9. `std.redis` — RESP2/RESP3 Protocol & Command Builders (27 tests)
`std.redis.resp.{RespVal, encode_cmd, decode_resp, cmd_ping, cmd_auth, cmd_get, cmd_set, cmd_setex, cmd_del, cmd_incr, cmd_hset, cmd_hget, cmd_lpush, cmd_rpop, cmd_publish}` — wire-level Redis client codec over `Net.connect`/`Net.read_bytes`/`Net.write_bytes`.

### 10. `std.pg` — PostgreSQL Wire Protocol v3 (16 tests)
`std.pg.wire.{PgResult, encode_startup, encode_password, encode_query, encode_terminate, decode_messages, pg_row_get}` — pure-Brainstorm PostgreSQL frontend/backend framing (`Startup`, `Password`, `Query`, `RowDescription`, `DataRow`, `ErrorResponse`).

### 11. `std.media` — Standard WAV, BMP & PNG Codecs (24 tests)
- `std.media.wav.{WavAudio, encode_wav, decode_wav}` (RIFF/WAVE 16-bit PCM)
- `std.media.bmp.{RgbImage, encode_bmp, decode_bmp}` (24-bit RGB BMP)
- `std.media.png.{adler32, png_crc32, encode_png, decode_png}` (RFC 2083 PNG with zlib/DEFLATE + Paeth/Sub/Up/Avg unfiltering)

### 12. `std.tui` — ANSI Terminal UI, Tables, Boxes & Diffs (39 tests)
- `std.tui.ansi.{ansi_esc, style_bold, style_dim, style_red, style_green, style_yellow, style_cyan, style_gray, strip_ansi, visible_len}`
- `std.tui.layout.{repeat_str, pad_right, pad_left, render_divider, render_box, render_table, render_progress, render_diff}`

### 13. `std.csv` — RFC 4180 CSV & TSV Parser/Writer (33 tests)
`std.csv.csv.{csv_parse_delim, csv_parse, tsv_parse, csv_parse_records, csv_record_get, csv_escape_field, csv_stringify_delim, csv_stringify, csv_column}` — quoted fields, `""` escapes, embedded newlines, header-keyed row maps, and `StrBuf` serialization.

### 14. `std.toml` — General-Purpose TOML Parser & Serializer (22 tests)
`std.toml.toml.{TomlDoc, toml_parse, toml_get_str, toml_get_int, toml_get_bool, toml_get_list, toml_has, toml_dump}` — `[section]` / `[section.sub]` headers, comments, escapes, literal strings, `_` integers, booleans, inline arrays, and round-trip dump.

### 15. `std.time` — UTC Calendar, ISO-8601, Durations & Cron (51 tests)
- `std.time.datetime.{DateTime, is_leap_year, days_in_month, unix_to_utc, utc_to_unix, day_of_week, format_iso8601, parse_iso8601}`
- `std.time.duration.{format_duration_ms, parse_duration_ms, cron_field_matches, cron_matches}`

### 16. `std.log` — Structured JSON & Key-Value Logger (32 tests)
`std.log.log.{LogLevel, LogFormat, LogConfig, level_rank, level_name, parse_level, should_log, format_json_record, format_kv_record, format_log}` — level filtering (`DEBUG`/`INFO`/`WARN`/`ERROR`), deterministic sorted fields, and `StrBuf` formatting.

### 17. `std.tls` — Pure-Brainstorm TLS 1.3 Framing & HKDF-SHA256 (20 tests)
- `std.tls.hkdf.{hex_to_bytes, bytes_to_hex, hkdf_extract, hkdf_expand, hkdf_expand_label}` (RFC 5869 & RFC 8446 Section 7.1 test-vector verified)
- `std.tls.record.{TlsRecord, encode_record, decode_record, build_client_hello, parse_client_hello_sni, tls_seal_record, tls_open_record}` (zero external OpenSSL/Schannel link dependencies)
