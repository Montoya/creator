// Reproduce the original commands on a door and brick, comparing the
// accepted camera positions as well as the rejected intermediate moves.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,make,origin,unit,sub,sum,scale} from '../src/data.js'
import {Navigation} from '../src/camera.js'
import {View,cameraWords} from '../src/view.js'
import {makeApp} from './test-play.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const read=name=>JSON.parse(readFileSync('analysis/cad/'+name+'.json'))
const routes=read('camera-wall')
const [[key,turn,delta]]=read('obstructions/cases')[1]
const local=p=>scale(sub(p,origin),1/unit)
const base=[75,0,150]
const rad=Math.PI/32768
let updates=0,hits=0,corrected=0
for(const [index,[[eye,[phi,theta],distance,actions,playing,target],frames]]of routes.entries()){
 const {app,play}=makeApp([make(key,base,turn),make('bricks/00020203_l300300',sum(base,delta))])
 const view=app.view
 if(!playing)play.stop()
 const pitch=phi*rad,azimuth=-theta*rad,range=distance/unit
 const c=Math.cos(pitch)
 const offset=scale([Math.sin(azimuth)*c,Math.sin(pitch),-Math.cos(azimuth)*c],range)
 Object.assign(view,{focus:sub(local(eye),offset),pitch,azimuth,range})
 let hit,requested
 view.obstructed=pos=>{
  requested=pos.slice()
  return hit=play.space.viewerHit(pos)
 }
 let n=0
 for(const [button,held] of actions){
  const nav=new Navigation(view,button,{point:local(target)})
  for(let tick=0;tick<180;tick++){
   nav.held=tick<held
   const [waiting,x,y,z,r,a,obstacle,before]=frames[n++]
   const label='route '+index+' button '+button+' step '+tick
   hit=requested=undefined
   const state=nav.advance(tick*40)
   Object.assign(view,state)
   View.prototype.orient.call(view,state)
   const eye=view.camera.position
   const [tilt,pan]=cameraWords(view.camera)
   const pos=[eye.x,eye.y,-eye.z].map((v,i)=>Math.round(v*unit)+origin[i]-50)
   if(playing){
    assert.equal(hit,obstacle===null?undefined:!!obstacle,label+' collision')
    if(hit){
     assert.deepEqual(requested,before,label+' attempted move')
     hits++
    }
   }else assert.equal(hit,undefined)
   assert.deepEqual([...pos,tilt,(-pan<<16>>16)],[x,y,z,r,a],label)
   assert.equal(state.done,!waiting,label+' completion')
   if(before)corrected++
   updates++
   if(state.done)break
  }
 }
 assert.equal(n,frames.length,'route '+index)
 if(playing)play.stop()
}
assert(hits>0&&corrected>hits)
console.log(routes.length,'camera routes,',updates,'updates,',hits,'collisions and',corrected-hits,'ground corrections matched the two CD scripts')
