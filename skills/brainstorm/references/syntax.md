# Brainstorm Language Syntax

Use this when a construct falls outside the skill's inline syntax examples. In the compiler checkout, consult the matching section of `docs/language.md` for the language guide, `core/full_parser.bs` for grammar and `runtime/tier1_smoke/boundaries/main.bs` for exercised features. Use the compiler's diagnostics to resolve version-specific behavior.

## Declarations and types

- Line comments start with `//`. Use snake_case for functions and bindings, PascalCase for types and variants.
- Scalar types are `int` (signed 64-bit), `float` (64-bit), `bool`, `str`, and `Unit`. Arithmetic across integer and floating-point types uses explicit `.to_float()` or `.to_int()`.
- A function's final expression is its result. Use `return expr` for an early exit. Type parameters use forms like `pub fn id<T>(x: T) -> T { x }` and `pub type Box<T> { val: T }`.
- Use `let mut` for rebinding. Annotate empty collections when inference needs an element type, as in `let mut xs: List<int> = []` and `let m: Map<str, int> = Map.new()`.
- Construct records with `Point { x: 0, y: 1 }` and update them with `p = p with { x: 2 }`. Enum variants use `Color.Red` or `Token.Word(s)`. Match variant payloads with `Token.Word(s) => s` and use `_` for a catch-all.
- Put `@derive(Json)` before a record declaration to generate `rec.to_json() -> str` and `Type.from_json(raw: str) -> Option<Type>`. Supported fields include scalar values, `List<str>`, options over supported types, and nested derived records.

## Expressions and flow

- Lists use `[a, b]` and `xs[i]`. `if cond { a } else { b }` and `match value { Pattern => expr, _ => fallback }` can produce values.
- Iterate with `for i in 0..n { ... }` for the half-open range or `for item in items { ... }` for a list. Use `while cond { ... }`, `break`, and `continue`.
- `Option<T>` uses `Some(v)` and `None`. `Result<T, E>` uses `Ok(v)` and `Err(e)`. The qualified forms `Option.Some(v)` and `Result.Err(e)` work in patterns. Use `x?` to propagate failure from a compatible function and `x ?? fallback` to supply a value.
- Closures capture outer locals. Use `|| expr`, `|x| expr`, `|a, b| { ... }`, or `x => expr` in higher-order calls. `a |> f(b)` inserts `a` as the first argument.
- Interpolation uses double-quoted strings and expressions inside braces, e.g. `"{xs.len()}"`. JSON-shaped braces can be literal. Use `Json.escape` for arbitrary text inserted into a JSON string.
- Operator groups from tightest to loosest include postfix call/index/field/`?`, unary `-` and `!`, multiplication/division/remainder, addition/subtraction, bitwise and shifts, comparisons, equality, `&&`, `||`, `??`, and `|>`. Parenthesize mixed bitwise and arithmetic expressions for clarity.

## Modules and tests

- Export library declarations with `pub`. A pure `core/` module can import other pure modules. Declare host capabilities in `boundaries/` and allow them in `brainstorm.toml`. Keep explicit `std.*` and dependency imports in batch edits.
- Place `example fn_name { given a, b -> expected }` next to an exported function. Use `forall x in 0..10 => condition` in an example for a bounded property and `verify suite_name { ... }` with `assert(cond)` for multi-step checks or results containing maps. Example targets and helpers invoked by the native harness must be public.
- `todo()` or `todo("reason")` can stand in for an expression while sketching. Replace placeholders before strict verification.
- For FFI and manifest details, see [host.md](host.md) and [cli.md](cli.md). Use [runtime.md](runtime.md) for method names and [api.md](api.md) for package imports.
