// The native shot traces start after Mouse3D has measured a drag.
// Exercise that initial pickup, including two copies with the same IDs.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'
import {holdPlay} from './desktop-motion.mjs'

async function create(){
 const {world,make}=await import('/src/data.js')
 const model=world('world/world_000')
 for(const [x,k,r] of [[55,0,2],[66,0,3],[77,1,2],[88,1,1]]){
  model.push(make(k?'action/900_catapult':'transport/16020718_fork-lift',[x,0,124],r))
 }
 creator.ed.commit(model,[])
}

function findPlatforms(){
 const {view,play}=creator
 const result=[]
 for(const pose of play.poses.values()){
  const control=pose.controls.find(c=>c.action==='drag')
  if(!control)continue
  const {mesh}=pose
  const armed=control.runtime.armed
  const pos=mesh.geometry.attributes.position
  for(const i of armed?[0,5,6]:[4,5]){
   const range=control.child(i)
   const p=mesh.position.clone().set(0,0,0),v=p.clone()
   for(let j=range.from;j<range.to;j++)p.add(v.fromBufferAttribute(pos,j))
   p.divideScalar(range.to-range.from).applyMatrix4(mesh.matrix)
   const center=view.project(p.toArray())
   let point
   for(let r=0;r<=24&&!point;r++)for(let a=0;a<6.28;a+=.29){
    const x=Math.round(center.x+r*Math.cos(a)),y=Math.round(center.y+r*Math.sin(a))
    const event={clientX:x,clientY:y}
    const hit=view.hit(event)
    if(hit.brick!==pose.b||!hit.info||!range.path.every((n,j)=>hit.info.path[j]===n))continue
    const anchor=view.movingPoint(event,play,{pose,node:control.child(armed?5:4).node})
    point=[x,y,...[2,4,8,14,22,42].map(dy=>Math.round(80*(view.vertical({...event,clientY:y+dy},anchor)-anchor[1])))]
    break
   }
   result.push([pose.b.pos[0],i,point])
  }
 }
 return JSON.stringify(result)
}

export async function captureSprings(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'springs-'+width+'/'
 await mkdir(dest,{recursive:true})
 const shot=async(name,held=false)=>{
  if(!held)await page.mouse.move(1,1)
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(420)
  await page.screenshot({path:dest+name+'.png'})
 }
 const prepare=process.argv.includes('--prepare-springs')
 if(prepare){
  assert.equal(width,800)
  await page.evaluate(create)
  await shot('before')
  await saveWorld(page,dest+'scene.zip')
 }else await enterSavedWorld(page,'analysis/frames/springs-800/scene.zip')
 await shot('opened')
 // Windows does not record the session seed or per-frame intervals.
 // These inputs reproduce both observed outcomes when the launched
 // brick drops back on the launcher. The wider run loses one catapult.
 await holdPlay(page,8)
 await page.mouse.click(Math.round(243*width/800),Math.round(55*width/800),{delay:85})
 await page.waitForFunction(()=>!!creator.play)
 await page.evaluate(async ms=>{
  const {cadStream}=await import('/src/random.js')
  creator.play.frameMs=ms
  creator.play.explosives.fragments.random=cadStream()
 },width===800?40:52)
 const advance=count=>page.evaluate(count=>{
  const {play,view}=creator
  for(let i=0;i<count;i++)play.step()
  view.draw()
  const state=[...play.poses.values()].filter(p=>p.controls[0]?.runtime.armed)
  // Only a surviving launcher can revive a hidden shot to put it
  // back in stock. Exclude dead shots retained by a destroyed one.
  const flying=[...play.projectiles.active.values()].filter(s=>!s.dead||s.mesh.visible)
  return [flying.length,play.explosives.fragments.active.length,
   state.filter(p=>p.debris).map(p=>p.b.pos[0]),state.filter(p=>!p.debris&&p.controls[0].runtime.fired).length]
 },count)
 await advance(8)
 await shot('running')
 if(prepare||process.argv.includes('--measure-springs')){
  console.log(await page.evaluate(findPlatforms))
  return
 }
 const steps=JSON.parse(await readFile(new URL('./desktop-springs.json',import.meta.url)))
 for(const [label,,small,large]of steps){
  const [x,y,...moves]=width===800?small:large
  await page.mouse.move(x,y,{steps:4})
  await page.mouse.down()
  await advance(6)
  for(const [tag,delta,pull] of moves){
   await page.mouse.move(x,y+delta,{steps:4})
   await advance(5)
   await shot(label+tag,true)
   const state=await page.evaluate(()=>{
    const l=creator.play.drag?.launcher
    return l&&[l.pull,l.positions[l.armed?8:7][1]]
   })
   assert.deepEqual(state,[pull,Math.max(0,Math.min(336,336+pull))],label+tag)
  }
  await page.mouse.up()
  const launch=label==='armed'||label==='shot'
  const [active]=await advance(4)
  assert.equal(active,+launch,label+' launch')
  if(launch){
   // Once the projectile is above the viewport we can compare the
   // empty carrier independently of its random spin.
   const [above]=await advance(24)
   assert.equal(above,1)
   await shot(label+'-flight')
  }
  const state=await advance(launch?361:14)
  assert.deepEqual(state,[0,0,launch&&width===1024?[88]:[],0],label+' reload')
  await shot(label+'-up')
 }
}
