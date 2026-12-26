// Run the monitor controller and renderer on mixed constructions.
// Generate the references with catalogue_return.py --monitors --frames.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync,inflateSync} from 'node:zlib'
import * as T from 'three'
import {catalogueDisplay,displayCount} from './catalogue-world.mjs'
import {makeApp} from './test-play.mjs'
import {comparePlay} from './catalogue-tree.mjs'
import {compareDisplay} from './driver-faces.mjs'
import {install,startViewer,origin,unit,walk,spec} from '../src/data.js'
import {writeLca,sceneFromLca,installTemplates} from '../src/lca.js'
import {catalogueWorld,loadWorldSlots,viewHandle} from '../src/handles.js'
import {Projector} from '../src/projector.js'
import {displayColours} from '../src/console-display.js'
import {screenScale} from '../src/projection.js'
import {geometryFor} from '../src/geometry.js'
import {coverage} from '../src/coverage.js'

const data=name=>JSON.parse(gunzipSync(readFileSync('public/art/'+name+'.bin')))
install(data('library'))
installTemplates(data('native'))
startViewer()
const runFrames=process.argv.includes('--frames')
const p=runFrames&&new Projector(readFileSync('analysis/cad/driver-sprites.bin'),displayColours())
const reference=(i,tag)=>JSON.parse(readFileSync('analysis/cad/catalogue-return/'+i+'-'+tag+'.json'))

function compareRoster(play,w,label){
 const s=play.suite
 function handle(obj){
  if(!obj?.pose||!obj.range)return 0
  const b=play.parts.originals.get(obj.pose.b.id)?.b??obj.pose.b
  const index=[...walk(spec(b.key).root)].findIndex(n=>n.id===obj.range.node.id)
  assert(index>=0,label+' camera ID')
  return viewHandle(b,index)
 }
 const id=n=>handle(s.nodes.get(n))
 assert.equal(s.colourMask,w.events[0][1],label+' available detonators')
 assert.deepEqual(s.vm.locals[13].filter(Boolean).map(id),w.MINIFIGURES,label+' minifigures')
 assert.deepEqual(s.vm.locals[14].filter(Boolean).map(id),w.CAMERAS,label+' cameras')
 s.open()
 let click=0
 for(const [i,frames]of w.previews.entries()){
  if(i){play.t+=.6;s.scroll(1)}
  assert.equal(s.index,i)
  for(const [j,expected]of frames.entries()){
   const f=s.frames[3+j]
   const actual=[...f.offset,...f.rotation.map(d=>Math.round(d*65536/360)<<16>>16)]
   const which=label+' page '+i+' monitor '+j
   assert.deepEqual(actual,expected,which)
   const selected=s.select(j+1)
   assert.equal(handle(selected?.eye),w.selected[click][0],which+' camera')
   const events=s.owner?[[5,handle(s.owner)]]:[]
   assert.deepEqual([id(s.viewpoint.ATTACHED),...events,[4,s.selectionType]],w.selected[click++],which)
   s.list['DISPLAY VIEWPOINTS']=2
   s.viewpoint.ATTACHED=0
  }
 }
 assert.equal(click,w.selected.length)
 return click
}

// The native renderer starts with the Windows save's visibility bits.
// Between the two detail thresholds the previously visible shape wins.
// Only these bits travel from that file into this test's web geometry.
function originalVisibility(tree,model){
 const old=new Map(tree.detail.map(v=>[Math.abs(v),v<0]))
 for(const b of model){
  let j=0
  b.detailFlags={}
  for(const n of walk(spec(b.key).root)){
   const id=viewHandle(b,j++),m=old.get(id)
   assert(m!==undefined,'Missing '+id)
   b.detailFlags[n.id]=m
  }
 }
}

function draw(i,model,play,tree){
 const source=model.map(b=>play.linkChanges.has(b.id)?{...b,cadLinks:play.linkChanges.get(b.id)}:b)
 const masks=coverage(source)
 for(const b of source){
  const m=play.view.items.get(b.id)
  m.geometry=geometryFor(b,{beforeScripts:true,covered:masks.get(b)??new Set()})
  m.userData={brick:b}
  m.position.fromArray(b.pos)
  m.quaternion.identity()
 }
 const display=p.playDisplay(play.scene)
 const {handle}=comparePlay(play,i,tree.playing)
 const frames=reference(i,'frames')
 let pixels=0,visible=0
 for(const [k,[args,list,pic,z]]of frames.entries()){
  const [w,h,eye,[,yaw,,pitch,,roll]]=args
  const cam=new T.PerspectiveCamera()
  cam.position.fromArray(eye.map((v,i)=>(v-origin[i])/unit))
  cam.position.z*=-1
  cam.userData={consoleWidth:w,consoleHeight:h,screenScale:screenScale(w,h)}
  // Model.frame restores WLD for each independent camera.
  for(const m of play.view.items.values())delete m.userData.detail
  p.begin(cam,[pitch,yaw,roll],0)
  p.playFrame(display,cam)
  p.draw()
  const image=inflateSync(Buffer.from(pic,'base64')),dist=inflateSync(Buffer.from(z,'base64'))
  let col=0,dep=0,hits=0
  for(let j=0;j<w*h;j++){
   const word=(0xff000000|image[4*j]<<16|image[4*j+1]<<8|image[4*j+2])>>>0
   if(word!==0xff5d411a)hits++
   if(word!==p.surface.pixels[j])col++
   if(p.surface.depth.words[j]!==dist.readUInt16LE(2*j))dep++
  }
  const label='scene '+i+', camera '+k
  const counts=compareDisplay(p,list,handle,label)
  objects+=counts.objects
  polygons+=counts.polygons
  vertices+=counts.vertices
  assert.equal(col,0,label+' colour pixels')
  assert.equal(dep,0,label+' depth samples')
  pixels+=w*h
  visible+=hits
 }
 return [frames.length,pixels,visible]
}

let frames=0,pixels=0,drawn=0,monitors=0,pages=0
let objects=0,polygons=0,vertices=0
const requested=process.argv.slice(2).filter(s=>!s.startsWith('--')).map(Number)
const which=requested.length?requested:Array.from({length:displayCount},(_,i)=>i)
for(const i of which){
 assert(Number.isInteger(i)&&i>=0&&i<displayCount)
 const {items}=catalogueDisplay(i)
 const model=sceneFromLca(writeLca(items)).model
 loadWorldSlots(model,catalogueWorld('start'))
 const tree=runFrames&&JSON.parse(readFileSync('analysis/cad/catalogue-return/'+i+'.json'))
 if(runFrames)originalVisibility(tree,model)
 const {play}=makeApp(model,runFrames,null,0,model)
 if(runFrames){
  const [count,total,visible]=draw(i,model,play,tree)
  frames+=count
  pixels+=total
  drawn+=visible
 }
 const refs=reference(i,'monitors')
 const clicks=compareRoster(play,refs,'scene '+i)
 play.stop()
 monitors+=clicks
 pages+=refs.previews.length
 console.log(i,clicks,'preview selections')
}
console.log(which.length,'worlds,',pages,'monitor pages,',monitors,'selections')
if(runFrames)console.log({frames,pixels,drawn,objects,polygons,vertices})
