// Move the mouse between interactive parts with a button held.
import {mkdir,readFile} from 'node:fs/promises'
import assert from 'node:assert/strict'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'
import {holdPlay} from './desktop-motion.mjs'
import {switchRocker} from './rocker-check.mjs'
import {recordPicks,checkPicks} from './desktop-picks.mjs'

function palmTargets(){
 const {view,play}=creator
 const targets=[]
 for(const pose of play.poses.values()){
  const tree=pose.controls.find(c=>c.kind==='palm')?.runtime
  if(!tree)continue
  const rows=[]
  for(const {movableRange:r}of tree.moving.slice(0,5)){
   const m=pose.mesh,pos=m.geometry.attributes.position
   const mean=m.position.clone().set(0,0,0),v=mean.clone()
   for(let i=r.from;i<r.to;i++)mean.add(v.fromBufferAttribute(pos,i))
   mean.divideScalar(r.to-r.from).applyMatrix4(m.matrix)
   const center=view.project(mean.toArray())
   const points=[]
   for(let offset=-4;offset<=4;offset++){
    const x=Math.round(center.x)+offset,y=Math.round(center.y)
    const hit=view.hit({clientX:x,clientY:y})
    if(hit.brick===pose.b&&hit.info&&r.path.every((n,i)=>hit.info.path[i]===n))points.push([x,y])
   }
   rows.push([points[0],points.at(-1)])
  }
  targets.push([pose.b.pos,rows])
 }
 return JSON.stringify(targets)
}

async function arrange(palms){
 const {world,make}=await import('/src/data.js')
 const model=world('world/world_000')
 if(palms){
  for(const x of [51,79])model.push(make('bricks/20111128_palmtree',[x,0,120]))
  creator.ed.commit(model,[])
  return
 }
 for(let i=0;i<6;i++){
  const b=make('action/500_010203_rectlamp',[61+5*i,0,116])
  b.color=16+i%5
  model.push(b)
 }
 for(const [i,key] of ['010_pizza','010_mug','040_ladder','030_klaxxon'].entries()){
  model.push(make('action/'+key,[60+9*i,0,131]))
 }
 creator.ed.commit(model,[])
}

export async function sweep(page){
 const engine=page.context().browser().browserType().name(),width=page.viewportSize().width
 const palms=process.argv.includes('--palms')
 const group=palms?'palms':process.argv.includes('--drawer-tap')?'tap':
  process.argv.includes('--turn')?'turn':
  process.argv.includes('--chords')?'chords':'sweep'
 const turn=group==='turn'||group==='tap'
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+group+'-'+width+'/'
 const file='analysis/frames/'+(turn?'joints':palms?'palms':'sweep')+'-800/scene.zip'
 await mkdir(dest,{recursive:true})
 const snap=async name=>{
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(90)
  await page.screenshot({path:dest+name+'.png'})
 }
 if(process.argv.includes('--prepare-sweep')){
  assert.equal(width,800)
  await page.evaluate(arrange,palms)
  await snap('before')
  await saveWorld(page,file)
  return
 }
 await enterSavedWorld(page,file)
 await snap('open')
 await holdPlay(page)
 await switchRocker(page)
 await page.waitForFunction(()=>creator.play?.paused)
 const move=(x,y)=>page.mouse.move(Math.round(x*width/800),Math.round(y*width/800))
 await move(1,1)
 const step=async count=>page.evaluate(([count,turn,palms])=>{
  const {view,play}=creator
  for(let i=0;i<count;i++)play.step()
  view.shadows.play(play.casters)
  view.draw()
  if(palms){
   const trees=play.schedule.map(e=>e.control).filter(c=>c?.kind==='palm').map(c=>c.runtime)
   return trees.sort((a,b)=>a.pose.b.pos[0]-b.pose.b.pos[0])
    .flatMap(tree=>tree.moving[1].part.rot.filter((_,i)=>i!==1).map(x=>Math.round(x*65536/360)))
  }
  if(turn){
   const parts=play.schedule.map(e=>e.control).filter(c=>c?.action==='mechanism')
   const door=parts.find(c=>c.kind==='door').runtime
   const drawer=parts.find(c=>c.kind==='drawer').runtime
   const joints=[...play.hinges.joints].sort((a,b)=>a.pose.b.pos[0]-b.pose.b.pos[0])
   return [...joints.map(j=>j.c.angle),door.moving[0].part.rot[1],drawer.script.locals[13]]
  }
  return play.schedule.filter(e=>e.control?.action==='lamp').map(e=>+e.control.runtime.props.ON)
 },[count,turn,palms])
 assert.deepEqual(await step(6),turn?[0,0,0,0,0]:palms?[0,0,0,0]:[1,1,1,1,1,1])
 await snap('start')
 if(palms&&process.argv.includes('--locate')){console.log(await page.evaluate(palmTargets));return}
 const picks=process.argv.includes('--check-picks')
 if(picks)await recordPicks(page)
 const rows=JSON.parse(await readFile(new URL('desktop-'+group+'.json',import.meta.url)))
 let previous=192
 for(const [t,op,x,y,u,v]of rows){
  const steps=Math.round((t-previous)*25)
  const state=await step(steps)
  if(op==='jump'&&u!=null&&width!==800)await page.mouse.move(u,v)
  else if(op==='jump')await move(x,y)
  else if(op==='shot'){
   await snap(x)
   if(palms||turn)assert.deepEqual(state,width!==800&&u?u:y,x)
   else assert.equal(state.join(''),y,x)
  }else await page.mouse[op]({button:x})
  previous=t
 }
 await switchRocker(page)
 await page.waitForFunction(()=>!creator.play)
 await move(2,2)
 await snap('build')
 if(group==='turn'){
  await holdPlay(page)
  await switchRocker(page)
  await page.waitForFunction(()=>creator.play?.paused)
  await move(2,2)
  assert.deepEqual(await step(6),[0,295,0,0,0])
  await snap('restart')
 }
 if(picks){
  // Time bounds refer to the host timeline. An empty interval on the
  // second turn demonstrates rotation without a CFG button trigger.
  const [first,intervals]={
   palms:[1,[[198,228],[237,246],[256,261],[270,275]]],
   sweep:[1,[[198,210],[219,236],[246,255],[264,277]]],
   chords:[3,[[198,221],[230,246],[252,264],[272,284]]],
   turn:[1,[[198,221],[230,254,0],[262,284],[293,304]]],
   tap:[3,[[198,217],[228,229],[240,245],[255,261],[271,276]]]
  }[group]
  const guest=(turn?'turn':palms?'palms':'sweep')+(first+(width===800?0:1))
  const log=JSON.parse(await readFile('analysis/windows/frames/'+guest+'/timing.json'))
  await checkPicks(page,log.picks,intervals)
 }
 console.log(width,group,'mouse paths and releases passed')
}
