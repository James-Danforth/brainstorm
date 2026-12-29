# Brainstorm Workflow Examples

## 1. Map-First Architecture Sketch (15+ Modules)

Pipe a map sketch to `brainstorm --project <dir> map --apply --json`. Brainstorm checks cycles, purity, capabilities, and types, then generates `todo()` stubs you fill via `=== put file::sym ===`:

```text
core/types.bs
  pub type User { id: int, name: str }

core/repo.bs -> core.types
  pub fn format_user(u: User) -> str

boundaries/main.bs allow { Cli } -> core.types, core.repo
  pub fn main() -> int
```

## 2. Live HTTP Server (`std.web` + `std.db` + `Net`)

```brainstorm
// brainstorm.toml:
// [capabilities]
// cli = true
// net = ["127.0.0.1:8080"]

// boundaries/main.bs
boundary allow { Cli, Net }
use std.web.http.{parse_http_request, format_http_response, ok_json, err_json}
use std.db.types.db_new
use std.db.sql.exec_sql

pub fn main() -> int {
  let mut st = exec_sql(db_new(), "CREATE TABLE items (id, title)").state
  st = exec_sql(st, "INSERT INTO items VALUES (1, 'hello')").state
  let srv = match Net.listen(8080) {
    Result.Ok(fd) => fd,
    Result.Err(e) => { Cli.print("listen error: {e}"); return 1 }
  }
  Cli.print("Listening on http://127.0.0.1:8080")
  while true {
    let client = match Net.accept(srv) {
      Result.Ok(c) => c,
      Result.Err(_) => { continue }
    }
    let raw = match Net.read(client, 8192) {
      Result.Ok(s) => s,
      Result.Err(_) => ""
    }
    let req = parse_http_request(raw)
    let resp = if req.path == "/items" {
      let res = exec_sql(st, "SELECT * FROM items LIMIT 10")
      ok_json("{\"rows\":{res.rows.len()}}")
    } else {
      err_json(404, "not found")
    }
    let _ = Net.write(client, format_http_response(resp))
    Net.close(client)
  }
  0
}
```

## 3. Native C-ABI Library (`build --lib`)

Export `pub fn` symbols from `core/` for C, Rust, or Python `ctypes` consumers:

```powershell
brainstorm --project mylib build --release --lib
# Produces dist/mylib.dll (or .so / .dylib) + dist/mylib.h
```
