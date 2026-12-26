import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {collisionProgram} from '../src/chassis.js'
import {installTemplates,sceneFromLca,writeLca} from '../src/lca.js'
import {install,world,make,spec,lib} from '../src/data.js'
import {makeApp} from './test-play.mjs'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
installTemplates(JSON.parse(gunzipSync(readFileSync('public/art/native.bin'))))
{
 let moving=0,staticCount=0,volumes=0
 const scripts=new Set()
 for(const key of lib.categories.world){
  const landscape=world(key).filter(b=>spec(b.key).root.kind==='terrain')
  if(!landscape.length)continue
  const saved=writeLca(landscape,false)
  const reopened=sceneFromLca(saved).model
  assert.equal(reopened.length,landscape.length)
  for(const [i,b]of reopened.entries()){
   const n=spec(b.key).root
   const before=structuredClone(spec(landscape[i].key).root.volumes)
   assert.deepEqual(n.volumes,before)
   const state=collisionProgram(n)
   if(!n.script){
    assert(!state)
    staticCount++
    continue
   }
   scripts.add(state.script.name)
   moving++
   volumes+=before.length
   for(const marker of [1,0,0,1,1,0]){
    state.script.markers[1]=marker
    state.script.run()
    const expected=before.map(([x,y,z,dx,dy,dz,...rest])=>[x,marker?0:y,z,dx,marker?-1000:dy,dz,...rest])
    assert.deepEqual(state.volumes,expected)
    assert.deepEqual(n.volumes,before)
   }
  }
  assert.deepEqual(writeLca(reopened,false),saved)
 }
 assert.deepEqual([scripts.size,moving,staticCount,volumes],[5,12,4,50])
 console.log(scripts.size,'terrain programs,',moving,'scripted and',staticCount,'fixed tiles,',volumes,'Build and Play volumes checked across a native save')
}
const samples=JSON.parse(readFileSync('analysis/cad/ground-reference.json'))
let offsets=0,paths=0,errors=0
const deg=360/65536
for(const [[key,oid],points,poses]of samples){
 const tile=world(key).find(b=>spec(b.key).root.children?.[0].id===oid)
 tile.pos=[0,0,0]
 const {play}=makeApp([make('transport/18031910_trike',[0,0,0]),tile])
 const vm=play.units[0].runtime
 assert.equal(vm.terrain.length,1)
 const [terrain]=vm.terrain
 const height=vm.scripts[983],land=vm.scripts[971]
 for(const [x,z,y]of points){
  Object.assign(height.locals,[terrain,2000000+x,2000000+z])
  height.run()
  if(height.locals[3]!==y&&++errors<=6)console.log(key,oid,x,z,height.locals[3],y)
  offsets++
 }
 for(const [args,target]of poses){
  const [size,pivot,pos,yaw,dir,part,hitch]=args
  const body={id:2,pos:pos.slice(),size,pivot,rot:[0,yaw*deg,0],parent:0}
  vm.bodies.set(2,body)
  Object.assign(land.locals,{0:2,1:terrain,2:hitch,6:part,9:dir})
  land.run()
  const actual=[body.pos[1],...body.rot.map(r=>Math.round(r/deg))]
  if(String(actual)!==String(target)&&++errors<=6)console.log(key,oid,args,actual,target)
  paths++
 }
}
console.log(samples.length,'terrain tiles,',offsets,'heights,',paths,'poses,',errors,'differences')
assert.equal(errors,0)
