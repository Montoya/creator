import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {crc32} from 'node:zlib'
globalThis.document={querySelector:()=>null}
const {altitudeTop,compass,dashboard,dial,flightDisplay,InstrumentClock,needle}=await import('../src/instruments.js')
// Bit-packed masks from pen-reference.c in the same GDI guest as the
// full-screen comparisons. Include every sign, axis and short segment.
const mask=new Uint8Array(96*96/8)
const ctx={
 fillRect(x,y,w,h){
  for(let j=y;j<y+h;j++)for(let i=x;i<x+w;i++)mask[j*12+(i>>3)]|=1<<(i&7)
 }
}
let checksum=0
for(let dx=-39;dx<=39;dx++)for(let dy=-39;dy<=39;dy++){
 mask.fill(0)
 needle(ctx,{color:'#404040'},[48,48,48+dx,48+dy])
 checksum=crc32(mask,checksum)
}
assert.equal(checksum,738329630)
console.log('6241 instrument pen masks matched GDI')
const cases=JSON.parse(readFileSync('analysis/cad/instruments.json'))
const {clockSector}=await import('../src/time.js')
const clock=JSON.parse(readFileSync('analysis/cad/clock.json'))
const timer=new InstrumentClock()
for(const [size,tests] of Object.entries(cases)){
 const big=size==='1024'
 const rows=clock[size]
 const width=rows[0].length,height=rows.length
 for(let y=0;y<height;y++)for(let x=0;x<width;x++){
  const mode={D:'DAY',N:'NIGHT',S:'REAL'}[rows[y][x]]
  for(const offset of [0,.5,.99]){
   assert.equal(clockSector((x+offset)/width,(y+offset)/height,width,height),mode)
  }
 }
 for(const [degrees,...coords] of tests.compass){
  assert.deepEqual(compass(degrees,big),coords)
 }
 for(const [SPEED,FRICTION,maximum,throttle,x,y,x2,y2,level] of tests.dashboard){
  const {speed,power}=dashboard({SPEED,FRICTION,'MAXIMUM SPEED':maximum},throttle,true)
  assert.deepEqual(dial([x,y],speed,35),[x,y,x2,y2])
  assert.equal(power,level)
 }
 timer.select({isPilot:true},0)
 for(const [tick,row] of tests.pilot.entries()){
  const [ROLL,PITCH,height,x,y,x2,y2,index,top,alt,bx,by,bx2,by2]=row
  timer.advance((tick+1)*100,100)
  assert.deepEqual(flightDisplay({ROLL,PITCH},big),{index,top})
  assert.deepEqual(dial([x,y],timer.angle,-20),[x,y,x2,y2])
  assert.deepEqual(dial([bx,by],timer.dashboardAngle,-20),[bx,by,bx2,by2])
  assert.equal(altitudeTop(height),alt)
 }
 console.log('VB5',size,'clock',height*width,'compass',tests.compass.length,'dashboard',tests.dashboard.length,'flight deck',tests.pilot.length)
}

const {canGrab,clipPosition,controlOffset,movement,speedValue,speedIcon}=await import('../src/proportional.js')
const {examineEvent,examineTick}=await import('../src/navigation.js')
const examine=JSON.parse(readFileSync('analysis/cad/examine.json'))
for(const [value,frame]of examine.events)assert.equal(examineEvent(value),frame)
for(const [start,right,n,marker,frame]of examine.ticks){
 let index=start
 for(let i=0;i<n;i++)index=examineTick(index,right)
 assert.equal(index,frame)
 assert.equal(marker,right?8:9)
}
console.log('VB5 Examine',examine.events.length,'messages and',examine.ticks.length,'timer ticks')
const navigation=JSON.parse(readFileSync('analysis/cad/navigation.json'))
for(const [size,{speeds,grabs,probes,up}]of Object.entries(navigation)){
 const large=size==='1024'
 for(const [i,pair]of speeds.entries())assert.deepEqual([speedValue(i),speedIcon(i)],pair)
 for(const [mode,pos,success]of grabs)assert.equal(canGrab(pos,pos,mode>2,!(mode%2),large),success)
 for(const [mode,setting,x,y,clip,values]of probes){
  const tilt=mode>2,right=mode===2
  const [dx,dy]=mode===4?[0,0]:controlOffset(x,y,tilt,large)
  const actual=clipPosition(dx,dy,tilt,large)
  assert.deepEqual(tilt?[actual[1]]:actual,clip)
  const ctrl=tilt?{tilt:dy,large}:{x:dx,y:dy,right,large}
  assert.deepEqual(movement(ctrl,setting),values,JSON.stringify([ctrl,setting,values]))
 }
 for(const [mode,,clip,values]of up){
  const actual=clipPosition(0,0,mode>2,large)
  assert.deepEqual(mode>2?[actual[1]]:actual,clip)
  assert.deepEqual(values,[0,0,0,0,0,0])
 }
 console.log('VB5 navigation',size,speeds.length,'speeds',grabs.length,'grab points',probes.length,'drags and',up.length,'releases')
}
