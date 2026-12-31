# Brainstorm Built-in Runtime

Use these types and namespaces directly. No `std.*` import is required.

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

## Tasks and channels

`Channel.new() -> Channel<T>` creates a FIFO queue. Use `send(v) -> bool`, `recv() -> Option<T>`, `try_recv() -> Option<T>`, `recv_timeout(ms) -> Option<T>`, `close()`, and `len() -> int`.

`Task.spawn(|| expr) -> Task<T>` captures outer locals. Use `t.await() -> T`, `t.await_timeout(ms) -> Option<T>`, `Task.all(tasks) -> List<T>`, and `Task.sleep_ms(ms)`.

Use `StrBuf` for loop-built strings, flat buffers for dense numeric arrays, and `BitSet` for dense flags. Use the returned value from persistent `List`, `Map`, and `IntMap` updates. `Fs.mmap` requires a boundary ([host.md](host.md)). For collections, memory semantics, and additional signatures, see `docs/stdlib.md` in the matching compiler checkout.
