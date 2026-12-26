import {readAsset} from './resources.js'
import {Track,pageOutput} from './track.js'
import {SoundSlots} from './sounds.js'
import {lib} from './data.js'
import {effectOptions,effectRate,gains,SampleCursor,EffectChannels} from './mixer.js'
import {pcmBuffer,slotBuffer,effectBank} from './wave.js'

// StopAllSounds before Play, in the order used by Creator's VB handlers.
// The exit dialog has five paths. Only Cancel leaves earlier sounds alone.
const stopsButtons=new Set([
 'frmBuildinstructs.PicPrint_Click','frmButsEd.But_buildinstr_Click',
 'frmButsEd.But_Playquit_Click','frmButsEd.but_bin_Click','frmButsEd.but_copy_Click',
 'frmButsEd.but_redo_Click','frmButsEd.but_rotate_Click','frmButsEd.but_select_Click',
 'frmButsEd.but_undo_Click','frmButsEd.Gotowebbutton_Click','frmButsEd.But_clock_Click',
 'frmButsEd.But_explode_Click','frmButsEd.But_photo_Click','frmPDAEditmain.But_Propchange_Click',
 'frmPDAEditmain.Playpdabut_Click','frmPDAEditmain.unknown_24','frmViz.Pic_Centre_Click'
])

// Web Audio lets a change of pitch change the length of a sample, and
// keeps the two channels of a paired effect on the same sample clock.
class Effect {
 constructor(owner,file,buffer,options,custom,queued){
  this.queued=queued
  this.owner=owner;this.file=file;this.end=options.end
  this.channel=options.channel
  this.note=options.pitch
  const {context,output}=owner
  const node=this.node=context.createBufferSource()
  this.left=context.createGain()
  this.right=context.createGain()
  this.stereo=context.createChannelMerger(2)
  node.connect(this.left).connect(this.stereo,0,0)
  node.connect(this.right).connect(this.stereo,0,1)
  this.stereo.connect(output)
  this.mix(options.level??127,options.pan??0)
  this.playbackRate=options.rate??1
  this.pitch=options.pitch
  this.loop=options.loop
  owner.effects.add(this)
  this.ready=buffer.then(decoded=>{
   if(!owner.effects.has(this))return
   node.buffer=decoded
   if(custom){
    this.sampleRate=decoded.sampleRate
    if(this.pitch!=null)this.setPitch(this.pitch)
   }
   node.onended=()=>{
    // SS3D checks its voice list after all scripts, independently of
    // when a sample stops playing. Leave its handle live until then.
    this.ended=true
    if(!owner.inPlay||this.channel==null)this.finish()
   }
   this.cursor=new SampleCursor(decoded,context.currentTime)
   node.start()
   this.started=true
   options.start?.()
  }).catch(()=>this.finish())
 }
 mix(level,pan){
  if(this.level===level&&this.pan===pan)return
  this.level=level;this.pan=pan
  const [left,right]=gains(level,pan)
  this.left.gain.value=left
  this.right.gain.value=right
 }
 advance(){
  if(this.ended)return 0
  return this.cursor?.advance(this.owner.context.currentTime,this.rate,this.loop)
 }
 // DSOUND.DEV 10002600 returns buffer bytes while queued and the remaining
 // number of PCM samples after playback starts.
 get remaining(){return this.advance()??this.queued??1}
 set loop(value){this.advance();this.node.loop=!!value}
 get loop(){return this.node.loop}
 set playbackRate(value){this.advance();this.rate=value;this.node.playbackRate.value=value}
 get playbackRate(){return this.node.playbackRate.value}
 setPitch(pitch){
  this.pitch=pitch
  this.playbackRate=effectRate(pitch,this.sampleRate)
 }
 finish(){
  if(!this.owner.effects.delete(this))return
  this.finished=true
  this.node.onended=null
  if(this.started)this.node.stop()
  this.node.disconnect()
  this.left.disconnect()
  this.right.disconnect()
  this.stereo.disconnect()
  this.end?.()
 }
}

export class Sound {
 constructor(events,files,bank){
  this.bank=effectBank(bank,lib.effects)
  this.events=events
  this.available=new Set(files)
  this.samples=new Set(lib.effects.map(key=>key+'.wav'))
  this.enabled=true
  this.clips=new Set()
  this.buttons=new Map()
  this.effects=new Set()
  this.channels=new EffectChannels()
  this.cache=new Map()
  this.slots=new SoundSlots(this)
 }
 get enabled(){return this.audible}
 set enabled(value){
  this.audible=!!value
  // A greeting holds the figure's head in place until sound? returns
  // zero (SCL 869, 06306). Muting the game must leave the voice and
  // sample clock alive, including for notes started while muted.
  if(this.output)this.output.gain.value=+this.audible
  if(!this.audible)for(const clip of this.clips)this.stop(clip)
 }
 // A VB5 form shares frmButsounds.Butsnder with the other forms.
 // It owns one DirectSound buffer per CreateSound handle. PlayMs(-1,
 // -1) skips the seek in TEGoDS 10002ed0. A second Play does not mix
 // a copy, and StopAllSounds leaves each buffer's playback position.
 button(key){
  if(!this.enabled||!key)return
  const file=String(key).replace(/\.wav$/i,'')+'.wav'
  if(!this.available.has(file))return
  let clip=this.buttons.get(file)
  if(!clip){
   clip=new Track('./art/audio/'+file)
   clip.buttonSound=true
   // TEGoDS plays the VB button buffer at unity, as it does the
   // Wizard arrival. The PCM level is already baked into the file.
   clip.onended=()=>this.clips.delete(clip)
   this.buttons.set(file,clip)
  }
  if(this.clips.has(clip))return clip
  this.clips.add(clip)
  const playback=clip.play(),token=clip.token
  playback.catch(()=>{
   if(token!==clip.token)return
   this.clips.delete(clip)
   this.buttons.delete(file)
  })
  return clip
 }
 stopButtons(){
  // The independent frmSound.Audio control carries the Wizard's
  // voice. Neither that control nor SCL effects are in this group.
  for(const clip of this.buttons.values())if(this.clips.has(clip))this.stop(clip)
 }
 event(name,index=0){
  if(stopsButtons.has(name)||name==='frmExit.Image1_Click'&&index>0)this.stopButtons()
  return this.button(this.events[name]?.[index])
 }
 pair(key,reverse=false){
  this.play(key,effectOptions(reverse?65:64,127,8))
  this.play(key,effectOptions(reverse?64:65,127,9))
 }
 open(){
  if(!this.context){
   const AudioContext=globalThis.AudioContext||globalThis.webkitAudioContext
   if(!AudioContext)return false
   try{
    this.context=new AudioContext({latencyHint:'interactive'})
    this.output=this.context.createGain()
    // DSOUND.DEV has already applied the per-voice level and pan.
    this.output.gain.value=+this.enabled
    this.output.connect(pageOutput(this.context))
   }catch{return false}
  }
  if(!this.paused&&this.context.state==='suspended')this.context.resume().catch(()=>{})
  return true
 }
 buffer(url){
  if(this.cache.has(url))return this.cache.get(url)
  const packed=this.bank.get(url)
  const data=packed?Promise.resolve(packed.bytes):readAsset(url).then(r=>{
   if(!r.ok)throw Error('Missing effect')
   return r.arrayBuffer()
  })
  const result=data.then(data=>url.startsWith('blob:')?slotBuffer(this.context,data):pcmBuffer(this.context,data))
  this.cache.set(url,result)
  result.catch(()=>this.cache.delete(url))
  return result
 }
 play(key,options={}){
  if(!key)return
  const file=String(key).replace(/\.wav$/i,'')+'.wav'
  if(!this.available.has(file))return
  const url=this.slots.urls.get(file)||'./art/audio/'+file
  const sample=this.samples.has(file)
  // A Wizard recording also drives the form timer and steering.
  // Keep its clock running with zero gain just like a muted effect.
  if(!this.enabled&&!(sample?options.channel!=null:options.timed))return
  if(sample){
   options=this.channels.next(options)
   const previous=this.channels.release(this.effects,file,options)
   if(previous)return previous
  }
  if(sample&&this.open())return new Effect(this,file,this.buffer(url),options,this.slots.urls.has(file),this.bank.get(url)?.queued??this.slots.queued.get(file))
  const clip=new Track(url)
  this.clips.add(clip)
  clip.muted=!this.enabled
  clip.volume=options.volume??1
  clip.loop=!!options.loop
  if(options.rate)clip.playbackRate=options.rate
  const done=()=>{
   if(this.clips.delete(clip))options.end?.()
  }
  clip.onplaying=options.start||null
  clip.onended=done;clip.onerror=done
  clip.play().catch(done)
  return clip
 }
 pause(paused){
  this.paused=paused
  if(this.context)(paused?this.context.suspend():this.context.resume()).catch(()=>{})
  for(const c of this.clips){
   if(c.buttonSound)continue
   if(paused)c.pause()
   else c.play().catch(()=>{})
  }
 }
 stop(clip){
  if(clip instanceof Effect)clip.finish()
  else if(clip){
   clip.pause()
   clip.onplaying=null
   if(this.clips.has(clip))clip.onended?.()
  }
 }
 playMode(active){this.inPlay=active}
 // DSOUND.DEV 10002e60 scans from newest to oldest. After freeing
 // an entry it resets to the head *then* advances to the next entry.
 // If that entry was the head, the new head survives one more pass.
 // A zero-level note can still release it without starting a new voice.
 retire(){
  if(!this.effects.size)return
  const voices=Array.from(this.effects)
  for(let i=voices.length-1;i>=0;i--){
   const v=voices[i]
   if(!v.started||v.advance())continue
   v.finish()
   if(i===voices.length-1)i--
  }
 }
 silence(){
  for(const c of this.clips)this.stop(c)
  for(const e of this.effects)this.stop(e)
 }
}
