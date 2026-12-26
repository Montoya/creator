import {Script} from './scl.js'
import {lib} from './data.js'

// frmButsEd.But_clock_MouseMove, 0056E65C. VB takes Atn of the
// normalised slope, using 3.142 for pi. The lower wedges are asymmetric.
export function clockSector(x,y,width,height){
 // VB receives integral device pixels converted to twips. Retain the
 // whole centre row of the 800 switch when CSS stretches the display.
 const dx=Math.floor(x*width+1e-8)-width/2
 const dy=Math.floor(y*height+1e-8)-height/2
 if(dy<0)return dx<0?'NIGHT':'DAY'
 if(dx===0)return 'REAL'
 const slope=dy/dx
 const angle=Math.atan(slope/Math.sqrt(1+slope*slope))*180/3.142
 if(angle>0&&angle<30)return 'DAY'
 if(angle<0&&angle>-27)return 'NIGHT'
 return 'REAL'
}

// The engine waits for CFG's minimum period. Preserve fractional frames
// across browser refreshes and limit catch-up after a long tab switch.
export class FrameClock{
 constructor(){
  this.period=lib.frameMs
  this.remainder=0
 }
 consume(ms){
  this.remainder+=Math.max(0,Math.min(ms,this.period*5))
  const n=Math.floor((this.remainder+1e-6)/this.period)
  this.remainder-=n*this.period
  return n
 }
}

export class Daylight{
 constructor(view){
  this.view=view
  this.mode='DAY'
  this.pattern=0
  this.props={level:0,light:0,'Real-Time':0}
  this.camera={TYPE:1,ATTACHED:0}
  this.script=new Script('time',{
   me:1026,markers:{1:1},objects:{1026:this.props,1024:this.camera},first:true,
   time:(h,m)=>{const d=new Date();h.write(d.getHours());m.write(d.getMinutes())},
   parent:id=>id,dflags:id=>id?0x2000:0,
   palette:i=>{
    this.pattern=i-1
    view.palette(this.pattern,this.pattern)
   },
   fadepal:(a,b,k)=>view.palette(a-1+k/100*(b-a),this.pattern)
  })
  this.script.run(0)
 }
 // Marker 1 goes low in Build. SCL 1026 stores the current level in
 // nLevel and returns to palette 1 until Play resumes.
 stop(){
  this.view.faceBank=undefined
  this.view.facePattern=undefined
  this.script.markers[1]=0
  this.camera.TYPE=1
  this.camera.ATTACHED=0
  this.script.run(0)
 }
 set(mode){
  this.mode=mode
  this.props['Real-Time']=+(mode==='REAL')
  if(mode!=='REAL')this.props.light=mode==='NIGHT'?200:0
 }
 update(time,nightVision){
  // The original renderer resolves solid faces before the palette
  // upload at 0040E8EF. Keep the last simulation step's value even
  // when several browser paints occur between two calls to SCL 1026.
  this.view.faceBank=this.view.uniforms?.paletteIndex?.value
  this.view.facePattern=this.pattern
  this.script.markers[1]=1
  this.camera.TYPE=nightVision?0:1
  this.camera.ATTACHED=+nightVision
  this.script.run(Math.round(time*1000))
 }
}
