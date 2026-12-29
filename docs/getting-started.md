# Getting Started with Brainstorm

This guide walks you from a fresh installation to building, testing, and shipping your first native Brainstorm application.

---

## 1. Prerequisites

Brainstorm compiles directly to native machine code using **LLVM/Clang** (`clang` + `lld`).

| Platform | Install Clang/LLVM |
|---|---|
| **Windows** | `winget install LLVM.LLVM` |
| **macOS** | `brew install llvm` (or `xcode-select --install`) |
| **Ubuntu / Debian** | `sudo apt-get update && sudo apt-get install -y clang lld` |

---

## 2. Install Brainstorm

### Option A: AI Agent One-Liner
Give your coding agent:
```text
Setup brainstorm with this link: https://github.com/James-Danforth/brainstorm and use the brainstorm skill.
```

### Option B: Official Installer Script
**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.ps1 | iex
```

**macOS / Linux:**
```sh
curl -fsSL https://raw.githubusercontent.com/James-Danforth/brainstorm/master/install.sh | sh
```

### Option C: Bootstrap from Source (Zero Prebuilt Binaries)
```sh
git clone https://github.com/James-Danforth/brainstorm.git
cd brainstorm
clang -O3 -Wno-override-module bootstrap/*.ll runtime/bs_rt.c -o stage0
./stage0 --project . build --release
```
*(On Linux/macOS append `-lm -lpthread` to the `clang` command.)*

Verify your installation:
```sh
brainstorm --version
```

---

## 3. Create Your First Project

```sh
brainstorm init task-cli
```

This creates the standard Brainstorm project layout:
```text
task-cli/
├── brainstorm.toml      # Package metadata & capability sandbox policy
├── core/
│   └── lib.bs           # Pure logic (no I/O permitted)
└── boundaries/
    └── main.bs          # Capability-gated entrypoint
```

### Understanding `brainstorm.toml`
```toml
[package]
name = "task-cli"
version = "0.1.0"
entry = "boundaries/main.bs"

[capabilities]
cli = true
clock = true

[capabilities.fs]
read = ["./**"]
write = ["./data/**"]
```

Every side effect (`Cli`, `Clock`, `Fs`, `Env`, `Http`, `Net`, `Proc`) is **denied by default** until declared in both `brainstorm.toml` and the module's `boundary allow { ... }` header.

---

## 4. Write Pure Logic & Inline `example` Tests

Edit `core/lib.bs`:
```brainstorm
pub enum Priority {
  Low
  Medium
  High
}

pub type Task {
  id: int
  title: str
  priority: Priority
  done: bool
}

pub fn priority_score(p: Priority) -> int {
  match p {
    Priority.Low => 1
    Priority.Medium => 5
    Priority.High => 10
  }
}

pub fn complete_task(t: Task) -> Task {
  t with { done: true }
}

example priority_score {
  given Priority.Low -> 1
  given Priority.High -> 10
}
```

Run the static checker and native unit tests:
```sh
brainstorm --project task-cli check
brainstorm --project task-cli test --strict
```

---

## 5. Wire the Boundary Entrypoint

Edit `boundaries/main.bs`:
```brainstorm
boundary allow { Cli, Clock }

use core.lib.{Priority, Task, complete_task, priority_score}

pub fn main() -> int {
  let t0 = Clock.now_ms()
  let t = Task { id: 1, title: "Ship v0.1.0", priority: Priority.High, done: false }
  let done_t = complete_task(t)
  let score = priority_score(done_t.priority)
  let t1 = Clock.now_ms()
  Cli.print("Task #{done_t.id}: {done_t.title} (score={score}, done={done_t.done}) in {t1 - t0} ms")
  0
}
```

Build and run:
```sh
# Fast development build (-O0, incremental .o cache)
brainstorm --project task-cli run

# Optimized standalone native binary (-O3)
brainstorm --project task-cli run --release
```

The compiled executable lives at `task-cli/dist/task-cli.exe` (or `dist/task-cli` on Unix) and runs with **zero external runtime dependencies**.

---

## 6. Using Built-In `std.*` Libraries

Brainstorm ships 6 auto-resolved standard libraries (`std.bsc`, `std.db`, `std.web`, `std.vec`, `std.regex`, `std.crypto`). Just import them directly — no package manager or config edits needed:

```brainstorm
use std.regex.nfa.regex_replace_all
use std.crypto.aead.{seal_text, open_text}
use std.bsc.container.{compress_document, serialize_bsc}
```

Next steps:
- Dive into the [Language Reference](language.md)
- Master the [CLI Reference](cli.md) and [Graph-First Workflows](workflows.md)
- Explore the full [Standard Library Reference](stdlib.md)
