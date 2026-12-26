import assert from 'node:assert/strict'
import {mkdir} from 'node:fs/promises'
export async function mechanisms(page){
 const folder='analysis/frames'
 await mkdir(folder,{recursive:true})
 const snap=name=>page.screenshot({path:folder+'/'+name+'.png'})
 async function open(key,kind,azimuth=.51,pitch=.32){
  await page.evaluate(async({key,kind,azimuth,pitch})=>{
   const {make,world,expand}=await import('/src/data.js')
   const app=creator
   if(app.play)app.switch()
   const pieces=expand(make(key,[75,0,150]))
   app.ed.replaceWorld([...world('world/world_000'),...pieces],'world/world_000')
   app.view.target(pieces)
   app.view.orbit(azimuth-app.view.azimuth,pitch-app.view.pitch)
   app.switch()
   const controls=[...app.play.poses.values()].flatMap(p=>p.controls)
   window.part=controls.find(c=>c.kind===kind||c.action===kind).runtime
   app.view.draw()
  },{key,kind,azimuth,pitch})
 }
 // Project a point on a moving subassembly and confirm it is exposed.
 // Then send a real mouse event so selection, occlusion and capture all
 // run through the same path used by a player.
 const target=async index=>page.evaluate(index=>{
  const {view}=creator
  const range=part.control.action==='drag'?part.control.child(index):part.moving[index]?.movableRange||part.control.range
  const mesh=part.pose.mesh,g=mesh.geometry,pos=g.attributes.position
  const mean=mesh.position.clone().set(0,0,0),v=mean.clone()
  for(let i=range.from;i<range.to;i++)mean.add(v.fromBufferAttribute(pos,i))
  mean.divideScalar(range.to-range.from).applyMatrix4(mesh.matrix)
  const center=view.project(mean.toArray()),r=view.canvas.getBoundingClientRect()
  for(let radius=0;radius<200;radius+=6){
   for(let a=0;a<6.28;a+=.23){
    const x=Math.round(center.x+Math.sin(a)*radius),y=Math.round(center.y+Math.cos(a)*radius)
    if(x<r.x||x>=r.right||y<r.y||y>=r.bottom)continue
    const hit=view.hit({clientX:x,clientY:y})
    if(hit.brick===part.pose.b&&hit.info&&range.path.every((v,i)=>hit.info.path[i]===v))return [x,y]
   }
  }
  throw Error('No exposed surface of '+part.kind+' section '+index)
 },index)
 await open('bricks/13010418_doorlefttb','door',-.63,.25)
 await page.mouse.click(...await target(0))
 await page.waitForFunction(()=>part.moving[0].part.rot[1]===90)
 await snap('door-open')
 await page.mouse.click(...await target(0))
 await page.waitForFunction(()=>part.moving[0].part.rot[1]===0)
 await open('bricks/13020306_drawer','drawer',-.99,.42)
 await page.mouse.click(...await target(0))
 await page.waitForFunction(()=>part.moving[0].part.pos[0]===14)
 await snap('drawer')
 await open('bricks/16010411_pennant_2','pennant',.15,.22)
 await page.waitForFunction(()=>part.cell>=10&&part.cell<26)
 await snap('pennant')
 assert(await page.evaluate(()=>part.flag.range.frames.length===30))
 await open('bricks/20111128_palmtree','palm',.42,.15)
 const drag=async(index,dx,dy)=>{
  const [x,y]=await target(index)
  await page.mouse.move(x,y)
  await page.mouse.down()
  await page.mouse.move(x+dx,y+dy,{steps:6})
  await page.waitForTimeout(100)
  await page.mouse.up()
 }
 await drag(1,37,8)
 await page.waitForFunction(()=>part.moving[1].part.rot.some(v=>Math.abs(v)>6))
 await snap('palm')
 await page.mouse.click(...await target(1),{button:'right'})
 await page.waitForFunction(()=>part.moving[1].part.rot.every(v=>!v))
 await open('models/6329-digger','digger',.36,.31)
 await drag(0,0,30)
 await page.waitForFunction(()=>part.moving[0].part.rot.some(v=>Math.abs(v)>15))
 await snap('digger')
 // The barrier switch is inside the booth, accessible from the open back.
 await open('scenery/ot6330-1','lever',3.36,.11)
 await snap('barrier-lever')
 await page.mouse.click(...await target(0))
 await page.evaluate(()=>creator.view.orbit(-2.5,.22))
 await page.waitForFunction(()=>part.parts.get(2).rot.some(v=>Math.abs(v)>65))
 await snap('barrier')
 console.log('Hinged door, sliding drawer, waving pennant, palm joints, digger and barrier passed')
 for(const [key,index,name]of [
  ['transport/16020718_fork-lift',5,'forklift'],
  ['action/900_catapult',6,'catapult']
 ]){
  await open(key,'drag',2.43,.28)
  const [x,y]=await target(index)
  await page.mouse.move(x,y)
  await page.mouse.down()
  await page.waitForFunction(()=>part.pressed)
  await page.mouse.move(x,y+45,{steps:6})
  await page.waitForFunction(()=>part.positions[part.armed?8:7][1]<270)
  await snap(name+'-pull')
  await page.mouse.up()
  await page.waitForFunction(()=>part.positions[part.armed?8:7][1]===336)
  if(name==='catapult'){
   await page.waitForFunction(()=>part.fired&&part.shot.props.LAUNCH===2)
   assert.equal(await page.evaluate(()=>creator.play.projectiles.stock.length),9)
   await page.waitForFunction(()=>part.shot.dead)
   assert.equal(await page.evaluate(()=>part.shot.props.LAUNCH),0)
  }
 }
 console.log('Catapult and forklift pointer drags, spring return, launch and landing passed')
 // A mounted catapult is inside a movable ActHinge group. Program 913
 // must stop at its "drag" dialogue so the plunger gets the press.
 await page.evaluate(async()=>{
  const {make,world}=await import('/src/data.js')
  const app=creator
  if(app.play)app.switch()
  const base='bricks/00020203_l300300'
  const turn=make('action/400_040403_l9260',[75,1.2,150])
  turn.changes={Mode:1,LastRot:0}
  const pieces=[make(base,[76,0,151]),turn,make(base,[76,2.4,151]),make('action/900_catapult',[76,2,151])]
  app.ed.replaceWorld([...world('world/world_000'),...pieces],'world/world_000')
  app.view.target(pieces)
  app.view.orbit(2.43-app.view.azimuth,.28-app.view.pitch)
  app.switch()
  window.part=app.play.poses.get(pieces[3].id).controls.find(c=>c.action==='drag').runtime
  app.view.draw()
 })
 const [x,y]=await target(6)
 await page.mouse.move(x,y)
 await page.mouse.down()
 await page.waitForFunction(()=>part.pressed)
 await page.mouse.move(x,y+55,{steps:6})
 await page.waitForFunction(()=>part.positions[8][1]<270)
 assert.deepEqual(await page.evaluate(()=>{
  const {play}=creator
  return [play.hinges.joints[0].children.length,play.hinges.joints[0].c.angle,play.drag.launcher===part,play.pointer.script.pc]
 }),[2,0,true,0])
 await snap('mounted-catapult')
 await page.mouse.up()
 await page.waitForFunction(()=>part.fired)
 console.log('A catapult mounted on a turntable fires without turning the base')
}
