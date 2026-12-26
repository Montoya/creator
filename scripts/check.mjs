import {backupCheck} from './backup-check.mjs'
import {bitmapCheck} from './bitmap-check.mjs'
import {detailCheck} from './detail-check.mjs'
import {audioCheck} from './audio-check.mjs'
import {GraphicsMode,setArena,userSounds} from '../src/system.js'
import {largeLayout} from '../src/display.js'
import fs from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,world,make,spec} from '../src/data.js'
import {geometryFor,palettePixels} from '../src/geometry.js'
import assert from 'node:assert/strict'
install(JSON.parse(gunzipSync(fs.readFileSync('public/art/library.bin'))))
audioCheck()
{
 const arena=setArena(lib.systems[953])
 assert.deepEqual(['Minimum X','Minimum Z','Maximum X','Maximum Z'].map(k=>arena[k]),[1987850,1995850,2024150,2032150])
 assert.deepEqual(lib.arena,arena)
 assert.equal(arena.Gap,10000)
 assert.deepEqual([...userSounds('')],[])
 const expected=[1,2,3,4,5].map(n=>[n,{file:n+'.WAV',effect:'P400'+(n-1)}])
 assert.deepEqual([...userSounds()],expected)
 assert.deepEqual([...userSounds('different folder/')],expected)
 const mode=new GraphicsMode(true)
 assert.equal(mode.index,1)
 assert.equal(mode.set(false),false)
 assert.equal(mode.set(true),true)
 const modes=[null,['Other','DirectDraw'],['Enhanced','Direct3D HAL']]
 const device=new GraphicsMode(false,modes)
 assert.equal(device.index,0)
 assert.equal(device.set(true),true)
 assert.equal(device.index,2)
 assert.equal(device.set(false),false)
 assert.equal(device.index,0)
 const missing=new GraphicsMode(true,modes.slice(0,2))
 assert.equal(missing.hardware,false)
 assert.equal(missing.properties.graphicmode,2)
 const failed=new GraphicsMode(false,modes,()=>0)
 assert.equal(failed.set(true),false)
 assert.equal(failed.properties.graphicmode,2)
 console.log('Original world limits, sound slots and graphics mode changes verified')
}
for(const [width,height,expected]of [[800,600,false],[1023,768,false],[1024,767,false],[1536,720,false],[1024,768,true],[1920,1080,true]]){
 assert.equal(largeLayout(width,height),expected)
 assert.equal(largeLayout(width,height,'800'),false)
 assert.equal(largeLayout(width,height,'1024'),true)
}
{
 const {bitmapSizes,help:{topics,font,points,color}}=JSON.parse(fs.readFileSync('public/art/timers.json'))
 assert.equal(Object.keys(bitmapSizes).length,727)
 for(const [name,size]of Object.entries(bitmapSizes)){
  const png=fs.readFileSync('public/art/'+name+'.png')
  assert.deepEqual(size,[png.readUInt32BE(16),png.readUInt32BE(20)],name)
 }
 console.log('All 727 bitmap dimensions matched the exported pictures')
 assert.deepEqual([font,points,color],['HoratioDMed',14,'#000080'])
 const help=fs.readdirSync('public/art/audio').filter(name=>/^10[01]\d\d\.wav$/.test(name)).map(name=>name.slice(0,5)).sort()
 assert.equal(help.length,101)
 assert.deepEqual(Object.keys(topics),help)
 for(const id of help)assert(topics[id]&&!/[\x00-\x09\x0b-\x1f\ufffd]/.test(topics[id]))
 console.log('All 101 WinHelp topics matched their spoken clips')
}
bitmapCheck()
detailCheck()
const rgba=palettePixels()
for(let bank=0;bank<4;bank++){
 for(let i=0;i<256;i++){
  for(let cell=0;cell<4;cell++){
   const offset=((bank*4+cell)*256+i)*4
   if(i===0)assert.equal(rgba[offset+3],0)
   else if(i>=136&&i<184)assert.equal(rgba[offset+3],cell===0||cell===3?0:255)
   else if(i>=16&&i<224)assert.equal(rgba[offset+3],255)
   const expected=lib.palettes[bank][lib.patterns[bank][i]?.[cell]??i]
   assert.equal(rgba[offset]*65536+rgba[offset+1]*256+rgba[offset+2],expected)
  }
 }
}
console.log('Checked all 4096 colour and pattern samples in the four palettes')
let triangles=0,empty=[],parts=0
for(const key of lib.roots.keys()){
 const g=geometryFor(make(key))
 assert.ok(g.attributes.position.array.every(Number.isFinite),key)
 assert.ok(g.attributes.uv.array.every(Number.isFinite),key)
 for(const {levels} of g.userData.distanceParts)for(const level of levels){
  assert(level.triangles.every(i=>i>=0&&i<g.attributes.position.count),key)
  assert.equal(level.triangles.length%3,0)
 }
 if(!g.index.count)empty.push(key)
 triangles+=g.index.count/3
 parts++
 g.dispose()
}
console.log({parts,triangles,empty:empty.slice(0,15),count:empty.length,start:world().length})

backupCheck()
