import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make,sum,unit} from '../src/data.js'
import {installTemplates,writeLca} from './cad-fixture.mjs'
import {collision} from '../src/connections.js'
import {rotateJoint} from '../src/hinges.js'
import {Vector3} from 'three'
import {attachment} from '../src/attachment.js'
import {convexContact} from '../src/convex.js'
import {makeApp} from './test-play.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
const directory='analysis/cad/joints/'
const turntable='action/400_040403_l9260'
const hinge='action/400_010203_l393700'
const beam='bricks/00020603_l245600'
const block='bricks/00020203_l300300'
const floor=[75,0,150]
function parts(row){
 return row.map(([key,x,y,z,r=0])=>make(key,sum(floor,[x,y,z]),r))
}
function manualParts(row){
 const items=parts(row)
 for(const b of items)if(b.key.startsWith('action/'))b.changes={Mode:1,LastRot:0}
 return items
}
function manualTests(){
 const trials=JSON.parse(readFileSync('analysis/cad/manual-hinges.json'))
 let count=0,errors=0,calls=0
 for(const [i,[row,index,states,last]]of trials.entries()){
  const items=manualParts(row)
  const {play,app}=makeApp(items)
  const {pose,c}=play.hinges.joints.find(entry=>entry.pose.b.id===items[index].id)
  const drag=c.beginDrag()
  for(const [k,[x,y,requested,accepted,attempts]]of states.entries()){
   const before=c.angle
   drag.move(x+10,y+20)
   drag.move(x,y)
   assert.equal(c.angle,before)
   drag.advance()
   rotateJoint(pose,c)
   play.hinges.update()
   play.space.refresh()
   if(c.angle!==accepted){
    if(errors++<12)console.log('Manual',i,k,x,y,'CAD',accepted,'got',c.angle)
   }
   calls+=attempts.length
   count++
  }
  const saved=drag.end()
  play.stop()
  if(saved!==last||app.ed.model[index].changes.LastRot!==last){
   if(errors++<12)console.log('Saved',i,'CAD',last,'got',saved,app.ed.model[index].changes.LastRot)
  }
 }
 console.log(trials.length,'manual hinge saves',count,'drag frames',calls,'native rotation attempts',errors,'differences')
 assert.equal(errors,0)
}

function restoreTests(){
 const runs=JSON.parse(readFileSync('analysis/cad/restored-hinges.json'))
 let total=0,blocked=0
 for(const [i,[row,index,mode,request,frames,last]] of runs.entries()){
  const items=manualParts(row)
  items[index].changes={Mode:mode,LastRot:request}
  const {play,app}=makeApp(items)
  const {c}=play.hinges.joints.find(entry=>entry.pose.b.id===items[index].id)
  for(const [f,[mem,value,hits]] of frames.entries()){
   if(f)play.step()
   const rot=hits.at(-1)?.[1]??(mode===0?0:mem[3])
   const where='hinge restore '+i+' frame '+f
   assert.equal((c.angle+360)%360,(rot+360)%360,where)
   assert.equal(c.runtime.props.LastRot,value,where)
   assert.deepEqual(c.runtime.script.locals.slice(0,11),mem,where)
   total++
  }
  play.stop()
  if(mode===1&&request!==last)blocked++
  assert.equal(app.ed.model[index].changes.LastRot,last,'return to Build '+i)
 }
 console.log(runs.length,'hinge initializations,',total,'frames and',blocked,'obstructed remembered angles matched')
}

function* cases(){
 // Table or hinge alone, a load on the end, a stacked pair rotating
 // on the same axis and a tilting hinge on a horizontal turntable.
 for(const base of [
  [[turntable,0,0,0]],
  [[hinge,0,0,0]],
  [[turntable,0,0,0],[beam,1,1.2,1]],
  [[hinge,0,0,0],[beam,0,1.2,0]],
  [[hinge,0,0,0],[hinge,0,1.2,0],[beam,0,2.4,0]],
  [[turntable,0,0,0],[hinge,1,1.2,1],[beam,1,2.4,1]],
  [[turntable,0,0,0],[hinge,2,1.2,1,1],[beam,2,2.4,1,1]],
  [[turntable,0,0,0],[hinge,1,1.2,2,2],[beam,1,2.4,-3]]
 ]){
  yield base
  const table=base[0][0]===turntable
  for(const [x,y,z]of (table?[[4,0,1],[4,1.2,2],[-2,2.4,1],[1,0,5],[1,1.2,-2]]:[[0,0,-2],[0,1.2,-2],[0,0,2],[0,0,4],[0,0,6]])){
   yield [...base,[block,x,y,z]]
  }
 }
}
if(process.argv.includes('--export')){
 mkdirSync(directory,{recursive:true})
 const entries=[]
 for(const row of cases()){
  const items=parts(row)
  const {play}=makeApp(items)
  const joints=play.hinges.joints.map(j=>items.findIndex(b=>b.id===j.pose.b.id))
  if(joints.length!==row.filter(([key])=>key.startsWith('action')).length||items.some((a,i)=>items.slice(i+1).some(b=>collision(a,b)))){
   play.stop();continue
  }
  assert(joints.every(i=>i>=0),JSON.stringify(row))
  writeFileSync(directory+entries.length+'.lca',writeLca(items))
  entries.push([row,joints])
  play.stop()
 }
 writeFileSync(directory+'cases.json',JSON.stringify(entries))
 const manual=[]
 for(const blocked of [true,false]){
  const row=[[turntable,0,0,0],['bricks/00020403_l300100',1,1.2,2]]
  if(blocked)row.push([block,4,0,0],[block,4,1.2,0])
  manual.push([row,0])
 }
 for(const [row,joints]of entries)for(const j of joints)manual.push([row,j])
 for(const [i,[row]]of manual.entries()){
  const items=manualParts(row)
  writeFileSync(directory+'manual'+i+'.lca',writeLca(items))
 }
 writeFileSync(directory+'manual.json',JSON.stringify(manual))
 console.log(entries.length,'articulated saves and',manual.length,'manual controls')
}else{
 // LEGOCAD 10011C29 numbers X, Z, Y corners in that order.
 const box=verts=>({points:[0,1,4,5,2,3,6,7].map(i=>new Vector3().fromArray(verts,i*3).multiplyScalar(1/unit))})
 const zero=[0,0,0]
 let total=0,blocked=0,mismatches=0,loads=0,contacts=0
 const runs=JSON.parse(readFileSync('analysis/cad/joints.json'))
 for(const [i,[row,states]]of runs.entries()){
  if(process.argv.length>2&&!process.argv.slice(2).includes(String(i)))continue
  const items=parts(row)
  const {play}=makeApp(items)
  const frames=JSON.parse(gunzipSync(readFileSync(directory+i+'.json.gz')))
  const load=items[2]&&play.poses.get(items[2].id)
  for(const [k,[idx,axis,requested,accepted,point]]of states.entries()){
   const where='joint scene '+i+' frame '+k
   for(const [a,b,ok]of frames[k][2]){
    assert.equal(+convexContact(box(a),box(b),zero),ok,'box test '+where)
    contacts++
   }
   const {pose,c}=play.hinges.joints.find(j=>j.pose.b.id===items[idx].id)
   assert.equal(c.props.Axis,axis)
   c.angle=requested
   rotateJoint(pose,c)
   play.space.refresh()
   play.hinges.update()
   if((requested+360)%360!==(accepted+360)%360)blocked++
   if((c.angle+360)%360!==(accepted+360)%360){
    console.log(where,idx,'wanted',requested,'got',c.angle,'CAD',accepted)
    mismatches++
   }
   if(point){
    const {absolute,pivot,angles}=attachment(load,load.ranges[0])
    assert.deepEqual([absolute,pivot,angles],point,'beam '+where)
    loads++
   }
   total++
  }
  play.stop()
 }
 console.log('HingeRot',runs.length,'assemblies',total,'turns',blocked,'blocked',loads,'load transforms',contacts,'box tests',mismatches,'differences')
 assert.equal(mismatches,0)
 if(process.argv.length===2){manualTests();restoreTests()}
}
