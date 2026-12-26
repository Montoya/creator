// Compare actual browser functions against locally emulated engine code.
// Generate the reference once with scripts/engine_checks.py.
import {strict as assert} from 'node:assert'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {Vector3,PerspectiveCamera} from 'three'
import {lib,install,unit} from '../src/data.js'
import {atn,bearing,rotatePoint,rotationWords,localPoint,vectorAngles,orientation} from '../src/numeric.js'
import {effectRate,gains,viewDistance,spatial,SampleCursor,soundBindings} from '../src/mixer.js'
import {userWave} from '../src/wave.js'
import {operation,field} from '../src/scl.js'
import {ScriptRandom,WizardRandom} from '../src/random.js'
import {WizardTimer} from '../src/wizard.js'
import {chooseLevel,detailDistance} from '../src/detail.js'
import {lightFace} from '../src/lighting.js'

const ref=JSON.parse(readFileSync('analysis/engine/reference.json'))
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
for(const [pitch,hz]of ref.pitch)assert.equal(Math.round(effectRate(pitch)*22050),hz)
const commands=JSON.parse(gunzipSync(readFileSync('analysis/cad/mixer.json.gz')))
for(const [note,volume,pan,rate,level,side]of commands){
 assert.equal(Math.round(effectRate(note&255)*22050),rate)
 const left=volume?10**((level-Math.max(0,side))/2000):0
 const right=volume?10**((level+Math.min(0,side))/2000):0
 const [l,r]=gains(volume,pan)
 assert(Math.abs(l-left)<1e-12&&Math.abs(r-right)<1e-12,'DirectSound '+[note,volume,pan])
}
console.log(commands.length,'DirectSound frequency, volume and stereo combinations matched')
const positional=JSON.parse(gunzipSync(readFileSync('analysis/cad/positional.json.gz')))
const lens=new PerspectiveCamera()
for(const [eye,point,v,yaw,offset,tilt,level,pan] of positional){
 lens.rotation.set(-tilt*Math.PI/32768,(yaw+offset)*Math.PI/32768,0,'YXZ')
 lens.position.fromArray(eye).divideScalar(unit)
 lens.position.z*=-1
 lens.updateMatrixWorld()
 assert.deepEqual(spatial({camera:lens},new Vector3(...point),v),{level,pan})
}
console.log(positional.length,'positional volume and pan commands matched SS3D')
const updates=JSON.parse(gunzipSync(readFileSync('analysis/cad/playback.json.gz')))
let controls=0
for(const [bytes,note,length,pos,status,eye,point,yaw,volume,pitch,loop,left,events]of updates){
 lens.rotation.set(0,yaw*Math.PI/32768,0,'YXZ')
 lens.position.fromArray(eye).divideScalar(unit)
 lens.position.z*=-1
 lens.updateMatrixWorld()
 const rate=11025*2**((64-note)/12)
 const clock=new SampleCursor({length:length/bytes,sampleRate:rate},0)
 const sample=(pos/bytes+.25)/rate
 const clip={pan:0,get remaining(){return status?clock.advance(sample,1,status&4):0},
  setPitch(value){this.hz=Math.round(effectRate(value,rate)*rate)},
  mix(level,pan){this.level=level;this.pan=pan}}
 const play={view:{camera:lens}}
 const source={play,sounds:new Map([[1,clip]]),soundPoint:()=>new Vector3(...point)}
 const driver=soundBindings(play,source)
 assert.equal(driver['sound?'](1),left)
 assert.equal(driver['sound?'](2),0)
 driver.modpitch(1,pitch)
 driver.modvol(1,volume)
 driver.setloop(1,loop)
 let level,side=0
 for(const [slot,value]of events){
  if(slot===0x44)assert.equal(clip.hz,value)
  else if(slot===0x40)side=value
  else if(slot===0x3c)level=value
  else if(slot===0x30)assert.equal(+clip.loop,value)
  else assert.fail('Unrecognised DirectSound method')
  controls++
 }
 assert.equal(events.length,2+(volume<0?1:0)+(status?1:0))
 const [l,r]=gains(clip.level,clip.pan)
 const leftGain=level===-10000?0:10**((level-Math.max(0,side))/2000)
 const rightGain=level===-10000?0:10**((level+Math.min(0,side))/2000)
 assert(Math.abs(l-leftGain)<1e-12&&Math.abs(r-rightGain)<1e-12,'Live mix '+[volume,clip.level,clip.pan,level,side])
}
console.log(updates.length,'sample cursors and',controls,'live DirectSound commands matched')
const waves=JSON.parse(gunzipSync(readFileSync('analysis/cad/wav.json.gz')))
let frames=0
for(const [rate,channels,width,count,note,hex,pitches]of waves){
 const stride=channels*width,n=count*stride
 const wav=Buffer.alloc(44+n)
 wav.write('RIFF')
 wav.write('WAVEfmt ',8)
 wav.write('data',36)
 for(const [i,v]of [[4,n+36],[16,16],[24,rate],[28,stride*rate],[40,n]])wav.writeUInt32LE(v,i)
 for(const [i,v]of [[20,1],[22,channels],[32,stride],[34,width*8]])wav.writeUInt16LE(v,i)
 for(let i=0;i<n;i++)wav[44+i]=31*i+Math.floor(49*i/3)+17
 const audio=userWave(wav.buffer)
 assert.equal(audio.rate,11025*2**((64-note)/12))
 assert(Buffer.from(audio.samples.buffer).equals(Buffer.from(hex,'hex')),'PCM for '+[rate,channels,width])
 for(const [pitch,hz] of pitches)assert.equal(Math.round(effectRate(pitch,audio.rate)*audio.rate),hz)
 frames+=audio.samples.length
}
console.log(waves.length,'replacement WAVs with',frames,'matching mono samples and playback rates')
for(const [angles,point,matrix,rotated] of ref.rotation){
 assert.deepEqual(rotationWords(angles),matrix)
 assert.deepEqual(rotatePoint(matrix,point),rotated)
}
for(const [p,[x,y,z],pivot,[,expected]]of ref.distance){
 const view={camera:{position:new Vector3(x,y,-z).divideScalar(unit)}}
 assert.equal(viewDistance(view,new Vector3(...p).add(new Vector3(...pivot))),expected)
}
for(const [scale,h,detail,d,expected]of ref.lod){
 const levels=[{near:1000,far:1062,hidden:!!h}]
 assert.equal(chooseLevel(levels,detailDistance(d,detail,scale),-1),expected)
}
for(const [index,pts,value]of ref.lighting){
 assert.equal(lightFace(lib.lighting,index,...pts.map(p=>new Vector3(...p))),value)
}
const number=([kind,value])=>kind===3?value/65536:value
for(const [op,[a,b],expected] of ref.arithmetic){
 assert.equal(operation(op,number(a),number(b),Math.max(a[0],b[0])),number(expected))
}
for(const [x,z,result,fixed]of ref.angles){
 assert.equal(bearing(x,z)+0,result)
 assert.equal(atn(x,z)+0,number(fixed))
}
for(const [kind,initial,result]of ref.variables){
 const variable=field({},'variable',kind)
 variable.write(Math.fround(initial))
 if(kind===224)assert.equal(result[0],96)
 assert.equal(variable.read(),number(result),JSON.stringify({kind,initial,result}))
}
{
 const ptr=field({},'indirect',224)
 assert.equal(operation(80,ptr.read(),null),-1)
 ptr.write('')
 assert.equal(operation(81,ptr.read(),null),-1)
 ptr.write(12)
 assert.equal(ptr.read(),'')
 ptr.write(null)
 assert.equal(ptr.read(),0)
 assert.equal(operation(81,null,ptr.read()),0)
}
for(const [p,chain,expected] of ref.positions){
 let point=p
 for(const [pos,pivot,rot] of chain)point=localPoint(point,pos,pivot,rot.map(angle=>angle*360/65536))
 assert.deepEqual(point,expected)
}
for(const [point,angles] of ref.vector_angles){
 assert.deepEqual(vectorAngles(...point),angles,JSON.stringify(point))
}
for(const [chain,angles] of ref.orientation){
 assert.deepEqual(orientation(chain),angles,JSON.stringify(chain))
}
const wizard=new WizardRandom()
const choices=JSON.parse(readFileSync('analysis/cad/wizard.json'))
for(const [ms,seed,choice]of choices){
 assert.equal(wizard.gesture(ms),choice,'gesture at '+ms)
 assert.equal(wizard.seed,seed,'seed at '+ms)
}
console.log(choices.length,'VB5 Wizard timer seeds and gesture choices passed')
// 005aa8aa toggles the prompt before the normal mouth/strip case.
// 005ab147 and 005ab252 end each gesture one tick after frame seven.
const {WIZARD}=JSON.parse(readFileSync('public/art/timers.json'))
for(const kind of ['greeting','prompt','topic'])for(const mode of [1,2,3]){
 const rolls=[mode,20,20]
 const tick=new WizardTimer(WIZARD,{gesture:()=>rolls.shift()})
 tick.begin(kind)
 const prompt=kind==='prompt'
 assert.deepEqual(tick.tick(),[prompt?15:16,50])
 const first=13+4*mode
 for(const delta of [0,1,2,3,2,1,0])assert.deepEqual(tick.tick(),[first+delta,prompt?150:50])
 assert.deepEqual(tick.tick(),[prompt?15:undefined,prompt?150:50])
 assert.deepEqual(tick.tick(),[prompt?15:16,150])
 assert.deepEqual(tick.tick(),[15,150])
 assert.equal(rolls.length,0)
}
console.log('Wizard arrival, question and topic timer sequences passed')
for(const [seed,first,sequence] of ref.random){
 const random=new ScriptRandom(seed)
 assert.equal(random.seed(seed),first)
 for(const [maximum,expected]of sequence)assert.equal(random.sample(maximum),expected)
}
for(const [name,rows]of Object.entries(ref))console.log('Matched',rows.length,'original engine cases for',name)
