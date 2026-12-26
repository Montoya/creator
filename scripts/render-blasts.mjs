import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
import {world} from '../src/data.js'
import {geometryFor} from '../src/geometry.js'
import {coverage} from '../src/coverage.js'
import {FragmentPool} from '../src/debris.js'
import {cadStream} from '../src/random.js'
import {BlastMap} from '../src/blast.js'
import {makeApp} from './test-play.mjs'

const runs=JSON.parse(readFileSync('analysis/cad/blast-reference.json'))
export function blastFrames(rows){
 return rows.map(([index,step,objects,args,...result])=>[runs[index][0],args,...result,null,null,{index,step,objects}])
}
let current
export function drawBlast(p,camera,{index,step,objects}){
 if(!current||current.index!==index||current.tick>step){
  const [key,id,radius]=runs[index]
  const items=world(key)
  const {play}=makeApp(items)
  for(const joint of play.hinges.joints)joint.c.angle=0
  // This fixture calls Explode immediately after LegoMode, before any
  // SCL program has posed a limb or turned a joint. Start a fresh
  // display tree with the catalogue transforms, just like that capture.
  for(const pose of play.poses.values())pose.displayBodies=null
  const map=new BlastMap({...play,scene:play.scene.slice()})
  const source=[...map.entries.keys()].find(p=>p.ranges[0].node.id===id)
  const pool=new FragmentPool(cadStream())
  const point=map.center(source)
  const selected=map.select(source,point,radius)
  point[1]-=radius
  const masks=coverage(items)
  for(const pose of selected){
   const box=map.measure(pose)
   if(!box.size[1])continue
   const {b,mesh}=pose
   mesh.geometry=geometryFor(b,{beforeScripts:true,covered:masks.get(b)??new Set()})
   mesh.userData={brick:b}
   pool.launch(mesh,2000,point,box)
  }
  current={pool,index,tick:0}
 }
 const {pool}=current
 while(current.tick<step)pool.update(2000+40*(++current.tick))
 const roots=pool.active.slice().sort((a,b)=>a.frame.order-b.frame.order)
 assert.deepEqual(roots.map(f=>f.id??f.frame.child.node.id),objects,'Fragment order')
 for(const f of roots){
  delete f.mesh.userData.detail
  p.add(f.mesh,camera)
 }
}

import {launcher,input} from './replay-launch.mjs'
const launches=JSON.parse(readFileSync('analysis/cad/launcher-reference.json'))
export function shotFrames(rows){
 return rows.map(([index,step,objects,args,...result])=>[launches[index][0],args,...result,null,null,{index,step,objects}])
}
let trial
export function drawShot(p,camera,{index,step,objects}){
 const [key,id,,frames,,turns]=launches[index]
 if(!trial||trial.index!==index||trial.tick>step)trial={...launcher(key,id,turns),index,tick:-1}
 const {play,r,pool}=trial
 while(trial.tick<step){
  const i=++trial.tick
  if(frames[i]){
   input(r,frames[i][0])
   pool.update(i*40)
  }
  play.t=(2000+i*40)/1000
  play.explosives.update()
 }
 const shot=r.shot
 assert.deepEqual([shot.debris?.id??shot.id],objects)
 delete shot.mesh.userData.detail
 p.add(shot.mesh,camera)
}
