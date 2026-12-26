import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {checkFlight} from './flight-check.mjs'
import {install} from '../src/data.js'
import {launcher,input} from './replay-launch.mjs'

install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const rows=JSON.parse(readFileSync('analysis/cad/launcher-reference.json'))
const word=x=>Math.round(x*65536/360)<<16>>16
let samples=0,queries=0,launches=0,reloads=0
for(const [i,[key,id,pull,frames,explosions,turns,result]]of rows.entries()){
 if(process.argv.length>2&&!process.argv.slice(2).includes(String(i)))continue
 const {play,pose,r,pool}=launcher(key,id,turns)
 const hits=[],sounds=[]
 const sound=r.script.host.sound
 r.script.host.sound=(n,p,v,c)=>{sounds.push([n,p,v]);return sound(n,p,v,c)}
 let launched=false
 for(const [[time,pressed,height],wait,parts,state,contacts,audio]of frames){
  const label='Launch '+i+' at '+time+' ms'
  samples++
  hits.length=sounds.length=0
  input(r,[time,pressed,height])
  assert.equal(+!!r.script.pc,wait,label+' wait')
  const result=parts.map((_,j)=>[r.positions[2+j][1],r.heights[2+j]])
  assert.deepEqual(result,parts.map(p=>p.slice(0,2)),label+' spring')
  assert.equal(+!r.fired,parts[0][2],label+' visibility')
  assert.deepEqual(sounds,audio,label+' sound')
  const shot=r.shot
  if(shot&&!launched){
   launches++
   launched=true
   const probe=shot.collision.bind(shot)
   shot.collision=()=>{
    const hit=probe()
    hits.push(shot.hit?.node?.id??hit)
    return hit
   }
  }
  pool.update(time)
  const got=shot?[...shot.pos,...shot.angles.map(word),...['LAUNCH','SPEED','X STEP','Y STEP','Z STEP'].map(k=>shot.props[k])]:null
  assert.deepEqual(JSON.parse(JSON.stringify(got)),state,label+' trajectory')
  queries+=contacts.length
  assert.deepEqual(hits,contacts,label+' collisions')
 }
 assert.deepEqual(play.explosives.queue.map(q=>[q.projectile.id,q.radius]),explosions,'Explosion '+i)
 if(result){
  const [expected,alive,end,stock]=result
  const panel=play.explosives
  const when=frames.at(-1)[0][0]
  play.t=(2000+when)/1000
  panel.update()
  assert.equal(!pose.debris,alive,'Launcher survived '+i)
  const identify=new Map([...play.poses.values()].map(p=>[p.mesh,p.ranges[0].node.id]))
  identify.set(r.shot.mesh,r.shot.id)
  for(const f of panel.fragments.active)checkFlight(f)
  const objects=panel.fragments.active.map(f=>[identify.get(f.mesh),f.wrapped,f.start,f.velocity,f.pos,f.size,f.current,f.spin])
  assert.deepEqual(objects,expected,'Launch '+i+' debris')
  if(alive)for(let j=1;j<=end;j++){
   play.t=(2000+when+j*40)/1000
   r.update(play.t)
   pool.update(play.t*1000)
   panel.update()
   for(const f of panel.fragments.active)checkFlight(f)
   assert.equal(!!r.fired,j!==end,'Reload '+i+' at tick '+j)
  }
  if(alive)reloads++
  assert.deepEqual(pool.stock,stock,'Projectile order '+i)
 }
 play.stop()
}
assert.equal(rows.length,18)
console.log(launches,'catapult launches,',samples,'ticks and',queries,'projectile contacts,',reloads,'reloads')
