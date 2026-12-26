// A reusable GRMIX colour and depth surface. Three.js remains responsible
// for scene management, GL presentation and the higher resolution view.
import {fadeColours,applyPatterns} from './palette.js'
import {indexedInk,indexedPalette} from './indexed.js'
import {halfInk} from './cad-shadow.js'
import {Depth,solidFace} from './scanlines.js'
import {TextureRasterizer,textureLight,texturePalette} from './texture-mapper.js'
import {shapePoints,faceNormal,faceVisible,driverPixel,consolePoint,clipFace,clipCode} from './driver.js'
import {skyBuffers} from './sky.js'
import {CornerLight} from './lighting.js'
import {displayIndex,studTexture} from './colours.js'
import {screenScale} from './projection.js'

// Store an index into the original Three.js attributes for any scripted
// changes. A window, for example, can be behind the frame on one side
// and in front on the other. Keep both passes in the original face order.
export function prepareShape(lib,node,offset=0,textures=true,covered){
 const base=lib.meshes[node.shape]
 if(!base?.points)return null
 const shape=node.pose?{...base,points:base.frames[node.pose]}:base
 const faces=[]
 let mask=0,corner=0
 for(const [id,flags,...ids] of shape.faces){
  const normals=node.relight&&shape.normals?.slice(corner,corner+ids.length)
  corner+=ids.length
  if((flags&16)||!ids.length)continue
  const tex=textures&&ids.length>2&&node.tex?.[id]
  const code=tex&&studTexture(tex[0],covered?.has(node.id))
  const tile=tex&&lib.sprites[code]
  const border=tile&&lib.spriteBorders?.[code]
  const uv=tile?tex.slice(2):null
  const wrap=uv?.some(n=>n<0||n>1)
  const shade=normals?(node.lightColours||shape.colors)[id-1]:displayIndex(shape,node,id)
  const depth=faces.length<shape.surfaceFaces
  faces.push({id,flags,ids,shade,offset,tile,texLight:node.texLight,uv,wrap,depth,normals,border})
  offset+=(ids.length===1?3:ids.length)*4
  mask|=flags&32?2:1
 }
 // Many distant parts have one optional decal followed by the six
 // sides of a box. Its private vertices cannot change facing for
 // the next face unless that face continues a coplanar group.
 const decal=faces[0]
 const corners=shape.points.length>8&&!shape.edgeRules&&decal&&!decal.tile&&!decal.normals&&
  !(faces[1]?.flags&64)&&faces.every((face,k)=>!k||face.ids.every(id=>id<8))?shape.points.slice(0,8):null
 return {shape,node,faces,mask,corners}
}

export class Surface{
 constructor(lib,atlas,colours,mode){
  this.mode=mode
  this.highColour=mode==='rgb555'||mode==='rgb565'
  this.indexed=mode==='indexed'
  this.lib=lib
  this.atlas=atlas
  this.inks=colours
  this.palette=new Uint32Array(256)
  this.facePalette=this.palette
  this.background=this.indexed?new Uint32Array(256):this.palette
  this.paints=lib.palettes.map(row=>this.textureTable(row))
  this.light=lib.lightLevels.map((_,i)=>textureLight(lib.lightLevels,i).level)
  this.mapper=new TextureRasterizer()
  this.commands=this.pool=[]
  this.basis=new Float32Array(16)
  this.space=[]
  this.scaled=[]
  this.screen=[]
  this.codes=[]
  this.single={}
  this.sun=lib.lighting?.ambientColour?new CornerLight(lib.lighting):null
 }

 textureTable(row){
  return this.indexed?indexedPalette(row,this.lib.display.reserved).words:texturePalette(row,this.highColour,this.mode==='rgb565')
 }

 resize(w,h,scale=screenScale(w,h)){
  if(this.w===w&&this.h===h&&this.scale.sx===scale.sx&&this.scale.sy===scale.sy&&this.scale.sz===scale.sz)return
  this.w=w;this.h=h
  this.pixels=this.scratch=new Uint32Array(w*h)
  this.scale=scale
  const {near,far}=this.lib.display
  this.depth=new Depth(w,h,near,far)
  // Preserve the visible surface for the WebGL shadow and outline
  // passes. It must not participate in the viewer's own depth tests.
  this.overlay=new Depth(w,h,near,far)
  this.overlay.test=false
  this.depth.visible=this.overlay.words
  this.near=near*scale.sz/16384
  this.far=far*scale.sz/16384
  if(Math.max(w,h)>this.mapper.limit)this.mapper=new TextureRasterizer(Math.max(w,h))
 }

 setPalette(value,pattern=Math.floor(value)){
  if(value===this.bank&&pattern===this.pattern)return
  this.bank=value
  this.pattern=pattern
  const row=this.textureRow=fadeColours(this.lib.palettes,value)
  if(pattern===value)this.palette.set(this.inks[pattern])
  else applyPatterns(this.palette,row,this.lib.patterns[pattern])
  this.sprites=this.paints[value]??this.textureTable(row)
 }

 begin(palette,sky,pattern=Math.floor(palette),faceBank=palette,facePattern=pattern){
  // The projected face already contains its RGB word when GRMIX
  // receives the new texture, floor and sky colours. The difference
  // lasts one simulation step. Indexed faces retain palette indices.
  this.facePalette=this.palette
  if(!this.indexed&&(faceBank!==palette||facePattern!==pattern)){
   const previous=this.previous??=new Uint32Array(256)
   if(this.previousBank!==faceBank||this.previousPattern!==facePattern){
    if(this.bank===faceBank&&this.pattern===facePattern)previous.set(this.palette)
    else applyPatterns(previous,fadeColours(this.lib.palettes,faceBank),this.lib.patterns[facePattern])
    this.previousBank=faceBank
    this.previousPattern=facePattern
   }
   this.facePalette=previous
  }
  if(this.bank!==palette||this.pattern!==pattern){
   this.setPalette(palette,pattern)
   if(this.indexed)for(let i=0;i<256;i++)this.background[i]=indexedInk(this.palette[i])
  }
  this.count=0
  this.commands=this.pool
  if(this.joined)this.joined.length=0
  if(this.hardware){
   this.hardware.reset()
   return
  }
  const retained=skyBuffers.get(sky)
  const pixels=this.pixels=retained||this.scratch
  this.depth.words.fill(0)
  this.overlay.words.fill(0)
  if(retained){
   for(let i=0;i<pixels.length;i++)if(sky[i])pixels[i]=this.background[sky[i]]|0xff000000
  }else if(sky)for(let i=0;i<pixels.length;i++)pixels[i]=this.background[sky[i]]|0xff000000
  else pixels.fill(0xff5d411a)
 }

 // The viewer orders objects only after removing empty face lists.
 // Reuse the projected polygons for both passes around an object's
 // children. Texture coordinates belong to corners, not shared vertices.
 project(entry,model,frame,size,shades,words=model.shape.points,store=null){
  const pool=store||this.pool,start=store?this.count:0
  const {w,h,space,scaled,screen,codes,basis,scale,near,far}=this
  entry.from=entry.to=this.count
  entry.glass=false
  entry.mask=0
  const {node,shape,faces,corners}=model
  const skip=corners&&words===shape.points&&!(shades?shades[faces[0].offset]:faces[0].shade)
  const points=skip?corners:words
  shapePoints(frame,size,points,shape.edgeRules,space,basis)
  let common=63,clipped=0
  for(let k=0;k<points.length;k++){
   const p=space[k]
   const v=consolePoint(scale,p,scaled[k]??=[])
   const mask=codes[k]=clipCode(v,near,far)
   clipped|=mask
   common&=mask
   if(!mask){
    const s=driverPixel(w,h,v,screen[k]??=[])
    s[2]=p[2]
   }
  }
  // The object-wide rejection also controls the glass flag. In the
  // uncommon off-screen case test the hidden decal's vertices too.
  if(common&&skip){
   shapePoints(frame,size,words,shape.edgeRules,space,basis)
   for(let k=8;k<words.length&&common;k++)common&=clipCode(consolePoint(scale,space[k],scaled[k]??=[]),near,far)
  }
  if(common)return
  let plane=true
  for(let i=skip?1:0;i<faces.length;i++){
   const face=faces[i]
   const {ids,flags}=face
   const n=ids.length
   // 1001D99E. A two-sided face orders its own vertices and leaves
   // the next coplanar face a visible plane, even on its back side.
   let reverse=false
   if(flags&2){
    reverse=n>=3&&!faceVisible(space[ids[0]],space[ids[1]],space[ids[2]])
    plane=true
   }else if(flags&64){
    if(plane===!!(flags&32))continue
   }else{
    const facing=n<3||faceVisible(space[ids[0]],space[ids[1]],space[ids[2]])
    plane=facing!==!!(flags&32)
    if(!facing)continue
   }
   const {normals}=face
   const shade=shades&&!normals?shades[face.offset]:face.shade
   const ink=this.facePalette[shade]
   const tile=face.tile
   if(!shade&&!tile)continue
   // 1001E7CA marks the object before clipping the visible side.
   if(!tile&&ink>>>24)entry.glass=true
   let count=n,cut=0
   if(clipped){
    let all=63
    for(let j=0;j<n;j++){
     const mask=codes[ids[j]]
     all&=mask
     cut|=mask
    }
    if(all)continue
   }
   const command=pool[this.count-start]??={ring:[],normal:[0,0,0]}
   if(this.commands!==pool)this.commands[this.count]=command
   const {ring}=command
   if(cut){
    const points=[]
    for(let j=0;j<n;j++){
     const k=reverse?n-j-1:j,id=ids[k]
     if(normals)points.push([...scaled[id],0,0,...space[id],...normals[k]])
     else points.push(tile?[...scaled[id],face.uv[2*k]||0,face.uv[2*k+1]||0,...space[id]]:scaled[id])
    }
    const out=clipFace(points,near,far,scale,cut)
    count=out.length
    if(!count)continue
    for(let j=0;j<count;j++){
     const p=out[j]
     const v=driverPixel(w,h,p,ring[j]??=[0,0,0,0,0])
     v[2]=p[2]*16384/scale.sz
     v[3]=p[3]||0
     v[4]=p[4]||0
     if(normals)v[5]=this.sun.colour(frame,p.slice(8),ink)
    }
   }else{
    for(let j=0;j<count;j++){
     const p=screen[ids[j]]
     const v=ring[reverse?count-j-1:j]??=[0,0,0,0,0]
     v[0]=p[0]
     v[1]=p[1]
     v[2]=p[2]
     if(normals)v[5]=this.sun.colour(frame,normals[j],ink)
     if(tile){
      v[3]=face.uv[j*2]||0
      v[4]=face.uv[j*2+1]||0
     }
    }
   }
   this.count++
   command.face=face
   command.count=count
   command.shade=shade
   command.shadows=null
   command.dark=false
   entry.mask|=flags&32?2:1
   if(tile){
    faceNormal(space[ids[0]],space[ids[1]],space[ids[2]],command.normal)
    command.light=node.texLight?this.light[shade]:7
   }
  }
  entry.to=this.count
 }

 paint(entry,buffer,pass){
  if(this.hardware)return this.hardware.paint(this,entry,buffer,pass)
  const {w,pixels,commands}=this
  for(let i=entry.from;i<entry.to;i++){
   const {face,ring,count,normal,light,shade,dark,shadows}=commands[i]
   if(pass>=0&&(face.flags&32)!==pass)continue
   const zBuffer=face.flags&4?this.overlay:face.depth?this.depth:buffer
   if(face.tile)this.mapper.draw(pixels,w,ring,normal,face.tile,this.atlas,this.sprites,dark?face.texLight?0:-1:light,face.wrap,count,zBuffer,face.border)
   else solidFace(pixels,w,ring,dark?halfInk(this.facePalette[shade]):this.facePalette[shade],count,zBuffer,!!face.normals,this.mode,this.mapper.viewport)
   if(shadows)for(const poly of shadows)solidFace(pixels,w,poly,poly.length<3?0:0x80000000,poly.length,zBuffer,false,this.mode)
  }
 }

 draw(model,frame,size){
  this.project(this.single,model,frame,size,null)
  this.paint(this.single,null,-1)
 }
}
