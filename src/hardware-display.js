// The HAL path consumes the same ordered and clipped display list as
// GRMIX's software driver. Direct3D receives integer pixel centres and
// transformed depth, so no second camera transform is needed here.
import * as T from 'three'
import {lib} from './data.js'
import {HardwareStream} from './hardware-stream.js'
import {displayShader} from './geometry.js'

const vertexShader=`
 attribute vec4 devicePoint;
 attribute vec4 deviceInk;
 attribute vec3 deviceUV;
 uniform vec2 dimensions;
 varying vec4 diffuse;
 varying vec3 uvDepth;
 flat out int sprite;
 void main(){
   vec2 p=(devicePoint.xy+.5)*2./dimensions-1.;
   gl_Position=vec4(p.x,-p.y,devicePoint.z*2.-1.,1.);
   diffuse=deviceInk.bgra;
   uvDepth=vec3(deviceUV.xy,1.)*devicePoint.w;
   sprite=int(deviceUV.z);
 }`

const fragmentShader=`
 uniform sampler2D atlas;
 uniform sampler2D tiles;
 uniform sampler2D palette;
 varying vec4 diffuse;
 varying vec3 uvDepth;
 flat in int sprite;
 ${displayShader}
 void main(){
   vec4 colour=diffuse;
   if(sprite!=0){
     ivec4 tile=ivec4(texelFetch(tiles,ivec2(sprite,0),0));
     vec2 uv=fract(uvDepth.xy/uvDepth.z);
     ivec2 at=tile.xy+min(tile.zw-1,ivec2(uv*vec2(tile.zw)));
     int index=int(texelFetch(atlas,at,0).r*255.+.5);
     if(index==0)discard;
     colour.rgb*=texelFetch(palette,ivec2(index,0),0).rgb;
   }
   gl_FragColor=vec4(displayRGB(colour.rgb),colour.a);
 }`

// Preserve the driver's sequence of lines and polygons. Material sorting
// would regroup glass, bordering faces and parts without a depth test.
function displayOrder(a,b){
 return a.groupOrder-b.groupOrder||a.renderOrder-b.renderOrder||
   (a.group?.start??0)-(b.group?.start??0)||a.id-b.id
}

export class HardwareDisplay{
 constructor(view,atlas){
  this.stream=new HardwareStream(lib)
  this.view=view
  const size=1+Math.max(...Object.keys(lib.sprites))
  const tiles=new T.DataTexture(new Float32Array(4*size),size,1,T.RGBAFormat,T.FloatType)
  for(const [id,rect]of Object.entries(lib.sprites))tiles.image.data.set(rect,id*4)
  // Row 0 contains the current texture RGB values. The sky uses
  // the averaged pattern entries in row 1, like untextured faces.
  const palette=this.palette=new T.DataTexture(new Uint8Array(4*256*2),256,2)
  tiles.needsUpdate=true
  this.size=new T.Vector2()
  const uniforms={
   dimensions:{value:this.size},
   atlas:{value:atlas},tiles:{value:tiles},palette:{value:palette},
  }
  const sky=this.sky=new T.Mesh(view.floor.geometry,new T.ShaderMaterial({
   uniforms:{palette:uniforms.palette,sky:view.floor.material.uniforms.sky},
   depthTest:false,depthWrite:false,
   vertexShader:`
    varying vec2 sampleAt;
    void main(){
      sampleAt=vec2(uv.x,1.-uv.y);
      gl_Position=vec4(position.xy,1.,1.);
    }`,
   fragmentShader:`
    uniform sampler2D sky;
    uniform sampler2D palette;
    varying vec2 sampleAt;
    ${displayShader}
    void main(){
      int index=int(texture2D(sky,sampleAt).r*255.+.5);
      gl_FragColor=vec4(displayRGB(texelFetch(palette,ivec2(index,1),0).rgb),1.);
    }`
  }))
  sky.renderOrder=-100
  sky.visible=sky.frustumCulled=false
  view.scene.add(sky)
  const faces=[],lines=[]
  for(const mode of [0,1,2,3,6,7]){
   const list=mode&2?lines:faces
   list[mode]=new T.ShaderMaterial({
    vertexShader,fragmentShader,uniforms,
    depthTest:!!(mode&1),depthWrite:!!(mode&1)&&mode!==3,
    side:T.DoubleSide,blending:T.CustomBlending,
    blendSrc:T.SrcAlphaFactor,blendDst:T.OneMinusSrcAlphaFactor,
    blendSrcAlpha:T.OneFactor,blendDstAlpha:T.OneMinusSrcAlphaFactor,
   })
  }
  const geo=this.geometry=new T.BufferGeometry()
  geo.boundingSphere=new T.Sphere()
  const mesh=this.mesh=new T.Mesh(geo,faces)
  const line=this.lines=new T.LineSegments(geo,lines)
  for(const object of [mesh,line]){
   object.frustumCulled=object.visible=false
   object.renderOrder=-50
   view.scene.add(object)
  }
 }

 colours(surface){
  if(this.bank===surface.bank&&this.pattern===surface.pattern)return
  this.bank=surface.bank
  this.pattern=surface.pattern
  const {data}=this.palette.image
  for(let i=0;i<256;i++){
   const tex=surface.textureRow[i],c=surface.background[i],k=4*i
   data[k]=tex>>>16
   data[k+1]=tex>>>8
   data[k+2]=tex
   data[k+3]=255
   data[1024+k]=c
   data[1024+k+1]=c>>>8
   data[1024+k+2]=c>>>16
   data[1024+k+3]=255
  }
  this.palette.needsUpdate=true
 }

 upload(){
  const stream=this.stream
  const g=this.geometry
  if(g.index?.array!==stream.indices){
   if(g.index)g.dispose()
   const attribute=(data,n,normalized=false)=>new T.BufferAttribute(data,n,normalized).setUsage(T.DynamicDrawUsage)
   g.setAttribute('devicePoint',attribute(stream.point,4))
   g.setAttribute('deviceUV',attribute(stream.uv,3))
   g.setAttribute('deviceInk',attribute(new Uint8Array(stream.diffuse.buffer),4,true))
   g.setIndex(attribute(stream.indices,1))
  }
  for(const data of [g.index,g.attributes.devicePoint,g.attributes.deviceUV,g.attributes.deviceInk]){
   data.clearUpdateRanges()
   data.addUpdateRange(0,data===g.index?stream.used:stream.count*data.itemSize)
   data.needsUpdate=true
  }
  g.groups.length=stream.groups
  for(let i=0;i<stream.groups;i++){
   const group=g.groups[i]=stream.ranges[i]
   group.materialIndex=group.mode
  }
 }

 draw(camera,surface){
  const {view:v,stream}=this
  const {renderer}=v
  this.colours(surface)
  if(stream.used)this.upload()
  this.size.set(surface.w,surface.h)
  const hide=[v.objects,v.floor,v.studs.group,v.pinGroup].filter(m=>m.visible)
  for(const m of hide)m.visible=false
  this.sky.visible=true
  this.mesh.visible=this.lines.visible=stream.used>0
  renderer.setOpaqueSort(displayOrder)
  try{renderer.render(v.scene,camera)}
  finally{
   renderer.setOpaqueSort(null)
   this.sky.visible=this.mesh.visible=this.lines.visible=false
   for(const m of hide)m.visible=true
  }
 }
}
