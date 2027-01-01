"""Run python tests/bench_mcp.py dist/brainstorm.exe [--tokens]."""
import argparse
import json
import math
import os
from pathlib import Path
import platform
import statistics
import subprocess
import tempfile
import threading
from time import perf_counter_ns

root = Path(__file__).resolve().parents[1]
env = dict(os.environ, BS_RUNTIME_DIR=str(root / "runtime"), BS_STDLIB_DIR=str(root / "stdlib"))
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("compiler", type=Path)
parser.add_argument("--tokens", action="store_true", help="count o200k_base tokens with tiktoken")
opts = parser.parse_args()
if not __debug__:
    parser.error("Run without -O so benchmark assertions are enabled")
compiler = opts.compiler.resolve(strict=True)
samples = {}
frames = {}


def record(key, start):
    samples.setdefault(key, []).append((perf_counter_ns() - start) / 1e6)


def cli(label, *args):
    start = perf_counter_ns()
    result = subprocess.run([compiler, *args], cwd=work, env=env, check=True,
                            stdout=subprocess.PIPE, timeout=90)
    record(label, start)
    return result.stdout


def frame(method, **params):
    params["_meta"] = {"io.modelcontextprotocol/protocolVersion": "2026-07-28"}
    request = dict(jsonrpc="2.0", id=1, method=method, params=params)
    return (json.dumps(request, separators=(",", ":")) + "\n").encode()


listing = frame("tools/list")
call = frame("tools/call", name="add", arguments={"a": 2, "b": 3})


def session(exe, warm):
    start = perf_counter_ns()
    with subprocess.Popen([exe], cwd=work, env=env, stdin=subprocess.PIPE,
                          stdout=subprocess.PIPE) as proc:
        timer = threading.Timer(30, proc.kill)
        timer.start()
        try:
            def exchange(key, request, since):
                proc.stdin.write(request)
                proc.stdin.flush()
                reply = proc.stdout.readline()
                record(key, since)
                result = json.loads(reply)["result"]
                assert result["resultType"] == "complete"
                if request == listing:
                    assert [t["name"] for t in result["tools"]] == ["add"]
                    frames["list"] = reply.strip()
                else:
                    assert result["structuredContent"]["value"] == 5
                    frames["call"] = reply.strip()

            exchange("spawn_to_list", listing, start)
            exchange("first_call_after_list", call, perf_counter_ns())
            if warm:
                for _ in range(1000):
                    exchange("warm_list", listing, perf_counter_ns())
                    exchange("warm_call", call, perf_counter_ns())
            proc.stdin.close()
            assert proc.wait(timeout=5) == 0
        finally:
            timer.cancel()


with tempfile.TemporaryDirectory() as work:
    for i in range(5):
        name = f"demo{i}"
        cli("init", "init", name, "--mcp")
        project = ("--project", name)
        assert json.loads(cli("first_test", *project, "mcp", "test"))["tools"] == 1
        cli("release_build", *project, "build", "--release")
    exe = Path(work) / name / "dist" / (name + ".exe")
    for i in range(20):
        assert json.loads(cli("cached_test", *project, "mcp", "test"))["ok"]
        result = cli("cached_cli_call", *project, "mcp", "call", "add", '{"a":2,"b":3}')
        assert json.loads(result)["result"]["structuredContent"]["value"] == 5
        session(exe, warm=i == 19)
    print(platform.platform(), platform.machine(), exe.stat().st_size, "binary bytes")

for key, times in samples.items():
    p95 = sorted(times)[math.ceil(0.95 * len(times)) - 1]
    print(f"{key:23} n={len(times):4} median={statistics.median(times):.4f} ms p95={p95:.4f} ms")
if opts.tokens:
    import tiktoken
    encoder = tiktoken.get_encoding("o200k_base")
for key, data in frames.items():
    print(key, len(data), "bytes")
    if opts.tokens:
        print(key, len(encoder.encode_ordinary(data.decode())), "o200k_base tokens")
