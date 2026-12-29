# Compression & Compressed-Space Search Engine (`compression`)

A modular, domain-specialized compression engine and compressed-space search index written 100% in **Brainstorm** (native LLVM).

## 1. Architecture Overview

Instead of applying a single generic byte-level algorithm to every file type, `compression` separates the **base compression & indexing engine** from **pluggable domain ingest modules**:

```text
Input File ──► Domain Router (core/router.bs)
                  ├── text / code  ──► core/ingest_text.bs  (freq-sorted token dict + indent-preserving encoding)
                  ├── json / jsonl ──► core/ingest_json.bs  (key schema extraction + value dict)
                  ├── csv / tsv    ──► core/ingest_csv.bs   (columnar transpose + numeric delta + categorical RLE)
                  └── log          ──► core/ingest_log.bs   (timestamp delta + level/template interning + RLE)
                                              │
                                              ▼
                       Base Engine & Container (core/codec.bs + core/container.bs)
                         • Frequency-ranked shared dictionary (token -> compact base-36 ID)
                         • Run-Length Encoding (RLE) & Delta Encoding primitives
                         • Chunked .bsc container with inverted posting index (token_id -> chunk_ids)
                         • SHA-256 integrity verification on roundtrip
                                              │
                                              ▼
                       Compressed-Space Search (core/search.bs)
                         • Looks up query terms in the compact dictionary (no full decompression)
                         • Intersects inverted posting lists in compressed space
                         • Decompresses ONLY the matching chunks to return exact hits
```

## 2. Module Layout

| Module | Purity | Responsibility |
| :--- | :--- | :--- |
| `core/types.bs` | Pure | `Domain`, `DictTable`, `CompressedChunk`, `BscArchive`, `SearchHit`, `SearchResult` |
| `core/codec.bs` | Pure | Base-36 IDs, frequency-sorted dictionary builder, RLE encode/decode, Delta encode/decode, escaping |
| `core/router.bs` | Pure | File extension + content sniffer routing to `Text`, `Json`, `Csv`, or `Log` |
| `core/ingest_text.bs` | Pure | Identifier/word tokenizer + lossless text/code chunk compressor & decompressor |
| `core/ingest_json.bs` | Pure | JSON/JSONL key-schema extraction + compact value-tuple encoder & decoder |
| `core/ingest_csv.bs` | Pure | Columnar transpose + per-column Delta (numeric) or Dict+RLE (categorical) encoder & decoder |
| `core/ingest_log.bs` | Pure | Timestamp delta + level/message dictionary + RLE burst encoder & decoder |
| `core/container.bs` | Pure | `.bsc` v1 serialization/deserialization, chunking, inverted posting index, SHA-256 verification |
| `core/search.bs` | Pure | Compressed-space dictionary lookup, prefix/substring token match, posting intersection, selective chunk decode |
| `boundaries/main.bs` | Boundary (`Fs`, `Cli`) | CLI commands: `compress`, `decompress`, `search`, `inspect`, `demo` |

## 3. `.bsc` v1 Archive Format

Each `.bsc` file is a self-describing, chunked, searchable container:

1. **Header:**
   - Magic: `BSC1`
   - `domain`: `text` | `json` | `csv` | `log`
   - `raw_len`: original byte length
   - `sha256`: SHA-256 of the original uncompressed payload
   - `chunk_count`: number of independently compressed chunks
2. **Dictionary Section (`DICT`):**
   - Frequency-sorted unique tokens (index `0` = most frequent -> shortest base-36 ID `0`).
   - Serves **both** as the decompression dictionary and as the compressed-space search vocabulary.
3. **Inverted Posting Index (`INDEX`):**
   - Maps `token_id -> comma-separated chunk_ids` where that token appears.
   - Enables $O(1)$ exact term lookup and $O(|D|)$ prefix/substring lookup across the compressed archive without decompressing chunks.
4. **Chunks Section (`CHUNKS`):**
   - Each chunk is independently encoded by its domain codec (`ingest_text`, `ingest_json`, `ingest_csv`, `ingest_log`), allowing selective decompression of only matching chunks during search.

## 4. Compressed-Space Search Algorithm

Given a query (single term or multi-term space-separated `AND` query):
1. **Dictionary Lookup (zero chunk decompression):**
   - Exact match (`dict.get(term)`) resolves in $O(1)$ to a `token_id`.
   - Substring / case-insensitive fallback scans only the compact dictionary entries to collect matching `token_id`s.
2. **Posting List Intersection (compressed space):**
   - Retrieves `chunk_ids` from the inverted index for each query term and computes their intersection.
   - Non-matching chunks are **never decompressed**.
3. **Selective Decoding:**
   - Only matching chunks are decoded by the archive's domain module to extract exact matching lines/records and report `chunks_scanned` vs `chunks_skipped`.

## 5. CLI Interface

```text
compression compress <input_file> <output.bsc>
compression decompress <archive.bsc> <output_file>
compression search <archive.bsc> <query>
compression inspect <archive.bsc>
compression demo
```

## 6. Capabilities (`brainstorm.toml`)
- `cli = true`
- `fs.read = ["**"]`
- `fs.write = ["**"]`
- All compression, indexing, and search logic lives in 100% pure `core/` modules with co-located `example` tests.
