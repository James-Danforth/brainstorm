---
name: brainstorm
description: Write, sketch, edit, test, and compile Brainstorm (.bs) native LLVM projects via the graph CLI (brief, map, show, impact, apply, put, rename, rm, check, test, build, run). Use whenever creating or modifying Brainstorm code or brainstorm.toml.
---

# Brainstorm

Pure-by-default native LLVM language (Perceus ARC, incremental `.o`, capability boundaries). Use CLI batch ops instead of reading/writing individual files.

## Fast Agent Workflows (Minimum Turns & Tokens)

- **Greenfield (clear spec, <=12 files) — 1 CLI call:** Pipe `=== file brainstorm.toml ===` + all `=== file core/*.bs ===` + `=== file boundaries/main.bs ===` (omit `use` imports — `apply` auto-wires them!) into **`brainstorm --project <dir> apply --strict --run --json`**. This writes, auto-imports, formats, type-checks, runs all `--strict` `example` tests, builds natively, AND runs the binary in **1 turn**.
- **Large / ambiguous architecture (15+ files):** Sketch modules/types/signatures first via `map --apply --json` (validates cycles, boundaries, caps, types before writing `todo()` stubs), then fill with `apply --strict --run --json`.
- **Existing repo:** `brief` (map + `[todo]` + failing traces + failing sources) -> `apply --strict --json` (`=== put file::sym ===`, `=== rename a b ===`, `=== rm sym ===`).
- **Trust the CLI:** If `apply --strict --run --json` returns `"ok": true`, **stop and report**—never re-read files or re-run `check`/`test`/`run`. Never use `--code '...'` or `print()` debugging.

```powershell
@'
=== file brainstorm.toml ===
[package]
name = "app"
entry = "boundaries/main.bs"
[capabilities]
cli = true
=== file core/types.bs ===
pub enum Mode { Fast, Safe }
pub type Cfg { mode: Mode, n: int }
=== file core/calc.bs ===
pub fn score(c: Cfg) -> int {
  match c.mode { Mode.Fast => c.n * 2, Mode.Safe => c.n }
}
example score {
  given Cfg { mode: Mode.Fast, n: 5 } -> 10
  given Cfg { mode: Mode.Safe, n: 5 } -> 5
}
=== file boundaries/main.bs ===
boundary allow { Cli }
pub fn main() -> int {
  let c = Cfg { mode: Mode.Fast, n: 5 }
  let sc = score(c)
  Cli.print("n={c.n} score={sc}")
  0
}
'@ | brainstorm --project <dir> apply --strict --run --json
```

## Write This | Not

| Write | Not |
| :--- | :--- |
| `int`, `float`, `bool`, `str`, `Unit` | `i64`, `f64`, `String`, `void` |
| `Enum.Variant`, `Enum.Variant(x)` | `Enum::Variant` |
| `let mut i = 0`; `i += 1` (`+=`, `-=`, `*=`) | `i++` |
| `r = r with { k: v }` | `r.k = v` |
| `xs = xs.push(v)`; `m = m.set(k, v)` | `xs.push(v)` discarded; `m[k] = v` |
| `x.to_float()`, `f.to_int()` | `x as float`, `int(x)` |
| `"{x}"`, `"{s.field}"`, `"{xs.len()}"`, `"{a + b}"` (JSON `{"k": 1}` is literal) | `f"{x}"`, `$x` |
| `todo()` / `todo("msg")`; `break`; `continue` | `todo!()`, `loop {}` |
| `\|x\| e` or `x => e`; `a \|> f(b)`; `x?`; `x ?? fb` | `lambda`, `unwrap()` |
| `Cli.arg(0)` = 1st user arg | `argv[0]` = exe name |
| `core/*.bs` pure; `boundaries/*.bs` has `boundary allow { ... }` | I/O in `core/` |

## Stdlib & Host Signatures

```text
str:     .len()->int .byte_at(int)->int .index_of(str)/.last_index_of(str)->int .trim()/.to_upper()/.to_lower()->str .slice(int,int)->str
         .replace(str,str)->str .split(str)/.lines()->List<str> .to_int()->Option<int> .contains/.starts_with/.ends_with(str)->bool
List<T>: [a,b] .len()->int .push(T)->List<T> .join(str)->str xs[i]->T .map(|x|e)->List<U> .filter(|x|b)->List<T>
Map:     Map.new() .set(str,T)/.remove(str)->Map .get(str)->Option<T> .has(str)->bool .len()->int .keys()->List<str>
IntMap:  IntMap.new() .set(int,int)/.remove(int)->IntMap .get(int)->Option<int> .has(int)->bool .len()->int .keys()->List<int>
Buf/Bit: Bytes.alloc(n)/.from_str(s) (.get/.set/.len/.slice/.append/.read_i32/.write_i32/.to_str)
         ByteBuf.new() (.push/.push_bytes/.len/.to_bytes/.to_list); IntBuf/FloatBuf.alloc(n)/.from(xs) (.get/.set/.len)
Simd/Par: Simd.dot_i64/dot_i8/sad_u8/add_i64 Simd.dot_f64/l2_f64(a,b,ao,bo,n)->float; Par.num_cpus()->int Par.map_int(xs,fn)->List<int>; & | ^ << >>
Math/H:  Math.ln/.log2/.exp/.sqrt/.abs(f)->float; Crypto.sha256(s)/.hmac_sha256(k,m)/.random_hex(n)->str
Json:    Json.is_valid(s)->bool .escape(s)->str .get_str/.get_int/.get_bool/.get_list(s,path)->Option<...>
Fs:      .read_text/.read_bytes/.list_dir(p)->Result<..,str> .write_text/.append_text/.write_bytes(p,v)/.mkdir/.remove(p)->Result<Unit,str> .exists/.is_dir(p)->bool
Http/Net: Http.get(u)/.post_json(u,b)->Result<str,str> | Net.listen(p)/.listen_addr(h,p)/.accept(fd)->Result<int,str> .read(fd,n)->Result<str,str> .write(fd,s)->Result<Unit,str> .close(fd) | Proc.exec(cmd,args)->Result<str,str>
Cli/Env: Cli.print(s) .arg(i)->Option<str> .args()->List<str> .read_stdin()->str | Clock.now_unix()/.now_ms()->int | Env.get(k)->Option<str>
```

CLI: `init` | `brief` | `map [--apply [--file p]]` | `show` | `impact` | `search <q>` | `pack [out.bspkg]` | `unpack <in.bspkg> [dir]` | `embed <asset> <out.bs> [sym]` | `apply [--file p] [--strict] [--run] [--json]` | `put` | `rename` | `rm` | `fmt` | `check` | `test [--strict]` | `build [--release] [--lib]` | `run [--release] [--dry-run]`
Stdlib: `use std.<pkg>.*` where `<pkg>` in `bsc`, `db`, `web`, `vec`, `regex`, `crypto` (auto-resolved from `~/.brainstorm/stdlib/`)
