"""Black-box CLI and live stdio tests. Run with python tests/mcp.py <compiler>."""
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import threading

ROOT = Path(__file__).resolve().parents[1]
COMPILER = Path(sys.argv[1]).resolve()
ENV = dict(os.environ, BS_RUNTIME_DIR=str(ROOT / "runtime"), BS_STDLIB_DIR=str(ROOT / "stdlib"))
META = {"_meta": {"io.modelcontextprotocol/protocolVersion": "2026-07-28"}}


def cli(*args, data=None, ok=True):
    result = subprocess.run([COMPILER, *args], cwd=work, env=ENV, input=data,
                            text=True, capture_output=True, timeout=90)
    assert (result.returncode == 0) == ok, (args, result.stdout, result.stderr)
    return result.stdout


def live(command):
    proc = subprocess.Popen(command, cwd=work, env=ENV, stdin=subprocess.PIPE,
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True,
                            encoding="utf-8")
    timer = threading.Timer(45, proc.kill)
    timer.start()
    try:
        def send(line):
            proc.stdin.write(line + "\n")
            proc.stdin.flush()

        def rpc(method, **params):
            send(json.dumps(dict(jsonrpc="2.0", method=method, id="a:b", params=params)))
            reply = json.loads(proc.stdout.readline())
            assert reply["id"] == "a:b"
            return reply

        send("{")
        assert json.loads(proc.stdout.readline())["error"]["code"] == -32700
        assert rpc("initialize")["result"]["protocolVersion"] == "2025-11-25"
        send('{"jsonrpc":"2.0","method":"notifications/initialized"}')
        assert "resultType" not in rpc("tools/list")["result"]
        assert len(rpc("server/discover", **META)["result"]["supportedVersions"]) == 2
        assert rpc("tools/list", **META)["result"]["resultType"] == "complete"
        for args in ({}, {"a": True, "b": 2}, {"a": 1.5, "b": 2},
                     {"a": 2**63, "b": 2}, {"a": 1, "b": 2, "extra": 0}):
            assert rpc("tools/call", name="add", arguments=args)["error"]["code"] == -32602
        assert rpc("tools/call", name="helper")["error"]["code"] == -32602
        assert rpc("missing")["error"]["code"] == -32601
        value = 'quote " \\ \n and \U0001f680'
        reply = rpc("tools/call", name="echo", arguments={"s": value}, **META)["result"]
        assert reply["resultType"] == "complete" and reply["structuredContent"]["value"] == value
        assert rpc("tools/call", name="invert", arguments={"b": True})["result"]["structuredContent"]["value"] is False
        assert rpc("tools/call", name="status")["result"]["content"][0]["text"] == "ok"
        proc.stdin.close()
        assert proc.wait(timeout=10) == 0
        assert proc.stdout.read() == ""
        assert "diagnostic" in proc.stderr.read()
    finally:
        timer.cancel()
        if proc.poll() is None:
            proc.kill()
            proc.wait()


with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    cli("init", "demo", "--mcp")
    cli("init", "demo", "--mcp", ok=False)
    project = ("--project", "demo")
    mcp = (*project, "mcp")
    assert json.loads(cli(*mcp, "test"))["tools"] == 1
    assert json.loads(cli(*mcp, "call", "add", '{"a":2,"b":3}'))["result"]["structuredContent"] == {"value": 5}
    assert json.loads(cli(*mcp, "call", "add", "{}", ok=False))["error"]["code"] == -32602
    batch = r"""=== file core/extra.bs ===
@tool("Echo \"{s}\"")
pub fn echo(s: str) -> str { s }

@tool("Invert")
pub fn invert(b: bool) -> bool { !b }

pub fn helper() -> int { 1 }
=== file boundaries/status.bs ===
boundary allow { Cli }
@tool("Read status")
pub fn status() -> str {
  Cli.print("diagnostic")
  "ok"
}
"""
    apply = (*project, "apply", "--strict", "--mcp-test", "--json")
    assert json.loads(cli(*apply, data=batch))["tools"] == 4
    tools = {t["name"]: t for t in json.loads(cli(*mcp, "list"))["result"]["tools"]}
    assert set(tools) == {"add", "echo", "invert", "status"}
    assert tools["echo"]["description"] == 'Echo "{s}"'
    assert tools["add"]["inputSchema"]["required"] == ["a", "b"]
    assert tools["invert"]["outputSchema"]["properties"]["value"]["type"] == "boolean"
    assert "annotations" not in tools["status"]
    assert json.loads(cli(*mcp, "bench"))["list_calls"] == 1000
    for bad in ('@tool("bad")\npub fn oops(x: List<int>) -> int { 1 }',
                '@tool("bad")\nfn private() -> int { 1 }',
                '@tool("bad")\npub fn add() -> int { 1 }',
                'pub fn wrong() -> int { 1 }\nexample wrong {\n  given () -> 2\n}'):
        cli(*apply, data="=== file core/extra.bs ===\n" + bad + "\n", ok=False)
        assert "pub fn echo" in (work / "demo/core/extra.bs").read_text()
    assert json.loads(cli(*mcp, "call", "status"))["result"]["structuredContent"] == {"value": "ok"}
    live([COMPILER, *mcp, "serve"])
    cli(*project, "build", "--release")
    live([work / "demo/dist/demo.exe"])
    print("MCP CLI, schemas, rollback and live stdio passed")
