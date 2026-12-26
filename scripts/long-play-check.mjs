// Accelerate the real 25 Hz Play updates without rendering or audio
// hardware. The desktop suite checks the rendered, timed interactions.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,startViewer,lib,dims,unit} from '../src/data.js'
import {installTemplates,writeLca,sceneFromLca} from '../src/lca.js'
import {catalogueWorld} from '../src/handles.js'
import {keyBinding} from '../src/input.js'
import {scriptRandom} from '../src/random.js'
import {Editor} from '../src/editor.js'
import {makeApp} from './test-play.mjs'

const data=file=>JSON.parse(gunzipSync(readFileSync('public/art/'+file+'.bin')))
install(data('library'))
installTemplates(data('native'))
startViewer()
const minutes=Number(process.argv.find(s=>s.startsWith('--minutes='))?.slice(10)??1)
assert(Number.isInteger(minutes)&&minutes>0)
const frames=minutes*60*25
const scenes=['start',...lib.categories.world,...lib.categories.myworlds]
const press=key=>keyBinding({code:key,key:key==='Space'?' ':key},true)
const road=[['ArrowUp'],['ArrowUp','ArrowRight'],['ArrowLeft'],['Space'],['ArrowDown'],['Space']]
const shape=b=>[...b.pos,...dims(b)].map(n=>Math.round(n*unit)+0).join(' ')
const finite=v=>v.every(Number.isFinite)
const totals={ticks:0,worlds:0,controls:0,shots:0,launches:0,parts:0}
for(const [index,key]of scenes.entries()){
 scriptRandom.seed(139485744+index*8)
 const pieces=catalogueWorld(key)
 const {app,play,sounds}=makeApp(pieces,true,null,1000+index*minutes*60000)
 const ed=app.ed=new Editor(app.view,app.audio,{async store(){}})
 ed.model=ed.savedModel=pieces
 ed.current=key
 const {fragments}=play.explosives
 const launch=fragments.launch
 let launches=0,controls=0,shots=0
 fragments.launch=function(...args){launches++;return launch.apply(this,args)}
 const pool=play.projectiles
 const rounds=pool?.stock.slice()
 const spring=[...play.poses.values()].flatMap(p=>p.controls).find(c=>c.action==='drag'&&c.runtime.armed)?.runtime
 if(pool){
  const take=pool.take
  pool.take=function(...args){
   const shot=take.apply(this,args)
   if(shot)shots++
   return shot
  }
 }
 const original=new Map(pieces.map(b=>[b.id,shape(b)]))
 const verify=(test,issue)=>{if(!test)throw Error(key+' at '+play.elapsed+' ms: '+issue)}
 const check=()=>{
  const camera=app.view.scriptCamera||app.view.camera
  verify(finite(camera.position.toArray())&&finite(camera.quaternion.toArray()),'camera')
  const spin=fragments.stock.concat(fragments.active.filter(f=>f.wrapped).map(f=>f.id))
  verify(spin.length===lib.fragmentStock.length&&new Set(spin).size===spin.length&&spin.every(id=>lib.fragmentStock.includes(id)),'fragment stock')
  for(const f of fragments.active)verify(finite(f.current)&&finite(f.velocity)&&finite(f.spin),'fragment')
  if(pool){
   const accounted=new Set([...pool.stock,...pool.active.keys()])
   verify(rounds.every(id=>accounted.has(id))&&pool.stock.length+pool.active.size===rounds.length,'ammunition')
  }
  for(const {mesh}of play.poses.values())verify(finite(mesh.position.toArray())&&finite(mesh.quaternion.toArray())&&finite(mesh.scale.toArray()),'pose')
  for(const a of play.units)if(a.runtime?.root)verify(finite(a.runtime.root.pos)&&finite(a.runtime.root.rot),'driver')
  sounds.length=0
 }
 for(let i=0;i<frames;i++){
  const phase=i%750
  if(i%375===0)play.time(['DAY','NIGHT','REAL','DAY'][Math.floor(i/375)%4])
  if(phase===0){
   play.input.clear()
   const actors=play.units.filter(a=>a.movable&&!a.destroyed)
   if(actors.length){
    play.choose(actors[Math.floor(i/750)%actors.length])
    play.takeControl()
    controls++
   }
  }
  if(phase<450&&phase%75===0&&play.controlled){
   play.input.clear()
   for(const key of road[phase/75])play.key(press(key))
   play.mode=1+Math.floor(phase/150)
  }
  if(phase===450){play.input.clear();play.auto()}
  if(phase===550)play.free()
  if(spring&&!spring.pose.debris&&!spring.fired){
   if(phase===100){spring.pressed=spring.clicked=true;spring.pull=0}
   if(phase===103)spring.pull=-170
   if(phase===106)spring.pressed=false
  }
  play.step()
  if(i%25===24)check()
  if((i+1)%15000===0&&i+1<frames)console.log(key,(i+1)/1500,'minutes,',shots,'shots,',launches,'flying pieces')
 }
 verify(play.elapsed===minutes*60000,'clock')
 play.stop()
 const saved=ed.savedPieces
 for(const b of saved)assert.equal(shape(b),original.get(b.id),key+' placement')
 assert.equal(saved.length+(ed.recoveredShots?.length??0),pieces.length)
 const copy=sceneFromLca(writeLca(saved))
 assert(copy.world)
 assert.deepEqual(copy.model.map(shape).sort(),saved.map(shape).sort(),key+' world round trip')
 console.log(key,play.elapsed/1000+'s',controls,'controls',shots,'shots',launches,'flying pieces',saved.length,'reopened')
 totals.ticks+=frames
 totals.worlds++
 totals.controls+=controls
 totals.shots+=shots
 totals.launches+=launches
 totals.parts+=saved.length
}
assert(totals.controls&&totals.shots&&totals.launches)
console.log('Continuous Play and world reload passed',JSON.stringify(totals))
