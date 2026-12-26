// Run the same actors together. Each sees positions committed by
// preceding callbacks and still sees the previous poses of later actors.
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {install,world,origin,unit,startViewer,spec,walk} from '../src/data.js'
import {changeProperties} from '../src/figures.js'
import {Vehicle,roadData} from '../src/vehicle.js'
import {Editor} from '../src/editor.js'
import {installTemplates,writeLca,readLca,sceneFromLca} from '../src/lca.js'
import {catalogueWorld,loadWorldSlots,viewHandle} from '../src/handles.js'
import {makeApp} from './test-play.mjs'
import {keyBinding} from '../src/input.js'
import {event} from './scan-codes.mjs'
import {scriptRandom} from '../src/random.js'
import {catalogueDisplay,displayCount} from './catalogue-world.mjs'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
const args=process.argv.slice(2)
const walking=args.includes('--walking')
const spatial=walking||args.includes('--spatial')
const handoff=spatial||args.includes('--handoff')
const soundTools=spatial&&await import('./audio-probe.mjs')
const ignition=args.includes('--ignition')
const landings=args.includes('--landings')
assert([landings,handoff,ignition].filter(Boolean).length<=1)
const mixed=landings||handoff||ignition||args.includes('--catalogue')
const requested=args.filter(arg=>!['--catalogue','--handoff','--ignition','--landings','--spatial','--walking'].includes(arg))
if(mixed){
 installTemplates(data('native'))
 startViewer()
}
const stock=mixed?null:JSON.parse(readFileSync('analysis/cad/traffic.json'))
const keys=mixed?Array.from({length:displayCount},(_,i)=>String(i)):Object.keys(stock)

// The UI sends keyboard events to the viewer. The controller remains
// available to the previous driver for its final user-controlled step.
function controller(play,lineup){
 const pad={connected:true,axes:[0,0],buttons:Array.from({length:16},()=>({pressed:false}))}
 let calls=0,held=[],focus=-1
 const read=play.input.readPad.bind(play.input)
 play.input.readPad=value=>read(value===null||!pad.connected?null:pad)
 for(const a of lineup){
  const host=a.runtime.scripts[978].host,joystick=host.Joystick
  host.Joystick=(...args)=>{calls++;return joystick(...args)}
 }
 function send([index,scans,axes]){
  if(focus!==index){
   play.choose(lineup[index])
   play.takeControl()
   focus=index
  }
  for(const scan of held)if(!scans.includes(scan))play.input.up(event(scan))
  for(const scan of scans)if(!held.includes(scan))play.key(keyBinding(event(scan),true))
  held=scans
  pad.connected=!!axes
  if(axes){
   pad.axes=axes.slice(0,2).map(n=>n/32767.5-1)
   pad.buttons.forEach((b,j)=>b.pressed=!!(axes[2]&(1<<j)))
  }
 }
 function check(i,frame,match){
  const [index,,,,lens,stick,control]=frame
  const rig=play.rig,a=lineup[index].runtime
  match(i,'lens',[...rig.pos,...rig.offs,...rig.rot.map(word),word(rig.yaw[0]),rig.type],lens)
  match(i,'stick',[calls,+play.input.joystick,...play.input.nJoy],stick)
  match(i,'control',[...[10,11,12].map(k=>a.counters[k]||0),...[9,14,15].map(k=>a.markers[k]||0)],control)
 }
 return {send,check}
}

const word=x=>Math.round(x*65536/360)<<16>>16
const names=['SPEED','TOP SPEED','REVERSE','HIT BRAKES','STOPPED','PHASE']
function checkLandings(key,play,actors,members){
 // Use the normal movement and chassis transforms. The disc probe
 // asks IntersectTree only about object 0, so remove all other targets.
 play.step()
 play.space.grid=null
 play.space.targets=[]
 play.space.airborne=[]
 const checks=JSON.parse(readFileSync('analysis/cad/catalogue-return/'+key+'-landings.json'))
 assert.deepEqual(checks.map(([driver])=>driver),members.filter(([,kind])=>kind===3).map(([id])=>id))
 let count=0
 for(const [driver,heights]of checks){
  const a=actors.get(driver)
  assert(a?.isPilot)
  const r=a.runtime
  assert.equal(heights.length,90)
  for(const [x,y,z,height]of heights){
   r.root.rot=[x,y,z].map(v=>v*360/65536)
   // Both sides of the boundary must agree to one native unit.
   for(const offset of [-1,0]){
    r.root.pos[1]=height+offset
    assert.equal(r.collision(),offset,`world ${key}, pilot ${driver}, rotation ${[x,y,z]}, height ${height+offset}`)
   }
   count++
  }
 }
 return count
}

let errors=0,total=0,count=0,drivers=0,pilots=0,collisions=0,cues=0
let frames=0,switches=0,reads=0,blasts=0
for(const key of requested.length?requested:keys){
 assert(keys.includes(key),key)
 const suffix=walking?'-walking.json':spatial?'-spatial.json':handoff?'-handoff.json':ignition?'-ignition.json':'-traffic.json'
 const [members,scripts,initial,scheduled,route]=mixed?
  JSON.parse(readFileSync('analysis/cad/catalogue-return/'+key+suffix)):stock[key]
 if(landings&&!members.some(([,kind])=>kind===3))continue
 const samples=handoff&&members.length?[initial,...route.map(row=>row[3])]:initial
 let model
 if(mixed){
  const bytes=writeLca(catalogueDisplay(Number(key)).items)
  model=sceneFromLca(bytes).model
  loadWorldSlots(model,catalogueWorld('start'))
  if(walking){
   // Use the file's world handles to edit exactly the free figures
   // chosen in Build. In scene 6 a sixth standing figure belongs to
   // a model. In the three rotated scenes it has its own top-level
   // entry. Read the saved tree before flattening it for Build.
   const free=readLca(bytes).children.filter(n=>
    n.kind==='minifig_town'&&n.props.TYPE===0&&n.pos[1]===0)
   const ids=new Set(members.map(([id])=>id))
   const positions=model.filter(b=>ids.has(viewHandle(b,0))).map(b=>
    b.pos.map((v,i)=>origin[i]+Math.round(v*unit)))
   assert.deepEqual(positions.sort(),free.map(n=>n.pos).sort(),'Free walkers in '+key)
   for(const b of model)if(ids.has(viewHandle(b,0))){
    const {controller}=spec(b.key)
    assert.equal(controller.kind,'minifig_town')
    assert.equal(controller.props.TYPE,0)
    assert.equal(b.pos[1],0)
    Object.assign(b,changeProperties(b,{TYPE:1}))
   }
  }
 }else model=world(key)
 const originals=new Map(model.map(b=>[b.id,b]))
 function objectID({pose,node}){
  if(!mixed)return node.id
  const b=originals.get(pose.b.id)
  const index=[...walk(spec(b.key).root)].findIndex(n=>n.id===node.id)
  assert(index>=0,'missing contact body '+node.id)
  return viewHandle(b,index)
 }
 const actorID=a=>objectID(a.runtime.driver)
 scriptRandom.seed(128)
 const {play}=makeApp(model,false,null,0,mixed?model:undefined)
 if(mixed){
  const selected=play.units.filter(a=>a.movable&&(walking?a.walker:['fly','drive'].includes(a.runtime.program.name)))
  const ids=selected.map(a=>[actorID(a),a.walker?1:a.isPilot?3:2])
  assert.deepEqual(ids.sort((a,b)=>a[0]-b[0]),members.slice().sort((a,b)=>a[0]-b[0]))
  pilots+=ids.filter(([,type])=>type===3).length
  drivers+=ids.filter(([,type])=>type===2).length
  if(!members.length){
   assert.equal(samples.length,0)
   play.stop()
   continue
  }
 }
 assert.equal(samples.length,handoff?321:ignition?7:361)
 const actors=new Map(play.units.filter(a=>a.runtime).map(a=>[actorID(a),a]))
 const lineup=members.map(([id])=>actors.get(id))
 const full=play.schedule
 play.schedule=play.schedule.filter(e=>e.actor&&lineup.includes(e.actor))
 assert.deepEqual(play.schedule.map(e=>actorID(e.actor)),scripts.filter(id=>members.some(m=>m[0]===id)))
 // The native comparison leaves unselected scripts idle from the
 // first tick. Recreate only the chosen actors against the same field
 // and reset the shared random history before their initial callbacks.
 // The other actors have already started with makeApp's dummy device.
 // Give only the replayed actors the real mixer and its sample clock.
 const initialAudio=play.audio
 const audio=spatial&&soundTools.audioProbe()
 if(spatial){
  play.audio=play.app.audio=audio.mixer
  audio.mixer.playMode(true)
 }
 const roads=roadData(play.app.ed.model,play.view)
 scriptRandom.seed(128)
 for(const {actor} of play.schedule){
  actor.origin=actor.runtime.initialCorner.map((n,i)=>(n-origin[i])/unit+actor.size[i]*.5)
  actor.eye.lenses.clear()
  actor.runtime=new Vehicle(play,actor,roads)
 }
 // A hinge on the first frame can cache the collision hierarchy.
 // Those nodes follow the original actors. Discard them when replacing
 // the actors for the isolated replay so both passes see the new poses.
 play.space.enclosures=play.space.trialDisplay=null
 if(mixed){
  // The isolated scheduler leaves the blast and hinge scripts idle.
  // Hold their initial CAD poses, including the truck collision panels.
  play.explosives.impactObject=play.explosives.impact=()=>{}
  for(const {c}of play.hinges.joints){
   c.angle=0
   c.motion?.identity()
  }
  play.space.refresh()
 }
 if(landings){
  const angles=checkLandings(key,play,actors,members)
  console.log(key,angles,'landing angles')
  total+=angles
  play.stop()
  continue
 }
 let device
 if(handoff){
  play.schedule=full.filter(e=>play.schedule.includes(e)||e.system&&[888,1024].includes(e.id))
  const expected=scheduled.filter(id=>id===888||id===1024||members.some(row=>row[0]===id))
  assert.deepEqual(play.schedule.map(e=>e.actor?actorID(e.actor):e.id),expected)
  device=controller(play,lineup)
 }
 const contacts=[],sounds=[],detonations=[]
 const moving=play.space.moving.bind(play.space)
 play.space.moving=(runtime,...args)=>{
  const hit=moving(runtime,...args)
  contacts.push(hit===-1?-1:hit?objectID(hit):0)
  return hit
 }
 for(const actor of lineup){
  const a=actor.runtime
  if(handoff){
   const explode=a.program.host.Explode
   a.program.host.Explode=(id,r)=>{
    // Compare the object handle and the original single-precision
    // radius on the SCL stack before CAD rounds it to an integer.
    const target=id===a.collider?contacts.at(-1):actorID(actor)
    const raw=new Int32Array(new Float32Array([r]).buffer)[0]
    detonations.push([target,raw])
    return explode(id,r)
   }
  }
  if(spatial)continue
  const sound=a.program.host.sound
  a.program.host.sound=(id,pitch,volume,channel)=>{
   sounds.push([id,pitch,volume])
   return sound(id,pitch,volume,channel)
  }
  if(a.figure)a.figure.host.sound=a.program.host.sound
  // The isolated SS3D interpreter has no sound device. RiderInput.controls
  // returns 1 for every positive channel for the whole run. A timed dummy
  // clip here would release the greeting's wait loop early, and the next
  // random draw would then go to a different driver.
  for(const {host}of [a.program,a.figure].filter(Boolean))host['sound?']=id=>+(id>0)
 }
 const diff={}
 function match(i,label,value,target){
  if(JSON.stringify(value)===JSON.stringify(target))return
  if(!diff[label])console.log(key,i,label,JSON.stringify(value),JSON.stringify(target))
  diff[label]=(diff[label]||0)+1
  errors++
 }
 for(const [i,[clicks,poses,hits,sfx]]of samples.entries()){
  if(i){
   if(spatial)audio.context.currentTime=i*.04
   if(handoff)device.send(route[i-1])
   contacts.length=sounds.length=detonations.length=0
   for(const a of lineup){
    const rt=a.runtime
    rt.clicked=clicks.includes(actorID(a))
    if(walking){
     if(rt.clicked)rt.pressed=true
     if(i>=19)rt.pressed=false
     if(rt.pressed)rt.mouseX=206+4*i
    }
   }
   if(ignition&&i===samples.length-1){
    // The saved hierarchy goes through the real editor and writer.
    const ed=play.app.ed=new Editor(play.view,play.app.audio,{async store(){}})
    ed.model=ed.savedModel=model
    ed.current='world/world_000'
    play.stop()
    const disk=new Map([...walk(readLca(writeLca(ed.savedPieces)))].map(n=>[n.id,n]))
    for(const [j,[id]]of members.entries()){
     const {props}=disk.get(id)
     match(i,'saved '+id,names.map(k=>+props[k]),poses[j].slice(6))
    }
   }else play.step()
   if(handoff){
    const frame=route[i-1]
    device.check(i,frame,match)
    match(i,'detonation',detonations,frame[7])
    if(i>1&&route[i-2][0]!==frame[0])switches++
    frames++
    blasts+=detonations.length
   }
   match(i,'hits',contacts,hits.map(pair=>pair[1]))
   if(!spatial)match(i,'sound',sounds,sfx)
   count+=hits.length
   collisions+=hits.filter(([,id])=>id).length
   cues+=sfx.length
  }
  if(spatial)await audio.compareFrame(i,sfx,(t,label,value,target,source)=>{
   match(t,'audio '+label+' from '+source,value,target)
  })
  for(const [j,a]of lineup.entries()){
   const rt=a.runtime
   const pose=[...rt.root.pos,...rt.root.rot.map(word),...names.map(k=>rt.props[k])]
   if(walking)for(const id of rt.driver.children.slice(3)){
    const part=rt.body(id)
    pose.push(...part.rot.map(word),...part.pos)
   }
   match(i,(walking?'walker ':'driver ')+members[j][0],pose,poses[j])
   total++
  }
 }
 if(handoff)reads+=route.at(-1)[5][0]
 console.log(key,samples.length,'ticks',diff)
 if(spatial){
  audio.mixer.silence()
  play.audio=play.app.audio=initialAudio
 }
 if(!ignition)play.stop()
}

assert.equal(errors,0)
if(!requested.length){
 assert.equal(total,walking?62595:landings?1800:handoff?39804:ignition?868:mixed?44764:5776)
 if(walking)assert.deepEqual([frames,switches],[12800,120])
 else if(landings)assert.equal(pilots,20)
 else if(mixed)assert.deepEqual([drivers,pilots],[104,20])
 if(handoff&&!walking)assert.deepEqual([frames,switches],[11520,108])
}
if(walking)console.log(total*10,'animated parts checked including held tools')
if(handoff)console.log(frames,'control and camera frames,',switches,'handoffs,',reads,'controller reads,',blasts,'explosion commands')
if(landings)console.log(total*2,'floor probes on',pilots,'aircraft matched CAD')
else console.log(total,'actor states,',count,'contact checks,',collisions,'hits and',cues,spatial?'DirectSound commands matched SS3D':'sound cues matched SS3D')
