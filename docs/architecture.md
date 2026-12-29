# Brainstorm Compiler & Runtime Architecture

Brainstorm is a **100% self-hosted native compiler** (`brainstorm/core/*.bs` + `brainstorm/boundaries/main.bs`) paired with a minimal C99 runtime (`brainstorm/runtime/bs_rt.c`).

---

## 1. Compilation Pipeline

```text
.bs source files
   │
   ▼ core/lexer.bs        → Token stream (UTF-8, operators, strings)
   ▼ core/full_parser.bs  → ModuleAst (types, enums, fns, exprs, stmts)
   ▼ core/check.bs        → Type check, capability sandbox (E0301-E0304),
   │                        enum match exhaustiveness (E0208)
   ▼ core/llvm_ir.bs      → LLVM IR (.ll) + entry-block alloca hoisting +
   │                        Perceus ARC retain/release insertion
   ▼ core/llvm_policy.bs  → Baked capability globals (bs_policy.ll)
   ▼ clang (-O0 / -O3)    → Incremental per-module .o cache (SHA-256 keyed)
   ▼ lld-link             → Native standalone executable (.exe) or C-ABI shared lib (--lib)
```

---

## 2. Memory Management: Perceus ARC

Every heap object (`str`, `List`, `Map`, `IntMap`, `Bytes`, `ByteBuf`, `IntBuf`, `FloatBuf`, records, enums) starts with a 16-byte `BsHeader { int64_t rc; uint32_t kind; uint32_t meta; }`:

- Static string literals are immortal (`rc = -1`).
- Heap objects start at `rc = 1`, incremented on copy/borrow (`bs_inc_rc`) and decremented at scope exit (`bs_dec_rc`).
- Record updates (`r with { field: v }`) call `bs_record_reuse`: when `rc == 1`, memory is mutated **in-place** with zero allocation.
- All local `alloca` instructions are hoisted to each function's `entry:` block so LLVM's `mem2reg` promotes loop variables to registers and nested `while` loops never overflow the stack.

---

## 3. Capability Sandbox (`bs_policy.ll` + `bs_rt.c`)

Capabilities are enforced in **two independent layers**:
1. **Compile-Time (`core/check.bs`):** Verifies `core/` has no capabilities, pure modules never import `boundaries/`, every `boundary allow { ... }` capability is permitted by `brainstorm.toml`, and every host call (`Fs`, `Net`, `Proc`, etc.) is declared by its enclosing boundary.
2. **Runtime (`bs_policy.ll` + `bs_rt.c`):** `brainstorm.toml` globs and flags are baked directly into read-only LLVM globals (`BS_POLICY_CLI`, `BS_POLICY_NET`, `BS_POLICY_FS_READ`, `BS_POLICY_FS_WRITE`, `BS_POLICY_ENV`, `BS_POLICY_HTTP`, `BS_POLICY_PROC`). Every host call checks these globals at runtime; any violation increments `g_security_denials` and exits with code `101`.

---

## 4. C-ABI Shared Library Output (`--lib`)

Running `brainstorm build --release --lib` compiles a project into a shared library (`.dll`/`.so`) and generates a matching C header (`.h`) exporting all `pub fn` symbols plus `bs_cstr_to_str`, `bs_str_to_cstr`, `bs_alloc_bytes`, `bs_alloc_intbuf`, `bs_alloc_floatbuf`, `bs_buf_data`, `bs_buf_len`, and `bs_release`.

---

## 5. Self-Hosting & Global Install

To rebuild and install the compiler globally on Windows:

```powershell
brainstorm --project brainstorm check
brainstorm --project brainstorm build --release
Copy-Item brainstorm\runtime\bs_rt.c $env:USERPROFILE\.brainstorm\runtime\bs_rt.c -Force
Copy-Item brainstorm\dist\brainstorm.exe $env:USERPROFILE\.cargo\bin\brainstorm.exe -Force
Copy-Item -Recurse -Force brainstorm\stdlib\* $env:USERPROFILE\.brainstorm\stdlib\
```

---

## 6. IDE Extension (`vscode-brainstorm/`)

`brainstorm/vscode-brainstorm/` provides TextMate syntax highlighting for `.bs` files, bracket/comment language configuration, and a custom `.bs` file icon merged with Seti file icons for VS Code, Antigravity IDE, and Cursor.
