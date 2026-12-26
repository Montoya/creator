import {rgb565,highColour,indexed} from './display.js'
import {driverShader} from './raster.js'
import {FaceGroups,updateFacing,facingShader} from './facing.js'
import {shadowShader} from './shadows.js'
import {paintSky,skyLines,skyBuffers} from './sky.js'
import {lightFace} from './lighting.js'
import {rotationWords,sine} from './numeric.js'
import {field,Script} from './scl.js'
import {colourProfile,paintOf,displayIndex,studTexture} from './colours.js'
import {dress} from './figures.js'
import {turnChildren,adjustPivot,preparePart} from './parts.js'
import * as T from 'three'
import {lib, spec, unit, scale} from './data.js'

const translate=(p)=>new T.Matrix4().makeTranslation(...p)
const zero=[0,0,0]
// Superscape positive tilt leans toward negative Z. The authored seated
// shoulder pivot at (0,103,44) confirms this sign on both horizontal axes.
export const turnMatrix=(rotation,m=new T.Matrix4())=>{
 const [a,b,c,d,e,f,g,h,i]=rotationWords(rotation.map(Math.round)).map(n=>n/16384)
 return m.set(a,b,c,0,d,e,f,0,g,h,i,0,0,0,0,1)
}
const centre=new T.Vector3()
// Carry the rest pivot to the current world position. SCL exposes
// degrees while the underlying object stores 16-bit turn fractions.
export function motionMatrix(m,degrees,rest,current){
 turnMatrix(degrees.map(v=>v*65536/360),m)
 centre.fromArray(rest).applyMatrix4(m).negate()
 return m.setPosition(centre.x+current[0],centre.y+current[1],centre.z+current[2])
}
const quarters=Array.from({length:4},(_,i)=>turnMatrix([0,i*16384,0]))
function buildRotation(node,isRoot,turns){
 // The engine quantises the angles *after* CAD has turned the part.
 // In particular, sine(-tilt) need not equal -sine(tilt). Express the
 // resulting matrix in the unturned mesh coordinates used by View.place.
 let [x,y,z]=node.rot
 if(!turns||!(x|z|(y&16383)))return turnMatrix(node.rot)
 const group=turnChildren(node,isRoot)
 if(group){
  for(let i=0;i<turns;i++) [x,z]=[z,-x]
 }else y+=turns*16384
 const m=turnMatrix([x,y,z]).premultiply(quarters[-turns&3])
 if(group)m.multiply(quarters[turns&3])
 return m
}
export function localMatrix(node,isRoot,turns=0){
 const pos=isRoot?zero:node.pos
 const m=translate(pos)
 if(node.rot){
  const pivot=node.pivot||zero
  m.multiply(translate(pivot)).multiply(buildRotation(node,isRoot,turns)).multiply(translate(scale(pivot,-1)))
 }
 return m
}
// A face is a ring of directed edges. Project it onto its broadest plane for
// ear clipping. Many of the original road, wheel and window faces are concave.
function triangles(vertices){
 if(vertices.length===3)return [0,1,2]
 const normal=new T.Vector3()
 vertices.forEach((p,i)=>normal.add(new T.Vector3().crossVectors(p,vertices[(i+1)%vertices.length])))
 const [x,y,z]=normal.toArray().map(Math.abs)
 const points=vertices.map(v=>x>=y&&x>=z?new T.Vector2(v.z,v.y):y>=z?new T.Vector2(v.x,v.z):new T.Vector2(v.x,v.y))
 return T.ShapeUtils.triangulateShape(points,[]).flat()
}
const poses=new WeakMap()
export function shapeOf(node){
 const shape=lib.meshes[node.shape]
 if(!node.pose||!shape.frames?.[node.pose])return shape
 let versions=poses.get(shape)
 if(!versions)poses.set(shape,versions=[])
 return versions[node.pose]??={...shape,points:shape.frames[node.pose],tris:null}
}
function prepare(mesh){
 if(mesh.tris)return
 const vertices=mesh.points.map(p=>new T.Vector3(...p).multiplyScalar(1/16384))
 mesh.coords=vertices
 mesh.tris=mesh.faces.map(([,flags,...ids])=>ids.length<3?[]:triangles(ids.map(i=>vertices[i])))
}
export function visible(node){
 return !(node.flags?.[1]&4096) && !(node.flags?.[3]&32768)
}
export function geometryFor(brick,options={}){
 const root=options.root||spec(brick.key).root
 const profile=brick.key?colourProfile(root):null
 // Build, the console driver and Save all use the same live CAD values.
 // A raw LCA inspection has no contact list and keeps its source bytes.
 const cad=brick.key&&!options.prepared&&(options.covered||brick.rot||brick.color!=null||brick.sides)
  ?preparePart({...brick,pos:zero},zero,options.covered):null
 const records=cad?new Map():null
 if(cad){
  const add=n=>{records.set(n.id,n);n.children?.forEach(add)}
  add(cad)
 }
 const positions=[],colours=[],uvs=[],sprites=[],indices=[],lines=[]
 const words=[],bases=[]
 let blends=false
 const elements=[],ranges=[],lineIds=[]
 const groups=new FaceGroups()
 const distanceParts=[]
 function append(node,m,target,range){
  const live=records?.get(node.id)??node
  const shape=shapeOf(node)
  if(shape?.points){
   prepare(shape)
   const dim=new T.Vector3(...node.size)
   const axes=new T.Matrix3().setFromMatrix4(m)
   bases.push({from:positions.length/3,node,axes:axes.elements,
    size:[...node.size,+(!!brick.rot||!!node.rot)],pivot:node.pivot||node.size.map(n=>n>>1)})
   const points=shape.coords.map(v=>v.clone().multiply(dim).applyMatrix4(m).multiplyScalar(1/unit))
   const framePoints=shape.frames?.length>4?[]:null
   groups.begin()
   shape.faces.forEach(([id,flags,...ids],i)=>{
    // These records contain a row/column count for ordered surfaces,
    // not a ring of edges. The following records contain the polygons.
    if(flags&16)return
    let shade=displayIndex(shape,live,id)
    if(node.relight&&ids.length>=3&&!(flags&16)){
     const base=(node.lightColours||shape.colors)[id-1]
     shade=lightFace(lib.lighting,base,points[ids[0]],points[ids[1]],points[ids[2]],brick.rot)
    }
    const tex=options.plain?null:live.tex?.[id]
    // Transparent faces can still be the orientation reference of
    // later polygons with flag 40h. Retain their plane and coordinates.
    const draw=tex||shade!==0||shape.name.startsWith('Flash')
    if(!ids.length)return
    const code=studTexture(tex?.[0]??0,options.covered?.has(node.id))
    const sprite=code&0x7000?0:code&4095
    const rect=lib.sprites[sprite]||[0,0,0,0]
    if(!blends){
     blends=sprite?(lib.blendSprite?.includes(sprite)??true)
      :(lib.blendIndex?.includes(shade)??(shade>=136&&shade<184))
    }
    if(ids.length===1){
     // Keep even invisible points in the face table so the software
     // and GPU paths use the same offsets into the live colour data.
     // The renderer handles one-point faces with its line routine.
     // One tiny triangle contains exactly one sample in the viewport.
     const start=positions.length/3,k=ids[0]
     groups.add(start,start+3,flags|2)
     for(let j=0;j<3;j++){
      words.push(...shape.points[k])
      framePoints?.push(k)
      positions.push(...points[k].toArray())
      colours.push(shade,0,range?.hidden?255:0,255)
      uvs.push(0,0)
      sprites.push(3+j,0,0,0)
      if(draw)target.push(start+j)
     }
     return
    }
    if(ids.length===2){
     groups.add(positions.length/3,positions.length/3+2,flags)
     lines.push(...points[ids[0]].toArray(),...points[ids[1]].toArray())
     for(const k of ids){
      lineIds.push(positions.length/3)
      words.push(...shape.points[k])
      framePoints?.push(k)
      positions.push(...points[k].toArray())
      colours.push(shade,0,range?.hidden?255:0,255)
      // The spring in the fork lift and catapult is a flat drawing of
      // lines. Reserve the unused texture coordinates for its half-width.
      const spring=!options.beforeScripts&&node.script&&shape.name==='3430-spring'
      if(spring)range.spring=true
      uvs.push(spring?(shape.coords[k].x*dim.x-node.pivot[0])/unit:0,0)
      sprites.push(spring?1:2,0,0,0)
     }
     return
    }
    const start=positions.length/3
    groups.add(start,start+ids.length,flags)
    for(const [j,k]of ids.entries()){
     framePoints?.push(k)
     words.push(...shape.points[k])
     positions.push(...points[k].toArray())
     colours.push(shade,0,range?.hidden?255:0,255)
     sprites.push(...rect)
     uvs.push(tex?.[2+j*2]??0,tex?.[3+j*2]??0)
    }
    if(draw)for(const t of shape.tris[i])target.push(start+t)
   })
   if(framePoints&&range){
    // Preserve face seams when expanding the original animated points
    // to Three.js vertex order. All copies of a part share this table.
    const v=new T.Vector3()
    range.frameWords=shape.frames.map(cell=>Int16Array.from(framePoints.flatMap(k=>cell[k])))
    range.frames=shape.frames.map(cell=>{
     const xyz=new Float32Array(3*framePoints.length)
     framePoints.forEach((k,i)=>v.fromArray(cell[k]).multiplyScalar(1/16384).multiply(dim)
       .applyMatrix4(m).multiplyScalar(1/unit).toArray(xyz,i*3))
     return xyz
    })
   }
  }
 }
 function visit(node,parent,path,part,peers,hidden=false,turns=0){
  part??=profile?.byPath.get(path.join("."))
  if((!visible(node)&&!hidden)||options.exclude?.(node,path))return
  const isRoot=node===root; if(node.kind?.startsWith("minifig"))node=dress(node,brick.changes); const local=localMatrix(node,isRoot,turns)
  const nested=turnChildren(node,isRoot)
  if(!nested)adjustPivot(local,node,turns)
  else if(turns&&!isRoot&&!node.pivot&&!(node.flags?.[0]&6)){
   // Pivotless intermediate groups retain their local translations.
   // Counter the rotation on the Build mesh for this translation only.
   for(let i=0;i<turns;i++){
    const e=local.elements
    ;[e[12],e[14]]=[-e[14],e[12]]
   }
  }
  const m=parent.clone().multiply(local)
  const color=profile?paintOf(brick,part):brick.color
  const range={node,path,colour:color??part?.current,from:positions.length/3,matrix:m,firstBasis:bases.length}; ranges.push(range)
  if(hidden)range.hidden=true
  if(lib.meshes[node.shape]?.points){
   const first=indices.length
   const lineStart=lines.length/3
   append(node,m,indices,range)
   const el={first,last:indices.length,node,path,from:range.from,to:positions.length/3}
   if(lines.length/3>lineStart)el.line=[lineStart,lines.length/3]
   elements.push(el)
   range.element=el
   // WLD attribute 4 links to another child of the same parent. Retain
   // the alternate vertices in this joint's range, so animation affects
   // every version. Only the selected faces enter the renderer's index.
   if(node.lod&&peers){
    const seen=new Set()
    let current=node
    const levels=[]
    while(current?.lod&&!seen.has(current)){
     seen.add(current)
     const [near,far,id]=current.lod
     const next=id&&peers.get(id)
     if(id&&(!next||seen.has(next)))break
     const triangles=[]
     if(next)append(next,parent.clone().multiply(adjustPivot(localMatrix(next,false,turns),next,turns)),triangles)
     levels.push({near,far,node:next,basis:bases.length-1,triangles,hidden:!!(current.flags?.[3]&512)})
     current=next
    }
    if(levels.length){
     const center=new T.Vector3(...node.size.map(n=>n>>1)).applyMatrix4(m).multiplyScalar(1/unit)
     el.detail=distanceParts.length
     distanceParts.push({center,levels,el})
    }
   }
  }
  if(node.children){
   const byId=node.children.some(c=>c.lod)?new Map(node.children.map(c=>[c.id,c])):null
   // The first run of the pizza script shows only the complete pizza.
   // Saved copies may already carry the invisible bit on the later bites.
   const pizza=node.script&&lib.meshes[node.children[0]?.shape]?.name.includes('Pizza 1 ')
   node.children.forEach((child,i)=>{
    const flame=lib.riders[child.record]==='exhaust'||lib.riders[node.children[i-1]?.record]==='exhaust'
    visit(child,m,[...path,i],part,byId,!options.beforeScripts&&(flame||pizza&&i>0),nested?turns:0)
   })
  }
  range.to=positions.length/3
  range.lastBasis=bases.length
 }
 visit(root,new T.Matrix4(),[],null,null,false,brick.rot)
 const geo=new T.BufferGeometry()
 geo.setAttribute('position',new T.Float32BufferAttribute(positions,3))
 const size=new Float32Array(positions.length/3*4)
 // Three vec4s keep the pivot with the axes. Even an instanced mesh
 // with colour and a world transform stays under 16 attribute slots.
 const basis=['shapeX','shapeY','shapeZ'].map(key=>{
  const data=new T.BufferAttribute(new Float32Array(size.length),4)
  geo.setAttribute(key,data)
  return data
 })
 for(const [i,entry]of bases.entries()){
  const end=bases[i+1]?.from??positions.length/3
  entry.to=end
  for(let j=entry.from;j<end;j++){
   size.set(entry.size,j*4)
   const v=entry.axes
   for(let a=0;a<3;a++)basis[a].setXYZW(j,v[a*3],v[a*3+1],v[a*3+2],entry.pivot[a])
  }
 }
 geo.setAttribute('pointWord',new T.Int16BufferAttribute(words,3))
 geo.setAttribute('shapeExtent',new T.BufferAttribute(size,4))
 geo.setAttribute('facing',new T.BufferAttribute(new Float32Array(positions.length/3*4),4))
 geo.setAttribute('shade',new T.Uint8BufferAttribute(colours,4,true))
 geo.setAttribute('uv',new T.Float32BufferAttribute(uvs,2))
 geo.setAttribute('tile',new T.Uint16BufferAttribute(sprites,4))
 geo.setIndex(indices)
 geo.addGroup(0,Infinity,0)
 if(blends){
  geo.addGroup(0,Infinity,1)
  geo.addGroup(0,Infinity,2)
 }
 geo.computeBoundingBox()
 geo.computeBoundingSphere()
 geo.userData={cad,covered:options.covered,elements,lines,lineIds,ranges,distanceParts,bases,faceGroups:new Int32Array(groups.rows)}
 updateFacing(geo)
 return geo
}

// Two-edge faces use the same palette and object transforms as the solid
// faces. Sharing attributes lets the chassis script hide just its cage,
// and lets animated line segments follow a moving arm or chain.
export function lineGeometry(geo){
 const edge=new T.BufferGeometry()
 for(const [key,attribute]of Object.entries(geo.attributes))edge.setAttribute(key,attribute)
 edge.setIndex(geo.userData.lineIds)
 edge.groups=geo.groups
 edge.boundingBox=geo.boundingBox
 edge.boundingSphere=geo.boundingSphere
 return edge
}

// All copies of the spring read the same viewpoint. Run the original
// spring script once for each view and feed its result into the shared
// line shader. A copied launcher can turn without turning the drawing
// edge-on. Its height and vertical movement still come from the launcher.
export function springControl(){
 const angles=[0,0,0]
 const vm=new Script('spring',{
  me:1,vattach:()=>2,yrot:id=>field(angles,id,98),yvroff:()=>field(angles,0,98),
 })
 return (word,axis)=>{
  angles[2]=-word*360/65536
  vm.run()
  const yaw=Math.round(angles[1]*65536/360)
  axis?.set(sine(yaw+16384)/16384,sine(yaw)/16384)
  return yaw
 }
}

// grmix.dev reads the Windows display depth (1000616d) and chooses
// different 8/16/24/32-bit paths at 1000ed0b. Modern desktops use the
// full palette. The 16-bit Windows desktop expands packed RGB565
// by truncating to the nearest byte below each logical component.
export const displayShader=rgb565?`
 vec3 displayRGB(vec3 c){
   vec3 v=floor(clamp(c,0.,1.)*255.+.5);
   return floor(floor(v/vec3(8.,4.,8.))*255./vec3(31.,63.,31.))/255.;
 }`:highColour?`
 vec3 displayRGB(vec3 c){
   vec3 v=floor(clamp(c,0.,1.)*255.+.5);
   vec3 hi=floor(v/8.);
   return (hi*8.+floor(hi/4.))/255.;
 }`:`vec3 displayRGB(vec3 c){return c;}`

// The 2x path draws directly in WebGL. Only the scaled display needs
// this conversion. The standard renderer already carries exact entries.
const scaledShader=indexed?`
 vec3 displayRGB(vec3 c){
   return floor((floor(clamp(c,0.,1.)*255.+.5))/51.)/5.;
 }`:displayShader

// PAL property 1. Each bank contains four screen positions per entry.
// Resolve the pattern only once, including remapped colours such as the
// guide discs. A texture or animation can change the index per fragment.
export function palettePixels(patterns=true){
 const pixels=new Uint8Array(256*16*4)
 for(const [bank,row]of lib.palettes.entries()){
  for(let index=0;index<256;index++){
   const pattern=lib.patterns[bank][index]
   for(let cell=0;cell<4;cell++){
    const n=row[pattern?.[cell]??index]
    const alpha=255-(pattern?.[cell+4]??0)
    pixels.set([n>>16,n>>8&255,n&255,alpha],((bank*4+cell)*256+index)*4)
   }
   if(!patterns&&pattern){
    // GRMIX 10007980 averages the four RGB triples and the four
    // destination weights separately before drawing in true colour.
    const start=(bank*4*256+index)*4
    for(let c=0;c<4;c++){
     const p=start+c
     const total=pixels[p]+pixels[p+1024]+pixels[p+2048]+pixels[p+3072]
     const value=(total+(c===3?3:0))>>2
     for(let j=0;j<4;j++)pixels[p+j*1024]=value
    }
   }
  }
 }
 return pixels
}
export function makeMaterial(atlas,uniforms){
 // VRT stores pre-lit palette colours. Keep the original display RGB values
 // and sample each repeating decal in its own atlas rectangle.
 const palettes=new T.DataTexture(palettePixels(false),256,16)
 palettes.magFilter=palettes.minFilter=T.NearestFilter
 palettes.needsUpdate=true
 const solid=new T.ShaderMaterial({
  side:T.DoubleSide,
  uniforms:{atlas:{value:atlas},palettes:{value:palettes},...uniforms},
  vertexShader:`
    invariant gl_Position;
    attribute vec4 shade;
    ${driverShader}
    ${facingShader}
    attribute vec4 tile;
    uniform vec2 springRight;
    uniform vec4 consoleRect;
    varying vec4 faceColor;
    varying vec4 rect;
    varying vec2 coord;
    varying vec3 surface;
    void main() {
      faceColor=shade;
      rect=tile;
      coord=uv;
      vec4 p=vec4(position,1.);
      #ifdef VIEW_INSTANCES
      if(faceColor.r>0.)faceColor.r+=instanceColor.x/255.;
      float atlasX=rect.x+instanceColor.y*rect.z;
      rect.y+=floor(atlasX/2048.)*rect.w;
      rect.x=mod(atlasX,2048.);
      vec4 mv=instanceMatrix*p;
      surface=(mv.xyz*mat3(viewMatrix)+cameraPosition)*vec3(1.,1.,-1.);
      #else
      #ifdef USE_INSTANCING
      p=instanceMatrix*p;
      #endif
      bool spring=tile.z==0. && tile.x==1.;
      if(spring)p.x-=uv.x;
      surface=(modelMatrix*p).xyz*vec3(1.,1.,-1.);
      vec4 mv=modelViewMatrix*p;
      if(spring){
        vec2 offset=springRight*uv.x;
        surface.xz+=offset*vec2(1.,-1.);
        mv+=viewMatrix*vec4(offset.x,0.,offset.y,0.);
      }
      #endif
      gl_Position=driverPosition(projectionMatrix*mv,mv,tile.z==0.?tile.x:0.);
      if(tile.z==0.&&tile.x>=3.){
       vec2 d=tile.x==3.?vec2(-.75,-.75):tile.x==4.?vec2(.75,-.75):vec2(0.,.75);
       gl_Position.xy+=2.*gl_Position.w*d/consoleRect.zw;
      }
      if(!facesCamera())gl_Position=vec4(2.,2.,2.,1.);
    }`,
  fragmentShader:`
    uniform sampler2D atlas;
    uniform sampler2D palettes;
    uniform float paletteIndex;
    uniform vec4 consoleRect;
    ${scaledShader}
    ${shadowShader}
    varying vec4 faceColor;
    varying vec4 rect;
    varying vec2 coord;
    varying vec3 surface;
    void main(){
      float index=faceColor.r;
      if(rect.z>0.) {
        vec2 at=rect.xy+floor(fract(coord)*rect.zw)+.5;
        index=texture2D(atlas,at/2048.).r;
        if(index<.001)discard;
      }
      float u=(floor(index*255.+.5)+.5)/256.;
      float pal=faceColor.g>.9?0.:paletteIndex;
      vec2 parity=mod(floor(gl_FragCoord.xy)-consoleRect.xy-vec2(0.,consoleRect.w-1.),2.);
      float cell=(parity.x+2.*parity.y+.5)/4.;
      vec4 a=texture2D(palettes,vec2(u,(floor(pal)+cell)/4.));
      vec4 b=texture2D(palettes,vec2(u,(ceil(pal)+cell)/4.));
      vec4 shaded=mix(a,b,fract(pal));
      #ifdef GLASS
      if(shaded.a<.001||shaded.a>.999)discard;
      #else
      if(shaded.a<=.999)discard;
      #endif
      vec3 rgb=shaded.rgb;
      if(faceColor.g>.9)rgb=rgb*1.22+.075;
      if(faceColor.b>.9)discard;
      if(shadowBounds.z!=0.){
        vec3 n=cross(dFdx(surface),dFdy(surface));
        if(abs(n.y)>.00001*length(n))rgb*=castShade(surface);
      }
      #ifdef ROUND_DESTINATION
      gl_FragColor=vec4(1./255.);
      #elif defined(GLASS)
      // 1000D971 truncates the source contribution before adding the
      // destination in 10019D20. Exactly half-opacity has weight 128.
      float weight=abs(shaded.a-128./255.)<.00001?.5:shaded.a;
      vec3 src=floor(min(rgb,vec3(1.))*255.*weight+.00001)/255.;
      gl_FragColor=vec4(displayRGB(src),shaded.a);
      #else
      gl_FragColor=vec4(displayRGB(rgb),1.);
      #endif
    }`
 })
 const glass=new T.ShaderMaterial({
  vertexShader:solid.vertexShader,fragmentShader:solid.fragmentShader,
  side:solid.side,uniforms:solid.uniforms,defines:{GLASS:1},
  transparent:true,depthWrite:false,forceSinglePass:true,
  blending:T.CustomBlending,blendSrc:T.OneFactor,blendDst:T.OneMinusSrcAlphaFactor
 })
 // 10019D81 multiplies the destination by 127 and shifts by eight.
 // RGBA8 WebGL rounds to nearest with a divisor of 255. In two steps
 // floor(d*127/256) = round(max(0,round(d*254/255)-1)*127/255).
 const correction=new T.ShaderMaterial({
  vertexShader:solid.vertexShader,fragmentShader:solid.fragmentShader,
  side:solid.side,uniforms:solid.uniforms,defines:{GLASS:1,ROUND_DESTINATION:1},
  transparent:true,depthWrite:false,forceSinglePass:true,
  blending:T.CustomBlending,blendSrc:T.OneFactor,blendDst:T.OneMinusSrcAlphaFactor,
  blendEquation:T.ReverseSubtractEquation,blendEquationAlpha:T.AddEquation
 })
 return [solid,correction,glass]
}

// Keep a single-channel palette map per console. Camera translation and
// time of day are independent of the native polygon scan conversion.
export function horizon({palettes,paletteIndex,shadowBounds,shadowDepth}){
 const frames=[],sky={value:null}
 const background=new T.Mesh(new T.PlaneGeometry(2,2),new T.ShaderMaterial({
  depthTest:false,depthWrite:false,uniforms:{palettes,paletteIndex,shadowBounds,shadowDepth,sky},
  vertexShader:`
   varying vec3 direction;
   varying vec2 sampleAt;
   void main(){
    sampleAt=vec2(uv.x,1.-uv.y);
    vec2 projection=vec2(projectionMatrix[0][0],projectionMatrix[1][1]);
    vec3 ray=vec3((position.xy+projectionMatrix[2].xy)/projection,-1.);
    direction=ray*mat3(viewMatrix);
    gl_Position=vec4(position.xy,1.,1.);
   }`,
  fragmentShader:`
   uniform sampler2D palettes;
   uniform sampler2D sky;
   uniform float paletteIndex;
   ${scaledShader}
    ${shadowShader}
   varying vec3 direction;
   varying vec2 sampleAt;
   void main(){
    float elevation=direction.y;
    float index=floor(texture2D(sky,sampleAt).r*255.+.5);
    float x=(index+.5)/256.;
    vec3 a=texture2D(palettes,vec2(x,(floor(paletteIndex)+.5)/4.)).rgb;
    vec3 b=texture2D(palettes,vec2(x,(ceil(paletteIndex)+.5)/4.)).rgb;
    float k=1.;
    if(shadowBounds.z!=0. && elevation<0.){
      vec3 ground=cameraPosition-direction*(cameraPosition.y/elevation);
      k=castShade(vec3(ground.x,0.,-ground.z));
    }
    gl_FragColor=vec4(displayRGB(mix(a,b,fract(paletteIndex))*k),1.);
   }`
 }))
 background.projectSky=(camera,channel,words,software=false)=>{
  const {consoleWidth:w,consoleHeight:h,screenScale:s}=camera.userData
  let frame=frames[channel]
  if(!frame||frame.w!==w||frame.h!==h){
   frame?.texture.dispose()
   const data=new Uint8Array(w*h)
   const texture=new T.DataTexture(data,w,h,T.RedFormat)
   texture.magFilter=texture.minFilter=T.NearestFilter
   frame=frames[channel]={w,h,data,texture}
  }
  sky.value=frame.texture
  const parentYaw=camera.userData.skyParentYaw||0
  const key=[...words,parentYaw,software,s.cx,s.cy,s.rx,s.ry,s.sx,s.sy,s.sz].join(',')
  if(frame.key===key)return
  const bands=skyLines(w,h,words,s,parentYaw)
  // A clipped horizon can touch just one corner. Banked sky strips
  // can also leave single pixels between their rounded edges.
  if(software){
   if(!skyBuffers.has(frame.data))skyBuffers.set(frame.data,new Uint32Array(w*h))
   frame.data.fill(0)
  }
  if(!bands.edges.length)frame.data.fill(bands.solid)
  else paintSky(w,h,bands,(colour,y,l,r)=>frame.data.fill(colour,y*w+l,y*w+r+1))
  frame.key=key
  frame.texture.needsUpdate=true
 }
 background.frustumCulled=false
 background.renderOrder=-100
 return background
}
