# Benchmarking and Pipeline Automation with Wave

The [Wave configuration](../.github/wave/wave.yaml) runs from the Brainstorm repository root (auto-discovered by Wave). Use Wave (`v0.1.2+`) with Brainstorm and Clang on `PATH`.

## Pipeline (Incremental DAG)

```sh
wave plan
wave run
wave run --target stdlib-yaml
wave affected --changed core/lexer.bs,stdlib/yaml/core/parser.bs
wave graph --mermaid
```

Wave runs `compiler-check` first, then executes `compiler-test`, the 17 `stdlib-*` test suites, and both runtime smoke tests in parallel waves with SHA-256 Merkle caching.

## Benchmarks

```sh
wave bench list
wave bench --advisory
wave bench lexer
wave bench parser
wave bench history --target lexer
```

The `compiler-check` case measures an installed CLI checking this checkout with normal cache behavior, while `compiler-check-cold` clears `.brainstorm/check.cache` and `.brainstorm/check.fp` before each sample. To measure compiler changes, build this checkout in release mode and put its `dist` directory first on `PATH`. The `lexer` and `parser` cases compile the current lexer and full parser into release harnesses and benchmark them against `core/full_parser.bs`. Changes to fixture contents start a new comparison series.

Wave prints the median and change from the last matching run. Positive means slower. The ignored .wave/benchmarks/history.jsonl file retains raw samples. Restore it before the run and archive it afterward to preserve history across CI jobs. Keep separate histories for different machines and toolchains. Timings are advisory.

Wave owns benchmark presets, statistics, history and performance gates. Brainstorm supplies the compiler and the workloads defined in this repository.

The [BSC benchmark](../stdlib/bsc/bench/README.md) remains available for multi-argument workloads and round-trip validation.
