// Exercise a turntable with a stop, one that remembers an angle and
// one that resets, plus two click-operated bricks in the same world.
import assert from 'node:assert/strict'
import {mkdir,readFile} from 'node:fs/promises'
import {enterSavedWorld,saveWorld} from './desktop-web.mjs'

async function create(){
 const {make,world}=await import('/src/data.js')
 const model=world('world/world_000')
 for(const x of [57,74,91]){
  const turn=make('action/400_040403_l9260',[x,0,120])
  turn.changes={Mode:+(x!==91),LastRot:0}
  const brick=make('bricks/00020403_l300100',[x+1,1.2,122])
  brick.color=x===57?0:x===74?1:2
  model.push(turn,brick)
 }
 for(const y of [0,1.2])model.push(make('bricks/00020203_l300300',[61,y,120]))
 model.push(make('bricks/13010418_doorlefttb',[65,0,137],0))
 model.push(make('bricks/13020306_drawer',[84,0,137],1))
 creator.ed.commit(model,[])
}

export async function captureJoints(page){
 const engine=page.context().browser().browserType().name()
 const width=page.viewportSize().width
 const dest='analysis/frames/'+(engine==='chromium'?'':engine+'/')+'joints-'+width+'/'
 await mkdir(dest,{recursive:true})
 const shot=async name=>{
  await page.mouse.move(1,1)
  await page.waitForFunction(()=>[...document.images].every(i=>i.complete))
  await page.waitForTimeout(450)
  await page.screenshot({path:dest+name+'.png'})
 }
 const scale=width/800
 const press=(x,y)=>page.mouse.click(Math.round(x*scale),Math.round(y*scale),{delay:85})
 if(process.argv.includes('--prepare-joints')){
  assert.equal(width,800)
  await page.evaluate(create)
  await shot('before')
  await saveWorld(page,dest+'scene.zip')
 }else await enterSavedWorld(page,'analysis/frames/joints-800/scene.zip')
 await shot('opened')
 await press(243,55)
 await page.waitForFunction(()=>!!creator.play)
 await shot('running')
 if(process.argv.includes('--measure-joints')||process.argv.includes('--prepare-joints')){
  console.log(await page.evaluate(targets))
  return
 }
 const steps=JSON.parse(await readFile(new URL('./desktop-joints.json',import.meta.url)))
 for(const [name,,x,y,delta,wideX,wideY]of steps){
  const px=width===800?x:wideX??Math.round(x*scale)
  const py=width===800?y:wideY??Math.round(y*scale)
  await page.mouse.move(px,py)
  if(delta){
   await page.mouse.down()
   await page.waitForTimeout(250)
   await page.mouse.move(px+delta,py,{steps:4})
   await page.waitForTimeout(460)
   await page.mouse.up()
  }else await page.mouse.click(px,py,{delay:85})
  if(name==='open'||name==='slide')await page.waitForFunction(name=>{
   const mechanisms=[...creator.play.poses.values()].flatMap(p=>p.controls.filter(c=>c.action==='mechanism'))
   const part=mechanisms.find(c=>c.kind===(name==='open'?'door':'drawer')).runtime
   return name==='open'?part.moving[0].part.rot[1]===90:part.script.locals[13]===130
  },name,{timeout:4800})
  await shot(name)
  const state=await page.evaluate(()=>{
   const {ed,play}=creator
   if(!play)return ed.editable.filter(p=>p.changes?.LastRot!=null)
    .sort((a,b)=>a.pos[0]-b.pos[0]).map(p=>p.changes.LastRot)
   const joints=play.hinges.joints.slice().sort((a,b)=>a.pose.b.pos[0]-b.pose.b.pos[0])
   return joints.map(j=>j.c.angle)
  })
  const reset=['again','rebuild'].includes(name)
  assert.deepEqual(state,[3,name==='stop'?0:74,reset||name==='stop'||name==='remember'?0:305],name)
 }
}

function targets(){
 const {play,view}=creator
 const out=[]
 for(const pose of play.poses.values()){
  const part=pose.controls.find(c=>c.action==='mechanism')?.runtime
  const range=part?.moving[0]?.movableRange
  if(!range&&pose.b.pos[2]!==122)continue
  const mesh=pose.mesh
  const pos=mesh.geometry.attributes.position
  const mean=mesh.position.clone().set(0,0,0),v=mean.clone()
  const body=range||pose.ranges[0]
  for(let i=body.from;i<body.to;i++)mean.add(v.fromBufferAttribute(pos,i))
  mean.divideScalar(body.to-body.from).applyMatrix4(mesh.matrix)
  const center=view.project(mean.toArray())
  let xy
  for(let r=0;r<50&&!xy;r++)for(let t=0;t<6.28;t+=.23){
   const x=Math.round(center.x+Math.sin(t)*r),y=Math.round(center.y+Math.cos(t)*r)
   const e={clientX:x,clientY:y}
   const hit=range?view.hit(e):view.aimAt(e,play)
   if(range?hit.brick===pose.b&&hit.info&&range.path.every((n,i)=>hit.info.path[i]===n):hit.pose===pose){
    xy=[x,y]
    break
   }
  }
  out.push([pose.b.key,pose.b.pos,xy])
 }
 return JSON.stringify([out,play.hinges.joints.map(j=>[j.pose.b.pos,j.c.props.Mode,j.c.angle,j.children.length])])
}
