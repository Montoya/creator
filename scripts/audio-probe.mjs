// Exercise the real browser effect bank and cursor arithmetic without
// creating an audio device. Only the Web Audio graph is replaced.
import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'
import {lib} from '../src/data.js'
import {Sound} from '../src/audio.js'

const bank=readFileSync('public/art/effects.bin')
const data=bank.buffer.slice(bank.byteOffset,bank.byteOffset+bank.byteLength)

const node=()=>({gain:{},playbackRate:{},connect(to){return to},disconnect(){},start(){},stop(){}})
function observe(mixer,log){
 const play=mixer.play.bind(mixer)
 let serial=0
 mixer.play=(file,options={})=>{
  const id=lib.effects.indexOf(file)
  assert(id>=0)
  const voice=play(file,options)
  if(voice.finished){log.push([6,voice.index]);return voice}
  const h=voice.index=++serial
  log.push([0,h,id+1,voice.channel,voice.note,voice.level,voice.pan])
  const {loop,remaining}=Object.getOwnPropertyDescriptors(Object.getPrototypeOf(voice))
  const mix=voice.mix.bind(voice),pitch=voice.setPitch.bind(voice)
  voice.mix=(level,pan)=>{log.push([3,h,level,pan]);mix(level,pan)}
  voice.setPitch=v=>{log.push([1,h,v]);pitch(v)}
  Object.defineProperties(voice,{
   loop:{get:loop.get,set(value){log.push([4,h,+value]);loop.set.call(this,value)}},
   remaining:{get(){const n=remaining.get.call(this);log.push([5,h,n]);return n}}
  })
  return voice
 }
 return ()=>serial
}
const command=['start','pitch','pan','volume','loop','cursor','release']
export function audioProbe(enabled=false){
 const names=lib.effects.map(file=>file+'.wav')
 const log=[],pans=new Map()
 const mixer=new Sound({},names,data)
 for(const [path,{bytes}]of mixer.bank)assert(Buffer.from(bytes).equals(readFileSync('public/'+path)),path)
 const context=mixer.context={currentTime:0,createBufferSource:node,createGain:node,createChannelMerger:node,
  createBuffer:(channels,length,sampleRate)=>({length,sampleRate,getChannelData:()=>new Float32Array(length)})}
 mixer.output=node()
 mixer.enabled=enabled
 const serial=observe(mixer,log)
 async function compareFrame(i,events,compare){
  // At the end of the tick, resolve all the queued samples before
  // measuring the next playback position. Pan and gain form one mix
  // operation on the web and two adjacent messages on the disc.
  await Promise.all(Array.from(mixer.effects,voice=>voice.ready))
  const updates=[]
  for(const [who,op,h,...data]of events){
   if(!op)pans.set(h,data[4])
   if(op===2){pans.set(h,data[0]);continue}
   if(op===3)data.push(pans.get(h))
   updates.push([who,[op,h,...data]])
  }
  const observed=log.splice(0)
  compare(i,'count',observed.length,updates.length,0)
  for(const [j,[who,target]]of updates.entries())compare(i,command[target[0]],observed[j],target,who)
 }
 return {mixer,context,serial,compareFrame}
}
