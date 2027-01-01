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
