import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,make} from '../src/data.js'
import {makeApp} from './test-play.mjs'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const load=name=>JSON.parse(readFileSync('analysis/cad/'+name+'.json'))
const {play}=makeApp([make('transport/18031810_motorbike',[0,0,0])])
const vm=play.units[0].runtime
const path=vm.scripts[982],couple=vm.scripts[976],angle=vm.scripts[977]
const deg=360/65536
const loops=load('driver-loops')
let errors=0,sites=0,angles=0
for(const [[args,yaw,reverse],target]of loops){
 vm.bodies.set(2,{rot:[0,yaw*deg,0]})
 Object.assign(path.locals,[...args,0,2,0,0,0],{14:reverse})
 path.run()
 const result=[6,8,9,10,12,13,14].map(i=>path.locals[i])
 if(String(result)!==String(target)&&++errors<4)console.log('loop',args,yaw,reverse,result,target)
}
const rows=load('coupling-reference')
vm.bodies.set(4,{pos:[2006000,0,2014000],pivot:[0,0,0],rot:[0,0,0],parent:0})
for(const [[bodies,args],target]of rows){
 for(const [i,[size,pos,pivot,rot]]of bodies.entries()){
  vm.bodies.set(2+i,{id:2+i,size,pos:pos.slice(),pivot,rot:rot.map(v=>v*deg),parent:4})
 }
 Object.assign(couple.locals,[2,3,0,...args])
 couple.run()
 const rear=vm.body(3)
 const result=[...rear.pos,...rear.rot.map(v=>Math.round(v/deg))]
 if(String(result)!==String(target.slice(0,6))&&++sites<4)console.log('section',args,result,target.slice(0,6))
 for(let i=0;i<3;i++){
  Object.assign(angle.locals,[2,3,i])
  angle.run()
  if(angle.locals[3]!==target[i+6]&&++angles<4)console.log('angle',i,bodies[0][3][i],result[i+3],angle.locals[3],target[i+6])
 }
}
console.log(loops.length,'automatic route steps,',rows.length,'trailer poses,',rows.length*3,'angles',{errors,sites,angles})
assert.equal(errors+sites+angles,0)
