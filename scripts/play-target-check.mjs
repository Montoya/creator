// Reproduce each world step with the original click samples, then
// compare the six integer outputs of StrucDim for every targetable body.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,world,unit,origin} from '../src/data.js'
import {scriptRandom} from '../src/random.js'
import {playStructureBox} from '../src/play-target.js'
import {screenRay,screenScale} from '../src/projection.js'
import {movingTarget} from '../src/picking.js'
import {makeApp,isolatedFragments} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const partial=!!process.env.PARTIAL
function read(name){
 const path='analysis/cad/play-'+name+'.json.'+(partial?'tmp':'gz')
 return gunzipSync(readFileSync(path),partial?{finishFlush:2}:{}).toString().trim().split('\n')
}
const screen=screenScale(244,182)
const lines=read('targets')
const cursors=read('cursors')
const errors={},misses={}
let cameras=0,points=0,hitCount=0,limited=0
if(!partial)assert.equal(cursors.length,lines.length)
let key,play,step,bodies,units,worlds=0,frames=0,count=0
for(const [index,line] of cursors.entries()){
 const [current,tick,clicks,samples]=JSON.parse(lines[index])
 const [scene,frame,events,views]=JSON.parse(line)
 assert.deepEqual([scene,frame,events],[current,tick,clicks])
 if(process.argv.length>2&&!process.argv.includes(current))continue
 if(key!==current){
  key=current
  worlds++
  scriptRandom.seed(128)
  play=makeApp(world(key)).play
  isolatedFragments(play.explosives)
  step=0
  units=play.schedule.filter(s=>s.actor).map(s=>[s.id,s.actor.runtime])
  bodies=new Map()
  for(const pose of play.poses.values())for(const {node} of pose.ranges){
   if((node.flags?.[0]&7)===2)bodies.set(node.id,{pose,node})
  }
 }
 for(;step<tick;step++){
  if(step===tick-1)for(const [id,r] of units)r.clicked=clicks.includes(id)
  play.step()
 }
 if(samples.length)frames++
 for(const [id,...expected] of samples){
  const {pose,node}=bodies.get(id)||{}
  const box=pose&&playStructureBox(play,pose,node)
  const actual=box&&[...box.min,...box.size].map((v,i)=>Math.round(v*unit)+(origin[i]||0))
  count++
  if(String(actual)===String(expected))continue
  const name=key+' '+(!pose?'missing':pose.debris?'fragment':pose.actor?.type||'fixed')
  errors[name]=(errors[name]||0)+1
  if(errors[name]<=Number(process.env.REPORT??2))console.log(name,tick,id,pose?.b.key,actual?.join(),expected.join())
 }
 for(const [eye,angles,shots] of views){
  cameras++
  for(const [x,y,face,id,point,skip] of shots){
   const ray=screenRay(screen,[x,y],angles)
   const hit=movingTarget({eye,ray},play,bodies.get(skip))
   const actual=hit.point?.map((v,i)=>origin[i]+Math.round(v*unit))
   const body=hit.info?.node?.id||0
   points++
   if(id)hitCount++
   if(skip)limited++
   const field=body!==id?'body':hit.face!==face?'face':String(actual)!==String(point)?'point':''
   if(!field)continue
   const p=bodies.get(id)?.pose
   const code=field+' '+(skip?'skip':!id?'fallback':p?.debris?'fragment':p?.actor?.type||'fixed')
   misses[code]=(misses[code]||0)+1
   if(misses[code]<=Number(process.env.REPORT??2))console.log(code,key,tick,x,y,p?.b.key,skip,body,id,hit.face,face,String(actual),String(point))
  }
 }
}
console.log('Play Mouse3D',cameras,'cameras',points,'clicks',hitCount,'bodies',limited,'exclusions',misses)
console.log('Play Target',worlds,'worlds',frames,'frames',count,'boxes',errors)
// Three of the ten scenes have no editable type-2 bodies. Require
// the full reference set so an empty or partial stream cannot pass.
if(!partial&&process.argv.length===2){
 assert.deepEqual([worlds,frames,count],[10,49,11333])
 assert.deepEqual([cameras,points,hitCount,limited],[245,3178,2407,238])
}
assert(count)
assert.deepEqual(errors,{})
assert.deepEqual(misses,{})
