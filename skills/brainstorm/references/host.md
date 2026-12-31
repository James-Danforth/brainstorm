# Brainstorm Host APIs

Require `boundary allow { ... }` in the module and matching `[capabilities]` in `brainstorm.toml`:

```text
Cli:      Cli.print(s) .arg(i)->Option<str> .args()->List<str> .read_stdin()->str
Clock:    Clock.now_unix()->int .now_ms()->int
Env:      Env.get(k)->Option<str> | Env.version()->str (pure compile-time constant; no Env cap needed)
Fs:       Fs.read_text(p)->Result<str, str> .read_bytes(p)->Result<Bytes, str>
          Fs.list_dir(p)->Result<List<str>, str>
          Fs.mmap(p)->Result<Mmap, str> (zero-copy read-only OS memory map)
          Fs.write_text/.append_text/.write_bytes(p, v)->Result<Unit, str>
          Fs.mkdir/.remove(p)->Result<Unit, str> | Fs.exists/.is_dir(p)->bool
Http:     Http.get(url)->Result<str, str> | Http.post_json(url, body)->Result<str, str>
          Http.request(method, url, headers: Map<str, str>, body)->Result<str, str>
Net:      Net.listen(port)/.listen_addr(host, port)/.accept(fd)->Result<int, str>
          Net.connect(host, port)->Result<int, str> | Net.serve(server_fd, handler_fn)->int
          Net.read(fd, n)->Result<str, str> .write(fd, s)->Result<Unit, str>
          Net.read_bytes(fd, n)->Result<Bytes, str> .write_bytes(fd, b: Bytes)->Result<Unit, str>
          Net.close(fd)
Proc:     Proc.exec(cmd: str, args: List<str>)->Result<str, str>
          Proc.exec_batch(cmd: str, arg_lists: List<List<str>>)->Result<str, str>
```

See [cli.md](cli.md) for matching manifest allowlists. `Cli.arg(0)` is the first user argument.

For C interop, use `boundary allow { Ffi }`, set `ffi = true` in `[capabilities]`, and declare imports with `extern "C" fn symbol(...)`. See `runtime/ffi_smoke/boundaries/main.bs` in the compiler checkout for `RawPtr` examples. For exporting a C ABI, see [examples.md](examples.md).
