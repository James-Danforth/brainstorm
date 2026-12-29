# Brainstorm Standard Library Reference

Brainstorm provides two tiers of standard functionality:
1. **Built-in runtime types & host capabilities** (always available, zero imports required).
2. **6 native `std.*` packages** installed under `~/.brainstorm/stdlib/` and auto-resolved whenever a module writes `use std.<pkg>.*`.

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

### `Map<str, T>` & `IntMap`
- **`Map<str, T>`:** `Map.new()`, `.set(k: str, v: T) -> Map`, `.remove(k: str) -> Map`, `.get(k: str) -> Option<T>`, `.has(k: str) -> bool`, `.len() -> int`, `.keys() -> List<str>`.
- **`IntMap`:** Fast integer-keyed `int -> int` map with zero string conversion: `IntMap.new()`, `.set(k: int, v: int) -> IntMap`, `.remove(k: int) -> IntMap`, `.get(k: int) -> Option<int>`, `.has(k: int) -> bool`, `.len() -> int`, `.keys() -> List<int>`.

### Flat Buffers (`Bytes`, `ByteBuf`, `IntBuf`, `FloatBuf`)
- **`Bytes`:** `Bytes.alloc(n)`, `Bytes.from_str(s)`, `.get(i) -> int`, `.set(i, v)`, `.len() -> int`, `.slice(s, e) -> Bytes`, `.append(other) -> Bytes`, `.read_i32(off) -> int`, `.write_i32(off, val)`, `.to_str() -> str`.
- **`ByteBuf`:** Mutable growable byte writer (ideal for encoders/serializers): `ByteBuf.new()`, `.push(b: int)`, `.push_bytes(bs: Bytes)`, `.len() -> int`, `.to_bytes() -> Bytes`, `.to_list() -> List<int>`.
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
  - `Crypto.random_hex(n_bytes: int) -> str` (OS CSPRNG via `RtlGenRandom` / `/dev/urandom`)

### Capability-Gated Host Modules (`boundaries/` Only)
- **`Cli`:** `Cli.print(s)` (UTF-8 auto-flushed), `Cli.arg(i) -> Option<str>` (`0` = first user arg), `Cli.args() -> List<str>`, `Cli.read_stdin() -> str`.
- **`Clock`:** `Clock.now_unix() -> int`, `Clock.now_ms() -> int` (QPC on Windows, `CLOCK_MONOTONIC` on Unix).
- **`Env`:** `Env.get(k: str) -> Option<str>`.
- **`Fs`:** `Fs.read_text(p) -> Result<str, str>`, `Fs.read_bytes(p) -> Result<Bytes, str>`, `Fs.write_text(p, s)`, `Fs.append_text(p, s)`, `Fs.write_bytes(p, b)`, `Fs.exists(p) -> bool`, `Fs.is_dir(p) -> bool`, `Fs.list_dir(p) -> Result<List<str>, str>`, `Fs.mkdir(p)`, `Fs.remove(p)`.
- **`Http`:** `Http.get(url) -> Result<str, str>`, `Http.post_json(url, body) -> Result<str, str>`.
- **`Net`:** `Net.listen(port) -> Result<int, str>` (`127.0.0.1`), `Net.listen_addr(host, port) -> Result<int, str>` (e.g. `"0.0.0.0"`), `Net.accept(fd) -> Result<int, str>`, `Net.read(fd, max_bytes) -> Result<str, str>`, `Net.write(fd, data) -> Result<Unit, str>`, `Net.close(fd)`.
- **`Proc`:** `Proc.exec(cmd: str, args: List<str>) -> Result<str, str>`.

---

## Part 2: Auto-Resolved `std.*` Packages

### 1. `std.bsc` — 9-Domain Compression & Zero-Decode Search (38 tests)
Compresses `Text`, `Code`, `Json`, `Csv`, `Log`, `Image`, `Video`, `Audio`, and `Binary` using domain-specialized algorithms (32-bit CABAC, `8×8` integer DCT + `I/B/P` video frames + half-pel motion + deblocking, Welch-windowed LPC-8 & 256-pt DCT + Intensity Stereo audio, LZ77 + Canonical Huffman) and supports searching compressed archives with **0 bytes decompressed**.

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

### 3. `std.web` — Native HTTP/1.1 Server, Router & HMAC Auth (24 tests)
HTTP/1.1 parser & serializer, `:param` path routing, JSON/HTML/text/static response helpers (`ok_json`, `ok_html`, `ok_text`, `err_json`, `echo_json`, `mime_for_path`, `static_response`), and constant-time HMAC-SHA256 bearer token auth (`sign_token`, `verify_token`, `extract_bearer`, `generate_session_id`).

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
Guaranteed $O(N \cdot M)$ Thompson NFA regex engine — immune to catastrophic backtracking (ReDoS). Supports `.`, `*`, `+`, `?`, `{n}`, `{n,}`, `{n,m}`, `|`, `(...)`, `[a-z]`/`[^0-9]`, `\d`/`\D`, `\w`/`\W`, `\s`/`\S`, `^`, `$`.

```brainstorm
use std.regex.nfa.{regex_is_match, regex_find, regex_find_all, regex_replace_all}

let clean = regex_replace_all("[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]+", text, "[REDACTED]")
let tags = regex_find_all("#[a-zA-Z0-9_]+", text)
```

### 6. `std.crypto` — RFC 8439 ChaCha20 & AEAD Encryption (9 tests)
Official RFC 8439 test-vector verified ChaCha20 stream cipher + Encrypt-then-MAC `ChaCha20-HMAC-SHA256` authenticated encryption + iterated HMAC-SHA256 key derivation (`~50 MB/s` at `-O3`).

```brainstorm
use std.crypto.aead.{seal_text, open_text, aead_encrypt, aead_decrypt, derive_key_bytes}

let sealed = seal_text("my-passphrase", "secret payload", "doc:1")
let opened = open_text("my-passphrase", sealed, "doc:1")?
```
