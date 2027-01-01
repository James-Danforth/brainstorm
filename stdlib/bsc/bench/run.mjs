import {execFileSync} from 'node:child_process'
import {readFileSync,writeFileSync,readdirSync,mkdirSync} from 'node:fs'
import {resolve} from 'node:path'
import {fileURLToPath} from 'node:url'
import {zstdCompressSync,zstdDecompressSync,constants} from 'node:zlib'
import assert from 'node:assert/strict'
process.chdir(fileURLToPath(new URL('../../../',import.meta.url)))
const run=(exe,args,opts={})=>execFileSync(exe,args,{encoding:'utf8',windowsHide:true,...opts}).trim()
const target=process.argv[2]||'working'
const dir=resolve('.brainstorm/perf-'+target.replace(/[^\w.-]/g,'_'))
mkdirSync(dir,{recursive:true})
const read=path=>target==='working'?readFileSync(path,'utf8'):run('git',['show',target+':'+path])
const batch=[]
for(const f of readdirSync('stdlib/bsc/core').filter(x=>x.endsWith('.bs'))) {
  batch.push('=== file core/'+f+' ===',read('stdlib/bsc/core/'+f))
}
batch.push('=== file core/bsc_index.bs ===',read('core/bsc_index.bs'),'=== file boundaries/main.bs ===',readFileSync('stdlib/bsc/bench/main.bs.in','utf8'))
const src=readFileSync('stdlib/bsc/brainstorm.toml','utf8').replace('compression','perf').replace('cli = true','cli = true\nclock = true')
const input=['=== file brainstorm.toml ===',src,...batch].join('\n')
run('brainstorm',['apply','--strict'],{input,cwd:dir})
run('brainstorm',['build','--release'],{cwd:dir})
const text=Array.from({length:1200},(_,i)=>'HTTP content type '+i+' describes the response for resource '+((i*31)%157)+' with protocol version '+(i%3)+'.').join('\n')
const docs=[['page.json',JSON.stringify({title:'Protocol notes',md:text})],['page.txt',text],['reference.md',readFileSync('docs/stdlib.md','utf8').replaceAll('\r\n','\n').trimEnd()]]
for(const [name,body] of docs) {
  const path=resolve(dir,name)
  writeFileSync(path,body)
  const raw=Buffer.from(body)
  for(let i=0;i<3;i++) console.log(target,name,run(resolve(dir,'dist/perf.exe'),[path,name,'3'],{cwd:dir}))
  writeFileSync(resolve(dir,name+'.bsc'),readFileSync(resolve(dir,'out.bsc')))
  for(const level of [1,3]){
    const options={params:{[constants.ZSTD_c_compressionLevel]:level}}
    let blob,roundtrip
    const t=performance.now()
    for(let i=0;i<100;i++) blob=zstdCompressSync(raw,options)
    const u=performance.now()
    for(let i=0;i<100;i++) roundtrip=zstdDecompressSync(blob)
    const v=performance.now()
    assert.deepEqual(roundtrip,raw)
    console.log('zstd',level,blob.length,(u-t)/100,(v-u)/100)
  }
}
