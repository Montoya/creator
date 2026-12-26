// Feed every mouse sample to program 913, without supplying a joint ID
// or a direction. Compare the controller's suspended state after waitf.
import assert from 'node:assert/strict'
import {readFileSync,writeFileSync,mkdirSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,make,sum,spec,lib} from '../src/data.js'
import {installTemplates,writeLca} from './cad-fixture.mjs'
import {collision} from '../src/connections.js'
import {rotateJoint} from '../src/hinges.js'
import {PlayPointer} from '../src/play-pointer.js'
import {makeApp} from './test-play.mjs'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
function pieces(row,joints){
 return row.map(([key,x,y,z,r=0],j)=>{
  const b=make(key,sum([75,0,150],[x,y,z]),r)
  if(joints.includes(j))b.changes={Mode:1,LastRot:0}
  return b
 })
}
if(process.argv.includes('--export')){
 installTemplates(JSON.parse(gunzipSync(readFileSync('public/art/native.bin'))))
 const folder='analysis/cad/joints/'
 mkdirSync(folder,{recursive:true})
 const hinge='action/400_010203_l393700',turn='action/400_040403_l9260'
 const beam='bricks/00020603_l245600',block='bricks/00020203_l300300'
 const rows=[
  [[block,1,0,1],[turn,0,1.2,0],[block,1,2.4,1],['action/900_catapult',1,2,1]],
  [[hinge,0,1.2,0],[beam,0,2.4,0],[block,0,1.2,4],[block,0,0,4]],
  [[turn,0,1.2,0],[beam,1,2.4,2],[block,1,1.2,6],[block,1,0,6],[block,1,0,8]],
  [[hinge,0,1.2,0],[beam,0,2.4,0],[block,0,1.2,4],[block,0,0,4],[block,0,0,0]]
 ]
 for(const key of lib.categories.action)if(spec(key).kind==='hinge'){
  for(const r of [0,1,2,3])rows.push([[key,0,0,0,r]])
 }
 const entries=rows.map((row,i)=>{
  const joints=row.flatMap(([key],i)=>spec(key).kind==='hinge'?[i]:[])
  const items=pieces(row,joints)
  assert(!items.some((b,i)=>items.slice(i+1).some(other=>collision(b,other))),JSON.stringify(row))
  writeFileSync(folder+'play'+i+'.lca',writeLca(items))
  return [row,joints]
 })
 writeFileSync(folder+'play.json',JSON.stringify(entries))
 console.log('Articulated Play control cases',entries.length)
 process.exit(0)
}
const cases=JSON.parse(readFileSync('analysis/cad/play-hinges.json'))
let count=0,drags=0,retries=0
const errors={}
for(const [i,[row,joints,path,records,restored]] of cases.entries()){
 const items=pieces(row,joints)
 const {play,app}=makeApp(items)
 const controls=joints.map(j=>play.poses.get(items[j].id).controls.find(c=>c.action==='hinge'))
 // Locked hinges normally allow Play to skip creating the pointer.
 // Exercise the SCL hierarchy lookup in those scenes as well.
 const pointer=play.pointer??new PlayPointer(play.scene),vm=pointer.script
 let calls,attempts
 const host=vm.host
 const pick=host.Mouse3D,turn=host.HingeRot
 host.Mouse3D=(mode,...args)=>{calls.push(mode);return pick(mode,...args)}
 host.HingeRot=(...args)=>{attempts++;return turn(...args)}
 const check=(actual,expected,name,where)=>{
  if(JSON.stringify(actual)===JSON.stringify(expected))return
  if(!errors[name])console.log('Play hinge',i,where,name,actual,'expected',expected)
  errors[name]=(errors[name]||0)+1
 }
 for(const [[j,...route],states] of records){
  const pose=play.poses.get(items[j].id)
  const node=route.reduce((n,k)=>n.children[k],pose.ranges[0].node)
  const hit={pose,info:{node}}
  for(const [k,[buttons,x,y]] of path.entries()){
   calls=[];attempts=0
   const c=pointer.frame(hit,buttons,x,y)
   const target=c?joints[controls.indexOf(c)]:-1
   const running=vm.pc?[4,5,6,17,18,19].map(n=>vm.locals[n]):null
   const angles=controls.map(control=>control.runtime.props.LastRot)
   const actual=[vm.offset,calls,target,running,angles,attempts]
   for(const [n,name] of ['offset','pick','target','locals','angles','retries'].entries()){
    check(actual[n],states[k][n],name,[j,...route,k])
   }
   if(attempts>1)retries+=attempts-1
   if(k===2&&c)drags++
   for(const {pose,c} of play.hinges.joints)rotateJoint(pose,c)
   play.hinges.update()
   play.space.refresh()
   count++
  }
 }
 play.stop()
 check(joints.map(j=>app.ed.model[j].changes.LastRot),restored,'restored',[])
}
console.log(cases.length,'articulated worlds',count,'Play samples',drags,'grabs',retries,'collision retries',errors)
assert.deepEqual(errors,{})
