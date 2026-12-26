import {readFileSync} from 'node:fs'
import {unit,origin,sub,scale,spec,walk} from '../src/data.js'
import {scriptRandom} from '../src/random.js'
import {Action} from '../src/action.js'
import {makeApp} from './test-play.mjs'
import {build} from './action-cases.mjs'
export const runs=JSON.parse(readFileSync('analysis/cad/action-reference.json'))
let current
const word=v=>Math.round(v*65536/360)<<16>>16
export function prepare(index){
 const [row,kind,colour,frames]=runs[index]
 const parts=build(row)
 const {play}=makeApp(parts)
 const pose=play.poses.get(parts[0].id)
 const ids=new Map([...walk(pose.mesh.geometry.userData.cad??spec(pose.b.key).root)].map((n,i)=>[n,4097+i]))
 const c=pose.controls.find(c=>c.runtime?.key===kind)
 c.runtime.stop()
 const r=c.runtime=new Action(play,pose,c)
 const palette=[],audio=[],collisions=[]
 for(const vm of [r.script,r.siren].filter(Boolean)){
  const h=vm.host
  const {setcols,sound,Intersct}=h
  h.setcols=(col,...args)=>{palette.push(col);return setcols(col,...args)}
  h.sound=(id,p,v,ch)=>{audio.push([id,p,v]);return sound(id,p,v,ch)}
  h.Intersct=id=>{const hit=Intersct(id);collisions.push(+!!hit);return hit}
 }
 scriptRandom.seed(128)
 function apply([t,clicked,pressed,eye]){
  palette.length=audio.length=collisions.length=0
  play.view.camera.position.fromArray(scale(sub(eye,origin),1/unit))
  play.view.camera.position.z*=-1
  Object.assign(r,{clicked,pressed})
  r.update(t/1000,.04)
  pose.flush()
  const visible=range=>+!pose.mesh.geometry.attributes.shade.array[range.from*4+2]
  const waiting=[r.siren,r.script].filter(Boolean).map(vm=>+!!vm.pc)
  let state=[]
  switch(kind){
   case 'mug':state=[r.heights[0],visible(r.children[0])];break
   case 'pizza':state=r.children.map(visible);break
   case 'ladder':state=r.position;break
   case 'miniradar':state=[word(r.body.rot[1])];break
   case 'lamp':state=[r.props.ON,...palette];break
  }
  return [waiting,state,audio,collisions]
 }
 return {index,kind,colour,play,r,pose,ids,frames,apply,tick:-1}
}
export function drawAction(p,index,camera,i){
 if(!current||current.index!==index||current.tick>i){
  current?.play.stop()
  current=prepare(index)
 }
 const {play,frames,apply,pose,ids}=current
 while(current.tick<i)apply(frames[++current.tick][0])
 delete pose.mesh.userData.detail
 const display=p.playDisplay(play.scene.filter(row=>row.mesh===pose.mesh))
 display.update()
 p.playFrame(display,camera)
 return ids
}
