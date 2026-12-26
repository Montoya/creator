import {formControls} from './display.js'
import {effectOptions,soundBindings} from './mixer.js'
import {colours,dims,lib,origin,unit} from './data.js'
import {DetonatorPanel} from './detonator-panel.js'
import {formButton,layer,picture,sprite,ui} from './controls.js'
import {FragmentPool} from './debris.js'

const abs=p=>p.map((v,i)=>Math.round(v*unit)+origin[i])
const blastNotes=[[64,0],[51,9],[53,8]]

// The VB panel and SCL Destructor Brick share counters 21 through 28.
export class Detonators {
 constructor(play){
  this.play=play
  this.counters={}
  this.panel=new DetonatorPanel(row=>this.refresh(row),(row,mode)=>this.pulse(row,mode),name=>this.play.audio.event?.(name))
  this.rows=this.panel.rows
  this.queue=[]
  this.markers={1:1,4:0,5:0}
  this.flying=[]
  this.fragments=new FragmentPool()
  this.signaled=new Set()
 }
 register(pose,c){
  const col=c.runtime.colour()
  if(col<0||col>7)return
  const row=this.rows[col]
  row.charges.push(c.runtime)
  this.counters[col+21]=row.charges.length
 }
 signal(col,kind){
  const row=this.rows[col]
  if(!row||!this.counters[col+21])return
  if(this.panel.origin==null)this.open()
  this.panel.click(row,kind)
 }
 open(){
  const mask=this.play.suite?.colourMask??this.rows.reduce((m,row)=>m|((+!!row.charges.length)<<row.col),0)
  this.panel.open(mask,Math.round(this.play.t*1000))
 }
 hide(col){
  const row=this.rows[col]
  if(!row)return
  row.hidden=true
  this.refresh(row)
 }
 pulse(row,mode){
  // SetMarker (100039e0) sends 0407h to OnSetMarker (00488d60).
  // All eight colours read the same pair of bytes. When two timers
  // expire before SCL runs, the last write wins. Each brick compares
  // marker 4 with its previous value at offsets 00310 and 00601.
  this.markers[4]=row.col+1
  this.markers[5]=mode
 }
 begin(now){
  if(this.fragments.active.length){
   this.fragments.spin(now)
   this.play.space?.updateFragments(this.fragments.active)
  }
  this.panel.advance(now)
  // Adopt puts newly wrapped objects at the front, in reverse launch
  // order. Any charge which already ran before it was hit will handle
  // that hit here. A charge still due this frame keeps its original slot.
  if(this.flying.length){
   const pending=this.flying
   this.flying=[]
   for(let i=pending.length-1;i>=0;i--){
    const c=pending[i]
    if(c.finishHit){
     c.finishHit()
     if(c.cleanup)this.flying.unshift(c)
    }else if(!c.dead)c.update(this.play.t,0)
   }
  }
  this.flush(now)
 }
 detonate(control,radius){
  if(this.signaled.has(control))return
  this.signaled.add(control)
  this.impactObject(control.pose,radius)
  this.flush()
 }
 impactObject(pose,radius){
  // A vehicle may collide during start-up, before sceneTree has bound
  // all the chassis. Resolve those positions on the first update.
  const map=this.play.scene&&this.play.structures
  this.queue.push({source:pose,point:map?.center(pose),radius:Math.trunc(radius)})
 }
 impact(point,radius,source,projectile){
  this.queue.push({point:abs(point),radius:Math.trunc(radius),source,projectile})
 }
 // LEGOCAD 10001830 runs after the flight integrator, once for
 // the entire list. The pitch changes use the same MSVCRT stream
 // as the next blast's velocities, even with audio turned off.
 flightSound(){
  const count=this.fragments.active.length
  if(!count&&!this.rattle)return
  const fx=this.rattle??=soundBindings(this.play,{serial:0,sounds:new Map()})
  const voices=this.voices??=[-1,-1,-1]
  if(!count){
   for(const handle of voices)if(handle>=0){
    fx.setloop(handle,0)
    fx.modvol(handle,0)
   }
   voices.fill(-1)
   return
  }
  for(const [i,channel]of [8,9,0].entries())if(voices[i]<0){
   voices[i]=fx.sound(36,52,127,channel)
   fx.setloop(voices[i],1)
  }
  for(const handle of voices)fx.modvol(handle,Math.min(2*count,127))
  for(const handle of voices)fx.modpitch(handle,48+(this.fragments.random()&31))
 }
 update(){
  const now=Math.round(this.play.t*1000)
  if(this.fragments.active.length){
   this.fragments.update(now)
   this.flightSound()
   this.play.space?.updateFragments(this.fragments.active)
  }
  this.flush(now)
 }
 flush(now=Math.round(this.play.t*1000)){
  if(!this.queue.length)return
  const map=this.play.structures
  const vehicles=new Set()
  for(const {source,point=map.center(source),radius,projectile} of this.queue){
   const round=radius>0?projectile?.owner:null
   const selected=map.select(source,point,radius,undefined,round)
   if(radius>0)point[1]-=radius
   // SelectBodies prepends the parts in the blast radius. In a
   // running viewer, 975's shots are already registered when a world
   // is opened. Raw CAD loads instead add the shots after the model.
   // A round recovered in this world is already in that list.
   // Exploding in place preserves the CAD random draw for each brick.
   if(projectile&&!round&&!lib.viewer)projectile.explode(now,point)
   for(const pose of selected){
    if(pose===round){
     projectile.explode(now,point)
     continue
    }
    if(pose.debris||!dims(pose.b)[1])continue
    const measured=map.measure(pose)
    if(pose.actor){
     pose.actor.destroyed=true
     const runtime=pose.actor.runtime
     if(runtime?.struck(pose))this.flying.push(runtime)
     if(runtime)vehicles.add(runtime)
    }
    for(const c of pose.controls){
     const r=c.runtime
     if(c.action==='destructa'){
      // The next run of the supplied script consumes the hit flag and
      // decrements the colour counter. It may enqueue another explosion.
      r.flags[1]|=0x4000
      this.flying.push(r)
     }
     r?.stop()
    }
    pose.debris=this.fragments.launch(pose.mesh,now,point,measured)
    pose.debris.pose=pose
   }
   if(projectile&&lib.viewer&&(!round||!selected.has(round)))projectile.explode(now,point)
   // Every ApplyBlast invocation uses sample 35 at three pitches.
   for(const [pitch,channel] of blastNotes)this.play.audio.play(lib.effects[34],effectOptions(pitch,127,channel))
  }
  // The driver can be launched after another member of the car.
  // Let its final script release the two engine handles in order.
  for(const v of vehicles)if(!v.cleanup)v.stop(true)
  this.play.space?.updateFragments(this.fragments.active)
  this.queue.length=0
 }
 refresh(row){
  if(!row.group?.isConnected)return
  const {controls:[plunger,clock,random]}=row
  row.group.hidden=row.hidden
  for(const b of row.controls)b.disabled=!row.enabled
  sprite(plunger.firstChild,'EXPL_800_DETONATE-'+(row.plunger?'ON':'OFF'))
  sprite(clock.firstChild,'EXPL_800_CLOCK-'+(row.clock??'OFF'))
  sprite(random.firstChild,'EXPL_800_RANDOM-'+(row.random?'ON':'OFF'))
 }
 show(){
  this.open()
  const p=ui.panel
  const {xy,rect}=formControls(this.play.app,'frmDetonators')
  picture(p,'BACKGROUND_PDA1_800')
  picture(p,'EXPL_800_TITLE',...xy('led_explpane'))
  for(const row of this.rows){
   const {col}=row
   const indexed=event=>event+'('+(col+1)+')'
   const box=rect(indexed('explosivepanel'))
   const group=row.group=layer(p,...box)
   // frmDetonators.explosivepanel is a bordered PictureBox. The
   // child coordinates start inside its one-pixel non-client frame.
   group.style.border='1px solid #9e9e9e'
   group.style.zIndex=1
   group.style.overflow='hidden'
   const at=key=>xy(key).map((v,i)=>v-box[i])
   const press=(label,kind,event,name,help)=>formButton(group,label+' '+colours[col],...at(indexed(event)),()=>this.signal(col,kind),'EXPL_800_'+name+'-OFF',help)
   const key='explodecolor('+col+')'
   const spot=picture(group,'EXPL_800_SPOT-'+(col+1),...at(key),...rect(key).slice(2))
   spot.style.imageRendering='pixelated'
   spot.dataset.help=10041
   spot.style.pointerEvents='auto'
   row.controls=[
    press('Explode','instant','det','DETONATE',10042),
    press('Timer','timer','expl_clock','CLOCK',10043),
    press('Random','random','expl_bang','RANDOM',10044),
   ]
   this.refresh(row)
  }
  const back=formButton(p,'Main menu',...xy('But_exit'),()=>{
   this.play.audio.event('frmDetonators.But_Exit_Click')
   this.play.app.panel.show('main')
  },'BUT_800_OK_OFF',10092)
  back.onpointerdown=()=>sprite(back.firstChild,'BUT_800_OK_ON')
  back.onpointerleave=()=>sprite(back.firstChild,'BUT_800_OK_OFF')
 }
}
