# Shared standard library sources

Build the maintainer tool from the Brainstorm repository root with
`brainstorm --project runtime/stdlib_sync build --release`. Run
`runtime/stdlib_sync/dist/stdlib_sync` to check the generated regions.
Add `--write` to refresh them and run the strict tests for each affected package.
On Windows the binary has the `.exe` extension.

The crypto package owns ChaCha20 and byte comparison. Media owns the little-endian
readers and writers. TLS and BSC include generated private copies because the
compiler loads entire standard library packages and does not resolve transitive
standard library imports. This keeps standalone builds independent.
