// Follow the pilot from the disc over a runway of ordinary plates.
import assert from 'node:assert/strict'
import {drive} from './desktop-drive.mjs'

async function runway(){
 const {make,spec,world}=await import('/src/data.js')
 const air=world('start').filter(b=>b.key.startsWith('start#28.'))
 const model=world('world/world_000')
 for(const b of air){
  b.pos=[b.pos[0]-10,b.pos[1]-15,b.pos[2]-26]
  if(spec(b.key).controller)b.changes={'MAXIMUM SPEED':.42,'MAXIMUM ACCELERATION':1.5,'PATH LENGTH':120,'PATH WIDTH':120,'FIGURE-OF-EIGHT':false}
 }
 model.push(...air)

 // Repeating stripes make the pitch and forward displacement visible.
 for(let z=59;z<=143;z+=12){
  for(const x of [71,77])model.push({...make('bricks/05061201_l302800',[x,0,z]),color:7})
  model.push({...make('bricks/05020401_l302000',[76,.4,z+4]),color:4})
  for(const x of [68,84])model.push({...make('bricks/00020203_l300300',[x,0,z]),color:z%24===11?1:0})
 }
 for(const [x,z] of [[50,57],[91,63],[57,95],[96,110],[56,139],[91,130]]){
  model.push(make('bricks/20050519_l347100',[x,0,z]))
 }
 creator.ed.commit(model,[])
}

export async function captureRunway(page){
 // Match the two Windows ignition delays and the order in which
 // the independently timed tail and main rotors become active.
 const small=page.viewportSize().width===800
 const seed=small?141351944:3422821968
 const lead=small?168:167
 let yaw=0,depth=2011320
 await drive(page,'runway',runway,(state,label,ms,name)=>{
  const [x,y,z]=state.pos,[pitch,heading]=state.rot
  assert.equal(state.limit,Math.fround(.42))
  assert.ok(Math.abs(y-1296)<=2&&Math.abs(x-2005520)<=2,'Pilot left the runway')
  assert.ok(z<=depth,'Reversed in flight')
  if(label!=='run'){
   // The on-ground brake marker does not stop an airborne pilot.
   assert.equal(state.speed,Math.fround(-.378),label)
  }
  if(name){
   if(label==='up')assert.ok(pitch>0)
   if(label==='down')assert.ok(pitch<0||Number(name.split('-')[1])<168)
   if(label==='right')assert.ok(heading>yaw)
   if(label==='left')assert.ok(heading<yaw)
   if(label==='auto')assert.equal(heading,0)
  }
  yaw=heading
  depth=z
 },seed,lead)
}
