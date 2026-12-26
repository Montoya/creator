// The game's DirectSound driver stores base note 52 in each VRT sample.
// Pitches arrive in the low byte. ModPitch adds cents in the high byte.
// Integer interpolation precedes the octave shift in dsound.dev 10002200.
import {clamp,lib,unit} from './data.js'

export function effectRate(pitch,rate=22050){
 const {notes}=lib.mixer
 const base=rate===11025?64:rate===44100?40:lib.mixer.base
 const n=(pitch&255)-base
 const m=Math.abs(n)%12,octave=Math.trunc(Math.abs(n)/12)
 const index=n<0?12-m:m,cents=(pitch>>>8)&255
 const hz=Math.trunc((notes[index]*(100-cents)+notes[index+1]*cents)/100)
 return clamp(n<0?hz>>>(octave+1):hz*2**octave,100,100000)/rate
}

import {bearing,cameraWords} from './numeric.js'
export {bearing}

// SS3DLEGO 42b387. The engine transforms the pivot to world space,
// then measures the distance along each axis in integer VRT units.
export function viewDistance(view,point){
 const eye=(view.scriptCamera||view.camera).position
 return Math.abs(Math.round(eye.x*unit)-Math.round(point.x))+
  Math.abs(Math.round(eye.y*unit)-Math.round(point.y))+
  Math.abs(Math.round(-eye.z*unit)-Math.round(point.z))
}

// Negative volume encodes an audible range. The engine uses the sum
// of the three absolute coordinate differences, in 80ths of a stud.
export function spatial(view,point,volume){
 const camera=view.scriptCamera||view.camera
 const eye=camera.position
 const x=Math.round(eye.x*unit)-Math.round(point.x)
 const y=Math.round(eye.y*unit)-Math.round(point.y)
 const z=Math.round(-eye.z*unit)-Math.round(point.z)
 const distance=Math.abs(x)+Math.abs(y)+Math.abs(z)
 // 42B3C1 adds both signed console angles. Computing another
 // bearing from the lens matrix quantises the yaw a second time and
 // flips the sound field when the rider looks past vertical.
 const axes=camera.matrixWorld?.elements
 const yaw=camera.rotation?cameraWords(camera)[1]:
  axes?bearing(Math.round(axes[8]*16384),Math.round(axes[10]*16384)):
  Math.round((view.azimuth||0)*32768/Math.PI)
 const pan=((-bearing(x,z)-yaw)>>9)&127
 return {level:distance?Math.min(127,Math.trunc(-volume*128/distance)):127,pan}
}
const channelPan=channel=>channel===8?96:channel===9?32:0
export function mix(volume,source,channel){
 return volume<0?spatial(source.play.view,source.soundPoint(),volume):{level:clamp(volume|0,0,127),pan:channelPan(channel)}
}

export function gains(level,pan){
 const m=lib.mixer
 const gain=m.volume[level],side=gain*m.volume[m.pan[pan]]
 return pan<64?[side,gain]:[gain,side]
}

// 10001270 decodes controller 55 before the channel's note-on.
// A positional sound updates that channel. A positive-volume note
// inherits its last pan. Later ModVol calls edit one voice only.
export class EffectChannels{
 constructor(){
  this.pan=Uint8Array.from({length:16},(_,channel)=>channelPan(channel))
 }
 // A silent note-on searches the driver's active list from newest
 // to oldest. Match the starting pitch even after ModPitch edits.
 release(effects,file,{channel,pitch,level}){
  if(channel==null||level!==0)return
  let last
  for(const voice of effects){
   if(voice.file===file&&voice.note===pitch&&voice.channel===channel)last=voice
  }
  last?.finish()
  return last
 }
 next(options){
  const {channel}=options
  if(channel==null)return options
  if(options.positional)this.pan[channel]=options.pan
  else if(options.pan!==this.pan[channel])return {...options,pan:this.pan[channel]}
  return options
 }
}
export function effectOptions(pitch=64,volume=127,channel=0,source){
 const {level,pan}=mix(volume,source,channel)
 const note=pitch&127
 return {channel,positional:volume<0,pitch:note,rate:effectRate(note),level,pan,volume:lib.mixer.volume[level]}
}
// A playing DSOUND.DEV voice reports the sample count left in this
// pass, even when looping. Preserve the fractional cursor across pitch
// edits. The Web Audio clock also stops during a game pause.
export class SampleCursor{
 constructor(buffer,now){
  this.length=buffer.length
  this.rate=buffer.sampleRate
  this.offset=0
  this.time=now
 }
 advance(now,speed,loop){
  const elapsed=now-this.time
  if(elapsed>0){
   this.time=now
   this.offset+=elapsed*speed*this.rate
   // Consecutive 40 ms ticks can subtract to 0.039999999999999925.
   // Snap only floating-point noise at a whole-sample boundary,
   // including the wrap point of a loop.
   const nearest=Math.round(this.offset)
   const tolerance=Number.EPSILON*8*(Math.abs(now*speed*this.rate)+this.offset)
   if(Math.abs(this.offset-nearest)<=tolerance)this.offset=nearest
   if(this.offset>=this.length)this.offset=loop?this.offset%this.length:this.length
  }
  return this.length-Math.floor(this.offset)
 }
}
export function buildSound(play,id,pitch,volume,channel){
 return play?.(lib.effects[id-1],effectOptions(pitch,volume,channel))
}

// A handle belongs to the script instance that created it. In particular,
// ending an old effect must never clear a new one on a different brick.
export function soundBindings(play,source,emitter=source){
 return {
   sound:(id,pitch,volume,channel)=>{
    const file=lib.effects[id-1]
    if(!file)return -1
    const handle=++source.serial
    const options=effectOptions(pitch,Math.trunc(volume),channel,emitter)
    options.end=()=>source.sounds.delete(handle)
    const clip=play.audio.play(file,options)
    if(!clip)return -1
    if(!clip.finished)source.sounds.set(handle,clip)
    return handle
   },
   'sound?':id=>{
    const clip=source.sounds.get(id)
    return clip?(clip.remaining??1):0
   },
   setloop:(id,loop)=>{const clip=source.sounds.get(id);if(clip)clip.loop=!!loop},
   modvol:(id,volume)=>{
    const clip=source.sounds.get(id)
    if(!clip)return
    volume=Math.trunc(volume)
    const {level,pan}=mix(volume,emitter)
    if(clip.mix)clip.mix(level,volume<0?pan:clip.pan)
    else clip.volume=lib.mixer.volume[level]
   },
   modpitch:(id,pitch)=>{
    const clip=source.sounds.get(id)
    if(clip?.setPitch)clip.setPitch(pitch)
    else if(clip)clip.playbackRate=effectRate(pitch)
   },
 }
}
