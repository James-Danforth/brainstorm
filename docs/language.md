# Brainstorm Language Reference

Brainstorm is a statically typed, pure-by-default native LLVM language with Perceus ARC memory management and capability-sandboxed I/O.

## 1. Pure `core/` vs Capability-Sandboxed `boundaries/`

```text
my-app/
├── brainstorm.toml       # Package metadata & capability whitelist
├── core/                 # Pure modules (enforced by E0301/E0302)
└── boundaries/           # Effectful entrypoints with `boundary allow { ... }`
```

## 2. Primitive & Built-In Types

| Type | LLVM | Notes |
|---|---|---|
| `int` | `i64` | 64-bit signed integer (`+=`, `-=`, `*=`, `&`, `|`, `^`, `<<`, `>>`) |
| `float` | `double` | 64-bit IEEE-754 (`.to_int()`, `int.to_float()`) |
| `bool` | `i1` | `true` / `false` |
| `str` | `ptr` | Immutable UTF-8 string with `"{expr}"` interpolation |
| `List<T>` | `ptr` | `[a, b]`, `.push(v)`, `.map(\|x\| e)`, `.filter(\|x\| b)` |
| `Map<str, T>` | `ptr` | String-keyed map (`Map.new()`, `.set`, `.remove`, `.get`, `.has`, `.keys`) |
| `IntMap` | `ptr` | Fast integer-keyed map (`IntMap.new()`) |
| `Bytes` / `ByteBuf` | `ptr` | Flat byte buffer & mutable growable byte writer |
| `IntBuf` / `FloatBuf` | `ptr` | Flat `i64` / `f64` arrays (`.alloc(n)`, `.from([...])`, `.get`, `.set`) |
| `Option<T>` / `Result<T, E>` | `ptr` | `Some`/`None` (`Option.*`), `Ok`/`Err` (`Result.*`), `?`, `??` |

## 3. Control Flow, Records, Enums & `example` Tests

- **Loops:** `while cond { ... }`, `for i in 0..n { ... }`, `for x in list { ... }`, with `break` and `continue`.
- **Records:** `pub type User { id: int, name: str }` with Perceus in-place updates `u with { name: "Ada" }`.
- **Enums & Match:** Exhaustiveness checked (`E0208`); arms support expressions, `{ ... }` blocks, and unbraced `return`/`break`/`continue`.
- **Native Tests:** Any `pub fn` can include `example <fn> { given ... -> ... }` blocks executed natively via `brainstorm test --strict` (`E0209` if targeting a private `fn`).
