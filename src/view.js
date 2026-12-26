import {releaseDetail,detachDetail,restoreDetail,withDetail} from './detail.js'
import {displayCoverage} from './coverage.js'
import {BrickBatches} from './batches.js'
import {pickFace} from './face-pick.js'
import {Projector} from './projector.js'
import {Raster} from './raster.js'
import {Shadows} from './shadows.js'
import {Highlight} from './highlight.js'
import {ConsoleDisplay,displayColours} from './console-display.js'
import {viewport,mousePixels} from './display.js'
import {StudPool} from './studs.js'
import {Navigation,storedView} from './camera.js'
import {FrameClock} from './time.js'
import {pick,movingTarget} from './picking.js'
import {playStructureBox} from './play-target.js'
import {screenScale,savedScale,restoredConsole,screenRay,unitDirection,planePoint,liftPoint,perspective} from './projection.js'
import * as T from 'three'
import {dims,center,clamp,spec,sum,sub,scale,midpoint,bounds,lib,unit,origin,snap} from './data.js'
import {geometryFor,makeMaterial,horizon,lineGeometry,springControl} from './geometry.js'

const vec=p=>new T.Vector3(p[0],p[1],-p[2])
const point=v=>[v.x,v.y,-v.z]
const rad=Math.PI/180
// The disc renderer uses the viewport height as focal length.
export const fieldOfView=2*Math.atan(.5)/rad
const absolute=p=>p.map((n,i)=>Math.round(n*unit)+origin[i])
const local=p=>p.map((n,i)=>(n-origin[i])/unit)
import {cameraWords} from './numeric.js'
export {cameraWords}
export class View {
 constructor(canvas,atlas){
  this.renderer=new T.WebGLRenderer({canvas,antialias:false,preserveDrawingBuffer:true,powerPreference:'low-power'})
  this.renderer.setSize(viewport.width,viewport.height,false)
  this.canvas=canvas
  this.viewport=viewport
  this.screen=screenScale(viewport.width,viewport.height)
  this.console={width:viewport.width,height:viewport.height,screen:this.screen}
  this.scene=new T.Scene()
  this.camera=new T.PerspectiveCamera(fieldOfView,viewport.width/viewport.height,lib.display.near/unit,lib.display.far/unit)
  this.shadows=new Shadows(this.renderer)
  this.spring=springControl()
  this.raster=new Raster()
  this.uniforms={...this.raster.uniforms,...this.shadows.uniforms,paletteIndex:{value:0},consoleRect:{value:new T.Vector4()},springRight:{value:new T.Vector2(1,0)}}
  atlas.flipY=false
  atlas.generateMipmaps=false
  atlas.minFilter=atlas.magFilter=T.NearestFilter
  this.material=makeMaterial(atlas,this.uniforms)
  this.floor=horizon(this.material[0].uniforms)
  this.objects=new T.Group()
  this.objects.scale.z=-1
  this.highlight=new Highlight()
  this.pinGroup=new T.Group()
  this.pinGroup.scale.z=-1
  this.pinCache=new Map()
  this.scene.add(this.pinGroup)
  this.scene.add(this.floor,this.objects,this.highlight)
  // This parent only converts the viewer's Z axis. The batch renderer
  // needs its world matrix even before Three draws the first scene.
  this.objects.updateWorldMatrix(true,false)
  this.cache=new Map()
  this.items=new Map()
  this.batches=new BrickBatches(this)
  this.nav=lib.settings['Navigation Control']
  this.studs=new StudPool(this)
  this.display=new ConsoleDisplay(this,atlas)
  // Three rebuilds its GL state on restoration. The retained Build
  // view only draws on demand, and the projected depth map lives on
  // the GPU, so redraw both even when the mouse has not moved.
  canvas.addEventListener('webglcontextlost',e=>{
   e.preventDefault()
   this.lost=true
  })
  canvas.addEventListener('webglcontextrestored',()=>{
   this.lost=false
   this.shadows.draw()
   this.invalidate()
  })
  if(new URLSearchParams(location.search).get('camera')==='disc')this.restore(storedView(this))
  else{
   this.home()
   // 788 writes marker 6 = 10 during startup. The default capture
   // shows the first Home sample followed by the end of the zoom.
   // 936:02071 remeasures the rounded eye, leaving 9,999 units for
   // the first turn. The disc eye above starts one unit further back.
   const zoom=new Navigation(this,10)
   zoom.step(0)
   const {range,focus,azimuth,pitch}=zoom.step(this.nav.ZOOMTIME)
   this.restore({range,focus,azimuth,pitch})
  }
 }
 resize(rect,multiplier,hardware=false){
  const reset=rect.width!==this.viewport.width||rect.height!==this.viewport.height||this.hardware!==hardware
  this.hardware=hardware
  this.hitList=null
  this.multiplier=multiplier
  this.shadows.useMap=!this.display||multiplier!==1
  if(this.shadows.useMap)this.shadows.draw()
  else this.shadows.rect.set(0,0,0,0)
  const {x,y,width,height}=rect
  this.viewport=rect
  if(reset)this.console={width,height,screen:screenScale(width,height)}
  const w=width*multiplier,h=height*multiplier
  if(this.canvas.width!==w||this.canvas.height!==h)this.renderer.setSize(w,h,false)
  Object.assign(this.canvas.style,{left:x+'px',top:y+'px',width:width+'px',height:height+'px'})
  this.applyConsole()
 }
 applyConsole(){
  const {width,height,screen}=this.console
  this.screen=screen
  this.hitList=null
  perspective(this.camera,width,height,screen)
  this.invalidate()
 }
 finishSave(){
  this.console=restoredConsole(viewport,this.viewport)
  this.applyConsole()
 }
 // SCL Navigation Control, offsets 01033–02071 and 03176–03745.
 home(animated=false){
  const n=this.nav
  const home={focus:scale(sub(n.HOMEPOS,origin),1/unit),range:n.HOMEDIST/unit,azimuth:0,pitch:n.PHILIM[0]*rad}
  if(animated)this.navigate(10)
  else this.restore(home)
 }
 validTarget({point,brick}){
  return !!point&&(brick?!spec(brick.key).scenery:point[1]===0)
 }
 aimAt(e,play){
  return play?movingTarget(this.pointer(e),play):this.pick(e)
 }
 // 936 reads the window flag from 885 before that flag updates.
 // On exit the new pointer position still supplies one last ray.
 // Moving again outside leaves the three saved coordinates alone.
 previewTarget(e,play,inside){
  const sample=inside||this.targetInside
  this.targetInside=inside
  if(!sample)return false
  const hit=this.aimAt(e,play)
  this.targetPoint=this.validTarget(hit)?hit.point:null
  return !!this.targetPoint
 }
 clearTarget(){
  this.targetInside=false
  this.targetPoint=null
 }
 jump({point,brick,box,info},play){
  this.clearTarget()
  if(!point)return
  // A blocked ray still goes through 00927 and the button-up wait
  // at 02076. The script restores the old centre without zooming.
  if(!this.validTarget({point,brick}))return this.navigate(11,false,{point,brick})
  if(play&&brick)box=playStructureBox(play,play.poses.get(brick.id),info?.node)
  const items=!box&&brick?Array.from(this.items.values(),mesh=>mesh.userData.brick).filter(b=>!spec(b.key).scenery):null
  this.navigate(11,false,{point,brick,items,box,info})
 }
 stopTravel(){
  // Invalidate queued form ticks only on an explicit cancellation
  // or a new trip. A normal return from waitf keeps them pending.
  this.travelID=(this.travelID??0)+1
  cancelAnimationFrame(this.tween)
  clearTimeout(this.delayedTravel)
  this.tween=0
  this.navigator=null
  this.travelStep=null
 }
 navigate(code,held=false,hit,delay=0){
  // A second form write can arrive while 936 is inside waitf. The
  // timer on Examine writes later and a world pick starts at 11.
  if(!delay&&code!==11&&this.navigator?.command(code,held))return this.navigator
  this.stopTravel()
  const nav=this.navigator=new Navigation(this,code,hit,held)
  const clock=new FrameClock()
  let last=performance.now(),elapsed=0
  const apply=state=>{
   const {focus,range,azimuth,pitch}=state
   Object.assign(this,{focus,range,azimuth,pitch})
   this.update(true)
   if(state.done){
    this.navigator=null;this.tween=0;this.onTravelEnd?.()
    this.travelStep=null
   }else if(!this.travelStep)this.tween=requestAnimationFrame(step)
  }
  const step=now=>{
   if(this.navigator!==nav)return
   const n=clock.consume(now-last)
   last=Math.max(now,last)
   if(!n){this.tween=requestAnimationFrame(step);return}
   let state
   for(let i=0;i<n&&!state?.done;i++){
    state=nav.advance(elapsed+=clock.period)
    if(i+1<n&&!state.done&&this.display&&this.multiplier===1&&!this.playScene){
     this.orient(state)
     this.hitList=null
     this.display.projector.advanceDetail(this,this.camera,cameraWords(this.camera))
    }
   }
   apply(state)
  }
  const begin=()=>{
   if(this.playScene){
    // In Play the SCL dispatcher visits 936 before the driving
    // controls. Each waitf resumes there, including during catch-up.
    this.travelStep=time=>apply(nav.advance(time))
   }else{
    last=performance.now()
    apply(nav.advance(0))
   }
  }
  if(delay)this.delayedTravel=setTimeout(begin,delay)
  else begin()
  return nav
 }
 update(scripted=false){
  // Navigation 936 and Viewpoint 1024 have already checked the arena
  // using integer parent coordinates. A second clamp would change the
  // displayed eye and lose their centre before the next command.
  if(!scripted){
   this.pitch=clamp(this.pitch,-1.38,1.569)
   this.range=clamp(this.range,1.25,lib.display.far/unit)
  }
  this.orient(this,!scripted)
  // SCL 936 sends the Examine picture as event 6. The free
  // navigation ball changes yaw without sending that event.
  this.onCamera?.(scripted)
  if(!this.travelStep)this.invalidate()
 }
 orient({focus,range,azimuth:a,pitch},limit=false){
  const c=Math.cos(pitch)
  this.camera.position.copy(vec(focus)).addScaledVector(new T.Vector3(Math.sin(a)*c,Math.sin(pitch),Math.cos(a)*c),range)
  if(limit&&this.camera.position.y<.35){
   focus[1]+=.35-this.camera.position.y
   this.camera.position.y=.35
  }
  this.camera.lookAt(vec(focus))
  // The free lens carries pitch. Yaw belongs to its parent, object 1023.
  this.camera.userData.skyParentYaw=Math.round(a*32768/Math.PI)<<16>>16
  this.camera.updateMatrixWorld()
 }
 snapshot(){
  const {azimuth,pitch,range}=this
  return {focus:[...this.focus],azimuth,pitch,range}
 }
 restore(camera){
  this.clearTarget()
  this.stopTravel()
  Object.assign(this,camera,{focus:[...camera.focus]})
  this.update()
 }
 marker(visuals){
  this.hitList=null
  this.pinGroup.clear()
  if(!visuals?.length){this.invalidate();return}
  for(const {id,pos,size,cell}of visuals){
   const key=id*4+cell
   let mesh=this.pinCache.get(key)
   if(!mesh||size.some((n,i)=>n!==mesh.userData.size[i])){
    const node=lib.guides[id]
    const shape=lib.meshes[node.shape]
    const colors=shape.cells?.[cell-1]??shape.colors
    // The display driver tests face orientation in the object's
    // unscaled frame. MakePin changes the WLD size, not that frame.
    const dimensions=size.slice()
    const geo=geometryFor({},{root:{...node,colors,size:dimensions}})
    mesh?.geometry.dispose()
    mesh=new T.Mesh(geo,this.material)
    mesh.userData.size=dimensions
    this.pinCache.set(key,mesh)
   }
   mesh.position.set(...scale(sub(pos,origin),1/unit))
   this.pinGroup.add(mesh)
  }
  this.invalidate()
 }
 orbit(dx,dy){this.stopTravel();this.azimuth+=dx;this.pitch+=dy;this.update()}
 zoom(amount){this.stopTravel();this.range*=Math.exp(amount);this.update()}
 target(arr){
  if(!arr.length)return
  const bb=bounds(arr)
  this.focus=bb.mid
  this.range=Math.max(6,Math.hypot(...bb.size)*1.45)
  this.update()
 }
 palette(index,pattern=Math.floor(index)){
  this.patternBank=clamp(pattern,0,3)
  const t=clamp(index,0,3)
  this.uniforms.paletteIndex.value=t
  this.invalidate()
 }
 invalidate(){
  if(this.pending)return
  this.pending=requestAnimationFrame(()=>{this.pending=0;this.draw()})
 }
 presentSetup(){
  // The mode change replaces any queued Build redraw. The next
  // viewer tick presents the result of the first script pass.
  if(this.pending)cancelAnimationFrame(this.pending)
  this.pending=0
  this.draw()
 }
 render(camera=this.camera,channel=0){
  if(this.guides)this.guides.layer.visible=!this.display||this.multiplier!==1
  const angles=cameraWords(camera)
  this.raster.update(camera,angles,this.multiplier===1)
  this.renderer.getViewport(this.uniforms.consoleRect.value)
  if(!this.display||this.hardware||this.multiplier!==1)this.highlight.project(camera,angles,this.multiplier===1)
  this.floor.projectSky(camera,channel,angles,this.display&&!this.hardware&&this.multiplier===1)
  this.hitList=null
  if(this.display&&this.multiplier===1){
   // SS3DLEGO 0040FFE0 stores distance visibility on each WLD
   // object. Switching consoles retains those bits. Only the sky
   // backing store is specific to a viewport.
   this.display.draw(camera,0,angles)
   if(channel===0&&camera===this.camera)this.hitList=this.display.projector
  }else{
   this.spring(angles[1],this.uniforms.springRight.value)
   withDetail(this.items.values(),camera,this.studs.detail||0,camera.userData.previewOnly?1:0,()=>this.batches.draw(camera))
  }
  this.studs.endOverlay()
 }
 draw(){
  if(this.lost)return
  if(this.drawMonitors)return this.drawMonitors()
  if(this.lastMonitors){
   this.lastMonitors.remove()
   this.lastMonitors=null
  }
  const {width,height}=this.console
  const scale=this.multiplier
  const cropped=width!==this.viewport.width||height!==this.viewport.height
  if(cropped){
   // SetWSize restores an even console. Windows leaves the strips
   // outside that smaller rectangle untouched after the save.
   const y=this.canvas.height-height*scale
   this.renderer.setViewport(0,y,width*scale,height*scale)
   this.renderer.setScissor(0,y,width*scale,height*scale)
   this.renderer.setScissorTest(true)
  }
  try{
   this.drawWorld()
  }finally{
   if(cropped){
    this.renderer.setScissorTest(false)
    this.renderer.setViewport(0,0,this.canvas.width,this.canvas.height)
   }
  }
 }
 drawWorld(){
  this.studs.update(cameraWords(this.camera))
  this.render()
 }
 thumbnail(encode=canvas=>canvas.toDataURL()){
  const {renderer,camera,canvas}=this
  const thumb=document.createElement('canvas')
  const w=thumb.width=98,h=thumb.height=68
  try{
   perspective(camera,w,h,savedScale(w,h))
   renderer.setScissorTest(true)
   renderer.setScissor(0,canvas.height-h,w,h)
   renderer.setViewport(0,canvas.height-h,w,h)
   this.drawWorld()
   thumb.getContext('2d').drawImage(canvas,0,0,w,h,0,0,w,h)
   return encode(thumb)
  }finally{
   this.applyConsole()
   renderer.setScissorTest(false)
   renderer.setViewport(0,0,canvas.width,canvas.height)
  }
 }
 geometry(b,mask,signature){
  const key=[b.key,b.rot,b.shelfTurn,b.color,b.priorColours,JSON.stringify(b.decals),b.sides,JSON.stringify(b.changes),b.variant,signature].join(':')
  if(!this.cache.has(key)){
   const geo=geometryFor(b,{covered:mask??new Set()})
   if(geo.userData.lines.length)geo.userData.edgeGeo=lineGeometry(geo)
   this.cache.set(key,geo)
  }
  return this.cache.get(key)
 }
 place(mesh,b){
  if(!b.rot){
   // Preserve centre-then-pivot rounding when the object axes are
   // aligned. A static brick can skip the rotated vector and Euler.
   const [w,h,d]=dims(b),[x,y,z]=b.pos
   if(mesh.rotation.x||mesh.rotation.y||mesh.rotation.z)mesh.rotation.set(0,0,0)
   mesh.position.set(x+w*.5-w*.5,y+h*.5-h*.5,z+d*.5-d*.5)
  }else{
   const extent=dims({...b,rot:0})
   mesh.rotation.set(0,b.rot*Math.PI/2,0)
   const pivot=new T.Vector3(...scale(extent,.5)).applyEuler(mesh.rotation)
   mesh.position.set(...center(b)).sub(pivot)
  }
  mesh.userData.brick=b
 }
 preparePlacement(mesh,b){
  mesh.updateMatrixWorld()
  // In Build a moving eye changes distances, but never moves the
  // centres of the distance chains. Round each transformed centre
  // once, just as selectDetail does for a live pose.
  const {x,y,z}=mesh.scale
  mesh.userData.placement=x===1&&y===1&&z===1?{
   position:absolute(b.rot?b.pos:mesh.position.toArray()),
   centres:mesh.geometry.userData.distanceParts?.map(({center})=>
    center.clone().applyMatrix4(mesh.matrix).multiplyScalar(unit).round())
  }:null
 }
 // LegoMode(3) hides the other WLD bodies without changing sibling
 // order. CAD 10003a03 clears the 0x6000 flag on covered stud decals
 // until mode 0 at 100038c4. Stud geometry still checks its contacts.
 isolate(items,selection,assembly){
  // Step movement creates new piece records with the same body IDs.
  const visible=new Set(selection.map(b=>b.id))
  const {items:ordered,heads}=assembly?.arrange(items)??{items}
  const included=b=>visible.has(b.id)
  this.sync(ordered.filter(included),[],false,true,heads,items.filter(included))
 }
 sync(items,selected=[],dragging=false,isolated=false,heads,construction=items){
  this.hitList=null
  this.pinGroup.clear()
  const chosen=new Set(selected),group=[]
  const reset=this.restorePlacement
  this.restorePlacement=false
  // CAD disconnects the moving group from stationary bricks during
  // a drag. Keep its internal covers and reuse the stationary list.
  const rest=dragging?construction.filter(b=>!chosen.has(b.id)):construction
  if(this.fixed?.length!==rest.length||rest.some((b,i)=>b!==this.fixed[i])){
   this.contacts=displayCoverage(rest,this.fixed,this.contacts,true)
   this.fixed=rest
  }
  const moving=dragging?displayCoverage(construction.filter(b=>chosen.has(b.id))):null
  const ordered=[]
  for(const b of items){
   const contacts=moving&&chosen.has(b.id)?moving:this.contacts
   const mask=isolated?null:contacts.masks.get(b)
   let mesh=this.items.get(b.id)
   const signature=!mask?'':mesh?.userData.coverMask===mask?mesh.userData.coverage:[...mask].join(',')
   if(!mesh||mesh.userData.brick!==b||mesh.userData.coverage!==signature){
    const geo=this.geometry(b,mask,signature)
    if(!mesh||mesh.geometry!==geo){
     const previous=mesh
     mesh=new T.Mesh(geo,this.material)
     if(previous){
      restoreDetail(detachDetail(previous),mesh,b)
      this.objects.remove(previous)
     }else if(this.hiddenDetail?.has(b.id)){
      restoreDetail(this.hiddenDetail.get(b.id),mesh,b)
      this.hiddenDetail.delete(b.id)
     }
     if(geo.userData.edgeGeo)mesh.add(new T.LineSegments(geo.userData.edgeGeo,this.material))
     this.items.set(b.id,mesh)
     this.objects.add(mesh)
    }
   }
   // Build edits replace changed brick records. Play can move or
   // hide existing meshes, so restore all placements once on return.
   if(reset||mesh.userData.brick!==b){
    mesh.visible=true
    mesh.frustumCulled=true
    this.place(mesh,b)
    this.preparePlacement(mesh,b)
   }
   mesh.userData.assembly=heads?.get(b.id)
   mesh.userData.coverage=signature
   mesh.userData.coverMask=mask
   mesh.userData.contacts=contacts.parts.get(b)
   ordered.push(mesh)
   if(chosen.has(b.id))group.push(b)
  }
  // Every displayed ID now has a mesh. Only scan for deletions
  // when the map also contains IDs from the previous construction.
  if(this.items.size>ordered.length){
   const keep=new Set(items.map(b=>b.id))
   for(const [id,mesh] of this.items)if(!keep.has(id)){
    if(isolated){
     const detail=detachDetail(mesh)
     if(detail)(this.hiddenDetail??=new Map()).set(id,detail)
    }else releaseDetail(mesh)
    this.objects.remove(mesh);this.items.delete(id)
   }
  }
  if(!isolated)this.hiddenDetail=null
  if(ordered.length===this.objects.children.length)this.objects.children=ordered
  // Invalidate even on an edit that reuses all the same meshes.
  this.studs.extents=ordered.length>=512?[]:null
  if(this.cache.size>200){
   const used=new Set(ordered.map(mesh=>mesh.geometry))
   for(const [key,geo]of this.cache){
    if(!used.has(geo)){geo.dispose();geo.userData.edgeGeo?.dispose();this.cache.delete(key)}
   }
  }
  this.highlight.selection(group)
  if(dragging){
   this.shadows.selection(group)
   this.guides?.follow(group)
  }else this.shadows.start()
  this.invalidate()
 }
 project(p){
  const v=vec(p).project(this.camera),r=this.canvas.getBoundingClientRect()
  const w=r.width*this.console.width/this.viewport.width,h=r.height*this.console.height/this.viewport.height
  return {x:r.left+(v.x+1)*w/2,y:r.top+(1-v.y)*h/2}
 }
 pointer(e){
  const {screen}=this
  const mouse=mousePixels(this,e)
  const eye=absolute(point(this.camera.position))
  const [pitch,yaw,roll]=cameraWords(this.camera)
  const words=[0,yaw,0,pitch,0,roll]
  return {eye,ray:screenRay(screen,mouse,words)}
 }
 ground(e,y=0){
  const {eye,ray}=this.pointer(e)
  const hit=planePoint(eye,unitDirection(ray),Math.round(y*unit))
  return hit?local(hit):null
 }
 vertical(e,anchor){
  const {eye,ray}=this.pointer(e)
  const hit=liftPoint(eye,ray,absolute(anchor))
  return hit?hit[1]/unit:anchor[1]
 }
 pick(e,omit=[],extent){
  return pick(this.pointer(e),Array.from(this.items.values(),m=>m.userData.brick),omit,extent)
 }
 movingPoint(e,play,excluded){
  return movingTarget(this.pointer(e),play,excluded).point
 }
 // SS3D can set an object's click bit in a secondary console too.
 // Project just the chosen monitor on demand. Drawing another camera
 // normally reuses the same buffers, so its list can't be retained.
 hitMonitor(camera,x,y){
  const p=this.display?.projector??(this.pickProjector??=new Projector(null,displayColours()))
  const angles=cameraWords(camera)
  this.hitList=null
  this.studs.update(angles,camera)
  try{
   p.scene(this,camera,0,angles,null,false)
   return pickFace(p,x,y)??{}
  }finally{this.studs.endOverlay()}
 }
 hit(e,omit=[],sample='cursor'){
  if(!this.hitList){
   // A GL-only frame or an auxiliary camera leaves no main display
   // list. Project on demand with the normal console pixel dimensions.
   const p=this.display?.projector??(this.pickProjector??=new Projector(null,displayColours()))
   p.scene(this,this.camera,0,cameraWords(this.camera),null,false)
   this.hitList=p
  }
  // 00446300 caches the viewer cursor test once per frame. On a
  // settled pointer, the hover sample precedes the click. Recreate
  // that pass on demand to preserve edge depths while idle.
  if(!this.playScene&&this.buildHover&&!this.hitList.pickSpans){
   const [hx,hy]=mousePixels(this,this.buildHover)
   pickFace(this.hitList,hx,hy)
  }
  const [x,y]=mousePixels(this,e)
  return pickFace(this.hitList,x,y,omit,sample)??{}
 }
}
