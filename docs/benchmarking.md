# Benchmarking Brainstorm with Wave

The [benchmark definitions](../wave.yaml) run from the Brainstorm repository root. Use the updated Wave binary and have Brainstorm and Clang on PATH.

```sh
wave bench list
wave bench
wave bench lexer
wave bench history --target lexer
```

The compiler-check case measures an installed CLI checking this checkout, including startup and normal cache behavior. To measure compiler changes, build this checkout in release mode and put its dist directory first on PATH. The lexer case compiles the current lexer and its token module into a release harness. It repeatedly calls count_tokens on core/full_parser.bs. Changes to fixture contents start a new comparison series.

Wave prints the median and change from the last matching run. Positive means slower. The ignored .wave/benchmarks/history.jsonl file retains raw samples. Restore it before the run and archive it afterward to preserve history across CI jobs. Keep separate histories for different machines and toolchains. Timings are advisory.

## Library

The compiler recognizes std.bench in this checkout. Install the matching stdlib or set BS_STDLIB_DIR to the absolute stdlib directory when building external consumers.

```bs
use std.bench.metrics.{bench_plan, bench_median, bench_delta}
```

- bench_plan(name) returns a Result with warmup and sample counts for quick, standard, micro or expensive.
- bench_median(values) accepts nonnegative integer durations in a common unit. It rounds down for even counts and returns zero for an empty list.
- bench_delta(previous, current) formats a signed percentage to tenths or returns "no baseline" for a nonpositive previous value.

The [library](../stdlib/bench/core/metrics.bs) is pure. Wave handles timing, subprocesses and persistence. Wave v0.1.1 bundled its own copy of the helpers for compatibility with older compilers. Brainstorm v0.1.11 and later support importing them directly.

The [BSC benchmark](../stdlib/bsc/bench/README.md) remains available for multi-argument workloads and round-trip validation.
