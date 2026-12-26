// HiLite(3) uses the component volumes in Build. In Play each moving
// assembly projects a horizontal section as it turns. The scaled GL
// view uses a depth map of the same polygons.
import * as T from 'three'
import {unit,origin} from './data.js'
import {caster} from './cad-shadow.js'
import {prepareSelection,projectSelection} from './shadow-casters.js'
const resolution=512

export const shadowShader=`
uniform sampler2D shadowDepth;
uniform vec4 shadowBounds;
float castShade(vec3 at){
 if(shadowBounds.z==0.)return 1.;
 vec2 uv=(at.xz-shadowBounds.xy)*shadowBounds.zw;
 if(any(lessThan(uv,vec2(0.)))||any(greaterThanEqual(uv,vec2(1.))))return 1.;
 float d=texture2D(shadowDepth,uv).r;
 return d<1. && at.y<d*2048.-.002?.5:1.;
}`

export class Shadows {
 constructor(renderer){
  this.renderer=renderer
  this.volumes=[]
  this.omit=new Set()
  this.rect=new T.Vector4(0,0,0,0)
  this.uniforms={shadowBounds:{value:this.rect},shadowDepth:{value:null}}
  this.camera=new T.Camera()
  this.material=new T.ShaderMaterial({
   side:T.DoubleSide,colorWrite:false,
   uniforms:{shadowBounds:this.uniforms.shadowBounds},
   vertexShader:`
    uniform vec4 shadowBounds;
    void main(){
     vec2 uv=(position.xz-shadowBounds.xy)*shadowBounds.zw;
     gl_Position=vec4(uv*2.-1.,position.y/1024.-1.,1.);
    }`,
   fragmentShader:'void main(){gl_FragColor=vec4(0.);}'
  })
  this.geom=new T.BufferGeometry()
  this.mesh=new T.Mesh(this.geom,this.material)
  this.mesh.frustumCulled=false
  this.start()
 }
 start(){
  this.rect.set(0,0,0,0)
  this.x=this.z=Infinity
  this.right=this.far=-Infinity
  this.n=this.volumes.length=0
  this.omit.clear()
  this.carried=null
 }
 reserve(n){
  if(this.coords?.count>=n*4)return
  const capacity=Math.max(32,2*n)
  const xyz=new Float32Array(capacity*12)
  if(this.coords){
   xyz.set(this.coords.array)
   this.geom.dispose()
  }
  this.coords=new T.BufferAttribute(xyz,3).setUsage(T.DynamicDrawUsage)
  const index=[]
  for(let j=0;j<capacity*4;j+=4)index.push(j,j+1,j+2,j,j+2,j+3)
  this.geom.setAttribute('position',this.coords)
  this.geom.setIndex(index)
 }
 selection(items){
  const selection=prepareSelection(items,this.carried)
  this.start()
  this.carried=selection
  for(const b of items)this.omit.add(b.id)
  this.volumes=projectSelection(selection)
  this.n=this.volumes.length
  this.draw()
 }
 play(profiles){
  this.start()
  for(const {actor,body,ids,faces}of profiles){
   // RemoveShadowCaster disables its footprints, but leaves their
   // object IDs in the list that 10015250 checks for receivers.
   // The truck's loose bricks can still pass under a helicopter.
   for(const id of ids)this.omit.add(id)
   if(actor.destroyed)continue
   for(const corners of faces){
    const points=corners.map(p=>actor.runtime.absolutePoint(body.id,p))
    this.volumes.push(caster(points,body))
   }
  }
  this.n=this.volumes.length
  this.draw()
 }
 draw(){
  if(!this.useMap||!this.n||this.renderer.getContext().isContextLost())return
  this.reserve(this.n)
  let index=0
  for(const {corners}of this.volumes)for(const p of corners){
   const x=(p[0]-origin[0])/unit,y=(p[1]-origin[1])/unit,z=(p[2]-origin[2])/unit
   this.coords.setXYZ(index++,x,Math.max(.003,y),z)
   this.x=Math.min(this.x,x);this.z=Math.min(this.z,z)
   this.right=Math.max(this.right,x);this.far=Math.max(this.far,z)
  }
  if(!this.target){
   const depth=new T.DepthTexture(resolution,resolution,T.UnsignedIntType)
   this.target=new T.WebGLRenderTarget(resolution,resolution,{depthTexture:depth,generateMipmaps:false})
   this.uniforms.shadowDepth.value=depth
  }
  const span=Math.max(this.right-this.x,this.far-this.z)
  const u=2**Math.ceil(Math.log2(Math.max(span,1)))
  const limit=1/(u+2*u/resolution)
  this.rect.set(this.x-u/resolution,this.z-u/resolution,limit,limit)
  this.geom.setDrawRange(0,this.n*6)
  this.coords.clearUpdateRanges()
  this.coords.addUpdateRange(0,this.n*12)
  this.coords.needsUpdate=true
  const r=this.renderer,previous=r.getRenderTarget()
  r.setRenderTarget(this.target)
  try{r.render(this.mesh,this.camera)}
  finally{r.setRenderTarget(previous)}
 }
}
