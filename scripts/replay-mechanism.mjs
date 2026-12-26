import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
import {Mesh,Vector3,LineSegments} from 'three'
import {make,expand,origin,unit,sum,scale,spec} from '../src/data.js'
import {Pose} from '../src/effects.js'
import {Mechanism} from '../src/mechanism.js'
import {geometryFor} from '../src/geometry.js'

export const runs=JSON.parse(readFileSync('analysis/cad/mechanism-reference.json'))
export function prepare(key){
 const scene=[]
 const play={cursor:{markers:{1:1}},view:{camera:{position:new Vector3(75,60,-65)},uniforms:{paletteIndex:{value:0}}},daylight:{props:{}},audio:{play:()=>({}),stop(){}}}
 const instances=new Map()
 for(const b of expand(make(key,[75,0,150]))){
  const geo=geometryFor(b)
  const mesh=new Mesh(geo)
  if(geo.userData.edgeGeo)mesh.add(new LineSegments(geo.userData.edgeGeo))
  mesh.position.fromArray(b.pos)
  mesh.updateMatrix()
  mesh.userData.brick=b
  const pose=new Pose(b,mesh)
  const base=sum(origin,scale(b.pos,unit))
  const node=spec(b.key).root
  scene.push({mesh,pose,base,node,size:node.size})
  for(const c of pose.controls)if(c.action==='mechanism'){
   const r=new Mechanism(play,pose,c)
   if(r.kind==='digger')r.mountDigger(b.key===key?base:node.pos)
   instances.set(r.body.id,r)
   const h=r.script.host
   const {setcols,sound}=h
   h.setcols=(col,start,count,id)=>{
    r.colours.push([id,col,start,count])
    setcols(col,start,count,id)
   }
   h.sound=(id,p,v,ch)=>{
    r.audio.push([id,p,v])
    return sound(id,p,v,ch)
   }
  }
 }
 return {instances,scene}
}

export function drive(r,time,pressed,x,y,target,button){
 r.colours=[]
 r.audio=[]
 r.pressed=!!pressed
 r.buttons=pressed
 r.px=x
 r.py=y
 if(target)r.hit={path:r.parts.get(target).range.path,button}
 r.update(time/1000,.04)
}

let current
export function drawMechanism(p,key,camera,i){
 if(!current||current.key!==key||current.tick>i){
  const [,controls,frames]=runs.find(r=>r[0]===key)
  const {instances,scene}=prepare(key)
  current={key,frames,controls,instances,scene,tick:-1}
 }
 const {frames,controls,instances,scene}=current
 while(current.tick<i){
  const [args,states]=frames[++current.tick]
  for(const [index,[id]]of controls.entries())drive(instances.get(id),...args,...states[index][0])
 }
 for(const {mesh}of scene)delete mesh.userData.detail
 const display=p.playDisplay(scene)
 display.update()
 p.playFrame(display,camera)
}
