# Brainstorm API & Standard Library Reference

## Built-In Runtime Types (No Imports Required)

```text
str:      .len()->int .byte_at(int)->int .index_of(str)/.last_index_of(str)->int
          .index_of_from(str, int)->int .count_byte(int, int, int)->int
          .trim()/.to_upper()/.to_lower()->str .slice(int,int)->str .replace(str,str)->str
          .split(str)/.lines()->List<str> .to_int()->Option<int>
          .contains/.starts_with/.ends_with(str)->bool
List<T>:  [a, b] .len()->int .push(T)->List<T> .join(str)->str xs[i]->T
          .map(|x| e)->List<U> .filter(|x| b)->List<T>
Map:      Map.new() .set(str, T)/.remove(str)->Map .get(str)->Option<T>
          .has(str)->bool .len()->int .keys()->List<str>
IntMap:   IntMap.new() .set(int, int)/.remove(int)->IntMap .get(int)->Option<int>
          .has(int)->bool .len()->int .keys()->List<int>
Bytes:    Bytes.alloc(n)/.from_str(s)/.from_hex(h) .get(i)->int .set(i, v) .len()->int
          .slice(s, e)->Bytes .append(b)->Bytes .read_i32(o)->int .write_i32(o, v) .to_str()->str .to_hex()->str
ByteBuf:  ByteBuf.new() .push(b) .push_bytes(bs) .len()->int .to_bytes()->Bytes .to_list()->List<int>
StrBuf:   StrBuf.new() .push(s) .push_line(s) .push_int(n) .push_byte(b) .len()->int .to_str()->str .clear()
BitSet:   BitSet.alloc(n_bits) .set(i) .clear(i) .test(i)->bool .count()->int .reset() .len()->int
Arena:    Arena.begin() Arena.end() Arena.used()->int Arena.persist_str(s)->str Arena.persist_bytes(b)->Bytes
IntBuf:   IntBuf.alloc(n)/.from(xs) .get(i)->int .set(i, v) .len()->int
FloatBuf: FloatBuf.alloc(n)/.from(xs) .get(i)->float .set(i, v) .len()->int
Mmap:     .len()->int .byte_at(i)->int .find_range(needle, s, e)->int
          .find_byte(b, s, e)->int .count_byte(b, s, e)->int .slice_str(s, e)->str
```

## Compute, Math, JSON & Crypto (Pure — Allowed in `core/`)

```text
Simd:     Simd.dot_i64/add_i64(IntBuf...) Simd.dot_i8/sad_u8(Bytes...)
          Simd.dot_f64/l2_f64(a: FloatBuf, b: FloatBuf, ao: int, bo: int, n: int)->float
Par:      Par.num_cpus()->int | Par.map_int(xs: List<int>, fn)->List<int>
          Par.run_workers(n: int, ctx: T, fn(tid, n, ctx)->R)->List<R>
Math:     Math.sqrt/.abs/.ln/.log2/.exp(f: float)->float
Json:     Json.is_valid(s)->bool .escape(s)->str
          .get_str/.get_int/.get_bool/.get_list(s, dot_path)->Option<...>
Crypto:   Crypto.sha256(s)->str .hmac_sha256(k, m)->str .kdf_sha256(pass, salt, rounds)->Bytes .random_hex(n_bytes)->str
Bitwise:  & | ^ << >>
```

## Language Rules & Type/Testing Semantics (Quick Reference)

- **Generics:** `pub type Box<T> { val: T }` and `pub fn id<T>(x: T) -> T { x }` (monomorphized / boxed at compile time; single-letter uppercase type params `T`, `U`, `K`, `V`).
- **String interpolation:** `"{x}"` and `"{rec.field}"` work directly. Bind function/method calls (`let n = xs.len()`) to a `let` before interpolating (`"{n}"`).
- **Compile-time package version:** `Env.version() -> str` returns `[package] version` baked from `brainstorm.toml` — allowed in both `core/` and `boundaries/` **without** `boundary allow { Env }`.
- **Testing rules (`example` vs `verify`):**
  - `example <fn> { given a, b -> expected }` checks structural equality for primitives (`int`, `float`, `bool`, `str`), `List`, `Option`, and `Result`.
  - For functions returning complex records containing `Map`s, use `verify <name> { let ...; assert(cond) }`.
  - **Helper visibility (`E0209`/`E0210`):** Because the test harness compiles as a separate module, any helper function called inside `example` or `verify` MUST be `pub fn` (or inlined).
- **Performance primitives:** Prefer `StrBuf` over loop `+` concatenation, `IntBuf`/`FloatBuf` for dense numeric arrays, `BitSet` (1 bit/item) for dense visited sets, and `Arena.begin()`/`Arena.end()` for scoped temporary allocations.

## Capability-Gated Host Modules (`boundaries/` Only)

Require `boundary allow { ... }` in the module and matching `[capabilities]` in `brainstorm.toml`:

```text
Cli:      Cli.print(s) .arg(i)->Option<str> .args()->List<str> .read_stdin()->str
Clock:    Clock.now_unix()->int .now_ms()->int
Env:      Env.get(k)->Option<str> | Env.version()->str (pure compile-time constant; no Env cap needed)
Fs:       Fs.read_text/.read_bytes/.list_dir(p)->Option<..> / Result<.., str>
          Fs.mmap(p)->Result<Mmap, str> (zero-copy read-only OS memory map)
          Fs.write_text/.append_text/.write_bytes(p, v)->Result<Unit, str>
          Fs.mkdir/.remove(p)->Result<Unit, str> | Fs.exists/.is_dir(p)->bool
Http:     Http.get(url)->Result<str, str> | Http.post_json(url, body)->Result<str, str>
          Http.request(method, url, headers: Map<str, str>, body)->Result<str, str>
Net:      Net.listen(port)/.listen_addr(host, port)/.accept(fd)->Result<int, str>
          Net.connect(host, port)->Result<int, str> | Net.serve(server_fd, handler_fn)->int
          Net.read(fd, n)->Result<str, str> .write(fd, s)->Result<Unit, str>
          Net.read_bytes(fd, n)->Result<Bytes, str> .write_bytes(fd, b: Bytes)->Result<Unit, str>
          Net.close(fd)
Proc:     Proc.exec(cmd: str, args: List<str>)->Result<str, str>
          Proc.exec_batch(cmd: str, arg_lists: List<List<str>>)->Result<str, str>
```

## Auto-Resolved `std.*` Packages (`~/.brainstorm/stdlib/`)

Import directly via `use std.<pkg>.<mod>.{...}`:

- **`std.bsc`** (9-domain compression + 0-decode search + RFC 1952 GZIP/CRC32):
  - `std.bsc.container.{compress_document, decompress_archive, serialize_bsc, deserialize_bsc}`
  - `std.bsc.search.search_compressed`
  - `std.bsc.gzip.{crc32_bytes, gzip_compress, gzip_decompress}`
- **`std.db`** (crash-safe LSM + SHA-256 WAL + Mini-SQL):
  - `std.db.types.db_new`
  - `std.db.sql.exec_sql` (`CREATE TABLE`, `INSERT`, `SELECT ... WHERE ... LIMIT`, `UPDATE`, `DELETE`)
- **`std.web`** (HTTP/1.1 parser/serializer, `:param` router, HMAC auth, SSE streaming):
  - `std.web.http.{parse_http_request, format_http_response, ok_json, ok_html, ok_text, err_json, static_response, mime_for_path}`
  - `std.web.router.{Route, match_route}`
  - `std.web.auth.{sign_token, verify_token, extract_bearer, generate_session_id}`
  - `std.web.sse.{SseEvent, ok_sse_headers, format_sse_event, parse_sse_stream}`
- **`std.vec`** (SIMD vector index + NSW graph ANN):
  - `std.vec.index.{index_new, index_add, search_top_k_cosine}`
  - `std.vec.graph_ann.{build_nsw_graph, search_nsw_top_k}`
- **`std.regex`** (linear-time Thompson NFA, ReDoS-proof):
  - `std.regex.nfa.{Nfa, RegexMatch, regex_compile, regex_exec_is_match, regex_exec_find, regex_exec_find_all, regex_exec_replace_all, regex_is_match, regex_find, regex_find_all, regex_replace_all}`
- **`std.crypto`** (RFC 8439 ChaCha20 + HMAC-SHA256 AEAD + RFC 7519 JWT HS256 / Base64URL):
  - `std.crypto.aead.{seal_text, open_text, aead_encrypt, aead_decrypt, derive_key_bytes}`
  - `std.crypto.jwt.{b64url_encode, b64url_decode, jwt_sign_hs256, jwt_verify_hs256}`
- **`std.cli`** (declarative CLI flag/option parser + auto `--help`/`--version`):
  - `std.cli.parser.{CliSpec, ParsedCli, cli_spec, add_flag, add_opt, parse_cli, cli_get_str, cli_get_int, cli_get_bool, render_help, render_version}`
- **`std.yaml`** (indentation YAML parser, dot-path queries, JSON conversion, YAML dump):
  - `std.yaml.parser.{YamlDoc, yaml_parse, yaml_get_str, yaml_get_int, yaml_get_bool, yaml_get_list, yaml_to_json, yaml_dump}`
- **`std.redis`** (RESP2/RESP3 encoder/decoder + Redis command builders):
  - `std.redis.resp.{RespVal, encode_cmd, decode_resp, cmd_ping, cmd_auth, cmd_get, cmd_set, cmd_setex, cmd_del, cmd_incr, cmd_hset, cmd_hget, cmd_lpush, cmd_rpop, cmd_publish}`
- **`std.pg`** (PostgreSQL Wire Protocol v3 encoder/decoder):
  - `std.pg.wire.{PgResult, encode_startup, encode_password, encode_query, encode_terminate, decode_messages, pg_row_get}`
- **`std.media`** (standard WAV 16-bit PCM, 24-bit RGB BMP, and RFC 2083 PNG codecs):
  - `std.media.wav.{WavAudio, encode_wav, decode_wav}`
  - `std.media.bmp.{RgbImage, encode_bmp, decode_bmp}`
  - `std.media.png.{adler32, png_crc32, encode_png, decode_png}`
- **`std.tui`** (ANSI terminal styling, tables, boxes, progress bars, diffs):
  - `std.tui.ansi.{ansi_esc, style_bold, style_dim, style_red, style_green, style_yellow, style_cyan, style_gray, strip_ansi, visible_len}`
  - `std.tui.layout.{repeat_str, pad_right, pad_left, render_divider, render_box, render_table, render_progress, render_diff}`
- **`std.csv`** (RFC 4180 CSV/TSV parser & writer + header-keyed row maps):
  - `std.csv.csv.{csv_parse_delim, csv_parse, tsv_parse, csv_parse_records, csv_record_get, csv_escape_field, csv_stringify_delim, csv_stringify, csv_column}`
- **`std.toml`** (general-purpose TOML parser, typed getters, `toml_dump`):
  - `std.toml.toml.{TomlDoc, toml_parse, toml_get_str, toml_get_int, toml_get_bool, toml_get_list, toml_has, toml_dump}`
- **`std.time`** (UTC civil calendar, ISO-8601/RFC-3339, durations, 5-field cron matching):
  - `std.time.datetime.{DateTime, is_leap_year, days_in_month, unix_to_utc, utc_to_unix, day_of_week, format_iso8601, parse_iso8601}`
  - `std.time.duration.{format_duration_ms, parse_duration_ms, cron_field_matches, cron_matches}`
- **`std.log`** (structured JSON & `key=value` logger with level filtering):
  - `std.log.log.{LogLevel, LogFormat, LogConfig, level_rank, level_name, parse_level, should_log, format_json_record, format_kv_record, format_log}`
- **`std.tls`** (pure-Brainstorm RFC 5869/8446 HKDF-SHA256, TLS 1.3 record framing, ClientHello SNI, AEAD seal/open):
  - `std.tls.hkdf.{hex_to_bytes, bytes_to_hex, hkdf_extract, hkdf_expand, hkdf_expand_label}`
  - `std.tls.record.{TlsRecord, encode_record, decode_record, build_client_hello, parse_client_hello_sni, tls_seal_record, tls_open_record}`

## First-Party External Packages (`[dependencies]`)

## Tier 1 Language Features (`@derive(Json)`, Closures, `Channel`, `Task`, Interpolation)

- **Full-expression string interpolation:** `"{Env.version()}"`, `"{1 + 2 * 3}"`, `"{(a + b) * 2}"`, `"{xs.len()}"`, `"{if ok { \"yes\" } else { \"no\" }}"` (literal JSON strings like `"{\"k\":\"v\"}"` remain untouched).
- **`@derive(Json)` on `type` records:**
  - Put `@derive(Json)` before `[pub] type Foo { ... }`.
  - Generates `rec.to_json() -> str` and `Foo.from_json(raw: str) -> Option<Foo>`.
  - Supports `str` (auto-escaped), `int`, `bool`, `float`, `List<str>`, `Option<T>`, and nested `@derive(Json)` records.
- **Capturing closures & List higher-order methods:**
  - Syntax: `|| expr`, `|| { stmts }`, `|x| expr`, `|a, b| expr`, `|x| { stmts }`.
  - Captures outer locals automatically: `let add = |x| x + offset; add(5)`.
  - List methods: `.map(|x| ...)`, `.filter(|x| ...)`, `.fold(init, |acc, x| ...)`, `.any(|x| ...)`, `.all(|x| ...)`, `.find(|x| ...) -> Option<T>`, `.each(|x| ...)`.
- **Structured concurrency (`Channel<T>` & `Task<T>`):**
  - `Channel.new() -> Channel<T>`: thread-safe growable FIFO queue.
  - `ch.send(val) -> bool`, `ch.recv() -> Option<T>`, `ch.try_recv() -> Option<T>`, `ch.recv_timeout(ms: int) -> Option<T>`, `ch.close()`, `ch.len() -> int`.
  - `Task.spawn(|| expr) -> Task<T>` (captures outer locals & channels), `t.await() -> T`, `t.await_timeout(ms: int) -> Option<T>`, `Task.all(tasks: List<Task<T>>) -> List<T>`, `Task.sleep_ms(ms: int)`.

### Tier 2: Traits, LSP, WASM, Arena

- **Traits & `impl` blocks** (static dispatch on the receiver's concrete type):
  ```
  pub trait Tool { fn name(self) -> str  fn run(self, input: int) -> int }
  impl Tool for Adder { fn name(self) -> str { self.label }  fn run(self, input: int) -> int { input + self.delta } }
  impl Adder { fn scaled(self, x: int, k: int) -> int { self.run(x) * k } }   // inherent methods
  ```
  Call as `add.run(5)`. `self` takes the impl target type. `check` emits `E0209` for unknown traits, missing required methods, or param-count mismatch. Methods compile to `bs_impl_<mod>_<Type>_<method>` and work across modules. (Generic trait bounds and dynamic dispatch are not supported yet.)
- **`brainstorm lsp`**: JSON-RPC 2.0 over stdio (`Content-Length` framing). Supports `initialize`, `didOpen/didChange/didSave` (publishes `check` diagnostics), `hover`, `definition`, `documentSymbol`, `shutdown`, `exit`. New Cli host calls: `Cli.read_line() -> Option<str>`, `Cli.read_exact(n) -> str`, `Cli.write_raw(s)` (no trailing newline).
- **`brainstorm build --target wasm`** (alias `wasm32`): emits `dist/<name>.wasm` via `wasm32-unknown-unknown` + `runtime/bs_rt_wasm.c` (freestanding bump allocator, no libc). Requires clang with `wasm-ld`. **Experimental:** the freestanding runtime only implements allocation, strings, lists, enums and int/bool-to-str, so programs using Map/Json/StrBuf/Bytes/Channel or any host capability link but have unresolved imports at instantiate time. Use `export "C" fn` to expose functions; `int` is `i64` (BigInt in JS).
- **Compile memory:** per-module IR emission is wrapped in `Arena.begin()/end()`; self-compile peak RSS dropped from ~1.65 GB to ~120 MB.

### External Packages

External packages live in their own GitHub repos, are added under `[dependencies]` in `brainstorm.toml`, resolved via `brainstorm --project <dir> deps`, and import their pure `core/*.bs` modules under `<dep_key>.<module>`:

- **`dag`** (`https://github.com/James-Danforth/brainstorm-dag`, `dag = { git = "https://github.com/James-Danforth/brainstorm-dag", tag = "v0.1.0" }`) — Pure O(V+E) immutable Directed Acyclic Graph library (`IntBuf`/`BitSet` backed):
  - `dag.graph.{Dag, DagNode, DagEdge, dag_new, dag_add_node, dag_add_node_full, dag_add_edge, dag_add_edge_labeled, dag_has_node, dag_get_node, dag_node_count, dag_edge_count, dag_deps, dag_rdeps, dag_roots, dag_leaves, dag_remove_node}`
  - `dag.algo.{CriticalPath, dag_waves, dag_topo_sort, dag_find_cycle, dag_is_acyclic, dag_ancestors, dag_descendants, dag_subgraph, dag_affected, dag_critical_path}`
  - `dag.render.{dag_to_dot, dag_to_mermaid, dag_to_ascii}`

**Discovering any external package's API:** Run `brainstorm --project <dir> deps` first, then inspect `~/.brainstorm/pkg/<name>/<ref>/core/*.bs` or run `brainstorm --project <dir> search <query>` rather than guessing signatures.
