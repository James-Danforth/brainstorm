# BSC5 and Brainstorm index benchmark

Run from the Brainstorm repository with the native Brainstorm compiler and Node 22.22 or later.

```powershell
node stdlib/bsc/bench/run.mjs 56ff9a8
node stdlib/bsc/bench/run.mjs working
```

The driver compiles the selected BSC and CLI index sources into an isolated release harness under .brainstorm. Both runs use identical generated protocol text, its single-line JSON encoding and the current docs/stdlib.md with normalized line endings. The harness verifies lossless archive and package round trips.

## Windows x64 results

Median milliseconds per document across three runs of three cycles. BSC includes tokenization, building searchable postings, checksumming and serialization. Zstd uses Node's native synchronous API at level 3, averaging 100 calls. It produces an unindexed compressed stream. Timings exclude disk I/O and process startup.

| Input | Previous encode | New encode | Zstd encode | New decode | Zstd decode | New bytes | Zstd bytes |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| JSON, 104882 bytes | 10.33 | 5.33 | 0.37 | 0.67 | 0.40 | 5639 | 5633 |
| Text, 103649 bytes | 171.33 | 24.67 | 0.36 | 2.33 | 0.28 | 13669 | 5603 |
| Markdown, 15183 bytes | 106.33 | 9.00 | 0.22 | 1.67 | 0.14 | 15644 | 6817 |

The short Markdown example grows when the index is included. BSC timings use a millisecond clock, so very short measurements are approximate. The two synthetic inputs are highly repetitive. These measurements do not predict general-purpose performance.

## Search

Median milliseconds for 50 in-memory queries over the same archive or CLI index. Each workload repeats five queries ten times without result caching. BSC and CLI workloads differ and should be compared only against their respective baselines.

| Input | BSC before | BSC after | CLI before | CLI after |
| --- | ---: | ---: | ---: | ---: |
| JSON | 7 | 5 | 24 | 8 |
| Text | 39 | 13 | 90 | 33 |
| Markdown | 15 | 9 | 20 | 8 |

Aggregate hit counts were unchanged for all six workloads. The JSON input has a single line and the entire Markdown field is a single JSON token. The package byte codec uses a separate format. Its measured outputs shrank from 12111 to 11804, 12069 to 11774 and 10432 to 10253 bytes respectively.
