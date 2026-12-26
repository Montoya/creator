import assert from 'node:assert/strict'
import {lib} from '../src/data.js'
import {effectRate,gains,bearing,spatial,effectOptions,viewDistance,SampleCursor} from '../src/mixer.js'
import {atn,vertexOffset} from '../src/numeric.js'
import {Matrix4} from 'three'

export function audioCheck(){
 const notes=[0,21,42,51,52,53,63,64,65,69+50*256,76,98]
 assert.deepEqual(notes.map(n=>Math.round(effectRate(n)*22050)),[546,1839,6187,10406,11025,11681,20812,22050,23362,30308,44100,100000])
 assert.equal(effectOptions(64+50*256).rate,1,'sound discards cents')
 assert.deepEqual(gains(127,0),[1,1])
 assert.deepEqual(gains(0,41),[0,0])
 assert.deepEqual(gains(64,96),gains(64,32).reverse())
 assert.equal(Math.round(gains(127,96)[1]*1e6),89125)
 assert.deepEqual([[-100,0],[100,0],[0,-100],[100,100],[-100,-100],[1,5]].map(p=>bearing(...p)),[-16384,16384,-32768,8192,-24576,2064])
 const view={camera:{position:{x:0,y:0,z:0}},azimuth:0}
 assert.deepEqual(spatial(view,{x:0,y:0,z:800},-400),{level:64,pan:64})
 assert.deepEqual(spatial(view,{x:800,y:0,z:0},-400),{level:64,pan:32})
 assert.deepEqual(spatial(view,{x:-800,y:0,z:0},-400),{level:64,pan:96})
 assert.deepEqual(spatial(view,{x:-800,y:800,z:0},-400),{level:32,pan:96})
 view.azimuth=Math.PI/2
 assert.deepEqual(spatial(view,{x:-800,y:0,z:0},-1000),{level:127,pan:64})
 view.camera.matrixWorld=new Matrix4().makeRotationY(-Math.PI/2)
 assert.deepEqual(spatial(view,{x:-800,y:0,z:0},-1000),{level:127,pan:0})
 assert.equal(viewDistance(view,{x:-900,y:600,z:750}),2250)
 assert.equal(atn(1,5),11.337890625)
 assert.equal(atn(65536,65536),45)
 assert.equal(atn(0,-65536),-180)
 assert.deepEqual(vertexOffset([1638,7372,-7372],[8800,1280,1280]),[879,575,-576])
 assert.equal(lib.effects.length,82)
 const cursor=new SampleCursor({length:1000,sampleRate:8000},2)
 assert.equal(cursor.advance(2.03125,1,false),750)
 assert.equal(cursor.advance(2.03125,2,false),750)
 assert.equal(cursor.advance(2.09375,2,true),750)
 assert.equal(cursor.advance(2.125,.5,false),625)
 assert.equal(cursor.advance(3,.5,false),0)
 console.log('DirectSound pitch, paired channels and positional mix passed')
}

// Compare the handler-specific clip and StopAllSounds order to VB5.
// One sound can appear in more than one branch of the same handler.
async function interfaceAudio(page){
 const {readFile}=await import('node:fs/promises')
 const events=await page.evaluate(()=>{
  const {audio}=creator
  const calls={}
  for(const [name,files]of Object.entries(audio.events)){
   calls[name]=files.map((_,i)=>{
    let stop=false
    const probe=Object.create(audio)
    probe.stopButtons=()=>{stop=true}
    probe.button=file=>[file,stop]
    return probe.event(name,i)
   })
  }
  return calls
 })
 const sources=new Map()
 let paths=0
 for(const [event,expected]of Object.entries(events)){
  const [owner,name]=event.split('.')
  if(!sources.has(owner))sources.set(owner,await readFile('analysis/decompiled/'+owner+'.vb.txt','utf8'))
  const body=sources.get(owner).split('\nSub '+name+'(')[1]?.split('End Sub')[0]
  assert.ok(body,event)
  const actual=[]
  let stop=false
  for(const line of body.split('\n')){
   if(line.includes('Butsnder.StopAllSounds()'))stop=true
   const play=line.match(/Call frmButsounds\.Play\(Sound_(I\d+)\)/)
   if(play)actual.push([play[1]+'.wav',stop])
  }
  assert.deepEqual(expected,actual,event)
  paths+=actual.length
 }
 const behavior=await page.evaluate(async()=>{
  const {audio}=creator
  creator.stopHelp()
  audio.silence()
  const scroll=()=>audio.event('frmPDAEditmain.warescroller_Mousemove')
  const a=scroll()
  const speech=audio.play('I0013')
  const sameFile=audio.button('I0013')
  const effect=audio.play('B0005',{loop:true})
  await Promise.all([a.ready,speech.ready,sameFile.ready,effect.ready])
  // Track.ready covers decoding. The browser can take longer to
  // resume its output device, particularly in a fresh Firefox profile.
  const deadline=performance.now()+5000
  while((!a.node||!speech.node||!sameFile.node||a.currentTime<=0)&&performance.now()<deadline){
   await new Promise(r=>setTimeout(r,10))
  }
  const active=t=>audio.clips.has(t)
  // Check both real-time graphs while clips are active. Their own
  // gains must still match the disc upstream of the silent test sink.
  for(const ctx of [speech.node.context,a.node.context,audio.context]){
   if(ctx.destination instanceof AudioDestinationNode||!window.creatorSilentOutput(ctx))
    throw Error('Unexpected speaker destination in the browser test')
  }
  const levels=[a,speech,sameFile].map(t=>t.gain.gain.value).concat(audio.output.gain.value)
  const duplicate=a===scroll()&&!!a.node
  const position=a.currentTime
  const home=audio.event('frmViz.HomeButton_Click')
  const overlap=active(a)&&active(home)
  const centre=audio.event('frmViz.Pic_Centre_Click')
  const groups=[active(centre),active(home),active(a),active(sameFile),active(speech),audio.effects.has(effect)]
  const held=a.currentTime
  const resumed=scroll()
  const reused=a===resumed&&held>=position&&position>0&&resumed.currentTime>=held
  audio.silence()
  return {duplicate,overlap,groups,reused,levels,empty:!audio.effects.size&&!audio.clips.size}
 })
 assert.deepEqual(behavior,{duplicate:true,overlap:true,groups:[true,false,false,false,true,true],reused:true,levels:[1,1,1,1],empty:true})
 console.log('Compared',Object.keys(events).length,'VB sound handlers,',paths,'play calls, independent buffers and stop positions')
}

// SCL 869 turns the head of an unseated minifigure, plays a
// greeting, then waits at 06306 for the last sample before turning
// back. Step the real Play scene while the audio device runs freely.
async function quietGreeting(page){
 const turn=await page.evaluate(async()=>{
  const {world}=await import('/src/data.js')
  const {ScriptRandom}=await import('/src/random.js')
  const walker=world('world/world_001').find(b=>b.key==='world/world_001#30')
  walker.pos=[72,0,137]
  walker.rot=3
  walker.changes={'MAXIMUM SPEED':0}
  creator.ed.commit([...world('world/world_000'),walker],[])
  creator.view.camera.position.set(76,9,-129)
  creator.switch()
  const {play,audio}=creator
  play.paused=true
  const actor=play.units.find(a=>a.walker).runtime
  const f=actor.figure
  // At 25 Hz the second draw with this seed enters the greeting.
  f.host.random=new ScriptRandom(360)
  const head=actor.body(f.locals[32][0])
  const angles=[]
  for(let n=0;n<4;n++){
   play.step()
   angles.push(head.rot[1])
  }
  const voice=actor.sounds.get(f.locals[25])
  if(!voice)throw Error('No greeting at '+f.pc+' on '+angles)
  await voice.ready
  play.step()
  return [audio.output.gain.value,voice.file,voice.remaining>0,...angles,head.rot[1]]
 })
 assert.deepEqual(turn,[0,'P2000.wav',true,-3.5980224609375,-7.196044921875,-10.7940673828125,-9.1461181640625,-9.1461181640625])
 await page.waitForFunction(()=>{
  const actor=creator.play.units.find(a=>a.walker).runtime
  // The scene is paused between script passes. Wait for the device
  // to finish, then make sure the next passes retire this handle.
  const clip=actor.sounds.get(actor.figure.locals[25])
  return clip?.ended&&clip.remaining===0
 })
 const restored=await page.evaluate(()=>{
  const {play}=creator
  const actor=play.units.find(a=>a.walker).runtime
  const f=actor.figure
  const head=actor.body(f.locals[32][0])
  const id=f.locals[25]
  const result=[head.rot[1],id>0]
  for(let n=0;n<4;n++)play.step()
  result.push(head.rot[1],f.locals[25],actor.sounds.has(id))
  creator.switch()
  return result
 })
 assert.deepEqual(restored,[-9.1461181640625,true,0,-1,false])
 console.log('The minifigure held its head through the muted greeting, then faced forward')
}

async function quietWizard(page){
 // Leave the cursor program between steps so it cannot consume the
 // form's steering command before we inspect the help timer's write.
 await page.evaluate(()=>{
  creator.switch()
  creator.play.paused=true
 })
 const click=name=>page.getByRole('button',{name,exact:true}).click()
 const state=()=>page.evaluate(()=>[creator.play.cursor.markers[15],creator.ask,creator.explaining])
 const silent=async file=>{
  await page.waitForFunction(file=>[...creator.audio.clips].some(c=>
   c.src.endsWith('/'+file+'.wav')&&c.currentTime>.1&&c.node&&c.gain.gain.value===0
  ),file)
 }
 await click('Wizard help')
 await silent('I1001')
 await page.waitForFunction(()=>!creator.audio.clips.size)
 assert.deepEqual(await state(),[1,true,false])
 await click('Look up or down')
 await silent('10016')
 assert.deepEqual(await state(),[1,false,true])
 await page.waitForFunction(()=>!creator.explaining)
 assert.deepEqual(await state(),[0,false,false])
 await click('Wizard help')
 await silent('I1002')
 await click('Look up or down')
 await silent('10016')
 assert.deepEqual(await state(),[1,false,true])
 await click('Look up or down')
 assert.deepEqual(await state(),[0,false,false])
 assert(await page.evaluate(()=>!creator.audio.clips.size&&!creator.view.navigator))
 await page.evaluate(()=>creator.switch())
 console.log('A quiet Wizard prompt retained steering. Completing or cancelling a topic cleared it')
}

async function muteCheck(page){
 // Use the real menu and SCL handles. An existing loop must survive
 // the toggle, and a new one-shot must finish on the muted clock.
 const toggle=async name=>{
  await page.keyboard.press('?')
  await page.getByRole('button',{name,exact:true}).click()
 }
 await page.evaluate(async()=>{
  const {soundBindings}=await import('/src/mixer.js')
  const {audio}=creator
  audio.silence()
  const source={serial:0,sounds:new Map()}
  const host=soundBindings({audio},source)
  const id=host.sound(53,64,127,0)
  host.setloop(id,1)
  const voice=source.sounds.get(id)
  await voice.ready
  window.muteTest={host,source,id,voice}
 })
 await toggle('Sound off')
 const muted=await page.evaluate(async()=>{
  const {host,id,source,voice}=window.muteTest
  const {audio}=creator
  const next=host.sound(77,64,127,0)
  window.muteTest.next=next
  const newVoice=source.sounds.get(next)
  await newVoice?.ready
  return [audio.enabled,audio.output.gain.value,source.sounds.get(id)===voice,host['sound?'](id)>0,
   !!newVoice?.started,host['sound?'](next)>0,!!audio.button('I0013'),!!audio.play('I2001')]
 })
 assert.deepEqual(muted,[false,0,true,true,true,true,false,false])
 await page.waitForFunction(()=>!muteTest.host['sound?'](muteTest.next)&&!muteTest.source.sounds.has(muteTest.next))
 await toggle('Sound on')
 const resumed=await page.evaluate(()=>{
  const {id,source,host,voice}=window.muteTest
  const {audio}=creator
  const result=[audio.enabled,audio.output.gain.value,source.sounds.get(id)===voice,host['sound?'](id)>0]
  audio.silence()
  delete window.muteTest
  return [...result,source.sounds.size]
 })
 assert.deepEqual(resumed,[true,1,true,true,0])
 console.log('Sound off retained a running loop and timed a new silent sample')
 await toggle('Sound off')
 await quietGreeting(page)
 await quietWizard(page)
 await toggle('Sound on')
}

// The outer test sink is always silent. Measure the actual samples one
// node earlier on both of the game's clocks while switching visibility.
async function hiddenAudio(page){
 const state=await page.evaluate(async()=>{
  const {pageOutput}=await import('/src/track.js')
  const {audio}=creator
  const wait=ms=>new Promise(r=>setTimeout(r,ms))
  const hide=hidden=>{
   if(hidden==null)delete document.hidden
   else Object.defineProperty(document,'hidden',{value:hidden,configurable:true})
   document.dispatchEvent(new Event('visibilitychange'))
  }
  const meters=[]
  const observe=ctx=>{
   const output=pageOutput(ctx),meter=ctx.createAnalyser()
   meter.fftSize=512
   output.connect(meter)
   const pcm=new Float32Array(meter.fftSize)
   const level=()=>{
    meter.getFloatTimeDomainData(pcm)
    return pcm.some(n=>n!==0)
   }
   meters.push({output,meter,ctx,level})
  }
  const heard=async()=>{
   const samples=meters.map(()=>false)
   for(let n=0;n<100&&!samples.every(Boolean);n++){
    await wait(20)
    meters.forEach((m,i)=>{samples[i]||=m.level()})
   }
   return samples
  }
  try{
   const narration=audio.play('I0013',{loop:true})
   const engine=audio.play('B0005',{loop:true})
   await Promise.all([engine.ready,narration.ready])
   for(let n=0;n<100&&!narration.node;n++)await wait(20)
   observe(narration.node.context)
   observe(engine.node.context)
   const before=await heard()
   hide(true)
   const start=meters.map(m=>m.ctx.currentTime)
   for(let n=0;n<100&&meters.some((m,i)=>m.ctx.currentTime-start[i]<.08);n++)await wait(20)
   const hidden=meters.map((m,i)=>[m.ctx.currentTime>start[i],m.output.gain.value,m.level()])
   hide(false)
   const visible=await heard()
   audio.enabled=false
   hide(true)
   hide(false)
   return {before,hidden,visible,muted:!audio.enabled&&!audio.output.gain.value}
  }finally{
   hide(null)
   audio.silence()
   audio.enabled=true
   for(const {output,meter}of meters)output.disconnect(meter)
  }
 })
 assert.deepEqual(state,{before:[true,true],hidden:[[true,0,false],[true,0,false]],visible:[true,true],muted:true})
 console.log('Hidden tab silenced effects and narration. Both clocks advanced. The mute setting survived.')
}

export async function checkBrowserAudio(page){
 await page.mouse.click(3,3)
 await interfaceAudio(page)
 await hiddenAudio(page)
 const requests=[]
 const resource=request=>requests.push(request.url())
 page.on('request',resource)
 const result=await page.evaluate(async()=>{
  const {audio}=creator
  const {Sound}=await import('/src/audio.js')
  const {soundBindings}=await import('/src/mixer.js')
  const {lib}=await import('/src/data.js')
  const file=lib.effects[5]
  let cancelled=0
  const pending=audio.play(file,{end:()=>cancelled++})
  audio.stop(pending)
  await pending.ready
  const play={audio,view:{camera:{position:{x:0,y:0,z:0}},azimuth:0}}
  const source={play,sounds:new Map(),serial:0,soundPoint:()=>({x:800,y:0,z:0})}
  const host=soundBindings(play,source)
  const handle=host.sound(6,64,-400,0)
  const clip=source.sounds.get(handle)
  host.setloop(handle,1)
  host.modpitch(handle,69+50*256)
  await clip.ready
  const start=[clip.started,clip.loop,clip.level,clip.pan,Math.round(clip.playbackRate*22050)]
  play.view.azimuth=Math.PI
  host.modvol(handle,-800)
  const remaining=host['sound?'](handle)
  const moved=[clip.level,clip.pan,remaining>1&&remaining<=clip.node.buffer.length]
  audio.pause(true)
  await audio.context.suspend()
  const paused=audio.context.state
  audio.pause(false)
  await audio.context.resume()
  const resumed=audio.context.state
  audio.silence()
  const stopped=[host['sound?'](handle),audio.effects.size,cancelled,!!pending.started]
  // Channel 0 retains the original note-on pan, independently of
  // the edit to that one voice and of channels 8 and 9. Request a
  // silent note while its buffers are still loading as well.
  const a=host.sound(6,64,127,0),b=host.sound(6,64,127,0)
  const one=source.sounds.get(a),two=source.sounds.get(b)
  host.modpitch(b,81)
  const stereo=[8,9].map(channel=>source.sounds.get(host.sound(6,64,127,channel)))
  const released=host.sound(6,64,0,0)
  const first=[one.pan,...stereo.map(c=>c.pan),+source.sounds.has(a),+source.sounds.has(b),host['sound?'](released),audio.effects.size]
  host.sound(6,64,0,0)
  const quiet=source.sounds.get(host.sound(6,64,0,0))
  const last=[quiet.level,quiet.pan,audio.effects.size]
  await Promise.all([one,two,quiet,...stereo].map(c=>c.ready))
  const channelTest=[...first,...last,+!!one.started,+!!two.started]
  audio.silence()
  // Mixed catalogue scene 32, walking ticks 127 to 131. Two footsteps
  // end in one pass. Render into memory, wait for the two real ended
  // events, then check which handle the following silent note releases.
  const overlap=async()=>{
   const mixer=new Sound({},audio.available,audio.bank.values().next().value.bytes.buffer)
   const ctx=mixer.context=new OfflineAudioContext(2,3528,22050)
   mixer.paused=true
   mixer.output=ctx.createGain()
   mixer.output.connect(ctx.destination)
   mixer.playMode(true)
   const step=level=>mixer.play(lib.effects[31],{level,pitch:64,channel:0})
   const a=step(21),b=step(6)
   await Promise.all([a.ready,b.ready])
   const done=[a,b].map(note=>new Promise(resolve=>note.node.addEventListener('ended',resolve,{once:true})))
   await ctx.startRendering()
   await Promise.all(done)
   const before=[mixer.effects.size,a.remaining,b.remaining]
   mixer.retire()
   const kept=[mixer.effects.has(a),mixer.effects.has(b)]
   const released=step(0)
   return [...before,...kept,released===a,mixer.effects.size]
  }
  const footsteps=await overlap()
  const render=async pan=>{
   const mixer=new Sound({},audio.available,audio.bank.values().next().value.bytes.buffer)
   const ctx=mixer.context=new OfflineAudioContext(2,22050,22050)
   mixer.paused=true
   mixer.output=ctx.createGain()
   mixer.output.connect(ctx.destination)
   if(pan==null)mixer.pair(file)
   else mixer.play(file,{pan})
   const notes=[...mixer.effects]
   await Promise.all(notes.map(c=>c.ready))
   const output=await ctx.startRendering()
   const channels=[0,1].map(n=>output.getChannelData(n))
   const power=ch=>Math.sqrt(ch.reduce((s,v)=>s+v*v,0))
   return {hz:notes.map(n=>Math.round(n.playbackRate*22050)),cache:mixer.cache.size,energy:channels.map(power),
    diff:power(channels[0].map((v,i)=>v-channels[1][i]))}
  }
  const left=await render(96),right=await render(32),pair=await render()
  const sample=audio.bank.get('./art/audio/P4000.wav').bytes.slice().buffer
  const slot=new DataView(sample)
  slot.setUint32(24,44100,true)
  slot.setUint32(28,44100,true)
  await audio.slots.loaded
  audio.slots.use(1,new File([sample],'bright.wav',{type:'audio/wav'}))
  const customURL=audio.slots.urls.get(lib.effects[0]+'.wav')
  const note=host.sound(1,64,127,0)
  const effect=source.sounds.get(note)
  host.setloop(note,1)
  host.modpitch(note,84)
  await effect.ready
  const buffer=effect.node.buffer
  const custom=[buffer.sampleRate,buffer.numberOfChannels,Math.round(effect.playbackRate*buffer.sampleRate)]
  host.modpitch(note,64+93*256)
  custom.push(Math.round(effect.playbackRate*buffer.sampleRate),buffer===await audio.buffer(customURL))
  audio.stop(effect)
  audio.slots.use(1,null)
  custom.push(audio.cache.has(customURL))
  const all=await Promise.all(lib.effects.map(id=>audio.buffer('./art/audio/'+id+'.wav')))
  const bank=[...audio.bank]
  const loaded=bank.filter(([url,f])=>audio.cache.has(url)&&f.queued>0&&f.bytes.buffer===bank[0][1].bytes.buffer)
  return {bank:bank.length,cached:loaded.length,urls:bank.map(([url])=>new URL(url,location.href).href),start,moved,paused,resumed,stopped,channelTest,footsteps,left,right,pair,custom,decoded:all.filter(b=>b.duration>0).length}
 })
 page.off('request',resource)
 const {urls,...report}=result
 console.log('Browser effects',report)
 assert.equal(result.bank,82)
 assert.equal(result.cached,82)
 assert.deepEqual(requests.filter(url=>urls.includes(url)),[])
 assert.equal(result.decoded,82)
 assert.deepEqual(result.custom,[44100,1,100000,46540,true,false])
 assert.deepEqual(result.start,[true,true,64,32,30308])
 assert.deepEqual(result.moved,[127,96,true])
 assert.equal(result.paused,'suspended')
 assert.equal(result.resumed,'running')
 assert.deepEqual(result.channelTest,[32,96,32,1,0,0,3,0,32,3,0,0])
 assert.deepEqual(result.stopped,[0,0,1,false])
 assert.deepEqual(result.footsteps,[2,0,0,true,false,true,0])
 assert.deepEqual(result.pair.hz,[22050,23362])
 assert.equal(result.pair.cache,1)
 assert(result.pair.diff>1)
 assert.deepEqual(result.left.energy,result.right.energy.reverse())
 assert(Math.abs(result.left.energy[1]/result.left.energy[0]-.089125)<1e-6)
 await muteCheck(page)
}
