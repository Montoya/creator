import {writeProperties} from './history.js'
import {Instruments,InstrumentClock,prepareHorizon} from './instruments.js'
import {PlayParts} from './play-parts.js'
import {Hinges,prepareHinge} from './hinges.js'
import {PlayPointer} from './play-pointer.js'
import {Monitors} from './monitors.js'
import {locateEye,Viewpoint} from './viewpoint.js'
import {Vehicle,roadData} from './vehicle.js'
import {prepareChassis} from './chassis.js'
import {CollisionSpace} from './play-collision.js'
import {Launcher} from './launcher.js'
import {recoverShots} from './projectiles.js'
import {Action} from './action.js'
import {Mechanism} from './mechanism.js'
import {Daylight,FrameClock} from './time.js'
import {actors,components} from './motion.js'
import {playTree,sceneTree,buildTree} from './play-tree.js'
import {sceneDisplay} from './display-tree.js'
import {prepareShadows} from './shadow-casters.js'
import {contactOrder} from './coverage.js'
import {Pose,clickedControl} from './effects.js'
import {add,ui,picture,button,formButton,layer} from './controls.js'
import {formControls,large,overlayOrigin,viewport,mousePixels,ratio,screen as display} from './display.js'
import {lib,spec,walk} from './data.js'
import {properties} from './figures.js'
import {viewHandle} from './handles.js'
import {perspective} from './projection.js'
import {cameraWords} from './numeric.js'
import {Detonators} from './detonators.js'
import {BlastMap} from './blast.js'
import {schedule} from './schedule.js'
import {Script} from './scl.js'
import {DriverInput,queueCursor} from './input.js'
const box=(x,y,w,h)=>`M${x} ${y}h${w}v${h}h-${w}Z`

// Only the glass is cleared each frame. A line endpoint on the
// right or bottom limit can stay on the PCX until the form closes.
// Allocate the transparent layer only if a line reaches the edge.
function paintEdge(x,y,c){
 const screen=ui.overlay.querySelector('.monitor-panel')
 if(!screen)return
 let canvas=screen.querySelector('.console-edges')
 if(!canvas){
  canvas=add(screen,'canvas',0,0)
  canvas.className='console-edges'
  canvas.style.pointerEvents='none'
  canvas.width=viewport.width
  canvas.height=viewport.height
 }
 const ink=canvas.getContext('2d')
 ink.fillStyle='rgb('+(c&255)+','+(c>>8&255)+','+(c>>16&255)+')'
 ink.fillRect(x,y,1,1)
}

const keyName=a=>a.type+' '+(a.index+1)
export class Play {
 constructor(app,clockBase=0){
  this.app=app;this.view=app.view;this.audio=app.audio
  this.standard=this.view.camera.clone()
  this.standardState=this.view.snapshot()
  this.poses=new Map()
  this.pressedParts=new Set()
  // LegoMode replaces the actor scripts and releases their keys.
  // Update Speed (978) belongs to the viewer, so its last joystick
  // sample is still there when the player returns from Build.
  this.input=new DriverInput(app.joystickReadings??=[0,0,0])
  // The keyboard handler belongs to the viewer. Its waitf, throttle
  // and steering state survive changing drivers or opening Viewpoints.
  this.cursor=new Script('cursor',{me:888,clockBase,markers:{1:1},counters:{}})
  this.t=0;this.light=1;this.day='DAY'
  this.clock=new FrameClock()
  this.instrumentClock=app.instrumentClock??=new InstrumentClock()
  this.frameMs=this.clock.period
  // Most scripts take differences. Flashing lights and the monitor
  // buttons also compare the viewer clock against an initial zero.
  this.clockBase=clockBase
  this.elapsed=0
  this.controlled=false
  this.mode=1;this.explosives=new Detonators(this)
 }
 get structures(){return this.structureMap??=new BlastMap(this)}
 start(){
  this.audio.playMode?.(true)
  const {view}=this
  this.parts=new PlayParts(view)
  // Select and the hinge pass walk the CAD table. Its order survives
  // previous trips through Play even though the viewer roots moved.
  const parts=contactOrder(this.app.ed.editable)
  const items=parts.map(b=>this.parts.orient(b))
  this.daylight=this.app.daylight??=new Daylight(view)
  this.daylight.script.host.clockBase=this.clockBase
  this.day=this.daylight.mode
  this.daylight.update(0,false)
  const connected=components(items.filter(b=>!spec(b.key).road.length))
  this.linkChanges=new Map()
  for(const [b,group]of connected.bodies)if(group.links)this.linkChanges.set(b.id,[...group.links].join('|'))
  this.units=actors(items,view,connected)
  const moving=new Map()
  for(const [i,a] of this.units.entries()){
   a.index=i
   if(a.passenger)continue
   for(const {b} of a.group)moving.set(b.id,a)
  }
  for(const b of items){
   const pose=new Pose(b,view.items.get(b.id))
   pose.mesh.updateMatrix()
   prepareChassis(pose)
   this.poses.set(b.id,pose)
   pose.actor=moving.get(b.id)
   for(const c of pose.controls){
    if(c.action.startsWith('minifig'))continue
    if(c.action==='hinge')prepareHinge(c,b,items,connected.bodies)
    const Runtime=c.action==='drag'?Launcher:c.action==='mechanism'?Mechanism:Action
    c.runtime=new Runtime(this,pose,c)
   }
   for(const c of pose.controls)if(c.action==='destructa'){
    this.explosives.register(pose,c)
   }
  }
  for(const a of this.units)locateEye(this.poses.get(a.item.id),a)
  this.space=new CollisionSpace(this.poses)
  // The terrain meshes are locked against editing, but procedures
  // 979, 983 and 971 still need their 11 by 11 height grids in Play.
  const roads=roadData(this.app.ed.model.map(b=>view.items.get(b.id)?.userData.brick||b),view)
  for(const a of this.units)if(a.movable||spec(a.item.key).controller?.kind==='minifig_town'){a.runtime=new Vehicle(this,a,roads,true)}
  this.hinges=new Hinges(this.poses,this.space)
  this.space.refresh()
  this.tree=playTree(this,connected)
  this.scene=sceneTree(this)
  recoverShots(this)
  // Windows creates these footprints on the unanimated assembly. They
  // rotate with the owner for the rest of the Play session.
  if(view.shadows)this.casters=this.units.some(a=>a.castsShadow)?
   prepareShadows(sceneDisplay(this.scene).roots,this.units):[]
  if(this.hinges.manual)this.pointer=new PlayPointer(this.scene)
  this.space.arrange(this.scene,connected.bodies)
  this.schedule=schedule(this)
  // LegoMode(1) presents the linked models and their footprints before
  // the first SCL traversal. In particular the lamps in the tower are
  // still unlit here (clockdash1024 123, focusclock32 132).
  view.playScene=this.scene
  if(view.shadows){
   view.shadows.play(this.casters)
   view.presentSetup()
   this.entering=true
  }
  // Even the first tick shares one random stream. A phone or a
  // flashing light between two drivers can change their next draw.
  // The digger's zero-time pass already ran when its parent was set.
  for(const {actor,control,chassis} of this.schedule){
   if(chassis)chassis.runtime.start(true)
   if(actor?.runtime.chassis)actor.runtime.update(0,0,null,true)
   else actor?.runtime.start()
   if(control&&control.kind!=='digger')control.runtime.update(0,0)
  }
  this.hinges.update()
  this.space.refresh()
  view.obstructed=pos=>this.space.viewerHit(pos)
  this.suite=new Monitors(this)
  this.last=performance.now()
  this.frame=requestAnimationFrame(t=>this.tick(t))
 }
 stop(){
  this.up()
  cancelAnimationFrame(this.frame)
  this.view.playScene=null
  this.view.restorePlacement=true
  this.view.obstructed=null
  this.view.scriptCamera=null
  this.projectiles?.stop()
  for(const a of this.units){
   a.runtime?.returnToBuild()
   a.runtime?.stop()
  }
  // A second rocker press can arrive during the setup picture, before
  // the first active frame. CAD still restores the linked tree. Only
  // the inactive chassis scripts have consumed the clicks at that point.
  const setupOnly=this.entering&&!this.elapsed
  const edits=new Map()
  for(const b of this.app.ed.model)if(this.linkChanges.has(b.id))edits.set(b.id,{...b,cadLinks:this.linkChanges.get(b.id)})
  // The SCL property table outlives the Play transforms. Retain only
  // fields the script actually changed. This is separate from choosing
  // a new outfit or tool in the minifigure dialogue.
  const original=pose=>edits.get(pose.b.id)||this.parts.originals.get(pose.b.id)?.b||pose.b
  const remember=(pose,before,after,program)=>{
   if(!before||!after)return
   const b=original(pose)
   let fields
   for(const [key,value]of Object.entries(before)){
    if(value==after[key])continue
    if(!Number.isFinite(after[key])&&!(typeof value==='string'&&typeof after[key]==='string'))continue
    fields??={...b.playFields}
    fields[key]=typeof value==='boolean'?!!after[key]:after[key]
   }
   if(fields||program!=null)edits.set(b.id,{...b,...fields&&{playFields:fields},...program!=null&&{resumed:program}})
  }
  const consume=(pose,ids)=>{
   const b=original(pose)
   const consumed=new Set(b.consumed)
   for(const id of ids){
    this.app.ed.hitObjects?.get(b.id)?.delete(id)
    consumed.add(id)
   }
   if(consumed.size!==(b.consumed?.length??0))edits.set(b.id,{...b,consumed:[...consumed]})
  }
  for(const {runtime:r,props} of this.units){
   if(!r)continue
   if(r.chassis&&!setupOnly){
    const {root,props:current}=r.chassis
    const after={...current}
    // Find Driver (1143) saves the viewer's object number at 00882.
    // Vehicle-local references must not escape to a saved world.
    if(after.MINIFIGURE===r.driver.id){
     const b=original(r.driver.pose)
     after.MINIFIGURE=b.liveSlots||b.viewerSlot!=null?viewHandle(b):r.driver.node.id
    }
    remember(root.pose,properties(root.pose.b),after,r.program.waited?root.node.id:null)
   }
   if(r.clearedLoad||r.clearedDriver&&!setupOnly)for(const {b} of r.actor.group){
    if(!r.clearedLoad&&b.id!==r.driver.pose.b.id)continue
    const active=this.app.ed.hitObjects?.get(b.id)
    const ids=[]
    const root=r.clearedLoad?spec(b.key).root:r.clearedDriver.node
    for(const n of walk(root))if(n.flags?.[4]&1||active?.has(n.id))ids.push(n.id)
    if(ids.length)consume(this.poses.get(b.id),ids)
   }
   if(setupOnly||r.driver.node.id!==spec(r.driver.pose.b.key).root.id)continue
   const script=!r.chassis&&r.program.waited?r.body(r.program.me).node.id:null
   const current=r.objects[r.driver.id]
   remember(r.driver.pose,props,r.retired?{...current,...r.initialSpeed}:current,script)
  }
  for(const pose of this.poses.values()){
   // 1000B040 clears the moving-side bit on type-2 bodies, even on
   // a loose hinge whose file was saved with that bit already set.
   const b=original(pose)
   if(!b.hingeReset&&spec(b.key).parts.some(n=>(n.flags?.[0]&0x807)===0x802)){
    edits.set(b.id,{...b,hingeReset:true})
   }
   // The setup picture still holds the saved hinge angle. The
   // movement script can reset LastRot only on its first traversal.
   if(!setupOnly)for(const c of pose.controls){
    c.runtime?.returnToBuild?.()
    if(c.runtime?.consumed)consume(pose,c.runtime.consumed)
    if(c.range.path.length)continue
    remember(pose,c.props,c.runtime?.props)
    if(c.action!=='hinge'||c.props.Mode>=2)continue
    const last=c.runtime.props.LastRot
    if(last==null||last===c.props.LastRot)continue
    const b=original(pose)
    edits.set(b.id,{...b,changes:{...b.changes,LastRot:last}})
   }
   pose.dispose()
  }
  this.parts.restore()
  const {ed}=this.app
  if(this.recovered)ed.returnShots(this.recovered)
  if(ed.assembly)ed.assembly.fromPlay(ed.model,buildTree(this))
  this.audio.playMode?.(false)
  this.audio.silence()
  this.view.shadows?.start()
  this.daylight.stop()
  // Return from an attached camera to the last free viewpoint. In
  // Standard, navigation in Play has already moved the Build eye.
  if(this.subject)this.view.restore(this.standardState)
  else this.view.stopTravel?.()
  if(edits.size)writeProperties(ed,edits,true)
  else if(ed.assembly?.changed)ed.store()
 }
 time(mode){
  this.day=mode
  this.daylight.set(mode)
 }
 key(binding){
  this.input.down(binding)
 }
 // The VB form and SCL 888 share marker 15. Unlike a CFG arrow
 // press, a form write doesn't change 978's joystick setting.
 formSteering(value){
  this.cursor.markers[15]=value
 }
 get instrumentTime(){return this.elapsed+this.clock.remainder}
 readInstruments(time,beforeFrame=false){
  const dial=this.instruments
  if(!dial)return
  // The list covers frmWalker without disabling tmr_pilot. Only
  // SCLEvent(4, ...) changes that timer (005CDF38–005D0031). Keep
  // its angle, without drawing the covered instrument on each tick.
  const clock=this.instrumentClock,visible=this.app.panel.page==='follow'
  if(!visible&&!(clock.pilot&&(this.subject||this.suite.suspended)))return
  // frmWalker's 100 ms timers run independently of the 40 ms view.
  // At 100 ms read the pose from step 2, even when a slow display
  // delivers steps 2 and 3 together. A tie samples the newer pose.
  const due=clock.start+((visible?dial.last:clock.tick)+1)*dial.interval
  if(beforeFrame?due<time-1e-5:due<=time+1e-5){
   dial.update(due,visible)
  }
 }
 tick(now){
  // SCL rounds world coordinates at each update. Match the disc's frame
  // limiter even on high refresh displays. Catch up briefly on a slow
  // machine, without replaying minutes of physics after a tab switch.
  const active=!this.paused&&!this.view.lost
  const frames=active?this.clock.consume(now-this.last):0
  this.last=Math.max(now,this.last)
  for(let i=0;i<frames;i++){
   this.readInstruments(this.elapsed+this.frameMs,true)
   this.step()
  }
  if(active)this.readInstruments(this.instrumentTime)
  if(frames||active&&this.entering){
   this.entering=false
   this.view.shadows?.play(this.casters)
   this.view.draw()
  }
  this.frame=requestAnimationFrame(t=>this.tick(t))
 }
 step(){
  this.samplePointer()
  this.elapsed+=this.frameMs
  this.t=this.elapsed/1000
  const dt=this.frameMs/1000
  if(this.navigation&&this.subject)this.rig.move(this.navigation,this.app.speed)
  // The CFG keys write their markers before SS3D visits the world.
  // The steering script runs at its own place in that list. An actor
  // ahead of 888 reads last frame's counters but the current brake marker.
  const user=this.controlled?this.subject:null
  // 888 continues its waitf loop during a handoff to automatic
  // control. The camera script resets the counters at its own slot.
  const cursor=this.cursor
  const input=user?.runtime?this.input.sample():null
  if(input)queueCursor(cursor,input)
  else if(this.input.held.size||this.input.taps.size)queueCursor(cursor,this.input.sample(null))
  if(this.rig)this.rig.resample=false
  this.explosives.begin(this.elapsed)
  this.projectiles?.begin()
  for(const {system,id,pose,control,actor,chassis} of this.schedule){
   if(system){
    if(id===913){
     this.explosives.update()
     this.drag?.hinge?.advance()
    }
    if(id===1026)this.daylight.update(this.t,this.subject?.type==='Camera'&&this.mode===2)
    // The monitor script samples the current pose at its position in
    // the scene, before later objects such as the tower turn their lens.
    if(id===1125){
     if(this.suite.sample())this.monitorReady()
     // Monitor clicks set marker 3. Only now does SCL 1125 publish
     // ATTACHED (03194–03566). Figures earlier in the list have
     // already run their face scripts with the free camera.
     if(this.rig)this.rig.awaitingList=false
    }
    // The opener's stock is still in this traversal, even if Adopt
    // attached a shot to the world a moment earlier.
    if(this.projectiles&&id===lib.projectileStock[0])this.projectiles.update(this.elapsed,true)
    if(id===936)this.view.travelStep?.(this.elapsed)
    if(id===888)cursor.run(this.elapsed)
    if(id===1024&&this.subject)this.rig.update(this.subject,this.mode,true)
    continue
   }
   if(pose?.debris){
    actor?.runtime.finishHit()
    if(control?.action==='destructa'&&!control.runtime.dead)control.runtime.update(this.t,dt)
    // The dispatch list is captured before the impact. A truck lamp
    // due later in this tick applies its final shade before retirement.
    if(control?.action==='lamp'&&pose.debris.launched===this.elapsed){
     control.runtime.update(this.t,dt)
     control.runtime.stop()
    }
    continue
   }
   if(chassis&&!chassis.destroyed){
    chassis.runtime.moveChassis(this.t,dt,user===chassis?input:null)
    if(this.explosives.queue.length)this.explosives.flush()
   }
   if(actor&&!actor.destroyed){
    const sampled=this.rig?.resample
    actor.runtime.update(this.t,dt,user===actor?input:null,true)
    if(this.explosives.queue.length)this.explosives.flush()
    // An attached face can call Viewpoint again immediately after
    // motion, independently of the standard 1024 callback.
    if(this.subject&&!sampled&&this.rig.resample){
     this.rig.update(this.subject,this.mode,true)
    }
   }
   if(control)control.runtime.update(this.t,dt)
  }
  // SS3D 0040e61d calls the DirectSound driver after RunObjectScripts.
  this.audio.retire?.()
  for(const pose of this.poses.values())if(pose.moved&&!pose.debris)pose.flush()
  this.explosives.flush()
  this.hinges.update()
  this.space.refresh()
  // 0040F343 updates the displayed eye after traversal. Only a
  // console switch in 1125 changes the eye during that traversal.
  this.suite.present()
  if(this.rig&&!this.rig.props.ATTACHED)this.free()
  else this.rig?.present()
 }
 grab(e){
  const [x,y]=mousePixels(this.view,e)
  const hinge=this.pointer?.begin(this.view.aimAt(e,this),x,y)
  if(!hinge)return
  this.drag={hinge}
  return true
 }
 // The CFG table is sampled on every viewer pass (0047EDE0).
 // Left and right clicks dispatch 46000032 and 4600011D at the
 // current pixel. Moving onto an object with a button held can
 // trigger it even if the press began on an empty patch of ground.
 startPointer({button,clientX,clientY}){
  this.pickPoint={button,clientX,clientY,first:true}
 }
 samplePointer(){
  const p=this.pickPoint
  if(!p||p.button==null||this.view.drawMonitors)return
  // Pointerdown has already queued this sample, including short taps
  // which are released between two viewer updates.
  if(p.first){p.first=false;return}
  this.touchPart(p,this.view.hit(p))
 }
 holdPart(runtime){
  this.press=runtime
  runtime.pressed=true
  this.pressedParts.add(runtime)
 }
 down(e){
  if(e.button!==0&&e.button!==2)return
  this.startPointer(e)
  this.seeking=e.button===0&&this.hinges.manual
  if(this.seeking&&this.grab(e))return
  this.touchPart(e,this.view.hit(e,[],'press'))
 }
 downMonitor(e,slot){
  if(e.button!==0&&e.button!==2||!this.monitorEye||this.view.lost||this.app.ask||this.app.explaining)return
  const [x,y]=mousePixels(this.view,e)
  const camera=this.monitorEye
  this.suite.preview(camera,slot.i)
  // Picking the live feed and setting marker 3 are independent.
  // On the helicopter this can turn the flashing beacon off at
  // the same time as the viewer attaches to the pilot.
  const hit=this.view.hitMonitor(camera,x-slot.x,y-slot.y)
  this.touchPart(e,hit)
  if(e.button===0){
   // Marker 3 is sent on the press. The monitor button is removed
   // by the switch, so keep the same grab on the live viewer until
   // release, even if the pointer leaves the glass.
   this.startPointer(e)
   ui.canvas.setPointerCapture(e.pointerId)
   this.selectView(slot.i)
  }else if(this.press)e.currentTarget.setPointerCapture(e.pointerId)
 }
 touchPart(e,hit){
  const pose=this.poses.get(hit.brick?.id)
  if(!pose||pose.debris)return
  const c=clickedControl(pose,hit.info)
  if(c?.action==='mechanism'&&hit.info){
   if(this.pressedParts.has(c.runtime))c.runtime.pick(e,hit.info)
   else{
    c.runtime.begin(e,hit.info)
    this.holdPart(c.runtime)
   }
   return
  }
  if(e.button!==0)return
  const a=pose.actor
  if(c){
   if(c.action==='drag'){
    if(!this.pressedParts.has(c.runtime)&&c.runtime.begin(e,hit.info)){
     this.drag??={launcher:c.runtime}
     this.holdPart(c.runtime)
    }
    return
   }
   if(c.action==='hinge')return
   if(c.runtime&&!this.pressedParts.has(c.runtime)){
    c.runtime.clicked=true
    this.holdPart(c.runtime)
    return
   }
  }
  if(a?.runtime?.acceptsClick(pose,hit.info)&&!this.pressedParts.has(a.runtime)){
   a.runtime.clicked=true
   if(a.walker){
    this.holdPart(a.runtime)
    this.move(e)
   }
  }
 }
 move(e){
  const p=this.pickPoint
  if(p){
   p.clientX=e.clientX
   p.clientY=e.clientY
   // The browser emits pointermove for the second button and the
   // first release. CFG has no trigger for both buttons together.
   // Existing scripts continue waiting for mouseb() to reach zero.
   if(e.buttons!=null){
    const mask=e.buttons&3
    p.button=mask===1?0:mask===2?2:null
    // Master Controller 08198/08664 tests the left bit separately.
    this.seeking=!!(mask&1)&&this.hinges.manual
    if(!this.seeking&&this.drag?.hinge){
     this.drag.hinge.end()
     this.drag=null
    }
   }
  }
  for(const part of this.pressedParts){
   if(part.actor?.walker)part.mouseX=mousePixels(this.view,e)[0]
   else if(part instanceof Mechanism||part instanceof Launcher)part.move(e)
  }
  const d=this.drag
  if(this.seeking&&!d&&this.grab(e))return
  if(!d?.hinge)return
  const [x,y]=mousePixels(this.view,e)
  d.hinge.move(x,y)
 }
 up(){
  this.pickPoint=null
  this.seeking=false
  this.drag?.hinge?.end()
  for(const part of this.pressedParts)part.pressed=false
  this.pressedParts.clear()
  this.press=null
  this.drag=null
 }
 auto(){
  this.controlled=false
 }
 takeControl(){
  if(!this.subject?.movable){
   const first=this.units.find(u=>u.movable&&!u.destroyed)
   if(first)this.choose(first)
  }
  if(!this.subject?.movable)return
  // frmWalker.viewcontrol_Click clears pending steering, sets
  // USER-CONTROL and then enables the joystick on every press.
  this.cursor.markers[15]=0
  this.controlled=true
  this.input.joystick=true
  this.app.panel.show('follow')
 }
 // 1024 remembers the last free viewpoint when entering the monitors.
 rememberStandard(){
  this.app.attachNavigation?.()
  this.view.stopTravel?.()
  this.standardState=this.view.snapshot()
  this.standard.copy(this.view.camera)
 }
 free(){
  this.auto()
  this.rig=null
  if(this.subject)this.view.restore(this.standardState)
  this.subject=null
 }
 selectView(i){
  this.choose(this.suite.select(i),true)
 }
 choose(a,fromPreview=false){
  const suspended=fromPreview&&this.suite.suspended
  this.suite.suspended=null
  if(!a){this.free();this.app.panel.show('main');return}
  if(!this.subject)this.rememberStandard()
  this.auto()
  this.mode=1
  this.subject=a
  this.instrumentClock.select(a,this.instrumentTime)
  // A direct handoff starts a new lens, but 1024 still knows whether
  // the previous driver had control. Its next visit clears the old
  // throttle and steering before the cursor runs again (02987).
  const previousUser=this.rig?.script.locals[26]
  this.rig=suspended||new Viewpoint(this,fromPreview)
  if(!suspended&&previousUser!=null)this.rig.script.locals[26]=previousUser
  if(suspended)this.rig.awaitingList=true
  // 1024:02870 compares the actual head handles. A different
  // target resets the local lens offsets, even in the same mode.
  if(fromPreview)this.rig.props.ATTACHED=this.suite.viewpoint.ATTACHED||2
  if(!fromPreview)this.rig.update(a,this.mode)
  // 1125 can attach to a minifigure even when it finds no vehicle
  // for that driver. SCLEvent(4,0) then hides frmWalker just as it
  // does for Standard. Keep the tracking camera on the figure.
  const instruments=fromPreview?this.suite.selectionType:a.movable||a.type==='Camera'
  this.app.panel.show(instruments?'follow':'main')
 }
 openMonitors(){
  // The background form is already on top. The old view still runs
  // for both waitf calls in 1125, including any in-flight movement.
  if(this.subject)this.mode=1
  else this.rememberStandard()
  this.suite.request()
 }
 monitorReady(){
  // At 01933 the earlier actors have sampled the previous lens.
  // Keep the parent and its angles for another trip to Follow.
  if(this.subject)this.suite.suspended=this.rig
  this.free()
  if(this.app.panel.page==='views')this.monitorPanel()
 }
 views(){
  // Playpdabut_Click opens frmblankscreen before changing consoles.
  // Only the viewer remains interactive until SCL 1125 sends (11,0).
  // Form_Load (0055680D) clips the bottom two rows of the picture.
  // Playpdabut_Click brings the whole frmViz form to the front,
  // including its own border and navigation strip. Paint only the
  // two rectangles which stay visible around the viewer.
  const left=large?350:273,bottom=large?639:499
  for(const [y,w,h]of [[0,left,bottom],[bottom,display.width,display.height-bottom]]){
   const cover=layer(ui.overlay,-overlayOrigin.x/ratio,(y-overlayOrigin.y)/ratio,w/ratio,h/ratio)
   cover.className='monitor-cover'
   picture(cover,'bgplay800',0,-y/ratio)
  }
  ui.tools.inert=true
  if(this.suite.list['DISPLAY VIEWPOINTS']===2)this.monitorPanel(true)
  else this.openMonitors()
 }
 monitorPanel(redraw=false){
  const rect=this.view.viewport
  const screen=layer(ui.overlay)
  screen.className='backdrop monitor-panel fixed-layout monitor-loading'
  Object.assign(screen.style,{left:rect.x-overlayOrigin.x+'px',top:rect.y-overlayOrigin.y+'px',width:rect.width+'px',height:rect.height+'px'})
  const bezel=picture(screen,'views2')
  this.monitors=[]
  this.consoleOrder=[]
  const suite=this.suite
  const list=suite.frames.slice(2).map(s=>s.actor)
  if(list.some(a=>a?.isPilot))prepareHorizon()
  const shift=n=>{
   const old=suite.index
   suite.scroll(n)
   if(old!==suite.index)this.app.panel.show('views')
  }
  const back=button(screen,'Return from viewpoints',3,2,e=>{
   if(!e.detail)this.selectView(0)
  },null,10078,large?75:58,large?75:58)
  back.onpointerdown=e=>{if(!e.button)this.selectView(0)}
  button(screen,'Previous views',large?10:7,large?151:118,()=>shift(-1),null,10078,large?64:50,large?56:44).disabled=!suite.index
  button(screen,'More views',large?10:7,large?251:196,()=>shift(1),null,10078,large?64:50,large?58:45).disabled=suite.index+5>=suite.count
  // Console 1 is the main world. Consoles 2..7 and 8..13 use two
  // different bezels and instrument banks. Each rectangle includes
  // both end pixels, even on a monitor with no camera.
  const start=large?1:7
  const instruments=lib.consoles[start].instruments
  const icons=[]
  for(const [i,a] of list.entries()){
   const frame=lib.consoles[start+i]
   const {rx,ry,cx,cy}=frame
   const x=cx-rx,y=cy-ry,w=2*rx+1,h=2*ry+1
   const slot={a,i,x,y,w,h,frame}
   this.consoleOrder.push(slot)
   if(i){
    const icon=instruments[i-1]
    const image=suite.images[icon.index+1]
    const badge=picture(screen,'target'+image,icon.x,icon.y,icon.width,icon.height)
    badge.className='monitor-instrument'
    icons.push(badge)
    if(!a){
     layer(screen,x,y,w,h).className='monitor-empty'
     continue
    }
   }
   const card=button(screen,a?keyName(a):'Standard viewpoint',x,y,e=>{
    if(!e.detail)this.selectView(i)
   },null,10078,w,h)
   card.onpointerdown=e=>this.downMonitor(e,slot)
   card.onpointermove=e=>{if(this.press)this.move(e)}
   card.onpointerup=card.onpointercancel=card.onlostpointercapture=()=>this.up()
   card.dataset.console=String(start+i+1)
   this.monitors.push(slot)
  }
  // Leave the six glass rectangles open in the PCX. Draw directly
  // into the visible WebGL buffer, with no canvas copies or readbacks.
  // Each visit changes the distance flags for later lenses.
  // Walk the CFG console chain for drawing, keeping the hit
  // rectangles and the script's monitor indices in form order.
  this.consoleOrder.sort((a,b)=>a.frame.order-b.frame.order)
  // Both CFG chains draw Standard first. While the instrument bank
  // loads, the other five rectangles still contain the original PCX,
  // including its coloured edges. Even an empty view is blacked out
  // only in the next pass. Keep the clip local to this page of views.
  const holes=this.monitors.map(({x,y,w,h})=>box(x,y,w,h))
  const clip=mask=>`path(evenodd, "${box(0,0,rect.width,rect.height)} ${mask}")`
  bezel.style.clipPath=clip(holes[0])
  Promise.allSettled(icons.map(im=>im.decode())).then(()=>{
   if(screen.isConnected)this.revealMonitors(screen,bezel,clip(holes.join(' ')))
  })
  this.monitorTime=-1
  this.view.drawMonitors=()=>this.refreshMonitors()
  // A page change can occur between two viewer ticks. Redraw it
  // without changing the saved distance choices for the next pass.
  if(redraw)this.refreshMonitors(true)
 }
 revealMonitors(screen,bezel,clip){
  bezel.style.clipPath=clip
  screen.classList.remove('monitor-loading')
 }
 refreshMonitors(previewOnly=false){
  if(!this.monitors?.length||this.t===this.monitorTime)return
  this.monitorTime=this.t
  const v=this.view,renderer=v.renderer
  const eye=this.monitorEye??=v.camera.clone()
  const {w,h}=this.monitors[0]
  perspective(eye,w,h,{...this.monitors[0].frame,cx:w>>1,cy:h>>1})
  const {width,height}=v.canvas
  const scale=width/v.viewport.width
  renderer.setScissorTest(true)
  eye.userData.previewOnly=previewOnly
  try{
   let blank=false
   for(const {a,i,x,y}of this.consoleOrder){
    if(i&&!a){
     // The black windows still point at the same spot under the
     // road. The driver visits the distance chains even here. One
     // visit per consecutive group gives the same flags as several.
     this.suite.blank(eye)
     if(!previewOnly&&!blank&&v.display&&v.multiplier===1)
      v.display.projector.advanceDetail(v,eye,cameraWords(eye))
     blank=true
     continue
    }
    blank=false
    const bottom=height-(y+h)*scale
    renderer.setScissor(x*scale,bottom,w*scale,h*scale)
    renderer.setViewport(x*scale,bottom,w*scale,h*scale)
    // SCL 1125 checks retired figures when opening the list. An
    // already open view continues to follow the head through a crash
    // and stays on that lens until the player opens the list again.
    this.suite.preview(eye,i)
    eye.userData.edge=paintEdge
    eye.userData.consoleX=x
    eye.userData.consoleY=y
    eye.userData.windowWidth=v.viewport.width
    // CAD chooses the studs by distance to the current console eye.
    // The camera's own studs can be the nearest objects in its feed.
    v.studs.update(cameraWords(eye),eye)
    v.render(eye,i+1)
   }
  }finally{
   eye.userData.previewOnly=false
   renderer.setScissorTest(false)
   renderer.setViewport(0,0,width,height)
  }
 }
 followPanel(){
  const p=ui.panel,a=this.subject
  if(!a)return this.app.panel.show('main')
  picture(p,'BACKGROUND_PDA5_800')
  const controls=formControls(this.app,'frmWalker')
  this.instruments=new Instruments(p,a,this.app.timers,controls,this.instrumentClock)
  this.instruments.update(this.instrumentTime)
  formButton(p,'Viewpoints',...controls.xy('but_playpda2'),()=>{
   this.audio.event('frmWalker.but_playpda2_Click')
   this.app.panel.show('views')
  },'BUT_800_MINICAM',10020)
  // frmWalker stores indices 1, 0, 2 from top to bottom. This also
  // determines which voice clip the Wizard uses for each button.
  ;['Follow','First person','Track'].forEach((name,i)=>{
   formButton(p,name,...controls.xy('But_viewpoints('+[1,0,2][i]+')'),()=>{
    // 005A30DA changes TYPE only. The control radio buttons are
    // independent of switching between follow, first person and track.
    this.audio.event('frmWalker.But_viewpoints_Click')
    this.mode=i+1
    this.app.panel.show('follow')
   },'BUT_800_VIEWS-'+(2*i+1+Number(this.mode===i+1)),[10075,10074,10076][i])
  })
  if(a.movable){
   const topic=a.walker?10085:a.isPilot?10089:10087
   const control=manual=>{
    this.audio.event('frmWalker.viewcontrol_Click')
    if(manual)this.takeControl()
    else{this.auto();this.app.panel.show('follow')}
   }
   formButton(p,'Automatic control',...controls.xy('viewcontrol(0)'),()=>control(false),'BUT_800_VIEWFOLLOW',topic)
   formButton(p,'User control',...controls.xy('viewcontrol(1)'),()=>control(true),'BUT_800_VIEWCONTROL',topic+1)
   // The Image controls for the lights precede viewcontrol() in the
   // form stream and sit above the lower corner of each picture.
   for(const [i,on] of [!this.controlled,this.controlled].entries())picture(p,'LED_800_RADIO_BIG-'+(on?'ON':'OFF'),...controls.xy('led_radio('+i+')'))
  }
 }
}
