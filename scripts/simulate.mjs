import fs from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,world,make,spec,dims,center} from '../src/data.js'
import {localStuds,studs,connected,linked} from '../src/connections.js'
import * as T from 'three'
install(JSON.parse(gunzipSync(fs.readFileSync('public/art/library.bin'))))
import {StudLink} from '../src/pin.js'
import {DriverInput,keyBinding,axisValue} from '../src/input.js'
import {calculateGuide,routeTargets} from '../src/guides.js'
import {Daylight} from '../src/time.js'
import {scriptRandom} from '../src/random.js'
import {makeApp,isolatedFragments} from './test-play.mjs'
import {mount} from '../src/viewpoint.js'
import {unit,origin,sub} from '../src/data.js'
import {expand} from '../src/data.js'
import assert from 'node:assert/strict'
const {compass,dashboard,flightDisplay,InstrumentClock,Instruments}=await import('../src/instruments.js')
const {manualHinge,hingeSides}=await import('../src/hinges.js')
// SCL 063 compares against the clock of the viewer. Only later flashes
// are timed from a previous transition. A tie at the threshold waits.
{
 for(const base of [0,500,501,30000]){
  const light=make('action/500_010103_standardlamp',[60,0,111])
  light.changes={'FLASHING RATE':500,FLASHING:true}
  const rotor=make('action/400_040403_l9260',[70,0,111])
  rotor.changes={Mode:3,Period:4000}
  const {play}=makeApp([light,rotor],false,null,base)
  const lamp=play.schedule.find(s=>s.control?.action==='lamp').control.runtime.script.locals
  const motor=play.hinges.joints[0].c
  assert.equal(lamp[3],+(base>500))
  assert.equal(lamp[7],base>500?base:0)
  assert.equal(motor.runtime.script.locals[10],base)
  assert.equal(motor.angle,0)
  play.step()
  assert.equal(play.elapsed,40)
  assert.equal(lamp[3],+(base>0))
  assert.equal(lamp[7],base===500?540:base)
  assert.equal((motor.angle+360)%360,3)
  play.stop()
 }
 console.log('Flashing lights and rotor timing across the Build to Play switch passed')
}
// Keep the renderer out of this test and drive the game at 25 frames per
// simulated second. A repeatable random sequence keeps collisions reproducible.
scriptRandom.seed(128)
// Compare complete paths, including the intermediate updates on a slow
// display. SCL's position rounding made these diverge on high refresh screens.
assert.equal(lib.frameMs,40)
for(const key of ['minifig/minifig_0','transport/18031810_motorbike','transport/18031910_bikerbobtrike']){
 let reference
 for(const hz of [25,10,15,20,24,30,50,60,90,120,144]){
  scriptRandom.seed(128)
  const b=make(key,[75,0,60])
  if(key.startsWith('minifig'))b.changes={TYPE:1,SEATED:false}
  const {play}=makeApp([b])
  const a=play.units[0],rt=a.runtime
  play.choose(a);play.takeControl();rt.clicked=true
  const t0=play.last,trace=[]
  const step=play.step.bind(play)
  play.step=()=>{
   step()
   trace.push([...a.pos,...rt.root.rot,rt.props.SPEED,rt.counters[10],rt.counters[11]])
  }
  for(let i=1;i<=6*hz;i++){
   if(i===hz+1)play.key(keyBinding({key:'ArrowUp'},true))
   if(i===4*hz+1)play.key(keyBinding({key:'ArrowLeft'},true))
   play.tick(t0+i*1000/hz)
  }
  assert.equal(trace.length,150)
  assert.equal(play.t,6)
  assert(Math.abs(rt.props.SPEED)>1)
  reference??=trace.slice()
  assert.deepEqual(trace,reference,key+' at '+hz+' Hz')
  play.paused=true
  play.tick(play.last+10000)
  assert.equal(play.t,6)
  play.paused=false
  play.tick(play.last+10000)
  assert.equal(play.t,6.2)
  play.stop()
 }
}
console.log('Identical paths at 11 display rates, pause and bounded catch-up passed')
// At 60 Hz the instrument can change while the 3D view is stationary.
// A 10 Hz display must read the same poses when it catches up.
for(const gap of [5,10,20,25,40,100,200]){
 const {app,play}=makeApp([make('transport/18031810_motorbike',[75,0,60])])
 // Use a representable fractional frame origin. Adding 15 to an
 // arbitrary performance.now() can round just below the interval.
 const mark=1024.5
 play.last=mark
 play.tick(mark+15)
 play.choose(play.units[0])
 app.panel.page='follow'
 const samples=[]
 play.instruments={last:0,interval:100,update(ms){
  this.last=play.instrumentClock.advance(ms,this.interval)
  samples.push([ms,play.elapsed])
 }}
 for(let t=15+gap;t<=615;t+=gap)play.tick(mark+t)
 assert.deepEqual(samples,[[115,80],[215,200],[315,280],[415,400],[515,480],[615,600]],'dial timer at '+gap+' ms')
 play.paused=true
 play.tick(play.last+2500)
 assert.equal(samples.length,6)
 play.paused=false
 play.tick(play.last+100)
 assert.deepEqual(samples.at(-1),[715,680])
 play.stop()
}
{
 const {app,play}=makeApp([make('transport/18031810_motorbike',[75,0,60])])
 play.choose(play.units[0])
 app.panel.page='follow'
 const poses=[]
 play.instruments={last:0,interval:100,update(time){
  this.last=play.instrumentClock.advance(time,this.interval)
  poses.push(play.elapsed)
 }}
 for(const delta of [80,19,1,19,1,80,200])play.tick(play.last+delta)
 assert.deepEqual(poses,[80,200,280,400])
 play.stop()
}
{
 const {app,play}=makeApp(world('start').filter(b=>b.key.startsWith('start#28.')))
 const pilot=play.units[0],clock=play.instrumentClock
 assert(pilot.isPilot)
 play.choose(pilot)
 app.panel.page='follow'
 let paints=0
 const {instruments:controls}=JSON.parse(fs.readFileSync('public/art/timers.json'))
 play.instruments={clock,last:0,interval:100,actor:pilot,controls,ctx:{},
  update:Instruments.prototype.update,paint(){paints++}}
 for(let i=0;i<2;i++)play.tick(play.last+100)
 assert.equal(clock.angle,.2)
 assert.deepEqual(clock.heading,compass(pilot.runtime.props.BEARING||0))
 const heading=clock.heading,arm=clock.speedNeedle
 play.monitorPanel=()=>{}
 app.panel.page='views'
 play.openMonitors()
 for(let i=0;i<10;i++)play.tick(play.last+100)
 assert(play.suite.suspended)
 assert.equal(paints,2)
 assert.equal(clock.tick,12)
 assert.equal(clock.heading,heading)
 assert.notDeepEqual(clock.speedNeedle,arm)
 play.selectView(1)
 assert.equal(play.subject,pilot)
 assert(Math.abs(clock.angle-1.2)<1e-9)
 play.openMonitors()
 for(let i=0;i<4;i++)play.tick(play.last+100)
 play.selectView(0)
 app.panel.page='main'
 assert.equal(play.subject,null)
 for(let i=0;i<3;i++)play.tick(play.last+100)
 assert(Math.abs(clock.angle-1.6)<1e-9)
 play.stop()
}
console.log('Independent dashboard, hidden pilot timer and movement clocks passed')
// A held CFG button is sampled again even if nothing has moved the
// mouse. Two parts can be waiting on mouseb() when the button lifts.
{
 const items=[60,65,70,75].map(x=>make('action/500_010203_rectlamp',[x,0,116]))
 const {play}=makeApp(items)
 const controls=items.map(b=>play.poses.get(b.id).controls[0].runtime)
 const states=()=>controls.map(c=>+c.props.ON)
 let target=0
 play.view.hit=()=>({brick:items[target],info:{path:[0]}})
 const button={button:0,clientX:120,clientY:180}
 play.down(button)
 play.step()
 target=1
 play.step()
 play.step()
 target=0
 play.step()
 assert.deepEqual(states(),[1,1,1,1])
 play.up()
 play.step()
 assert.deepEqual(states(),[0,0,1,1])
 target=-1
 play.down(button)
 play.step()
 target=2
 play.move({...button,clientX:155})
 play.step()
 target=-1
 play.step()
 play.up()
 play.step()
 assert.deepEqual(states(),[0,0,0,1])
 target=3
 play.down({...button,button:2})
 play.step()
 play.up()
 play.step()
 assert.deepEqual(states(),[0,0,0,1])
 play.down(button)
 play.up()
 play.step()
 assert.deepEqual(states(),[0,0,0,0])
 // Pressing both buttons suppresses further hits until only one
 // remains. Scripts that have already started still wait for release.
 target=-1
 play.down(button)
 play.step()
 target=0
 play.move({...button,buttons:3})
 play.step()
 target=1
 play.step()
 play.move({...button,buttons:1})
 play.step()
 play.move({...button,buttons:3})
 play.step()
 target=2
 play.move({...button,buttons:2})
 play.step()
 assert.deepEqual(states(),[0,0,0,0])
 play.up()
 play.step()
 assert.deepEqual(states(),[0,1,0,0])
 play.stop()
}
console.log('Held pointer, second object, blank start, both buttons and taps passed')
scriptRandom.seed(128)
// The first-person mount on a bicycle is separate from the monitor
// mount. Both have to rotate around the full width after a Build turn.
for(let rot=0;rot<4;rot++){
 const bike={...make('transport/18030710_bicycle',[20,0,26]),rot}
 const {play,app}=makeApp([bike])
 const rider=play.units[0]
 const {mesh,range}=rider.eye
 play.choose(rider)
 play.mode=2
 for(let frame=0;frame<40;frame++){
  play.tick(play.last+play.frameMs)
  const p=new T.Vector3(...range.node.size.map(n=>n>>1)).applyMatrix4(range.matrix)
  p.divideScalar(unit).applyMatrix4(mesh.matrix).multiplyScalar(unit).round()
  const eye=sub(mount(rider).absolute,origin)
  assert(p.distanceTo(new T.Vector3(...eye))<2,'bicycle lens '+rot)
  const camera=app.view.camera.position
  assert.deepEqual([camera.x,camera.y,-camera.z].map(v=>Math.round(v*unit)),eye)
 }
 play.suite.open()
 const frame=play.suite.frames[3]
 assert.equal(frame.actor,rider)
 assert.notEqual(play.suite.nodes.get(frame.lens).range,range)
 const monitor=app.view.camera.clone()
 play.suite.preview(monitor,1)
 const look=sub(frame.target.absolute,frame.offset)
 const dir=new T.Vector3(look[0],look[1],-look[2]).normalize()
 assert(dir.dot(monitor.getWorldDirection(new T.Vector3()))>.99999)
 play.stop()
}
console.log('First-person and monitor mounts on rotated bicycles passed')
// The head invokes 1024 again after movement. During a mode change
// that second call consumes the one-frame offset reset at byte 02870.
{
 const seen=new Set()
 for(const key of ['world/world_003','world/world_002','mymodels/m19980911174847']){
  const {play,app}=makeApp(key.startsWith('my')?expand(make(key)):world(key))
  for(const a of play.units){
   const r=a.runtime
   if(!r?.face)continue
   seen.add(r.face.name)
   play.choose(a)
   play.mode=2
   play.step()
   assert(play.rig.resample)
   const camera=app.view.camera.position
   assert.deepEqual([camera.x,camera.y,-camera.z].map(v=>Math.round(v*unit)),sub(mount(a).absolute,origin))
   const props=r.objects[r.driver.id]
   if(!a.aerial)assert.equal(props.DAMPING,Math.fround(.1))
   play.mode=3
   play.step()
   const position=camera.toArray()
   assert(play.rig.rot[0]!==0||a.aerial)
   play.step()
   assert.deepEqual(camera.toArray(),position)
   play.free()
   play.step()
   if(!a.aerial)assert.equal(props.DAMPING,1)
  }
  play.stop()
 }
 assert.deepEqual(seen,new Set(['face','face3','aerialFace','oldAerialFace']))
}
{
 const base=make('bricks/00020803_l300700',[40,0,40])
 const camera=make('action/010_camera',[39.5,1.2,37])
 const figure={...make('minifig/minifig_0',[39,1.2,43]),changes:{TYPE:2}}
 const {play}=makeApp([base,camera,figure])
 const [lens,driver]=play.units
 assert(lens.passenger&&driver.movable)
 play.choose(lens)
 play.mode=2
 const p=mount(lens).absolute
 for(let i=0;i<25;i++){
  play.step()
  const r=driver.runtime
  assert(play.rig.resample)
  assert.notEqual(r.objects[1024].ATTACHED,r.head)
  assert.equal(r.body(r.objects[1024].ATTACHED).range,lens.eye.range)
  assert.deepEqual(play.rig.target.absolute,mount(lens).absolute)
 }
 assert.notDeepEqual(play.rig.target.absolute,p)
 play.stop()
}
console.log('Face and aerial callbacks, camera changes and a vehicle-mounted lens passed')
// A walker initially rests on actual studs. Switching into Play must
// break that connection without lifting or moving the platform.
for(const manual of [false,true]){
 const walker={...make('minifig/minifig_0',[70,1.2,120]),changes:{TYPE:1,SEATED:false}}
 const base=make('bricks/00020403_l300100',[70,0,123])
 assert(linked(base,walker))
 const {play}=makeApp([base,walker])
 const a=play.units[0],rt=a.runtime
 assert.equal(a.group.length,1)
 assert.equal(rt.root,rt.driver)
 if(manual){
  play.view.canvas={getBoundingClientRect(){return {width:476,height:355,left:0,top:0}}}
  play.view.hit=()=>({brick:walker,info:{path:[3,0]}})
  play.down({button:0,clientX:236,clientY:142})
  for(let i=0;i<3;i++)play.step()
  play.move({clientX:206,clientY:142})
  play.step()
  play.up()
  assert(Math.abs(rt.root.rot[1])>40)
  assert(Math.abs(play.poses.get(walker.id).mesh.quaternion.y)>.25)
 }else{
  play.choose(a);play.takeControl()
  play.input.down(keyBinding({key:'ArrowUp'},true))
  for(let i=0;i<75;i++)play.step()
  assert(a.pos[2]<123)
  // 1128 rounds the requested descent (96 - 16) down to 32-unit
  // increments. A walker stepping off this brick settles at 32.
  assert.equal(rt.root.pos[1],32)
 }
 assert.deepEqual(play.poses.get(base.id).mesh.position.toArray(),base.pos)
 play.stop()
}
// A moving seat may precede or follow the active controller in the
// world. Mount and sound calculations must use the same moving parent.
for(const reverse of [false,true]){
 const base=make('bricks/00020803_l300700',[40,0,40])
 const passenger={...make('minifig/minifig_0',[39,1.2,37]),changes:{TYPE:0,SEATED:true}}
 const figure={...make('minifig/minifig_0',[39,1.2,43]),changes:{TYPE:2,SEATED:true}}
 const {play}=makeApp(reverse?[base,figure,passenger]:[base,passenger,figure])
 const driver=play.units.find(a=>a.movable)
 const rider=play.units.find(a=>a.passenger)
 assert.equal(driver.item.id,figure.id)
 assert.equal(rider.item.id,passenger.id)
 const rt=rider.runtime,car=driver.runtime
 const seat=driver.group.find(b=>b.b===passenger).body
 assert.deepEqual(driver.origin,[41,4.3,47.5625])
 play.choose(driver);play.takeControl()
 play.input.down(keyBinding({key:'ArrowUp'},true))
 play.input.down(keyBinding({key:'ArrowRight'},true))
 for(let i=0;i<120;i++){
  // SCL 888 consumes the pending turn after leaving the throttle loop.
  if(i===56){
   assert.equal(car.counters[11]||0,0)
   assert.equal(car.markers[15],1)
   play.input.up({key:'ArrowUp'})
  }
  play.step()
  const pivot=car.absolutePoint(seat.id,seat.pivot)
  assert.deepEqual(rt.absolutePoint(rt.driver.id,rt.driver.pivot),pivot)
  assert.deepEqual(rt.soundPoint().toArray(),sub(pivot,origin))
 }
 assert(Math.abs(car.root.rot[1])>20)
 assert(Math.hypot(...sub(driver.pos,driver.origin))>10)
 play.stop()
}
console.log('Walker release and drag, driver pivot, passenger pose and audio passed')
scriptRandom.seed(128)
const keys=['start',...Object.keys(lib.catalog).filter(k=>/^(world|myworlds)\//.test(k))]
for(const key of keys){
 try{
  const items=world(key)
  const {app,play,sounds}=makeApp(items)
  const poses=[...play.poses.values()]
  for(const {runtime:r,group}of play.units){
   if(!r)continue
   assert(r.acceptsClick(r.clickTarget.pose,r.clickTarget.range))
   for(const {b}of group){
    const p=play.poses.get(b.id)
    if(p!==r.driver.pose)assert(!r.acceptsClick(p,p.ranges[0]))
   }
  }
  console.log(key,play.units.map(a=>a.type+' '+a.group.length).join(', '),'joints',play.hinges.joints.map(e=>e.children.length).join(','))
  const start=play.last
  const cat=poses.find(p=>p.controls.some(c=>c.action==='drag'))?.controls.find(c=>c.action==='drag')?.runtime
  for(let frame=1;frame<520;frame++){
   if(frame===5){
    for(const unit of play.units)if(unit.runtime)unit.runtime.clicked=true
    if(cat){cat.pressed=cat.clicked=true}
   }
   if(frame===10&&cat)cat.pull=-240
   if(frame===14&&cat)cat.pressed=false
   if(frame===45)play.time('NIGHT')
   if(frame===375)play.time('DAY')
   if(play.units.length&&frame===200)play.choose(play.units[0])
   if(play.subject&&frame===250)play.mode=2
   if(play.subject&&frame===300)play.mode=3
   if(play.subject&&frame===400)play.free()
   play.tick(start+frame*play.frameMs)
   if(frame%20===0){
    for(const p of poses){assert(p.mesh.position.toArray().every(Number.isFinite),p.b.key);assert(p.mesh.quaternion.toArray().every(Number.isFinite),p.b.key)}
    assert(app.view.camera.position.toArray().every(Number.isFinite))
   }
  }
  for(const p of poses)if(p.position)assert(p.position.array.every(Number.isFinite),p.b.key)
  if(key==='start')assert(play.units.some(u=>u.speed!==0))
  play.stop()
 }catch(e){console.error(key,e.stack.split('\n').slice(0,5).join(' '));process.exitCode=1}
}

for(let i=0;i<48;i++){
 const key=Object.keys(lib.catalog).filter(k=>k.startsWith('minifig/'))[i]
 const b=make(key)
 b.changes={TYPE:1,SEATED:false,FACE:i%9,BACKPACK:i%3,HEADGEAR:i%31,'RIGHT HAND TOOL':i%19,'LEFT HAND TOOL':(i+1)%19}
 const {app,play,sounds}=makeApp([b])
 const a=play.units[0]
 assert(a?.runtime?.figure,key)
 const rt=a.runtime
 const expected=lib.scl.programs.minifigure.fields[29][1][i%9]
 assert(Math.abs(rt.props['SPEED/ACCEL FACTOR']-expected)<.001,key)
 assert.equal(rt.props['CRUISING ALTITUDE'],500+(i%9)*250)
 const now=play.last
 for(let j=1;j<=150;j++)play.tick(now+j*play.frameMs)
 assert(a.pos.every(Number.isFinite))
 assert(Math.hypot(...a.pos.map((v,j)=>v-a.origin[j]))>.2,key)
 play.stop()
}
console.log('48 minifigures controlled')
for(const [key,expected]of [
 ['18030710_bicycle','bike'],['18031810_motorbike','motor'],
 ['18031910_trike','trike'],['18031910_bikerbobtrike','bobTrike']
]){
 const b=make('transport/'+key,[60,0,60])
 const {play}=makeApp([b])
 const pose=play.poses.get(b.id)
 const rt=play.units[0].runtime
 assert.equal(rt.program.name,expected)
 // Built-in riders share a model with the wheels. The moving program
 // checks its immediate parent, one level below the model itself.
 assert(!rt.acceptsClick(pose,{path:[]}))
 assert(rt.acceptsClick(pose,{path:[0,1]}))
 assert(!rt.acceptsClick(pose,{path:[1]}))
 if(expected==='trike'){
  const cage=pose.ranges.find(r=>lib.meshes[r.node.shape]?.name==='Cage - Trike')
  assert.equal(cage.to-cage.from,24)
  assert.equal(pose.shade.getZ(cage.from),1)
  assert.equal(pose.source.attributes.shade.getZ(cage.from),0)
  assert.deepEqual([...pose.collisionRecords.values()][0].slice(1,6).map(v=>v[1]),[0,0,0,0,0])
 }
 if(expected==='bobTrike'){
  const jet=rt.exhaust
  try{
   const both=[jet.me,jet.host.sibling(jet.me)]
   const masks=()=>both.map(id=>{
    const r=rt.body(id).range
    return (pose.shade||pose.source.attributes.shade).getZ(r.from)
   })
   rt.props.SPEED=0;jet.run()
   assert.deepEqual(masks(),[1,1])
   let turn=0
   jet.host.random={sample:()=>turn++?0:1}
   rt.props.SPEED=-40;jet.run()
   assert.deepEqual(masks(),[0,0])
   rt.props.SPEED=5;jet.run()
   assert.deepEqual(masks(),[1,1])
  }finally{delete jet.host.random}
 }
 play.stop()
}
console.log('Rider programs, trike cage and exhaust on both sides passed')
let tested=0
for(const key of [...Object.keys(lib.catalog).filter(k=> (k.startsWith('transport/')||k.startsWith('models/'))&&spec(k).controller)]){
 // Start completed models on their original studs. A different
 // horizontal phase can leave the landing gear outside the vehicle.
 const pos=key.startsWith('models/')?sub(spec(key).root.pos,origin).map(v=>v/unit):[0,0,0]
 const items=expand(make(key,pos))
 try{
 const {play,app,sounds}=makeApp(items)
 for(const u of play.units.filter(a=>a.movable)){
 const rt=u.runtime, t0=play.last
 rt.clicked=true
 // A looping truck can return to the starting stud before the last frame.
 let moved=0
 for(let i=1;i<=180;i++){
  play.tick(t0+i*play.frameMs)
  moved=Math.max(moved,Math.hypot(...u.pos.map((p,j)=>p-u.origin[j])))
 }
 assert(moved>1,key+' did not move')
 tested++
 }
 play.stop()
 }catch(e){console.error(key);throw e}
}
assert(tested>=20)
console.log(tested,'vehicle simulations')

const toys=Object.keys(lib.catalog).filter(k=>!/^(start$|world\/|myworlds\/)/.test(k)&&
 spec(k).parts.some(n=>lib.mechanisms[n.record]))
let mechanisms=0
for(const key of toys){
 const {play}=makeApp(expand(make(key,[75,0,150])))
 const controls=[...play.poses.values()].flatMap(p=>p.controls.filter(c=>c.action==='mechanism'))
 const tick=n=>{for(let i=0;i<n;i++)play.tick(play.last+play.frameMs)}
 tick(4)
 for(const {runtime:r,target}of controls){
  const path=(r.moving[0]?.movableRange||target).path
  r.hit={path,button:0};r.pressed=true;r.buttons=1
 }
 tick(1)
 // A single 40-pixel jump makes the free digger bucket cross
 // ground level, so SCL rejects that entire move. Feed a real drag.
 for(let i=0;i<5;i++){
  for(const {runtime:r}of controls){r.px+=i<2?3:2;r.py+=8}
  tick(1)
 }
 tick(1)
 for(const {runtime:r}of controls)r.pressed=false
 tick(35)
 for(const {runtime:r,kind}of controls){
  if(r.moving.length)assert(r.moving.some(p=>!p.motion.equals(new T.Matrix4())),key+' '+kind)
  if(kind==='pennant'){
   const {frames,from}=r.flag.range
   assert.equal(frames.length,30)
   assert.equal(new Set(frames.map(f=>f.join())).size,30)
   assert.deepEqual(r.pose.position.array.slice(3*from,3*from+frames[0].length),frames[r.cell-1])
  }
  if(r.pose.position)assert(r.pose.position.array.every(Number.isFinite),key)
  mechanisms++
 }
 play.stop()
}
assert.equal(toys.length,54)
assert.equal(mechanisms,87)
for(const [x,blocked]of [[1,true],[4,false]]){
 const door=make('bricks/13010418_doorlefttb')
 const {play,sounds}=makeApp([door,make('bricks/00020203_l300300',[x,0,2])])
 const r=play.poses.get(door.id).controls[0].runtime
 r.hit={path:[],button:0}
 for(let i=0;i<40;i++)play.tick(play.last+play.frameMs)
 const angle=r.moving[0].part.rot[1]
 assert(blocked?angle>0&&angle<25:angle===90)
 assert.equal(sounds.includes('B0003'),blocked)
 play.stop()
}
console.log(mechanisms,'mechanisms in',toys.length,'catalogue models, door obstruction and clearance passed')
// The second tree cannot take a bend while a section on the first
// owns marker 60. Right+left also suspends the original movement.
{
 const key='bricks/20111128_palmtree'
 const trees=[make(key,[61,0,124]),make(key,[85,0,124])]
 const {play}=makeApp(trees)
 const controls=trees.map(b=>play.poses.get(b.id).controls[0].runtime)
 play.view.canvas={getBoundingClientRect(){return {width:476,height:355,left:0,top:0}}}
 let target=0
 play.view.hit=()=>({brick:trees[target],info:{path:controls[target].moving[1].movableRange.path}})
 const input=(x,buttons=1)=>({button:0,buttons,clientX:x,clientY:160})
 const angle=i=>controls[i].moving[1].part.rot.slice()
 play.step()
 play.down(input(130))
 play.step()
 play.move(input(134))
 play.step()
 const angle1=angle(0)
 play.move(input(139,3))
 play.step()
 const angle2=angle(0)
 target=1
 play.move(input(141))
 play.step()
 play.move(input(146))
 play.step()
 const angle3=angle(0),angle4=angle(1)
 play.up()
 play.step()
 play.down(input(146))
 play.step()
 play.move(input(149))
 play.step()
 play.up()
 play.step()
 const angle5=angle(1)
 assert(angle1[0]>0)
 assert.deepEqual(angle2,angle1)
 assert(angle3[0]>angle1[0])
 assert.deepEqual(angle4,[0,0,0])
 assert(angle5[0]>0)
 play.stop()
}
console.log('Palm section capture, simultaneous buttons and release passed')

{
 const expected=[0,1001,1002,0,1003,0,0,0,1004]
 assert.deepEqual(lib.joystickButtons,expected)
 const pad={axes:[],buttons:Array.from({length:16},()=>({pressed:false}))}
 const input=new DriverInput()
 for(let number=0;number<=16;number++){
  pad.buttons.forEach((button,index)=>button.pressed=index+1===number)
  assert.equal(input.sample(pad).buttons,expected[number]||0)
  assert.equal(input.joystick,false)
 }
 pad.buttons[7].pressed=true
 assert.equal(input.readPad(pad).buttons,1004)
 pad.buttons[2].pressed=true
 assert.equal(input.readPad(pad).buttons,0)
 pad.buttons[1].pressed=true
 assert.equal(input.readPad(pad).buttons,1002)
 for(const word of [0,1,27999,28000,28001,32767,32768,34999,35000,35001,65534,65535]){
  pad.axes=[word/32767.5-1,1-word/32767.5]
  const {padX,padY}=input.readPad(pad)
  assert.deepEqual([axisValue(padX),axisValue(padY)],[word,65535-word])
 }
 // The bike's first tick and the ignition wait skip 978. A button
 // that is released before the next call cannot change the mode.
 const {play}=makeApp([make('transport/18031810_motorbike',[75,0,150])])
 play.choose(play.units[0])
 play.takeControl()
 const driver=play.input,read=driver.readPad.bind(driver)
 driver.readPad=()=>read(pad)
 driver.down(keyBinding({key:'ArrowLeft'},true))
 driver.up({key:'ArrowLeft'})
 for(let tick=0;tick<18;tick++){
  if(tick===5)play.subject.runtime.clicked=true
  if(tick===15)play.auto()
  pad.buttons.forEach((button,i)=>button.pressed=i===7&&[0,6,15].includes(tick))
  pad.axes=[tick/100,0]
  play.step()
  assert.equal(driver.joystick,tick>=15)
  if(tick===0)assert.deepEqual(driver.nJoy,[0,0,0])
  if(tick>=5&&tick<=10)assert.deepEqual(driver.nJoy,[34078,32768,0])
  if(tick>=15)assert.deepEqual(driver.nJoy,[37683,32768,1004])
 }
 play.stop()
 console.log('WinMM button numbers, simultaneous presses, axis limits, ignition and final USER sample passed')
}

{
 const pad={buttons:[{pressed:false}],axes:[-1,-1]}
 const input=new DriverInput()
 assert.equal(Object.keys(lib.scl.keys).length,35)
 assert.equal(keyBinding({key:'8',code:'Numpad8'}).markers[11],1)
 assert.equal(keyBinding({key:'ArrowRight',ctrlKey:true}).markers[11],7)
 assert.equal(keyBinding({key:'z',metaKey:true}).markers[0],21)
 input.down(keyBinding({key:'j'},true))
 assert.equal(input.sample(pad).pad,true)
 input.down(keyBinding({key:'ArrowUp'},true))
 assert.equal(input.sample(pad).pad,false)
 input.up({key:'ArrowUp'})
 pad.buttons[0].pressed=true
 const resumed=input.sample(pad)
 assert(resumed.pad&&resumed.buttons&&!resumed.stop)
 assert.deepEqual([-1,0,1].map(axisValue),[0,32768,65535])
 const deck=new InstrumentClock()
 const pilot={isPilot:true}
 deck.select(pilot,3540)
 assert.equal(deck.advance(3639,100),0)
 assert.equal(deck.angle,null)
 assert.equal(deck.advance(3640,100),1)
 deck.advance(3640,100)
 assert.equal(deck.angle,.1)
 assert.equal(deck.dashboardAngle,.5)
 deck.select({},3700)
 deck.advance(17100,100)
 assert.equal(deck.angle,.1)
 assert.equal(deck.dashboardAngle,.5)
 deck.select(pilot,18360)
 deck.advance(18360+719*100,100)
 assert.equal(deck.dashboardAngle,360)
 deck.advance(18360+720*100,100)
 assert.equal(deck.dashboardAngle,0)
 deck.advance(18360+3598*100,100)
 assert(Math.abs(deck.angle-359.9)<1e-9)
 deck.advance(18360+3599*100,100)
 assert.equal(deck.angle,0)
 deck.advance(18360+3600*100,100)
 assert.equal(deck.angle,.1)
 assert.deepEqual(flightDisplay({ROLL:-.1,PITCH:3},false),{index:10,top:88})
 assert.deepEqual(flightDisplay({ROLL:60,PITCH:3},true),{index:9,top:115})
 assert.deepEqual(flightDisplay({ROLL:-60,PITCH:-10},true),{index:18,top:141})
 for(const dir of ['ArrowLeft','ArrowRight']){
  const {play}=makeApp([make('transport/18031810_motorbike',[75,0,150])])
  const a=play.units[0],rt=a.runtime
  const meter=()=>dashboard(rt.props,rt.counters[10])
  const press=key=>play.key(keyBinding({key},true))
  const release=key=>play.input.up({key})
  const frames=n=>{for(let j=0;j<n;j++)play.tick(play.last+play.frameMs)}
  press('ArrowUp')
  assert(!play.subject&&!play.controlled)
  play.choose(a)
  play.takeControl()
  rt.clicked=true
  frames(14)
  press('ArrowUp')
  frames(61)
  release('ArrowUp')
  assert.equal(meter().power,null)
  assert(rt.counters[10]>0&&meter().speed>0)
  const start=a.pos.slice()
  press(dir)
  frames(30)
  release(dir)
  const sign=dir==='ArrowLeft'?-1:1
  assert.equal(rt.counters[11],sign*14)
  assert((a.pos[0]-start[0])*sign>0&&a.pos[2]-start[2]>4)
  press(' ')
  release(' ')
  frames(10)
  assert.equal(rt.props.SPEED,0)
  assert.equal(rt.counters[10],0)
  assert.deepEqual(meter(),{power:null,speed:0})
  const key=sign>0?'ArrowUp':'ArrowDown'
  press(key)
  frames(52)
  assert(rt.props.SPEED*sign>0)
  assert(rt.counters[10]*sign>0&&meter().speed>0)
  assert.equal(meter().power,null)
  assert(dashboard(rt.props,rt.counters[10],true).power*sign>0)
  play.stop()
 }
 console.log('CFG keys, steering direction, brakes and joystick handoff passed')
}

// One adopted projectile per catapult. A landed shot continues as a
// fragment until CAD hides it. Only then can SCL unkill and return it.
{
 const {play,app}=makeApp(world('myworlds/u0001-target'))
 const launcher=[...play.poses.values()].flatMap(p=>p.controls).find(c=>c.action==='drag').runtime
 const pool=play.projectiles
 const projectileMask=()=>launcher.pose.geometry.attributes.shade.array[4*launcher.control.child(0).from+2]
 const advance=n=>{for(let i=0;i<n;i++)play.tick(play.last+play.frameMs)}
 const fire=()=>{
  launcher.pressed=launcher.clicked=true
  launcher.pull=0
  advance(3)
  launcher.pull=-170
  advance(3)
  launcher.pressed=false
  advance(3)
  assert(launcher.fired)
  assert.equal(projectileMask(),255)
  return launcher.shot
 }
 const shot=fire()
 // On the target world the linked turntable is scheduled after 975.
 // The new LAUNCH value only reaches its projectile on the next pass.
 const slot=play.schedule.findIndex(e=>e.system&&e.id===lib.projectileStock[0])
 assert(slot>=0&&slot<play.schedule.findIndex(e=>e.control?.runtime===launcher))
 assert.equal(shot.props.LAUNCH,1)
 advance(1)
 assert.equal(shot.props.LAUNCH,2)
 assert.equal(pool.stock.length,9)
 for(let i=0;i<200&&!shot.dead;i++)advance(1)
 assert(shot.debris&&shot.mesh.visible&&shot.dead)
 assert.equal(shot.props.LAUNCH,0)
 assert(shot.point().z>150)
 const landed=shot.mesh.position.clone()
 advance(3)
 assert(landed.distanceTo(shot.mesh.position)>1)
 for(let i=0;i<300&&shot.mesh.visible;i++){
  assert(launcher.fired)
  advance(1)
 }
 assert(!shot.mesh.visible)
 advance(1)
 assert(!launcher.fired&&!shot.mesh.parent)
 assert.equal(projectileMask(),0)
 assert.equal(pool.stock.length,10)
 const second=fire()
 // SS3D adopt inserts the spent brick at the front of object 975.
 assert.equal(second.id,shot.id)
 play.stop()
 assert(!app.view.objects.children.includes(second.mesh))
}
{
 const items=Array.from({length:11},(_,i)=>make('action/900_catapult',[32*i,0,40]))
 const {play}=makeApp(items)
 const catapults=[...play.poses.values()].map(p=>p.controls[0].runtime)
 for(const r of catapults)r.pressed=r.clicked=true
 for(let i=0;i<10;i++){
  if(i===3)for(const r of catapults)r.pull=-150
  if(i===6)for(const r of catapults)r.pressed=false
  play.tick(play.last+play.frameMs)
  // Free-standing launchers run ahead of 975. All ten available
  // projectiles see their command in the very same update.
  if(i===8)assert.deepEqual([...play.projectiles.active.values()].map(s=>s.props.LAUNCH),Array(10).fill(2))
 }
 assert.equal(play.projectiles.stock.length,0)
 assert.equal(play.projectiles.active.size,10)
 assert.equal(catapults.filter(r=>r.fired).length,10)
 play.stop()
}
console.log('Projectile flight, bounce, reloading, reuse and ten-shot stock passed')
for(const key of lib.categories.action){
 const b=make(key)
 const {play,sounds}=makeApp([b])
 const pose=play.poses.get(b.id)
 const controls=pose.controls
 const start=play.last
 let fired=false
 for(let i=1;i<241;i++){
  for(const c of controls){
   const r=c.runtime
   if(!r)continue
   if(i===45||i===182)r.clicked=r.pressed=true
   if(c.action==='drag'&&i>=45&&i<52)r.pull=-40*(i-45)
   if(i===52||i===190)r.pressed=false
   if(r.fired)fired=true
  }
  play.tick(start+i*play.frameMs)
  if(i%20===0&&pose.position)assert(pose.position.array.every(Number.isFinite),key)
 }
 if(key.endsWith('catapult'))assert(fired,key)
 if(spec(key).kind==='hinge'){
  for(const rot of [0,1,2,3]){
   const g=calculateGuide({...b,rot},{Mode:2})
   g.vm.run(350)
   assert(g.path.shown)
   assert(g.path.rot.every(Number.isFinite))
   assert(g.bodies[930].colors.some(c=>c===9))
  }
 }
 play.stop()
}
console.log(lib.categories.action.length,'action parts')
const palette=[]
const day=new Daylight({palette:i=>palette.push(i)})
day.set('NIGHT')
for(let i=0;i<=10;i+=2)day.update(i,false)
assert.equal(palette.at(-1),2)
day.update(11,true)
assert.equal(palette.at(-1),3)
day.update(12,false)
day.set('DAY')
for(let i=13;i<=23;i+=2)day.update(i,false)
assert.equal(palette.at(-1),0)
const a=make('bricks/00020403_l300100'),b=make(a.key,[10,0,0]),c=make(a.key,[0,1.2,0])
const link=new StudLink([a,c],[b])
link.update({brick:c,point:[.5,2.4,.5],normalY:1},true)
const moved=link.update({brick:b,point:[11.5,1.2,2.5],normalY:1},true)
assert.deepEqual(moved.map(o=>o.pos),[[11,1.2,2],[11,2.4,2]])
assert.equal(connected(b,[b,...moved]).length,3)
for(const eight of [true,false]){
 const path=calculateGuide(make('action/001_aerial'),{TYPE:3,'FIGURE-OF-EIGHT':eight},true)
 assert(path.path.shown&&path.line.shown)
 assert.equal(path.line.size[1],2116)
 assert.equal(path.path.pos[1],2500)
}
{
 const scene=world()
 const driver=scene.find(b=>b.key==='start#5'),pilot=scene.find(b=>b.key==='start#28.14')
 const auto=scene.find(b=>b.key==='start#3')
 for(const order of [[pilot,driver,auto],[driver,pilot],[auto,driver,pilot]]){
  assert.deepEqual(routeTargets(order,scene),[driver,pilot])
 }
 assert.deepEqual(routeTargets([driver],[driver]),[])
 assert.deepEqual(routeTargets([driver],scene,{'FOLLOW ROADS':true}),[])
 assert.deepEqual(routeTargets([auto],scene,{'FOLLOW ROADS':false}),[auto])
 const two=world('world/world_002')
 const aerial=two.find(b=>b.key==='world/world_002#8')
 assert.deepEqual(routeTargets([aerial],two),[aerial])
 assert.deepEqual(routeTargets([aerial],[aerial]),[])
 // An integral rider is checked without the town figure's leg tests.
 const trike=make('models/6426-trike and minifig blue')
 assert.deepEqual(routeTargets([trike],[trike]),[trike])
}
console.log('Palette, links and route guides passed')

// The ladder from the fire engine is authored on a different axis. All
// four rotations should extend by 1,000 units unless a brick blocks it.
for(const [key,rot]of [['action/040_ladder',0],['models/6554-fire engine#0',0],['action/040_ladder',1],['action/040_ladder',2],['action/040_ladder',3]]){
 for(const wall of [false,true]){
  const b=make(key,[20,0,30],rot)
  const r=(rot+Number(key.startsWith('models/')))%4
  const obstacle=make('bricks/00020403_l300100',[[20,0,35],[25,0,30],[20,0,47.5],[37.5,0,30]][r])
  const {play}=makeApp(wall?[b,obstacle]:[b])
  const pose=play.poses.get(b.id)
  const rt=pose.controls.find(c=>c.action==='extend').runtime
  rt.clicked=true
  for(let j=1;j<=90;j++)play.tick(play.last+play.frameMs)
  const travel=rt.script.locals[13]
  assert(wall?travel>0&&travel<1000:travel===1000,key)
  for(let j=1;j<=90;j++){
   if(j===1)rt.clicked=true
   play.tick(play.last+play.frameMs)
  }
  assert.equal(rt.script.locals[13],0)
  play.stop()
 }
}
console.log('Ladder extension, obstruction and retraction passed')
const trailers=Object.keys(lib.catalog).filter(k=>k.includes('and trailer'))
const chassisKeys=lib.categories.transport.filter(k=>spec(k).kind==='vehicle')
assert.equal(trailers.length,4)
assert.equal(chassisKeys.length,11)
function checkCoupling(items){
 const {play}=makeApp(items)
 const a=play.units.find(a=>a.runtime?.chassis),v=a.runtime,c=v.chassis
 assert.equal(v.program.locals[12],1)
 assert(play.scene.some(e=>e.actor===a),'Missing the chassis driver in Play')
 assert(v.solids.every(s=>s.bodies),'Missing a trailer collision body')
 const records=new Map(a.group.map(e=>[e,e.mesh.matrix.clone()]))
 const original=c.base.mesh.geometry.boundingBox.clone()
 const build=play.parts.originals.get(c.base.b.id)?.geo.boundingBox.clone()||original
 v.clicked=true
 let articulation=0
 for(let j=1;j<=350;j++){
  play.tick(play.last+play.frameMs)
  const diff=c.sections[0].rot[1]-c.sections[1].rot[1]
  articulation=Math.max(articulation,Math.abs((diff%360+540)%360-180))
  if(j%20)continue
  for(const section of c.sections)assert(section.motion.elements.every(Number.isFinite))
  for(const e of a.group){
   if(!e.section||play.poses.get(e.b.id).hinge)continue
   const expected=records.get(e).clone().premultiply(e.section.motion)
   assert(expected.elements.every((v,i)=>Math.abs(v-e.mesh.matrix.elements[i])<.0001))
  }
 }
 assert(articulation>15)
 assert(!original.equals(c.base.mesh.geometry.boundingBox))
 play.stop()
 assert(build.equals(c.base.mesh.geometry.boundingBox))
 for(const b of items)assert.equal(play.view.items.get(b.id).userData.brick,b)
}
for(const key of trailers)for(let r=0;r<4;r++)checkCoupling(expand(make(key,[50,0,100],r)))
for(const key of chassisKeys){
 const b=make(key,[50,0,100])
 const f=make('models/6327-turbo truck and trailer#16',[51,3.2,100+dims(b)[2]-7.5])
 assert(linked(b,f))
 checkCoupling([b,f])
}
console.log('16 rotated trailer kits and all 11 articulated chassis passed')

// frmDetonators.tmr_expl_clock_Timer visits colours 1 through 8 in
// one pass. Arm the higher row first, then a second one 80 ms later.
// Their Tags hit zero in the same 100 ms interval. The third timer
// expires on the next interval. Keep these charges too far apart for
// a chain reaction to obscure the order of the marker writes.
{
 const charges=[0,1,2].map(color=>({
  ...make('action/990_destructa',[56+20*color,0,111]),color,changes:{STRENGTH:1}
 }))
 const {play}=makeApp(charges)
 const panel=play.explosives
 const fragments=()=>charges.map(b=>!!play.poses.get(b.id).debris)
 const step=n=>{while(n-->0)play.step()}
 panel.signal(2,'timer')
 step(2)
 panel.signal(1,'timer')
 step(1)
 panel.signal(0,'timer')
 step(246)
 assert.deepEqual(panel.rows.slice(0,3).map(r=>r.count),[2,1,1])
 assert.deepEqual(fragments(),[false,false,false])
 step(1)
 assert.equal(play.elapsed,10000)
 assert.deepEqual(panel.rows.slice(0,3).map(r=>r.count),[1,0,0])
 assert.deepEqual(fragments(),[false,false,true])
 step(2)
 assert.equal(panel.markers[4],3)
 step(1)
 assert.deepEqual(fragments(),[true,false,true])
 assert.equal(panel.counters[22],1)
 play.stop()
 assert.equal(panel.markers[4],0)
}
console.log('Simultaneous and staggered detonator timers passed')

// The stock Destructa world mixes single mines, moving kits and large
// type-6 objects. Each colour has an independent counter in SCL.
{
 // Both blue fuses ride on moving vehicles. Keep their starting routes
 // independent of random draws in the preceding tests.
 scriptRandom.seed(128)
 const items=world('world/world_001')
 const {play}=makeApp(items)
 const panel=play.explosives
 isolatedFragments(panel)
 const advance=n=>{for(let i=0;i<n;i++)play.tick(play.last+play.frameMs)}
 const fragments=()=>[...play.poses.values()].filter(p=>p.debris)
 assert.equal(panel.counters[21],14)
 panel.signal(2,'timer')
 panel.signal(0,'random')
 // VB writes a marker. Each charge starts its delay when SS3D
 // reaches the script on the first traversal after that button press.
 assert(panel.rows[0].charges.every(c=>c.script.locals[3]===0))
 advance(1)
 const times=panel.rows[0].charges.map(c=>c.script.locals[3]-play.elapsed)
 assert(times.every(t=>t>=0&&t<10000)&&new Set(times).size>1)
 // At the former box collision, Intersct returns zero after the
 // terrain script runs. The autonomous car continues up the slope.
 const car=play.units.find(a=>a.runtime?.driver.node.id===1446)
 // SCL 875 delays ignition by a random interval. Compare the two
 // terrain samples at the same offset from the car's first movement
 // as in the isolated SS3D route (hill-route.json, ticks 181–182).
 const fuse=10000/play.frameMs
 while(!car.speed&&play.elapsed/play.frameMs<fuse-123)advance(1)
 assert(car.speed)
 advance(121)
 assert.deepEqual(car.runtime.root.pos,[2013147,15,2014525])
 advance(1)
 assert.deepEqual(car.runtime.root.pos,[2013191,18,2014607])
 // In the full-town SS3D recording, the second truck strikes flying
 // debris on tick 216. Its charge explodes before the other timer.
 advance(215-play.elapsed/play.frameMs)
 assert.equal(panel.counters[23],2)
 advance(1)
 assert.equal(panel.counters[23],1)
 advance(fuse-1-play.elapsed/play.frameMs)
 assert.equal(panel.counters[23],1)
 advance(1)
 assert.equal(panel.counters[23],0)
 // Walkers can wander into the blast. Check the two 35-piece kits directly.
 assert.equal(fragments().filter(p=>p.actor?.destroyed&&p.actor.group.length===35).length,70)
 const before=fragments().length
 for(const col of [5,6,7]){
  panel.signal(col,'instant')
  advance(1)
 }
 advance(1)
 assert.equal(fragments().length,before+6)
 assert.equal(panel.counters[25],1)
 assert(!panel.rows[4].charges[0].pose.debris)
 panel.rows[4].charges[0].clicked=true
 advance(2)
 assert.equal(panel.counters[25],0)
 assert.equal(fragments().length,before+6+12)
 advance(680)
 assert(fragments().every(p=>!p.mesh.visible))
 play.stop()
 for(const {mesh,source}of play.poses.values()){
  assert(mesh.visible&&!mesh.userData.debris)
  assert.equal(mesh.geometry,source)
 }
}
{
 const charge=(x,y,color,strength)=>({...make('action/990_destructa',[x,y,0]),color,changes:{STRENGTH:strength}})
 const brick=y=>make('bricks/00020403_l300100',[0,y,0])
 const pieces=[brick(1.2),brick(0),brick(2.4),brick(3.6),charge(15,0,2,3),charge(18,0,3,3),charge(21,0,4,3)]
 const {play}=makeApp(pieces)
 play.explosives.impactObject(play.poses.get(pieces[0].id),0)
 play.explosives.signal(2,'instant')
 play.tick(play.last+play.frameMs)
 assert.deepEqual(pieces.map(p=>!!play.poses.get(p.id).debris),[true,false,true,true,true,true,true])
 assert.equal(play.explosives.counters[25],0)
 play.stop()
}
console.log('Destructa world, script timing, upward links and chain reactions passed')

// ActHinge distinguishes support on the bottom, top, neither and both
// leaves. Compare the editor indication with the moving part in Play.
for(const [key,height,active]of [
 ['400_020202_l254000_1',0,2],
 ['400_020301_l254000_2',0,0],
 ['400_020301_l254000_2',.4,1],
 ['400_040403_l9260',0,1],
]){
 const b={...make('action/'+key,[71,height,120]),changes:{Mode:1,LastRot:0}}
 const side=hingeSides(b,[b])
 assert.equal(side.active,active)
 const guide=calculateGuide(b,{Mode:2},false,active)
 assert.equal(guide.path.shown,!!active)
 const {play}=makeApp([b])
 const c=play.poses.get(b.id).controls[0]
 assert.equal(c.side,active)
 if(active)assert.equal(c.joint.path[0],side.index)
 else assert(c.locked)
 play.stop()
}
for(const obstructed of [false,true]){
 const turn={...make('action/400_040403_l9260',[70,0,120]),changes:{Mode:1,LastRot:0}}
 const load=make('bricks/00020403_l300100',[71,1.2,122])
 const items=[turn,load]
 if(obstructed)items.push(make('bricks/00020203_l300300',[74,0,120]),make('bricks/00020203_l300300',[74,1.2,120]))
 const {play,app}=makeApp(items)
 const c=play.poses.get(turn.id).controls[0]
 const drag=c.beginDrag()
 drag.move(-90,0)
 for(let i=0;i<6;i++){
  drag.advance()
  play.tick(play.last+play.frameMs)
  if(obstructed)assert.equal(c.angle,i?3:2)
 }
 // SCL 913 with the active leaf flag set in Play. The retries stop
 // at two degrees on the first frame and reach three on the next.
 // See manual-hinges.json, the two loaded turntable saves.
 const angle=obstructed?3:90
 assert.equal(drag.end(),angle)
 assert.equal(c.angle,angle)
 const carried=play.poses.get(load.id)
 assert.equal(carried.hinge,c)
 if(!obstructed)assert(carried.mesh.position.distanceTo(new T.Vector3(72,1.2,123))<.0001)
 play.stop()
 assert.equal(app.ed.model[0].changes.LastRot,angle)
 assert.equal(app.ed.history.length,0,'remembered angle does not add to the CAD undo log')
}
{
 const props={Mode:1,DragDir:2,Axis:1,PhysRMin:0,PhysRRange:360}
 const c={props,angle:355,side:1}
 const drag=manualHinge(c,n=>n>3&&n<350)
 drag.move(15,0)
 assert.equal(drag.end(),2)
}
console.log('Hinge supports, loads, blocked angle retries, remembered positions and angle wrap passed')
// The hills have mountain placement boxes in Build. In Play the slope
// sampler governs height over the whole tile, including the plateau.
for(const mountain of [true,false])for(const walk of [true,false]){
 const tile=make(mountain?'world/world_001#11':'world/world_008#3',[0,0,0])
 const actor=make(walk?'minifig/minifig_0':'transport/18031910_trike',mountain?[55,0,55]:[73,0,53])
 if(walk)actor.changes={TYPE:1,SEATED:false}
 const {play}=makeApp([actor,tile])
 const unit=play.units[0],r=unit.runtime
 assert.equal(r.terrain.length,1)
 const height=r.scripts[983]
 if(mountain)for(const [i,y]of [0,0,575,575,1023,1152,1023,577,511,0].entries()){
  Object.assign(height.locals,[r.terrain[0],2000000+880*i,2004400])
  height.run()
  assert.equal(height.locals[3],y)
 }
 play.choose(unit)
 play.takeControl()
 // Clicking the rider bypasses the disc's random 1–10 second start delay.
 if(!walk)r.clicked=true
 let peak=0,slope=0,attempted=0,angle=0
 const probe=play.space.moving.bind(play.space)
 play.space.moving=(v,m)=>{
  attempted=Math.max(attempted,v.root.pos[1])
  angle=Math.max(angle,Math.abs(v.root.rot[0]))
  return probe(v,m)
 }
 for(let i=1;i<=300;i++){
  r.update(i/25,1/25,{thrust:1,steer:0})
  peak=Math.max(peak,r.root.pos[1])
  slope=Math.max(slope,Math.abs(r.root.rot[0]))
 }
 assert.equal(peak,mountain?(walk?1143:1086):1136)
 assert.equal(attempted,peak)
 if(walk)assert.equal(r.props.DAMPING,Math.fround(.1))
 else{
  assert.equal(slope,angle)
  assert(slope>30&&slope<45)
 }
 play.stop()
}
console.log('Terrain probes, walker elevation and trike slope passed')
for(const count of [1,2]){
 const fig=make('minifig/minifig_0',[60,0,80])
 fig.changes={TYPE:1,SEATED:false}
 const items=[fig]
 for(let i=0;i<count;i++)for(let j=0;j<4;j++)items.push(make('bricks/00020403_l300100',[58+j*2,i*1.2,75]))
 const {play}=makeApp(items)
 const unit=play.units[0],r=unit.runtime
 play.choose(unit)
 play.takeControl()
 assert.equal(r.props.CLIMBING,120)
 let peak=0
 for(let i=1;i<=220;i++){
  r.update(i/30,1/30,{thrust:1,steer:0})
  peak=Math.max(peak,r.root.pos[1])
 }
 if(count===1){
  assert.equal(peak,96)
  assert(r.root.pos[2]<2006000)
 }else{
  assert.equal(peak,16)
  assert(r.root.pos[2]>=2006000)
 }
 play.stop()
}
console.log('Walk climbed one brick and rebounded from two')
