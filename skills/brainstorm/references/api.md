# Brainstorm API & Standard Library Reference

## Built-In Runtime Types (No Imports Required)

```text
str:      .len()->int .byte_at(int)->int .index_of(str)/.last_index_of(str)->int
          .trim()/.to_upper()/.to_lower()->str .slice(int,int)->str .replace(str,str)->str
          .split(str)/.lines()->List<str> .to_int()->Option<int>
          .contains/.starts_with/.ends_with(str)->bool
List<T>:  [a, b] .len()->int .push(T)->List<T> .join(str)->str xs[i]->T
          .map(|x| e)->List<U> .filter(|x| b)->List<T>
Map:      Map.new() .set(str, T)/.remove(str)->Map .get(str)->Option<T>
          .has(str)->bool .len()->int .keys()->List<str>
IntMap:   IntMap.new() .set(int, int)/.remove(int)->IntMap .get(int)->Option<int>
          .has(int)->bool .len()->int .keys()->List<int>
Bytes:    Bytes.alloc(n)/.from_str(s) .get(i)->int .set(i, v) .len()->int
          .slice(s, e)->Bytes .append(b)->Bytes .read_i32(o)->int .write_i32(o, v) .to_str()->str
ByteBuf:  ByteBuf.new() .push(b) .push_bytes(bs) .len()->int .to_bytes()->Bytes .to_list()->List<int>
IntBuf:   IntBuf.alloc(n)/.from(xs) .get(i)->int .set(i, v) .len()->int
FloatBuf: FloatBuf.alloc(n)/.from(xs) .get(i)->float .set(i, v) .len()->int
```

## Compute, Math, JSON & Crypto (Pure — Allowed in `core/`)

```text
Simd:     Simd.dot_i64/add_i64(IntBuf...) Simd.dot_i8/sad_u8(Bytes...)
          Simd.dot_f64/l2_f64(a: FloatBuf, b: FloatBuf, ao: int, bo: int, n: int)->float
Par:      Par.num_cpus()->int | Par.map_int(xs: List<int>, fn)->List<int>
Math:     Math.sqrt/.abs/.ln/.log2/.exp(f: float)->float
Json:     Json.is_valid(s)->bool .escape(s)->str
          .get_str/.get_int/.get_bool/.get_list(s, dot_path)->Option<...>
Crypto:   Crypto.sha256(s)->str .hmac_sha256(k, m)->str .random_hex(n_bytes)->str
Bitwise:  & | ^ << >>
```

## Capability-Gated Host Modules (`boundaries/` Only)

Require `boundary allow { ... }` in the module and matching `[capabilities]` in `brainstorm.toml`:

```text
Cli:      Cli.print(s) .arg(i)->Option<str> .args()->List<str> .read_stdin()->str
Clock:    Clock.now_unix()->int .now_ms()->int
Env:      Env.get(k)->Option<str>
Fs:       Fs.read_text/.read_bytes/.list_dir(p)->Result<.., str>
          Fs.write_text/.append_text/.write_bytes(p, v)->Result<Unit, str>
          Fs.mkdir/.remove(p)->Result<Unit, str> | Fs.exists/.is_dir(p)->bool
Http:     Http.get(url)->Result<str, str> | Http.post_json(url, body)->Result<str, str>
Net:      Net.listen(port)/.listen_addr(host, port)/.accept(fd)->Result<int, str>
          Net.read(fd, n)->Result<str, str> .write(fd, s)->Result<Unit, str> .close(fd)
Proc:     Proc.exec(cmd, args: List<str>)->Result<str, str>
```

## Auto-Resolved `std.*` Packages (`~/.brainstorm/stdlib/`)

Import directly via `use std.<pkg>.<mod>.{...}`:

- **`std.bsc`** (9-domain compression + 0-decode search):
  - `std.bsc.container.{compress_document, decompress_archive, serialize_bsc, deserialize_bsc}`
  - `std.bsc.search.search_compressed`
- **`std.db`** (crash-safe LSM + SHA-256 WAL + Mini-SQL):
  - `std.db.types.db_new`
  - `std.db.sql.exec_sql` (`CREATE TABLE`, `INSERT`, `SELECT ... WHERE ... LIMIT`, `UPDATE`, `DELETE`)
- **`std.web`** (HTTP/1.1 parser/serializer, `:param` router, HMAC auth):
  - `std.web.http.{parse_http_request, format_http_response, ok_json, ok_html, ok_text, err_json, static_response, mime_for_path}`
  - `std.web.router.{Route, match_route}`
  - `std.web.auth.{sign_token, verify_token, extract_bearer, generate_session_id}`
- **`std.vec`** (SIMD vector index + NSW graph ANN):
  - `std.vec.index.{index_new, index_add, search_top_k_cosine}`
  - `std.vec.graph_ann.{build_nsw_graph, search_nsw_top_k}`
- **`std.regex`** (linear-time Thompson NFA, ReDoS-proof):
  - `std.regex.nfa.{regex_is_match, regex_find, regex_find_all, regex_replace_all}`
- **`std.crypto`** (RFC 8439 ChaCha20 + HMAC-SHA256 AEAD):
  - `std.crypto.aead.{seal_text, open_text, aead_encrypt, aead_decrypt, derive_key_bytes}`
