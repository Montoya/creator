import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib} from '../src/data.js'
import {Daylight} from '../src/time.js'
import {Surface} from '../src/surface.js'
import {displayColours} from '../src/console-display.js'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const [passes,tables]=JSON.parse(readFileSync('analysis/cad/daylight.json'))
const surface=new Surface(lib,null,displayColours())
surface.resize(8,8)
let bank,pattern,minutes,frame=0,previous=-1,checks=0
const view={uniforms:{paletteIndex:{value:0}},palette(i,p){this.uniforms.paletteIndex.value=bank=i;pattern=p}}
const sky=new Daylight(view)
sky.script.host.time=(h,m)=>{
 h.write(Math.floor(minutes/60))
 m.write(minutes%60)
}
for(const [[playing,command,lens,wall],rows]of passes){
 if(command)sky.set(command)
 for(const [i,[level,light,real,index,table]]of rows.entries()){
  minutes=wall<0?i:wall
  if(frame){
   if(playing)sky.update(frame*.04,!!lens)
   else sky.stop()
  }
  const at='frame '+frame+' ('+[command,playing,lens,wall,i]+')'
  assert.deepEqual([sky.props.level,sky.props.light,sky.props['Real-Time'],Math.round(bank)],[level,light,real,index],at)
  const render=()=>surface.begin(bank,null,pattern,view.faceBank,view.facePattern)
  render()
  // A second draw of the same tick (e.g. a monitor) must not advance
  // the prepared geometry to the next colour before a simulation step.
  if(frame%3===0)render()
  const solids=tables[playing&&previous>=0?previous:table][1]
  for(let j=0;j<256;j++)assert.equal(surface.facePalette[j],solids[j],at+' projected face '+j)
  if(previous!==table){
   const [rgb,colours]=tables[table]
   const raw=Buffer.from(rgb,'hex')
   for(let j=0;j<256;j++){
    assert.equal(surface.textureRow[j],raw.readUIntBE(j*3,3),at+' raw PAL slot '+j)
    assert.equal(surface.palette[j],colours[j],at+' pattern '+pattern+' slot '+j)
    checks++
   }
   previous=table
  }
  frame++
 }
}
console.log(frame+' native daylight frames, '+tables.length+' distinct palettes, '+checks+' texture and face colours matched including wall time and lens changes')
