# Graph-First Workflows Guide

Brainstorm was designed from the ground up so both **humans** and **AI coding agents** can build, refactor, and verify large native projects with minimal context, minimal token overhead, and zero broken imports.

---

## 1. Greenfield 1-Shot Workflow (Small/Medium Projects, <= 12 Files)

When the specification is clear, write the entire project (`brainstorm.toml` + `core/*.bs` + `boundaries/main.bs`) into a single batch file — **omitting local `use` imports** (since `apply` auto-wires them!) — and run **one CLI command**:

```powershell
brainstorm --project my-app apply --file project.batch --strict --run --json
```

In a single round-trip, Brainstorm:
1. Writes all files and creates parent directories.
2. Auto-wires every local `use core.*` import.
3. Formats every `.bs` file.
4. Runs `check` (types, exhaustiveness `E0208`, capabilities `E0301`–`E0304`).
5. Compiles and runs every `example` test natively (`--strict`).
6. Compiles the native executable and runs it (`--run`).

If the output reports `"ok": true`, the project is verified end-to-end — no manual follow-up `check` or `test` calls needed.

---

## 2. Map-First Architecture Workflow (Large Projects, 15+ Files)

For complex systems (like our 34-module `nexus` knowledge engine or a multi-domain codec), design the module boundaries and contracts **before** writing any implementation:

### Step 1: Sketch the Map (`arch.map`)
```text
core/embedder.bs [pure]
  pub fn embed_text(text: str, dim: int) -> FloatBuf
  pub fn embed_norm_check(text: str) -> int

core/vault.bs [pure]
  pub type VaultDoc
  pub type NexusVault
  pub fn vault_new(passphrase: str) -> NexusVault
  pub fn vault_ingest(v: NexusVault, doc_id: int, title: str, body: str) -> NexusVault
  pub fn vault_search_semantic(v: NexusVault, query: str, k: int) -> List<str>

boundaries/main.bs [boundary: Fs, Cli, Clock, Net]
  pub fn main() -> int
```

### Step 2: Materialize the Skeleton
```sh
brainstorm --project nexus map --apply --file arch.map --json
```
This creates every file with valid pure/boundary headers, type definitions, and `todo()` stubs.

### Step 3: Fill Implementations in Batches
Write the module bodies + `example` tests into `impl.batch` and run:
```sh
brainstorm --project nexus apply --file impl.batch --strict --run --json
```

---

## 3. Navigating & Refactoring an Existing Codebase

Instead of reading entire files to understand a repository, use the graph CLI:

1. **Orient in 1 call:**
   ```sh
   brainstorm --project my-app brief
   ```
   Shows the full module/symbol map + any failing diagnostics.
2. **Search across huge repos with 0 bytes decompressed:**
   ```sh
   brainstorm --project my-app search compress_document
   ```
3. **Inspect a single symbol's implementation:**
   ```sh
   brainstorm --project my-app show compress_document
   ```
4. **Check blast radius before changing a signature:**
   ```sh
   brainstorm --project my-app impact compress_document
   ```
5. **Apply targeted surgical edits (`put`, `rename`, `rm`):**
   ```text
   === put core/pricing.bs::total_cents ===
   pub fn total_cents(o: Order) -> int {
     o.subtotal + o.tax
   }
   === rename old_helper new_helper ===
   ```
   ```sh
   brainstorm --project my-app apply --file patch.batch --strict --json
   ```

---

## 4. Packaging & Asset Embedding Workflows

### Single-File Project Archives (`.bspkg`)
```sh
# Pack brainstorm.toml + core/ + boundaries/ with LZ77 + SHA-256
brainstorm --project my-app pack dist/my-app.bspkg

# Unpack losslessly on another machine
brainstorm unpack dist/my-app.bspkg ./restored-app
```

### Embedding Static Assets into Standalone Binaries
```sh
# Compress assets/schema.json into a pure Brainstorm module
brainstorm --project my-app embed assets/schema.json core/schema_asset.bs schema
```
Then call `schema_bytes().to_str()` anywhere in pure `core/` code — zero runtime file I/O or `Fs` capability required!

---

## 5. Building a C-ABI Shared Library (`--lib`) for Python / C / Rust FFI

Export any pure Brainstorm library as a native `.dll`/`.so` with an auto-generated `.h` header:

```sh
brainstorm --project my-lib build --release --lib
```
Outputs `dist/my-lib.dll` (or `.so`) and `dist/my-lib.h`, ready to load via Python `ctypes`, C/C++, or Rust FFI.

---

## 6. AI Agent Integration (`skills/brainstorm/SKILL.md`)

The [Brainstorm skill](../skills/brainstorm/SKILL.md) teaches coding agents to inspect project graphs, edit Brainstorm projects in batches, and find CLI and language references. The skill uses the same batch file format in PowerShell and POSIX shells.

### Install the skill for all projects

From a clone of this repository, copy the entire [`skills/brainstorm`](../skills/brainstorm) folder into the user skills directory for your agent. The installed folder should contain both `brainstorm/SKILL.md` and `brainstorm/references/`. Agents that share a directory use the same copy.

| Agent | User skills directory |
| --- | --- |
| Codex, Cursor, fx, GitHub Copilot CLI, Muse Code, OpenCode, Kiro CLI 3.7.1+ | `~/.agents/skills/` |
| Antigravity IDE and CLI | `~/.gemini/config/skills/` |
| Claude Code | `~/.claude/skills/` |
| Grok Build | `~/.grok/skills/` |
| Kiro IDE | `~/.kiro/skills/` |
| Pi | `~/.pi/agent/skills/` |

Here is a Windows example for the shared user directory. Run it from the repository root:

```powershell
$skillsDir = Join-Path $env:USERPROFILE '.agents/skills'
New-Item -ItemType Directory -Force -Path $skillsDir | Out-Null
Copy-Item -LiteralPath 'skills/brainstorm' -Destination $skillsDir -Recurse -Force
```

On macOS or Linux, use the corresponding path under your home directory:

```sh
mkdir -p "$HOME/.agents/skills"
cp -R skills/brainstorm "$HOME/.agents/skills/"
```

If your agent uses a custom profile directory, use that profile's skills directory. Start a new agent session to pick up the change. In Codex, type `$` or use `/skills` to find `brainstorm`. Install the [Brainstorm CLI](../README.md#install) on the machine that runs the agent so it can execute the skill's commands.
