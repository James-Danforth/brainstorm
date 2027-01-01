# Build a native MCP server

Use the compiler, runtime and standard library from the same release. The compiled server runs on its own. No Node or Python runtime is required.

```sh
brainstorm init demo --mcp
cd demo
brainstorm mcp test
brainstorm mcp list
brainstorm mcp call add '{"a":2,"b":3}'
brainstorm mcp bench
brainstorm build --release
```

The example uses a POSIX shell or PowerShell 7.3+ with standard native argument passing. In Windows PowerShell 5.1 use `brainstorm mcp call add '{\"a\":2,\"b\":3}'`.

Register the absolute path to `dist/demo.exe` as a stdio server with no arguments. During development, `brainstorm mcp serve` builds a separate cached executable and forwards interactive stdio. Use `--project <dir>` before the command to work outside the project directory.

## Edit one file

The scaffold writes `brainstorm.toml`, an `@mcp` marker in `boundaries/main.bs`, and this example in `core/tools.bs`.

```bs
@tool("Add two integers")
pub fn add(a: int, b: int) -> int {
  a + b
}

example add {
  given (2, 3) -> 5
}
```

Keep the marker as the entire entry file. The compiler generates the entry in memory from the SDK and the annotated functions in your project. Only annotated public functions become tools. Give each tool a unique name and a nonempty description. The names `main` and the `mcp_` prefix are reserved.

The first version supports required `int`, `str` and `bool` parameters and a single return value of one of those types. Zero arguments are valid. Integers use signed 64-bit decimal syntax. Unsupported signatures, duplicate names and malformed annotations produce diagnostics. The SDK rejects missing, extra or mistyped arguments before calling the tool.

For I/O, add a file such as `boundaries/time.bs` and declare the required capabilities there and in the manifest. The scaffold enables CLI, FFI for stdio and clock access for benchmarking. Review these permissions before running unfamiliar projects.

```bs
boundary allow { Clock }

@tool("Read the Unix timestamp in seconds")
pub fn timestamp() -> int {
  Clock.now_unix()
}
```

Pure tools get a read-only hint. Boundary tools omit the hint. During serving, `Cli.print` goes to stderr. Keep stdout reserved for the SDK.

## Test and measure

- `brainstorm mcp test` builds the server, runs project examples and checks discovery, initialization, listing and invalid calls. The smoke test avoids invoking registered tools. Examples can invoke them.
- `brainstorm apply --strict --mcp-test --json` reads the normal batch format, runs examples and the smoke test, and restores edited sources on failure. A successful batch prints one JSON summary.
- `brainstorm mcp call` exercises the generated handler with a JSON object and returns its JSON-RPC envelope. Omit the object for zero arguments.
- `brainstorm mcp bench --release` times 1,000 in-process list requests and reports the byte size of one response and an estimate of one token per four bytes. It excludes process startup, gateway overhead and model-specific tokenization.

The SDK handles newline-delimited JSON-RPC 2.0 over stdio with a 1 MiB request limit. It supports the 2025-11-25 initialize flow and 2026-07-28 discovery with the per-request protocol version in `_meta`. Tool schemas use the default JSON Schema 2020-12 dialect. Each successful call returns text and a typed `structuredContent.value` matching the generated output schema.

For repository contributors, `python tests/mcp.py dist/brainstorm.exe` runs the offline CLI and live-pipe tests against the local runtime and SDK.

## End-to-end benchmark

Run `python tests/bench_mcp.py dist/brainstorm.exe --tokens` from the repository root with a release compiler. Omit `--tokens` to run without the optional Python package `tiktoken`. The benchmark uses temporary projects and the repository's SDK and runtime.

Windows 11 x64, release compiler built from 70c40d8, default one-tool project. All times are milliseconds. The p95 uses nearest rank, so the five-sample rows report the slowest run in that column.

| Operation | Samples | Median | p95 |
| --- | ---: | ---: | ---: |
| Initialize project | 5 | 40.28 | 49.22 |
| First MCP test including compilation | 5 | 1466.20 | 1486.39 |
| Release build after test | 5 | 525.83 | 580.59 |
| Cached MCP test | 20 | 139.06 | 148.71 |
| Cached CLI call | 20 | 75.58 | 86.44 |
| Launch release server through first list reply | 20 | 11.27 | 117.27 |
| First call after list | 20 | 0.123 | 0.227 |
| Warm list over stdio | 1000 | 0.037 | 0.085 |
| Warm add call over stdio | 1000 | 0.042 | 0.101 |

Each fresh project starts without project artifacts. The machine's runtime object cache and OS caches remain available. The startup samples launch the same 230,912-byte executable in new processes. Warm measurements alternate list and add in one live session. Timings include pipe I/O through the newline and exclude client JSON decoding. The add tool performs no external I/O.

The full 2026-07-28 JSON-RPC list reply measured 431 bytes (110 `o200k_base` tokens). The reply for adding 2 and 3 measured 146 bytes (43 tokens). Counts exclude the newline, request, gateway and client formatting. Keep the executable running for repeated calls to avoid paying CLI startup and build checks each time.
