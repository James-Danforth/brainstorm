# Brainstorm Documentation

Complete reference documentation for the **Brainstorm** programming language, graph-first CLI, capability security model, standard library, and self-hosted LLVM compiler.

---

## Documentation Map

[Benchmarking Brainstorm with Wave](benchmarking.md)

| Guide | What You Will Learn |
|---|---|
| **[1. Getting Started](getting-started.md)** | Prerequisites, installation (AI agent, script, or from-source bootstrap), `brainstorm init`, `brainstorm.toml`, pure `core/` + `example` tests, `boundaries/main.bs`, `--release` builds, and `use std.*`. |
| **[2. Language Reference](language.md)** | Complete specification: lexical rules, keywords, types, numeric conversions, bindings & compound assignment, 11-level operator precedence, string interpolation, records + Perceus ARC `with`, enums + exhaustive `match`, loops, `Option`/`Result`/`?`/`??`, pipes `\|>`, lambdas, module purity, and `example` tests. |
| **[3. CLI Reference](cli.md)** | Every global flag and subcommand (`init`, `map`, `brief`, `show`, `impact`, `search`, `apply`, `put`, `rename`, `rm`, `fmt`, `check`, `test`, `build`, `run`, `pack`, `unpack`, `embed`), batch `apply` grammar, JSON schemas, and full diagnostic error catalog (`E0201`–`E0304`). |
| **[4. Graph-First Workflows](workflows.md)** | Practical playbooks for Greenfield 1-shot `apply`, Map-First architecture sketching (`map --apply`), navigating & refactoring existing repos (`brief` → `search` → `show` → `impact` → `apply`), `.bspkg` packaging, `embed` static assets, `--lib` C-ABI FFI, and AI agent skill integration. |
| **[5. Standard Library Reference](stdlib.md)** | Full API tables and working examples for all built-in runtime types (`str`, `List`, `Map`, `IntMap`, `Bytes`, `ByteBuf`, `StrBuf`, `BitSet`, `Arena`, `IntBuf`, `FloatBuf`), host capabilities (`Fs`, `Cli`, `Clock`, `Env`, `Http`, `Net`, `Proc`), `Simd`/`Par`/`Math`/`Json`/`Crypto`, and all 17 auto-resolved `std.*` libraries (489 strict tests). |
| **[6. Security & Capabilities](security.md)** | Two-layer capability enforcement (compile-time `E0301`–`E0304` + runtime `bs_policy.ll` / exit code `101`), `brainstorm.toml` allowlists, path traversal & bounded glob protection, `--dry-run` simulation, and C99 runtime hardening posture. |
| **[7. Compiler & Runtime Architecture](architecture.md)** | 14-module self-hosted compiler pipeline, `BsHeader` heap layout & Perceus ARC, entry-block `alloca` hoisting, incremental SHA-256 `.o` cache, cross-platform linking, target-neutral `bootstrap/*.ll` bootstrapping, and 4-target CI matrix. |

---

## Quickstart

```powershell
# 1. Create a new project
brainstorm init hello

# 2. Type-check and run strict unit tests
brainstorm --project hello check
brainstorm --project hello test --strict

# 3. Build an optimized native binary (-O3) and run it
brainstorm --project hello run --release
```

## AI Agent Integration

Brainstorm ships a token-optimized skill file at [`skills/brainstorm/SKILL.md`](../skills/brainstorm/SKILL.md). Point your coding agent to the repository or install the skill to enable 1-shot `apply`, map-first planning, and 0-decode `search` automatically.
