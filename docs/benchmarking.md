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

Wave owns benchmark presets, statistics, history and performance gates. Brainstorm supplies the compiler and the workloads defined in this repository.

The [BSC benchmark](../stdlib/bsc/bench/README.md) remains available for multi-argument workloads and round-trip validation.
