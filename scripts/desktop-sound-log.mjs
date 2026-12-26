// Observe the Wine output queue before BoxedWine resamples it for the
// Mac. Each device is independent. Never read a microphone or host mix.
import {appendFile,writeFile} from 'node:fs/promises'
import {join} from 'node:path'

function monitor(){
 const offsets=new Map(),pending=[]
 const start=performance.now()
 const read=()=>{
  const devices=window.Module?.boxedwineAudio?.devices
  if(!devices)return
  for(const d of devices.values()){
   const {control,pcm,capacity,channels,rate,id}=d
   const first=offsets.get(id)||0,end=Atomics.load(control,1)>>>0
   if(first===end)continue
   const from=Math.max(first,end-capacity)
   const block=new Float32Array((end-from)*channels)
   const offset=(from%capacity)*channels
   const len=Math.min(block.length,pcm.length-offset)
   block.set(pcm.subarray(offset,offset+len))
   if(len<block.length)block.set(pcm.subarray(0,block.length-len),len)
   offsets.set(id,end)
   pending.push({ms:Math.round(performance.now()-start),id,channels,rate,first,from,end,block})
  }
 }
 setInterval(read,16)
 window.drainCreatorSamples=()=>{
  read()
  return pending.splice(0).map(({block,...info})=>{
   const data=new Uint8Array(block.buffer)
   let str=''
   for(let i=0;i<data.length;i+=8192)str+=String.fromCharCode(...data.subarray(i,i+8192))
   return {...info,data:btoa(str)}
  })
 }
}

export async function soundLog(page,output){
 await page.addInitScript(monitor)
 const stats=[]
 const devices=new Set()
 return async last=>{
  const blocks=await page.evaluate(()=>window.drainCreatorSamples())
  const pending=new Map()
  for(const {data,...block}of blocks){
   const {id,channels,from,end}=block
   const bytes=Buffer.from(data,'base64')
   if((end-from)*channels*4!==bytes.length)throw Error('Incomplete guest audio')
   if(!pending.has(id))pending.set(id,[])
   pending.get(id).push(bytes)
   stats.push(block)
  }
  for(const [id,buffers]of pending){
   const save=devices.has(id)?appendFile:writeFile
   await save(join(output,'audio-'+id+'.f32'),Buffer.concat(buffers))
   devices.add(id)
  }
  if(blocks.length||last)await writeFile(join(output,'sound.json'),JSON.stringify(stats))
  if(last&&!stats.length)throw Error('No samples received from the guest')
 }
}
