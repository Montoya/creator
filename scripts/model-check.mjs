import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {compareTree} from './scene-order.mjs'
import {install,lib,origin,unit,make,world} from '../src/data.js'
import {pickFace} from '../src/face-pick.js'
import {StudPool} from '../src/studs.js'
import {coverage,displayCoverage} from '../src/coverage.js'
import {replayDrive} from './replay-drive.mjs'
import {detailCentre} from '../src/detail.js'
import {Pose} from '../src/effects.js'
import {geometryFor} from '../src/geometry.js'
import {displayColours} from '../src/console-display.js'
import {Projector} from '../src/projector.js'
import {textureLight} from '../src/texture-mapper.js'
import {skyLines,paintSky} from '../src/sky.js'
import {screenScale} from '../src/projection.js'
import * as T from 'three'


const load=name=>readFileSync('analysis/cad/driver-'+name)
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const atlas=load('sprites.bin')
const p=new Projector(atlas,displayColours())
const studRef=process.env.STUDS==='1'&&JSON.parse(readFileSync('analysis/cad/stud-reference.json'))
let pins=0,clicks=0,studClicks=0
function studScene(key){
 const items=world(key)
 const {parts,masks}=displayCoverage(items)
 const v={key,scene:new T.Scene(),camera:new T.PerspectiveCamera(),objects:new T.Group(),pinGroup:new T.Group(),uniforms:{paletteIndex:{value:0}}}
 for(const b of items){
  const geo=geometryFor(b,{beforeScripts:true,covered:masks.get(b)??new Set()})
  const mesh=new T.Mesh(geo)
  mesh.userData={brick:b,contacts:parts.get(b)}
  mesh.position.fromArray(b.pos)
  v.objects.add(mesh)
 }
 v.studs=new StudPool(v)
 const s=v.studs
 assert.deepEqual(lib.studStock,studRef.pool)
 Object.assign(v.camera.userData,{screenScale:screenScale(244,182)})
 if(key==='start')for(const [speed,mode,detail,levels]of studRef.speeds){
  s.limit=100-speed
  v.camera.position.y=500
  s.update([0,0,0])
  assert.deepEqual([s.mode,s.detail,s.levels],[mode,detail,levels.map(n=>n*n)],'Display at speed '+speed)
 }
 return v
}
let studs
const live=process.env.LIVE==='1'||!!process.env.RIDES
const {liveFrames,drawWorld}=live?await import('./render-world.mjs'):{}
const playing=process.env.PLAY==='1'
const actions=process.env.ACTIONS==='1'
const {drawAction}=actions?await import('./replay-action.mjs'):{}
const mechanisms=process.env.MECHANISMS==='1'
const {drawMechanism}=mechanisms?await import('./replay-mechanism.mjs'):{}
const blasts=process.env.BLASTS==='1'
const shots=process.env.SHOTS==='1'
const {drawBlast,blastFrames,shotFrames,drawShot}=blasts||shots?await import('./render-blasts.mjs'):{}
const {makeApp}=playing?await import('./test-play.mjs'):{}
const scenes=playing&&JSON.parse(readFileSync('analysis/cad/play-reference.json'))
const screens=process.env.SCREENS==='1'
const orders=screens&&JSON.parse(load('screen-order.json'))
const springs=process.env.SPRINGS==='1'
const rows=live?liveFrames():actions?JSON.parse(load('actions.json')):mechanisms?JSON.parse(load('mechanisms.json')):shots?shotFrames(JSON.parse(load('shots.json'))):blasts?blastFrames(JSON.parse(load('blasts.json'))):studRef?JSON.parse(load('studs.json')):playing?JSON.parse(load('play.json')):springs?JSON.parse(load('springs.json')):screens?JSON.parse(load('screens.json')).map(([key,w,h,eye,[pitch,yaw,roll],pixels,depth],i)=>[
 key,[w,h,eye,[0,yaw,0,pitch,0,roll],[0,0,0]],orders[i],pixels,depth
]):JSON.parse(load('models.json'))
let current
let centres=0,pixels=0,wrong=0,depth=0,different=0,mismatches=0,polygons=0,objects=0,colours=0,errors=0
for(const [n,[key,args,list,pic,z,spring,turns,step,picks]]of rows.entries()){
 if(!studRef&&process.argv.length>2&&!process.argv.slice(2).includes(String(n)))continue
 const [w,h,eye,[,parentYaw,,pitch,localYaw,roll],pos]=args
 const yaw=(parentYaw+localYaw)<<16>>16
 const camera=new T.PerspectiveCamera()
 const local=a=>a.map((v,i)=>(v-origin[i])/unit)
 let ids,game
 const b=make(key,local(pos))
 // Spring sequences retain WLD visibility bits between frames.
 const mesh=live||actions||mechanisms||playing||studRef||blasts||shots?null:(spring&&current?.key===key)?current.pose.mesh:new T.Mesh(geometryFor(b,{beforeScripts:!spring}))
 if(mesh){mesh.position.fromArray(b.pos);mesh.userData.brick=b}
 if(spring){
  const [oid,dy,height]=spring
  if(current?.key!==key)current={key,pose:new Pose(b,mesh)}
  const {pose}=current
  const part=pose.ranges.find(r=>r.node.id===oid)
  assert(part.spring)
  if(dy)pose.lift(part,dy,height/part.node.size[1])
 }
 camera.position.fromArray(local(eye))
 camera.position.z*=-1
 camera.userData={consoleWidth:w,consoleHeight:h,screenScale:screenScale(w,h)}
 let backdrop
 if(screens){
  const sky=skyLines(w,h,[pitch,yaw,roll])
  backdrop=new Uint8Array(w*h).fill(sky.solid)
  paintSky(w,h,sky,(col,y,l,r)=>backdrop.fill(col,y*w+l,y*w+r+1))
 }
 p.begin(camera,[pitch,yaw,roll],0,backdrop)
 if(studRef){
  if(studs?.key!==key)studs=studScene(key)
  const [mode,expectedEye,ay,ax,rows]=studRef.samples[n]
  assert.deepEqual([eye,yaw,pitch],[expectedEye,ay,ax])
  const s=studs.studs
  s.limit=mode===5?50:100
  for(const m of studs.objects.children)delete m.userData.detail
  studs.camera=camera
  s.update([pitch,yaw,roll])
  assert.equal(s.used,rows.length,'Allocated objects in frame '+n)
  for(const [i,row]of rows.entries()){
   const r=s.stock[i]
   const got=[r.node.id,r.parentId,r.level,...r.size,...r.pos]
   if(r.level!==8)got.push(r.colour>=15?0:121+r.colour,256*(r.orientation+1))
   assert.deepEqual(got,row.slice(0,got.length),'Placement in frame '+n+' object '+i)
   pins++
  }
  p.scene(studs,camera,0,[pitch,yaw,roll])
  for(const [x,y,id,face,body]of picks){
   const result=pickFace(p,x,y)
   clicks++
   assert.equal(!!result?.stud,body!=null,'Temporary stud on click '+n+' '+x+' '+y)
   if(body!=null)studClicks++
   if((result?.object||0)!==id||(result?.face||0)!==face||(result?.body??null)!==body){
    if(++errors<16)console.log('click',n,x,y,id,face,body,result?.object,result?.face,result?.body)
   }
  }
 }else if(live){
  ids=drawWorld(p,key,camera,[pitch,yaw,roll],step)
 }else if(actions){
  ids=drawAction(p,key,camera,step)
 }else if(mechanisms){
  drawMechanism(p,key,camera,step)
 }else if(shots){
  drawShot(p,camera,step)
 }else if(blasts){
  drawBlast(p,camera,step)
 }else if(playing){
  game=makeApp(world(key))
  const {play}=game
  ids=compareTree(play.scene,scenes[key].tree)
  // Compare at the return from LegoMode, before the first script tick.
  if(step!=null)replayDrive(play,scenes[key].drive,step)
  const masks=coverage(game.app.ed.model)
  for(const b of game.app.ed.model){
   const m=play.view.items.get(b.id)
   m.geometry=geometryFor(b,{beforeScripts:true,covered:masks.get(b)??new Set()})
   m.userData={brick:b}
   if(step==null){
    m.position.fromArray(b.pos)
    m.quaternion.identity()
   }
  }
  const display=p.playDisplay(play.scene)
  if(turns){
   const rotation=new Map(turns.map(([id,,,accepted])=>[id,accepted]))
   for(const {c}of play.hinges.joints)c.angle=rotation.get(c.range.node.id)??0
   display.update(false)
  }
  if(step!=null){
   // The same poses are reused when rendering multiple consoles.
   display.update()
   display.update()
  }
  const wld=scenes[key]
  const positions=turns?wld.rotatedCentres:step!=null?{...wld.drive[4],...wld.drive[3][step]}:wld.centres
  const point=new T.Vector3()
  for(const binding of display.bindings)for(const path of binding.paths||[]){
   const id=path[0].node.id
   const expected=positions[id]
   assert.deepEqual(detailCentre(path,point).toArray(),expected,`Detail centre ${key} frame ${n} #${id}`)
   centres++
  }
  p.playFrame(display,camera)
 }else p.add(mesh,camera)
 if(spring)assert.equal(p.springYaw||0,spring[3])
 if(!studRef&&!live)p.draw()
 const image=inflateSync(Buffer.from(pic,'base64')),dist=inflateSync(Buffer.from(z,'base64'))
 let col=0,dep=0,hits=0
 const samples={}
 for(let i=0;i<w*h;i++){
  const word=(0xff000000|image[4*i]<<16|image[4*i+1]<<8|image[4*i+2])>>>0
  if(word!==0xff5d411a)hits++
  const v=p.surface.pixels[i]
  if(word!==v){
   col++
   if(process.argv.length>2&&col<3)console.log("pixel",i%w,Math.floor(i/w),word.toString(16),v.toString(16))
   const pair=word.toString(16)+'>'+v.toString(16)
   samples[pair]=(samples[pair]||0)+1
  }
  if(p.surface.depth.words[i]!==dist.readUInt16LE(2*i))dep++
 }
 const submitted=new Map()
 function actual(rows){
   for(const r of rows){
    const id=ids?.get(r.record.node)??r.record.node.id
    if(r.mask){
     const faces=[]
     for(let j=r.from;j<r.to;j++){
      const {face,shade,ring,count,normal,light}=p.surface.commands[j]
      const index=face.tile&&r.record.node.texLight?textureLight(lib.lightLevels,shade).start:shade
      faces.push([face.id,index,face.flags&32,ring.slice(0,count).map(v=>v.slice(0,face.tile?5:3))])
      if(face.tile)faces.at(-1).texture=[...normal,light,face.wrap]
      if(face.normals)faces.at(-1).lit=ring.slice(0,count).map(v=>v[5])
     }
     if(!submitted.has(id))submitted.set(id,[])
     submitted.get(id).push(faces)
    }
   }
   return rows.flatMap(r=>[[ids?.get(r.record.node)??r.record.node.id,r.flags],...actual(r.children)])
 }
 function expected(rows){
   return rows.flatMap(([id,f,,children])=>[[id,f],...expected(children)])
 }
 const a=actual(!live&&!studRef&&!playing&&!blasts&&!shots&&!actions&&pos.every(v=>!v)?p.list[0]?.children||[]:p.list),e=expected(list)
 objects+=e.length
 function checkTree(rows){
  for(const [id,flags,count,children,packed]of rows){
   checkTree(children)
   if(!packed)continue
   const data=inflateSync(Buffer.from(packed,'base64'))
   const faces=[]
   let texture
   for(let j=0,k=6;j<count;j++){
    const index=data.readUInt16LE(k)
    const code=data[k+2],shade=data[k+3]
    const length=data.readUInt16LE(k+4)&32767
    k+=6
    const ring=[],lit=[]
    for(let pt=0;pt<length;pt++,k+=20){
     ring.push([data.readInt16LE(k),data.readInt16LE(k+2),data.readFloatLE(k+4)])
     if(code&128)ring.at(-1).push(data.readFloatLE(k+8),data.readFloatLE(k+12))
     const rgb=data.readUInt32LE(k+16)
     lit.push(rgb&0xffffff)
    }
    if(code&16)texture=[...ring[0].slice(2),null,!!ring[0][1]]
    else if(texture)texture[3]=Math.max(0,((lit[0]&255)-128)>>4)
    if(code&16)continue
    faces.push([index,shade,code&32,ring])
    faces.at(-1).lit=lit
    faces.at(-1).texture=texture
    texture=undefined
   }
   const output=submitted.get(id)?.shift()||[]
   polygons+=faces.length
   for(let j=0;j<Math.max(faces.length,output.length);j++){
    const ex=faces[j],web=output[j]
    if(web?.lit&&ex){
     colours+=ex.lit.length
     for(let p=0;p<ex.lit.length;p++)if(ex.lit[p]!==web.lit[p]&&++errors<12)console.log('corner',n,id,ex[0],p,ex[3][p].slice(0,2),ex.lit[p].toString(16),web.lit[p]?.toString(16))
    }
    assert.equal(String(web?.texture),String(ex?.texture),`Texture on ${key} sample ${n} part ${id} face ${ex?.[0]}`)
    if(String(ex)!==String(web)){
     mismatches++
     console.log('face',n,id,faces.length,output.length,JSON.stringify(ex)?.slice(0,122),JSON.stringify(web)?.slice(0,122))
     break
    }
   }
  }
 }
 checkTree(list)
 if(String(a)!==String(e)){
  different++
  const bad=e.flatMap((v,i)=>String(v)!==String(a[i])?[[i,v,a[i]]]:[])
  console.log("order",n,bad.length,JSON.stringify(bad.slice(0,4)))
 }
 if(col||dep||String(a)!==String(e)||process.argv.length>2){
  console.log(n,key,hits,col,dep,e.length,a.length,JSON.stringify(Object.entries(samples).sort((a,b)=>b[1]-a[1]).slice(0,3)))
 }
 game?.play.stop()
 wrong+=col;depth+=dep;pixels+=w*h
}
console.log(JSON.stringify({pixels,wrong,depth,different,mismatches,polygons,objects,colours,errors,centres,pins,clicks,studClicks}))
assert.equal(errors,0)
assert.equal(wrong,0)
assert.equal(depth,0)
assert.equal(different,0)
assert.equal(mismatches,0)
