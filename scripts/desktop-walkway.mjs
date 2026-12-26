// Walk the character from the first sample world between painted posts.
import assert from 'node:assert/strict'
import {drive} from './desktop-drive.mjs'

async function walkway(){
 const {make,world}=await import('/src/data.js')
 const model=world('world/world_000')
 const walker=world('world/world_001').find(b=>b.key==='world/world_001#30')
 walker.pos=[72,0,137]
 walker.rot=3
 walker.changes={'MAXIMUM SPEED':1.25,'MAXIMUM ACCELERATION':1.5,'FOLLOW ROADS':false}
 model.push(walker)
 for(let n=0;n<8;n++){
  for(const x of [65,81]){
   const z=152-12*n
   for(let i=0;i<3;i++)model.push({...make('bricks/00020203_l300300',[x,i*1.2,z]),color:(n+i)%5})
   model.push(make('bricks/20050519_l347100',[x===65?57:88,0,z+4]))
  }
 }
 creator.ed.commit(model,[])
}

export async function captureWalkway(page){
 const large=page.viewportSize().width===1024
 // The larger Windows recording turns left under Automatic control.
 // The clock seeds are inferred from the resulting walk and compass.
 await drive(page,'walkway',walkway,(state,label,ms,name)=>{
  assert.equal(state.limit,Math.fround(1.25))
  assert.ok(Number.isInteger(state.phase)&&state.phase>=0&&state.phase<400)
  if(!ms)return
  // SCL 872 raises the figure on its first nonzero step.
  assert.equal(state.pos[1],state.pos[2]===2010960?0:16)
  if(name==='first-108'){
   if(large)assert.ok(state.rot[1]<-96&&state.rot[1]>-97)
   else assert.equal(state.rot[1],0)
  }
  if(name?.startsWith('forward-'))assert.ok(state.speed>0)
  if(name?.startsWith('reverse-'))assert.ok(state.speed<0)
  if(name?.startsWith('brake-'))assert.equal(state.speed,0)
 },large?1209288216:96)
}
