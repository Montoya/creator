// Drive the recovered VB5 mouse path, the SS3D movement profile
// and the active camera script as a single sequence.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {PerspectiveCamera} from 'three'
import {install,origin,unit,sub,scale} from '../src/data.js'
import {Viewpoint} from '../src/viewpoint.js'
import {ProportionalCamera,movement} from '../src/proportional.js'
const load=file=>JSON.parse(gunzipSync(readFileSync(file)))
install(load('public/art/library.bin'))
const word=x=>Math.round(x*65536/360)<<16>>16
let ticks=0,differences=0
for(const [width,attached,initial,trace]of load('analysis/cad/navigation-live.json.gz')){
 const camera=new PerspectiveCamera()
 camera.position.set(75,60,-65)
 const view={camera,pitch:25*Math.PI/180,azimuth:0,range:125,focus:[75,7.17,178.29],update(){}}
 const play={view,t:0}
 const pose={mask(){},b:{pos:scale(sub([2005000,460,2014090],origin),1/unit)}}
 const range={node:{size:[92,54,30],pivot:[46,27,15],rot:[1799,-3136,0]},path:[]}
 const actor={eye:{pose,range,parent:range}}
 const rig=attached?new Viewpoint(play):new ProportionalCamera(view)
 if(attached)rig.update(actor,1)
 const snapshot=()=>attached?[...rig.pos,...rig.offs,...rig.rot.map(word),word(rig.yaw[0]),rig.type]:[...rig.pos,50,50,50,word(rig.angle[0]),0,0,word(rig.angle[1]),39]
 const diff={}
 const compare=(i,field,value,target)=>{
  if(value.every((v,n)=>v===target[n]))return
  if(!diff[field])console.log(width,attached,i,field,JSON.stringify(value),'expected',JSON.stringify(target))
  diff[field]=(diff[field]||0)+1
  differences++
 }
 compare(0,'initial',snapshot(),initial)
 let intermediate
 const run=rig.script.run.bind(rig.script)
 rig.script.run=t=>{intermediate=snapshot();return run(t)}
 for(const [i,[[mode,setting,x,y],raw,kind,before,after]]of trace.entries()){
  const control=mode===3?{tilt:y,large:width===1024}:{x,y,right:mode===2,large:width===1024}
  compare(i,'values',movement(control,setting),raw)
  intermediate=snapshot()
  play.t=(i+1)*.04
  if(attached){
   rig.move(control,setting)
   rig.update(actor,[2,1,3][kind])
  }else rig.advance(control,setting,.04)
  compare(i,'motion',intermediate,before)
  compare(i,'script',snapshot(),after)
  ticks++
 }
 console.log(width,attached?'mounted':'free',trace.length,JSON.stringify(diff))
}
console.log(ticks,'navigation ball and tilt frames',differences,'differences')
assert.equal(differences,0)
