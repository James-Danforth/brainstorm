# Brainstorm Standard Library Reference

Brainstorm provides both **built-in runtime primitives** (always in scope) and **6 auto-resolved `std.*` libraries** installed under `~/.brainstorm/stdlib/`.

---

## 1. Built-In Runtime Primitives

### Strings (`str`)
- `.len() -> int`, `.byte_at(i: int) -> int`
- `.index_of(sub: str) -> int`, `.last_index_of(sub: str) -> int` (`-1` if not found)
- `.slice(start: int, end: int) -> str`, `.replace(old: str, new: str) -> str`
- `.trim() -> str`, `.to_upper() -> str`, `.to_lower() -> str`
- `.split(sep: str) -> List<str>`, `.lines() -> List<str>`
- `.contains(s) -> bool`, `.starts_with(s) -> bool`, `.ends_with(s) -> bool`
- `.to_int() -> Option<int>`

### Collections (`List<T>`, `Map<str, T>`, `IntMap`)
- `List<T>`: `[a, b]`, `xs[i]`, `.len()`, `.push(v) -> List<T>`, `.join(sep) -> str`, `.map(|x| e)`, `.filter(|x| cond)`
- `Map<str, T>`: `Map.new()`, `.set(k, v) -> Map`, `.remove(k) -> Map`, `.get(k) -> Option<T>`, `.has(k) -> bool`, `.len() -> int`, `.keys() -> List<str>`
- `IntMap`: `IntMap.new()`, `.set(k: int, v: int) -> IntMap`, `.remove(k: int) -> IntMap`, `.get(k: int) -> Option<int>`, `.has(k: int) -> bool`, `.len() -> int`, `.keys() -> List<int>`

### Flat Buffers, SIMD & Parallelism
- `Bytes`: `Bytes.alloc(n)`, `Bytes.from_str(s)`, `.get(i)`, `.set(i, v)`, `.len()`, `.slice(s, e)`, `.append(other)`, `.read_i32(off)`, `.write_i32(off, val)`, `.to_str()`
- `ByteBuf`: `ByteBuf.new()`, `.push(b)`, `.push_bytes(bs)`, `.len()`, `.to_bytes()`, `.to_list()`
- `IntBuf`: `IntBuf.alloc(n)`, `IntBuf.from([...])`, `.get(i) -> int`, `.set(i, v)`, `.len()`
- `FloatBuf`: `FloatBuf.alloc(n)`, `FloatBuf.from([...])`, `.get(i) -> float`, `.set(i, v)`, `.len()`
- `Simd`:
  - `Simd.dot_i64(a: IntBuf, b: IntBuf, a_off, b_off, n) -> int`
  - `Simd.dot_i8(a: Bytes, b: Bytes, a_off, b_off, n) -> int` (packed signed `int8_t`)
  - `Simd.sad_u8(a: Bytes, b: Bytes, a_off, b_off, n) -> int`
  - `Simd.add_i64(a: IntBuf, b: IntBuf, out: IntBuf, n) -> Unit`
  - `Simd.dot_f64(a: FloatBuf, b: FloatBuf, a_off, b_off, n) -> float`
  - `Simd.l2_f64(a: FloatBuf, b: FloatBuf, a_off, b_off, n) -> float` (squared L2 distance)
- `Par`: `Par.num_cpus() -> int`, `Par.map_int(xs: List<int>, fn_name) -> List<int>` (multi-core worker pool)

### Math, JSON & Crypto Built-Ins
- `Math`: `.sqrt(x)`, `.abs(x)`, `.ln(x)`, `.log2(x)`, `.exp(x)`
- `Json`: `Json.is_valid(s) -> bool` (structural validator), `Json.escape(s) -> str`, `Json.get_str(s, path) -> Option<str>` (unescaped), `Json.get_int(s, path) -> Option<int>`, `Json.get_bool(s, path) -> Option<bool>`, `Json.get_list(s, path) -> Option<List<str>>`
- `Crypto`: `Crypto.sha256(s) -> str`, `Crypto.hmac_sha256(key, msg) -> str`, `Crypto.random_hex(n_bytes) -> str`

### Capability-Gated Host Modules (Boundaries Only)
- `Cli`: `Cli.print(s)` (auto-flushed UTF-8), `Cli.arg(i) -> Option<str>`, `Cli.args() -> List<str>`, `Cli.read_stdin() -> str`
- `Clock`: `Clock.now_unix() -> int`, `Clock.now_ms() -> int` (monotonic QPC on Windows / `CLOCK_MONOTONIC` on POSIX)
- `Env`: `Env.get(key) -> Option<str>`
- `Fs`: `Fs.read_text(p)`, `Fs.read_bytes(p)`, `Fs.write_text(p, s)`, `Fs.append_text(p, s)`, `Fs.write_bytes(p, b)`, `Fs.exists(p)`, `Fs.is_dir(p)`, `Fs.list_dir(p)`, `Fs.mkdir(p)`, `Fs.remove(p)`
- `Http`: `Http.get(url)`, `Http.post_json(url, body)`
- `Net`: `Net.listen(port) -> Result<int, str>`, `Net.listen_addr(host, port) -> Result<int, str>`, `Net.accept(fd) -> Result<int, str>`, `Net.read(fd, max_bytes) -> Result<str, str>`, `Net.write(fd, data) -> Result<Unit, str>`, `Net.close(fd)`
- `Proc`: `Proc.exec(cmd, args) -> Result<str, str>`

---

## 2. Standard Library Packages (`use std.<pkg>.*`)

Any project can import these directly — the compiler auto-resolves them from `~/.brainstorm/stdlib/`.

### `std.bsc` — Domain-Specialized Compression & Zero-Decode Search
- **Imports:** `use std.bsc.container.{compress_document, compress_document_q, decompress_archive, serialize_bsc, deserialize_bsc}`, `use std.bsc.search.search_compressed`
- **9 Domains:** `Text`, `Code`, `Json`, `Csv`, `Log`, `Image` (CABAC+MED lossless / Haar wavelet lossy), `Video` (`YCbCr 4:2:0`, `8×8` integer DCT, `I/B/P` GOP, half-pel motion, deblocking), `Audio` (Welch-windowed LPC-8 + Rice-CABAC lossless / 256-pt DCT + Intensity Stereo streaming), `Binary` (adaptive stride-delta + LZ77/Huffman).
- **Zero-Decode Search:** `search_compressed(arc, query)` returns exact matching line numbers with **0 bytes of payload decompressed**.

### `std.db` — Embedded Crash-Safe LSM-Tree & Mini-SQL Database
- **Imports:** `use std.db.types.{DbState, db_new}`, `use std.db.sql.exec_sql`, `use std.db.wal.{encode_wal_put, replay_wal_text}`, `use std.db.sstable.{compact_db, sstable_range_scan}`
- **SQL Support:** `CREATE TABLE`, `INSERT INTO ... VALUES`, `SELECT * FROM ... [WHERE col = val] [LIMIT n]`, `UPDATE ... SET col = val WHERE col = val`, `DELETE FROM ... WHERE col = val`.
- **Durability:** Per-record SHA-256 WAL checksums safely discard corrupted/partial tail writes on crash recovery; prefix-compressed SSTable compaction.

### `std.web` — Native HTTP/1.1 Server, Router & HMAC Auth
- **Imports:** `use std.web.http.{HttpReq, HttpRes, parse_http_request, format_http_response, ok_json, ok_html, ok_text, err_json, echo_json, mime_for_path, static_response}`, `use std.web.router.{Route, match_route}`, `use std.web.auth.{sign_token, verify_token, extract_bearer, generate_session_id}`
- **Capabilities:** Requires `net = true` in `brainstorm.toml` and `boundary allow { Net, ... }`.

### `std.vec` — SIMD Vector Search & NSW Graph ANN
- **Imports:** `use std.vec.math_vec.{vec_norm, vec_normalize, cosine_sim, l2_dist, quantize_i8}`, `use std.vec.index.{VecIndex, index_new, index_add, search_top_k_cosine, search_top_k_quantized}`, `use std.vec.graph_ann.{build_nsw_graph, search_nsw_top_k}`
- **Performance:** 2,000 × 64-dim vectors → NSW hits **99.2% Recall@5 at 16 µs/query** (~3× faster than exact SIMD cosine scan).

### `std.regex` — Linear-Time Thompson NFA Regex
- **Imports:** `use std.regex.nfa.{RegexMatch, regex_is_match, regex_find, regex_find_all, regex_replace_all}`
- **Guarantee:** Strict $O(N \cdot M)$ Thompson NFA simulation — immune to catastrophic backtracking (ReDoS). Supports `.`, `*`, `+`, `?`, `{n,m}`, `|`, `(...)`, `[a-z]`/`[^0-9]`, `\d`/`\w`/`\s`, `^`, `$`.

### `std.crypto` — RFC 8439 ChaCha20 & Authenticated Encryption
- **Imports:** `use std.crypto.chacha20.{chacha20_block, chacha20_xor, hex_to_bytes, bytes_to_hex}`, `use std.crypto.aead.{derive_key_bytes, aead_encrypt, aead_decrypt, seal_text, open_text}`
- **Security:** Official RFC 8439 test-vector verified; Encrypt-then-MAC (`ChaCha20-HMAC-SHA256`) with constant-time MAC verification before decryption (~50 MB/s at `-O3`).
