// Send a car down a clear lane. At the disc's 25 Hz limit, each tick
// at cruise speed moves the car by exactly one world unit.
import assert from 'node:assert/strict'
import {drive} from './desktop-drive.mjs'

async function street(){
 const {make,spec,world}=await import('/src/data.js')
 const model=world('world/world_000')
 const car=world('start').filter(b=>/^start#(0|3|7|8|9|10)$/.test(b.key))
 for(const b of car){
  b.pos=[b.pos[0]+6,b.pos[1],b.pos[2]-24]
  if(spec(b.key).controller)b.changes={'MAXIMUM SPEED':.36,'MAXIMUM ACCELERATION':1.5,'PATH LENGTH':120,'PATH WIDTH':120,'FOLLOW ROADS':false}
 }
 model.push(...car)
 for(const [x,z,h,c] of [[62,152,4,1],[86,152,5,2],[64,138,8,4],[84,141,2,3],[63,121,5,0],[87,121,7,3]]){
  for(let i=0;i<h;i++)model.push({...make('bricks/00020203_l300300',[x,1.2*i,z]),color:(i+c)%5})
 }
 for(const [x,z] of [[55,106],[94,116],[55,149],[94,162]])model.push(make('bricks/20050519_l347100',[x,0,z]))
 creator.ed.commit(model,[])
}

export async function captureStreet(page){
 let previous=2013240
 await drive(page,'street',street,(state,label,ms,name)=>{
  assert.equal(state.limit,Math.fround(.36))
  const [cx,cy,cz]=state.pos
  assert.equal(cy,ms?16:0,'Expected road height')
  assert.ok(Math.abs(cx-2005880)<=2,'Car left the lane')
  if(['brake','coast','stop','rest'].includes(label)||!ms)assert.equal(state.speed,0,label)
  else if(['manual','forward','lift'].includes(label))assert.equal(state.speed,state.limit,label)
  else assert.equal(state.speed,-state.limit,label)
  if(name?.startsWith('accelerate'))assert.ok(cz<previous,'Accelerator failed')
  if(name?.startsWith('reversing'))assert.ok(cz>previous,'Reverse failed')
  previous=cz
 })
}
