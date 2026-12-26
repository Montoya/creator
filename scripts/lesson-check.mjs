import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {readFileSync,writeFileSync} from 'node:fs'
import {arrowHead,drawArrow} from '../src/lesson-arrow.js'
import {table} from '../src/lettering.js'

const {scenes}=JSON.parse(readFileSync('public/art/trainer/scenes.json'))
const arrows=Object.values(scenes).flat().filter(n=>n.kind===0)
assert.equal(arrows.length,102)
const coords=Buffer.alloc(arrows.length*56)
const rasters=[]
for(const [i,n] of arrows.entries()){
 const [,,width,height]=n.box
 const coords32=[width,height,...n.line,...arrowHead(n.line,n.tip)]
 coords32.forEach((v,j)=>coords.writeInt32LE(v,i*56+j*4))
 const plane=Buffer.alloc(width*height)
 const context={
  fillRect(x,y,w,h){
   const ink=this.fillStyle===n.colour?1:2
   for(let v=y;v<y+h;v++)for(let u=x;u<x+w;u++){
    if(u>=0&&v>=0&&u<width&&v<height)plane[v*width+u]=ink
   }
  }
 }
 drawArrow({getContext:()=>context},n)
 rasters.push(plane)
}
if(process.argv.includes('--export'))writeFileSync('analysis/windows/arrows.dat',coords)
const pixels=Buffer.concat(rasters)
const hash=buf=>createHash('sha256').update(buf).digest('hex')
// Compare the exact sequence of GDI inputs before comparing the
// resulting clipped masks to scripts/arrow-reference.c.
assert.equal(hash(coords),'2ce82ea6325080b487aa649fedb4cd65e78740de0dabebd03e8cdb4c512f0e4c')
if(process.argv.includes('--guest'))assert.ok(pixels.equals(readFileSync('analysis/windows/arrows.bin')))
assert.equal(hash(pixels),'b8f8413f7f5664575b7a239c4c641d99ccb3c93c866b4111569237fa8ee10561')
console.log('Trainer pens matched GDI',arrows.length,'arrows',pixels.length,'pixels')

// TextOutA with a transparent background, from font-reference.c.
const digest=createHash('sha256')
for(const ink of [0,48,153,255,128,49,156,131]){
 const colours=table(ink)
 for(let bg=0;bg<256;bg++){
  digest.update(Buffer.from(Array.from({length:16},(_,i)=>colours[i*256+bg])))
 }
}
assert.equal(digest.digest('hex'),'7ed90e07b45473f70f19771fc11c77b88fe89bdaa5f6e816811bd282b169e238')
console.log('Trainer and prompt colour blending matched 32768 GDI samples')

// The short button highlights in the DBD send a timed Show. An
// additional click while the picture is visible must not extend it.
globalThis.document={querySelector:()=>null}
const {Trainer}=await import('../src/trainer.js')
const t=new Trainer({},[])
let timed=0
for(const nodes of Object.values(scenes)){
 for(const node of nodes){
  for(const commands of Object.values(node.events||{})){
   for(const cmd of commands){
    if(cmd.length!==3)continue
    const [code,name,ms]=cmd
    assert.deepEqual([code,ms],[143,100])
    const key=name.toLowerCase()
    const target=nodes.find(obj=>obj.name.toLowerCase()===key)
    assert(target.hidden)
    const item={...target,visible:false}
    t.items=new Map([[key,item]])
    const tasks=[]
    t.later=(delay,fn)=>tasks.push({delay,fn})
    t.run([cmd])
    assert(item.visible)
    t.run([cmd])
    assert.equal(tasks.length,1)
    assert.equal(tasks[0].delay,100)
    tasks.shift().fn()
    assert(!item.visible)
    assert.equal(tasks.length,0)
    timed++
   }
  }
 }
}
assert.equal(timed,29)
console.log('Trainer restored',timed,'timed highlights after 100 ms')
