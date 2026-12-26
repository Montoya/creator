// Feed both versions the same Creator save. Elapsed times, key events,
// and timer callbacks are the only inputs after the initial random seed.
import {mkdir,readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {holdPlay} from './desktop-motion.mjs'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'

function pilotClock({lead,times}){
 // frmWalker.Timer is a separate Windows message. The needle advances
 // with each delivered event, including when the 3D view hasn't updated.
 const p=creator.play
 const clock=p.instrumentClock
 const advance=clock.advance.bind(clock)
 clock.events=0
 clock.advance=function(ms,period){
  return advance(this.start+this.events*period,period)
 }
 // Each call to SCL vrtime reads the viewer's millisecond clock.
 // The CD arms the tail hinge before the main rotor. Subsequent
 // reads in one traversal are only a few milliseconds apart.
 const rotors=p.schedule.filter(e=>e.control?.props?.Mode===3)
 if(rotors.length!==2||p.elapsed)throw Error('Expected two newly armed helicopter rotors')
 const tail=rotors[0].control.runtime
 const gaps=new Map()
 for(const [time,,,,,ms] of Object.values(times).flat()){
  if(ms==null)continue
  if(!Number.isInteger(ms)||ms<0||ms>=p.frameMs)throw Error('Invalid clock gap')
  gaps.set(time,ms)
 }
 tail.hinge.host.vrtime=()=>tail.time+lead-(gaps.get(tail.time)??0)
}

async function advance([target,,duration=40,events,update]){
 const {play:p,view:v,panel}=creator
 if(!p)return null
 const period=p.frameMs
 if(!p.paused||period!==40||!Number.isSafeInteger(target)||!Number.isSafeInteger(duration)||
    duration<period||p.elapsed>target||(target-p.elapsed)%duration)throw Error('Replay clock out of sequence')
 p.frameMs=duration
 try{
  while(p.elapsed<target)p.step()
 }finally{p.frameMs=period}
 // The switch can repaint while the viewer still shows its Build buffer.
 if(update!=='switch')v.shadows.play(p.casters)
 else if(p.elapsed)throw Error('Play has already advanced')
 if(panel.page==='follow'){
  const d=p.instruments
  if(events!=null){
   if(events<p.instrumentClock.events)throw Error('Backwards instrument timer')
   p.instrumentClock.events=events
   await Promise.all([...d.horizons,d.glass].map(image=>image.decode()))
  }
  d.update(p.elapsed)
 }
 if(update!=='panel'&&update!=='switch')v.draw()
 const actor=p.units[0],r=actor.runtime
 return {mode:p.subject?p.mode:0,manual:!!p.controlled,pos:r.root.pos,rot:r.root.rot,
  speed:r.props.SPEED,limit:r.props['MAXIMUM SPEED'],crash:!!actor.destroyed,
  phase:actor.walker?r.program.locals[27][0]:undefined,
  eye:p.rig?.pos,angles:p.rig&&[p.rig.rot[0],p.rig.yaw[0]]}
}

async function locateCar(page){
 await page.waitForFunction(()=>creator.play?.paused)
 const info=await page.evaluate(async()=>{
  const {spec}=await import('/src/data.js')
  const {viewHandle}=await import('/src/handles.js')
  const {play,view}=creator
  const actor=play.units[0],r=actor.runtime
  view.draw()
  const [cx,cy]=view.viewport.width>500?[672,284]:[520,231]
  const byPart={}
  for(let j=cy-63;j<cy+115;j++)for(let i=cx-74;i<cx+74;i++){
   const {brick:b,object,info}=view.hit({clientX:i,clientY:j})
   if(!b||!play.poses.get(b.id)?.actor)continue
   const k=spec(b.key).parts.findIndex(n=>n.id===object)
   const id=b.viewerSlot!=null&&k>=0?viewHandle(b,k):object
   const part=byPart[id]??={b:b===actor.item||b.id===actor.item.id,path:info.path,points:[]}
   part.points.push([i,j])
  }
  return [r.program.name,r.props['TOP SPEED'],r.props['ENGINE TYPE'],actor.group.length,
   ...Object.entries(byPart).map(([id,{points,b,path}])=>[id,b,points.length,points[Math.floor(points.length/2)],path])]
 })
 console.log(JSON.stringify(info))
}

export async function drive(page,route,prepare,check,seed=64,lead=0){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+route+'-'+width+'/'
 const file='analysis/frames/'+route+'-800/scene.zip'
 await mkdir(dest,{recursive:true})
 let total=0
 const shot=async name=>{
  await page.mouse.move(4,76)
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.evaluate(()=>new Promise(resolve=>requestAnimationFrame(()=>requestAnimationFrame(resolve))))
  await page.screenshot({path:dest+name+'.png'})
  total++
 }
 if(process.argv.includes('--prepare-'+route)){
  assert.equal(width,800)
  await page.evaluate(prepare)
  await shot('before')
  await saveWorld(page,file)
  return
 }
 await enterSavedWorld(page,file)
 await shot('open')
 await holdPlay(page,seed)
 const load=async suffix=>JSON.parse(await readFile(new URL('desktop-'+route+suffix+'.json',import.meta.url)))
 const actions=await load('')
 const times=(await load('-ticks'))[width]
 const trace=process.argv.includes('--'+route+'-trace')
 for(const [label,,x,y,panel,mode=0,manual=false]of actions){
  if(times[label][0]?.[4]==='switch'){
   // Pause presentation before the first linked scene. The Windows
   // form in walkway1024/088 still has the last full Build picture.
   assert.equal(label,'run')
   await page.evaluate(()=>{
    const v=creator.view
    const draw=v.draw
    v.draw=()=>{}
    window.resumeViewer=()=>{v.draw=draw;v.draw()}
   })
  }
  if(x==='hold')await page.keyboard.down(y)
  else if(x==='release')await page.keyboard.up(y)
  else await page.mouse.click(Math.round(x*width/800),Math.round(y*width/800),{delay:85})
  await page.mouse.move(4,76)
  await page.waitForFunction(tab=>creator.panel.page===tab,panel)
  if(label==='run'&&process.argv.includes('--locate-driver'))return locateCar(page)
  if(label==='run'&&lead)await page.evaluate(pilotClock,{lead,times})
  for(const row of times[label]){
   const [ms,name]=row
   const state=await page.evaluate(advance,row)
   if(trace)console.log(label,ms,JSON.stringify(state))
   if(label==='build')assert.equal(state,null)
   else{
    assert.equal(state.mode,mode,label)
    assert.equal(state.manual,manual,label)
    assert.equal(state.crash,false,'Unexpected collision')
    check(state,label,ms,name)
   }
   if(name)await shot(name)
   if(row[4]==='switch')await page.evaluate(()=>{
    window.resumeViewer()
    delete window.resumeViewer
   })
  }
 }
 console.log(width,route,'replay captured',total,'screens')
}
