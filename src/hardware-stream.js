// GRMIX 100011B0 and 10001950. Retain transformed vertices and draw
// order. Adjacent faces can share a WebGL draw even when their original
// texture handles or vertex colours differ.
import {halfInk} from './cad-shadow.js'
import {textureLight} from './texture-mapper.js'

const f=Math.fround
function grow(Ctor,current,length){
 const data=new Ctor(length)
 if(current)data.set(current)
 return data
}

export class HardwareStream{
 constructor(lib){
  this.near=lib.display.near
  this.intensity=lib.lightLevels.map((_,i)=>textureLight(lib.lightLevels,i).intensity)
  this.tiles=new Map(Object.entries(lib.sprites).map(([key,tile])=>[tile,Number(key)]))
  this.ranges=[]
  this.capacity=0
  this.reset()
 }

 reset(){
  this.count=this.used=this.groups=0
  this.mode=-1
 }

 reserve(total){
  if(this.capacity>=total)return
  let n=this.capacity||1024
  while(n<total)n*=2
  this.capacity=n
  this.point=grow(Float32Array,this.point,4*n)
  this.diffuse=grow(Uint32Array,this.diffuse,n)
  this.uv=grow(Float32Array,this.uv,3*n)
  this.indices=grow(Uint32Array,this.indices,3*n)
 }

 // The transformed/lit layout is x, y, device z, rhw, ARGB, specular
 // (zero for the Creator world), u, v. The last UV component selects
 // the local SPR tile and is constant throughout a primitive.
 primitive(ring,count,ink,smooth,sprite,test){
  if(!count||((smooth?ring[0][5]:ink)>>>24)===255)return
  const start=this.count
  this.reserve(start+Math.max(count,2))
  const {point,uv,diffuse,indices}=this
  let end=start
  for(let k=0;k<count;k++){
   const p=ring[k]
   const x=p[0],y=p[1]
   const a=4*end,b=3*end
   if(end>start&&point[a-4]===x&&point[a-3]===y)continue
   const z=f(p[2]??this.near),colour=smooth?p[5]:ink
   point[a]=x
   point[a+1]=y
   point[a+2]=1-this.near/z
   point[a+3]=1/z
   diffuse[end]=((255-(colour>>>24))<<24)|((colour&255)<<16)|(colour&0xff00)|((colour>>>16)&255)
   uv[b]=p[3]??0
   uv[b+1]=p[4]??0
   uv[b+2]=sprite
   end++
  }
  const a=4*start
  if(end-start>1&&point[a]===point[end*4-4]&&point[a+1]===point[end*4-3])end--
  const n=end-start
  if(n===1){
   point.copyWithin(a+4,a,a+4)
   uv.copyWithin(3*end,3*start,3*end)
   diffuse[end++]=diffuse[start]
  }else if(n===2&&point[a+1]>point[a+5]){
   for(let i=a;i<a+4;i++){
    const temp=point[i]
    point[i]=point[i+4]
    point[i+4]=temp
   }
   for(let i=start*3;i<end*3-3;i++){
    const temp=uv[i]
    uv[i]=uv[i+3]
    uv[i+3]=temp
   }
   const temp=diffuse[start]
   diffuse[start]=diffuse[start+1]
   diffuse[start+1]=temp
  }

  const mode=(test?1:0)|(n<=2?2:0)|(n===1?4:0)
  if(mode!==this.mode){
   this.mode=mode
   const group=this.ranges[this.groups++]??={}
   group.mode=mode
   group.start=this.used
  }
  if(n<=2){
   indices[this.used++]=start
   indices[this.used++]=start+1
  }else for(let i=end-1;i>start+1;i--){
   indices[this.used++]=start
   indices[this.used++]=i
   indices[this.used++]=i-1
  }
  const group=this.ranges[this.groups-1]
  group.count=this.used-group.start
  this.count=end
 }

 paint(surface,entry,buffer,pass){
  const {commands,palette}=surface
  for(let i=entry.from;i<entry.to;i++){
   const {face,ring,count,shade,dark,shadows}=commands[i]
   if(pass>=0&&(face.flags&32)!==pass)continue
   const test=!(face.flags&4)&&(face.depth||buffer===surface.depth)
   let ink=palette[shade],sprite=0
   if(face.tile){
    sprite=this.tiles.get(face.tile)
    const light=face.texLight?this.intensity[shade]:255
    ink=light*0x010101
   }
   this.primitive(ring,count,dark?halfInk(ink):ink,!!face.normals,sprite,test)
   if(shadows)for(const poly of shadows)this.primitive(poly,poly.length,poly.length<3?0:0x80000000,false,0,test)
  }
 }
}
