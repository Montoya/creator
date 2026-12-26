import {cadStream} from '../src/random.js'
import {View,fieldOfView} from '../src/view.js'
import {displayCoverage} from '../src/coverage.js'
import {spec} from '../src/data.js'
import * as T from 'three'
globalThis.document={querySelector(){}}
globalThis.requestAnimationFrame=()=>1
globalThis.cancelAnimationFrame=()=>{}
const {Play}=await import('../src/play.js')
// Native routine traces set 004fc5b0 to zero before their first tick.
// A live viewer starts above zero and keeps its clock through Build.
export const makeApp=(items,render=false,mixer=null,clockBase=0,arranged,setup=false)=>{
 const contacts=render?displayCoverage(items):null
 const sounds=[]
 const view={camera:new T.PerspectiveCamera(fieldOfView,476/355,.12,1400),items:new Map(),cache:new Map(),objects:new T.Group(),snapshot:()=>({}),restore(){},uniforms:{paletteIndex:{value:0}},palette(i){this.uniforms.paletteIndex.value=i},draw(){}}
 // In a browser the linked scene is presented once before the first
 // animation callback. Direct CAD and hinge traces omit that picture.
 if(setup){
  view.shadows={play(){},start(){}}
  view.presentSetup=()=>{}
 }
 view.camera.position.set(75,60,-65)
 for(const b of items){
  const mask=contacts?.masks.get(b)
  const geo=View.prototype.geometry.call(view,b,mask,mask?[...mask].join(','):'')
  const mesh=new T.Mesh(geo)
  if(geo.userData.edgeGeo)mesh.add(new T.LineSegments(geo.userData.edgeGeo))
  View.prototype.place(mesh,b)
  if(contacts)mesh.userData.contacts=contacts.parts.get(b)
  view.items.set(b.id,mesh)
  view.objects.add(mesh)
 }
 const clips=new Set()
 const audio={
  play(id,options={}){
   sounds.push(id)
   const clip={...options,remaining:25}
   clips.add(clip)
   return clip
  },
  stop(clip){clips.delete(clip)},silence(){clips.clear()}
 }
 const app={ed:{arranged,editable:items.filter(b=>!spec(b.key).scenery),model:items,history:[],future:[],store(){}},audio:mixer||audio,view,panel:{page:'main',show(){}},designer:{voice(){}}}
 app.play=new Play(app,clockBase)
 app.play.start()
 const step=app.play.step.bind(app.play)
 app.play.step=()=>{
  for(const clip of clips)if(!clip.loop&&--clip.remaining<=0){clips.delete(clip);clip.end?.()}
  step()
 }
 return {app,play:app.play,sounds}
}


// blast_checks.bind captures the physics in isolation. It replaces
// 10001830 with a no-op, so those recordings omit three pitch draws
// per flight update. The Windows replays exercise both systems together.
export function isolatedFragments(panel){
 panel.fragments.random=cadStream()
 panel.flightSound=()=>{}
}
