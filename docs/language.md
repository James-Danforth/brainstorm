# Brainstorm Language Reference

This document is the complete specification of Brainstorm's syntax, type system, memory model, control flow, modules, and testing primitives.

---

## 1. Lexical Structure

### Comments
Single-line comments begin with `//` and extend to the end of the line:
```brainstorm
// This is a comment
let x = 42 // trailing comment
```

### Identifiers & Naming Conventions
- Identifiers start with `[A-Za-z_]` and continue with `[A-Za-z0-9_]`.
- **Type and Enum names** start with an uppercase letter (`User`, `HttpReq`, `Domain`).
- **Functions, variables, and fields** use `snake_case` (`parse_sql`, `doc_count`).

### Keywords
```text
pub  fn  let  mut  type  enum  match  if  else  while  for  in
return  break  continue  with  use  boundary  allow  example  given
true  false
```

### Literals
- **Integer:** `0`, `42`, `-1024`, `4294967295` (`int`, 64-bit signed `i64`).
- **Float:** `0.0`, `3.14159`, `-0.5` (`float`, 64-bit IEEE-754 `double`).
- **Boolean:** `true`, `false` (`bool`, LLVM `i1`).
- **String:** `"hello\nworld"`, supports `\n`, `\r`, `\t`, `\"`, `\\`, and `{expr}` interpolation.
- **List:** `[1, 2, 3]`, `["a", "b"]`, `[]`.

---

## 2. Type System

Brainstorm is statically typed with local type inference on `let` bindings and explicit parameter/return annotations on function signatures.

### Primitive & Built-In Types

| Type | LLVM Type | Mutability / Semantics |
|---|---|---|
| `int` | `i64` | 64-bit signed value type |
| `float` | `double` | 64-bit IEEE-754 value type |
| `bool` | `i1` | Boolean value type |
| `Unit` | `i64` (`0`) | Unit / void type |
| `str` | `ptr` | Immutable, length-prefixed, NUL-terminated UTF-8 heap object |
| `List<T>` | `ptr` | Value-style dynamic array (`xs = xs.push(v)`) |
| `Map<str, T>` | `ptr` | String-keyed map (`m = m.set(k, v)`, `m = m.remove(k)`) |
| `IntMap` | `ptr` | Integer-keyed `int -> int` map (`IntMap.new()`) |
| `Bytes` | `ptr` | Mutable flat `u8` buffer (`Bytes.alloc(n)`) |
| `ByteBuf` | `ptr` | Mutable growable byte writer (`ByteBuf.new()`) |
| `IntBuf` | `ptr` | Mutable flat `i64` buffer (`IntBuf.alloc(n)` / `IntBuf.from([...])`) |
| `FloatBuf` | `ptr` | Mutable flat `f64` buffer (`FloatBuf.alloc(n)` / `FloatBuf.from([...])`) |
| `Option<T>` | `ptr` | `Some(v)` / `None` (also `Option.Some(v)` / `Option.None`) |
| `Result<T, E>` | `ptr` | `Ok(v)` / `Err(e)` (also `Result.Ok(v)` / `Result.Err(e)`) |

### Numeric Conversions
Brainstorm does not perform implicit `int` ↔ `float` coercion. Convert explicitly:
```brainstorm
let i = 7
let f = i.to_float()        // 7.0
let back = (f * 1.5).to_int() // 10 (truncates toward zero)
```

---

## 3. Bindings & Compound Assignment

Bindings are immutable by default. Attempting to reassign a non-`mut` binding produces compiler error **`E0205`**.

```brainstorm
let limit = 100
let mut total = 0
total += 10    // desugars to total = total + 10
total -= 2     // desugars to total = total - 2
total *= 3     // desugars to total = total * 3
```

Explicit type annotations are optional except when initializing empty collections (`List`, `Map`):
```brainstorm
let mut items: List<str> = []
let mut index: Map<str, int> = Map.new()
```

---

## 4. Operators & Precedence

From highest precedence to lowest:

| Precedence | Operators | Description |
|---:|---|---|
| 1 | `()`, `[]`, `.`, `?` | Call, list index, field/method access, error propagation |
| 2 | `-`, `!` | Unary negation, logical NOT |
| 3 | `*`, `/`, `%` | Multiply, divide, modulo |
| 4 | `+`, `-` | Add, subtract, string concatenation (`"a" + "b"`) |
| 5 | `&`, `\|`, `^`, `<<`, `>>` | Bitwise AND, OR, XOR, left shift, arithmetic right shift |
| 6 | `<`, `<=`, `>`, `>=` | Ordered comparison |
| 7 | `==`, `!=` | Structural equality (`int`, `float`, `bool`, `str`) |
| 8 | `&&` | Short-circuit logical AND |
| 9 | `\|\|` | Short-circuit logical OR |
| 10 | `??` | Nullish coalescing (`Option<T>` / `Result<T, E>` unwrap with fallback) |
| 11 | `\|>` | Pipeline (`a \|> f(b)` desugars to `f(a, b)`) |

---

## 5. String Interpolation

Double-quoted strings interpolate `{...}` expressions:
- Simple variables: `"{name}"`
- Record fields: `"{user.name}"`, `"{res.result.rows.len()}"`
- Arbitrary expressions & built-in namespaces: `"{a + b}"`, `"{t1 - t0}"`, `"{xs.len()}"`, `"{xs[0]}"`, `"{Par.num_cpus()}"`, `"{m.get(1) ?? 0}"`
- **JSON safety:** `{...}` segments that begin with `"` or contain `:` (such as `"{\"status\":\"ok\"}"`) are preserved as literal text so you can write JSON templates naturally without escaping braces:
  ```brainstorm
  let payload = "{\"id\":{user.id},\"name\":\"{Json.escape(user.name)}\"}"
  ```

---

## 6. Records & Perceus In-Place Updates (`with`)

Define structured data with `type` (or `pub type` to export):

```brainstorm
pub type Point {
  x: float
  y: float
}

pub fn translate(p: Point, dx: float) -> Point {
  p with { x: p.x + dx }
}
```

### How `with` Works at Runtime (Perceus ARC)
Brainstorm uses **Perceus Reference Counting**. When `p with { x: ... }` executes:
- If `p` has a unique reference (`rc == 1`), `bs_record_reuse` mutates the record **in place** with **zero heap allocation**.
- If `p` is shared (`rc > 1`), it allocates a fresh copy and leaves existing references untouched.

This gives you the ergonomics of immutable functional code with the memory efficiency of in-place mutation — and zero borrow-checker annotations.

---

## 7. Enums & Exhaustive Pattern Matching

```brainstorm
pub enum QueryAst {
  CreateTable(str, List<str>)
  Insert(str, List<str>)
  Select(str, str, str, int)
  Delete(str, str, str)
  Invalid(str)
}
```

Construct variants using `Enum.Variant` (or unqualified `Some(v)`/`None`/`Ok(v)`/`Err(e)` for `Option` and `Result`; qualified `Option.Some(v)`/`Result.Ok(v)` are equally valid).

### `match` Expressions
```brainstorm
pub fn is_write_query(q: QueryAst) -> bool {
  match q {
    QueryAst.CreateTable(_, _) => true
    QueryAst.Insert(_, _) => true
    QueryAst.Delete(_, _, _) => true
    QueryAst.Select(_, _, _, _) => false
    QueryAst.Invalid(_) => false
  }
}
```

- **Exhaustiveness (`E0208`):** Every variant of a matched enum must be handled unless a wildcard `_ => ...` arm is provided.
- **Arm forms:** Single expression (`v => v * 2`), block (`v => { let y = v + 1; y }`), or unbraced control flow (`Option.None => return 0`).
- **Value-producing `match`:** Can be assigned directly to a `let` binding, including arms returning `Option<T>`, `Result<T, E>`, records, or strings.

---

## 8. Control Flow

### `if` / `else` Expressions
`if` is an expression and can return values:
```brainstorm
let label = if score >= 90 { "A" } else if score >= 80 { "B" } else { "C" }
```

### `while` Loops
```brainstorm
let mut i = 0
while i < n {
  if i == skip {
    i += 1
    continue
  }
  if found { break }
  i += 1
}
```
All local `alloca`s inside loops are hoisted to the function's `entry:` block so nested loops of any depth never overflow the stack and are register-promoted by LLVM `mem2reg`.

### `for` Range Loops (`a..b`) & List Iteration
```brainstorm
// Zero-allocation half-open integer range [0, n)
let mut sum = 0
for i in 0..10 {
  if i == 3 { continue }
  sum += i
}

// List iteration
for name in names {
  Cli.print(name)
}
```

---

## 9. Error Handling (`Option`, `Result`, `?`, `??`)

Brainstorm has no exceptions or null pointers. Fallible operations return `Option<T>` or `Result<T, E>`:

```brainstorm
pub fn load_port(raw: str) -> Result<int, str> {
  let port_str = Json.get_str(raw, "port") ?? "8080"
  let port = port_str.to_int() ?? 8080
  if port <= 0 || port > 65535 {
    return Err("invalid port: {port}")
  }
  Ok(port)
}

pub fn read_config(path: str) -> Result<int, str> {
  let text = Fs.read_text(path)?   // early-returns Err(e) if read_text fails
  load_port(text)
}
```

---

## 10. Pipes (`|>`) & Higher-Order List Operations

```brainstorm
let total = items
  |> filter(|x| x > 0)
  |> map(|x| x * 2)
```
You can also call `.map(|x| e)` and `.filter(|x| cond)` directly as methods on `List<T>`. Both support `|x| expr` and `x => expr` lambda syntax and can read outer local variables.

---

## 11. Modules, Visibility & Purity Boundaries

- `pub fn`, `pub type`, `pub enum` are exported; items without `pub` are module-private.
- Modules under `core/` are **pure** (`E0301` if a `core/` module declares `boundary allow`; `E0302` if a pure module imports a `boundaries/` module).
- Modules under `boundaries/` declare their exact required capabilities at the top of the file:
  ```brainstorm
  boundary allow { Fs, Cli, Clock, Net }
  ```
- Imports follow dot-separated paths:
  - Project modules: `use core.types.{User, Status}`
  - Standard library: `use std.bsc.container.{compress_document, serialize_bsc}`

---

## 12. Native `example` Tests

Place `example` blocks directly below any `pub fn`:

```brainstorm
pub fn clamp(v: int, lo: int, hi: int) -> int {
  if v < lo { return lo }
  if v > hi { return hi }
  v
}

example clamp {
  given (-5, 0, 10) -> 0
  given (5, 0, 10) -> 5
  given (99, 0, 10) -> 10
}
```

- Run with `brainstorm test --strict`.
- Targeting a private `fn` with an `example` block is caught at compile time with **`E0209`**.
- Use `todo()` or `todo("message")` as typed placeholders while sketching; `todo()` aborts with exit code `102` if reached at runtime.
