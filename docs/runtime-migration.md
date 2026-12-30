# Brainstorm Self-Hosted Runtime Migration Spec (`bs_rt.c` -> `.bs`)

**Goal:** Gradually rewrite Brainstorm's C99 runtime (`runtime/bs_rt.c`, ~3,966 lines) into native Brainstorm (`.bs`) modules while verifying **all 4 target platforms** (`windows-x86_64`, `linux-x86_64`, `linux-arm64`, `macos-arm64`) on every single phase with zero regressions.

---

## Core Design Principles

1. **Preserve Brainstorm's Capability Sandbox:**
   - `core/` modules remain **100% pure and memory-safe** — `extern "C"` and `RawPtr` are strictly forbidden in `core/` (compile-time error `E0305`).
   - Low-level FFI and raw memory access require **`boundary allow { Ffi }`** and **`[capabilities] ffi = true`** in `brainstorm.toml`.
2. **Every Phase Ships Green on All 4 OSes:**
   - Stage-0 → Stage-1 → Stage-2 self-hosting + all 17 stdlib `--strict` suites (489/489 tests) must pass on `windows-latest`, `ubuntu-latest`, `ubuntu-24.04-arm`, and `macos-latest` before moving to the next phase.
3. **Cross-Module LLVM Inlining & Dead-Code Elimination:**
   - Moving runtime code from `bs_rt.o` into Brainstorm LLVM IR lets LLVM inline hot container/ARC helpers and strip unused subsystems from small CLI binaries.

---

## 5-Phase Migration Roadmap

### Phase 1 — Language Foundation: `extern "C"` FFI + `RawPtr` + `boundary allow { Ffi }`
*Status: In Progress*

Add minimal, capability-gated FFI and raw pointer primitives to the compiler:
- **Syntax:**
  ```brainstorm
  boundary allow { Cli, Ffi }
  extern "C" fn strlen(s: RawPtr) -> int
  extern "C" fn malloc(n: int) -> RawPtr
  extern "C" fn free(p: RawPtr)
  ```
- **Manifest (`brainstorm.toml`):** `[capabilities] ffi = true`
- **Security Checks (`core/check.bs`):**
  - `E0305`: `extern "C"` or `RawPtr` in pure `core/` module or without `boundary allow { Ffi }` / `ffi = true`.
- **Inlined LLVM `RawPtr` Operations (zero C call overhead):**
  - `RawPtr.null() -> RawPtr`
  - `RawPtr.from_str(s: str) -> RawPtr` (pointer to NUL-terminated UTF-8 payload at `s + 16`)
  - `p.is_null() -> bool`
  - `p.offset(bytes: int) -> RawPtr` (`getelementptr inbounds i8, ptr %p, i64 %bytes`)
  - `p.read_u8() -> int`, `p.write_u8(v: int)`
  - `p.read_i32() -> int`, `p.write_i32(v: int)`
  - `p.read_i64() -> int`, `p.write_i64(v: int)`
  - `p.read_ptr() -> RawPtr`, `p.write_ptr(v: RawPtr)`
- **Verification:** End-to-end FFI smoke test calling libc `malloc` / `strlen` / `free` + `RawPtr` read/write verified on all 4 OSes in CI.

### Phase 2 — Pure Data Structures & Algorithms (`~1,600 lines` removed from `bs_rt.c`)
Move OS-independent runtime subsystems out of `bs_rt.c` into Brainstorm runtime modules:
- `StrBuf`, `BitSet`, `IntMap`, `Map<str, T>`, `List` helpers
- `Json` (`is_valid`, `escape`, `get_str/int/bool/list`)
- `Crypto` (`sha256`, `hmac_sha256`, `kdf_sha256`)
- Zero OS `#ifdef`s — 100% identical across Windows, Linux, and macOS.

### Phase 3 — Memory, Arena & Perceus ARC Core (`~800 lines` removed from `bs_rt.c`)
Move `bs_alloc`, `bs_alloc_raw`, `bs_inc_rc`, `bs_dec_rc`, `Arena`, and `str` core (`concat`, `slice`, `split`, `replace`, `trim`, `index_of_from`, `count_byte`) into Brainstorm using:
- `extern "C" fn malloc/calloc/realloc/free/memcpy/memchr/memcmp`
- LLVM native `atomicrmw add` / `atomicrmw sub` for cross-platform thread-safe ARC (eliminating `#ifdef _WIN32` Interlocked vs GCC `__atomic`!).

### Phase 4 — Portable C99 I/O (`~600 lines` removed from `bs_rt.c`)
Move `Cli`, `Env`, `Clock`, and standard `Fs` (`fopen`/`fread`/`fwrite`/`fseek`/`ftell`/`fclose` + capability path allowlist checks) into Brainstorm using `extern "C"`.

### Phase 5 — Platform-Specific OS Modules (`~900 lines` → `0 lines` of C)
Add `@cfg(windows)` / `@cfg(unix)` / `@cfg(macos)` conditional compilation to the Brainstorm compiler so platform modules can bind directly to:
- **Windows (`kernel32`, `ws2_32`, `winhttp`):** `CreateFileMappingA`/`MapViewOfFile`, `CreateThread`, `CreateProcessA`, Winsock2, WinHTTP.
- **POSIX (`libc`, `pthread`):** `mmap`/`munmap`, `pthread_create`, `posix_spawnp`, BSD sockets.
- **Milestone:** Delete `runtime/bs_rt.c` — Brainstorm becomes 100% self-hosted down to `main()` across all 4 platforms.
