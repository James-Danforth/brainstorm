// LSP stdio smoke test. Usage: node lsp_test.js <brainstorm-binary> <project-dir>
const { spawnSync } = require('child_process');
const fs = require('fs');
const path = require('path');
const bin = process.argv[2];
const proj = process.argv[3];
const src = fs.readFileSync(path.join(proj, 'core/tools.bs'), 'utf8');
const frame = o => { const s = JSON.stringify(o); return 'Content-Length: ' + Buffer.byteLength(s) + '\r\n\r\n' + s; };
const uri = 'file:///core/tools.bs';
const input = [
  frame({ jsonrpc: '2.0', id: 1, method: 'initialize', params: {} }),
  frame({ jsonrpc: '2.0', method: 'textDocument/didOpen', params: { textDocument: { uri, languageId: 'brainstorm', version: 1, text: src } } }),
  frame({ jsonrpc: '2.0', id: 2, method: 'textDocument/hover', params: { textDocument: { uri }, position: { line: 5, character: 10 } } }),
  frame({ jsonrpc: '2.0', id: 3, method: 'textDocument/definition', params: { textDocument: { uri }, position: { line: 5, character: 10 } } }),
  frame({ jsonrpc: '2.0', id: 4, method: 'textDocument/documentSymbol', params: { textDocument: { uri } } }),
  frame({ jsonrpc: '2.0', id: 5, method: 'shutdown', params: {} }),
  frame({ jsonrpc: '2.0', method: 'exit', params: {} }),
].join('');
const r = spawnSync(bin, ['--project', proj, 'lsp'], { input, encoding: 'utf8' });
if (r.status !== 0) { console.error('LSP exit', r.status, r.stderr); process.exit(1); }
const out = r.stdout;
for (const tok of ['brainstorm-lsp', 'publishDiagnostics', 'Adder', 'Multiplier', '"id":5']) {
  if (!out.includes(tok)) { console.error('MISSING:', tok, '\n', out); process.exit(1); }
}
console.log('LSP OK: initialize + diagnostics + hover + definition + documentSymbol + shutdown');
