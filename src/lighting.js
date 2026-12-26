import {clamp} from './data.js'
import {transform} from './driver.js'

// SS3DLEGO 414480–414b3d. Only WLD objects with attribute 23 use this
// routine. They carry a second colour table indexed by the SHP face ID.
// A directional source is constant over the face, so run this once on
// the CPU while emitting static geometry. Positions are in VRT axes.
export function lightFace(light,index,a,b,c,turn=0){
 const steps=light.span[index]
 if(!steps)return index
 const ux=a.x-b.x,uy=a.y-b.y,uz=a.z-b.z
 const vx=c.x-b.x,vy=c.y-b.y,vz=c.z-b.z
 const x=uy*vz-uz*vy,y=uz*vx-ux*vz,z=ux*vy-uy*vx
 const normal=Math.hypot(x,y,z)
 if(!normal)return index
 const [lx,ly,lz]=light.vector
 const distance=Math.hypot(lx,ly,lz)
 const along=x*lx+z*lz,across=z*lx-x*lz
 const dot=[along,across,-along,-across][turn&3]+y*ly
 const strength=Math.pow(light.brightness/distance,light.power)
 const level=light.ambient+dot*strength/(normal*distance)
 return index+Math.trunc(steps*(1-clamp(level,0,1))+.49)
}

// GRMIX 1001BFC8, 1001CA74, 1001FE50. The driver's true-colour path
// uses a normal at each face corner. Round the light's position before
// subtracting the view translation, as in the original float matrix.
const f=Math.fround
export class CornerLight{
 constructor(light){
  this.source=light.vector
  this.direction=[0,0,0]
  const scale=light.ambientByte*f(1/255)*f(1/255)
  this.ambient=light.ambientColour.map(v=>f(v*scale))
 }
 aim(view){
  const v=transform(view,...this.source,this.direction)
  for(let j=0;j<3;j++)v[j]=f(v[j]-view[12+j])
  const length=f(Math.sqrt(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]))
  for(let j=0;j<3;j++)v[j]=f(v[j]/length)
 }
 colour(m,n,ink){
  const a=n[0],b=n[1],c=-n[2]
  const x=m[0]*a+m[4]*b+m[8]*c
  const y=m[1]*a+m[5]*b+m[9]*c
  const z=m[2]*a+m[6]*b+m[10]*c
  const length=Math.sqrt(x*f(x)+y*f(y)+z*f(z))
  const v=this.direction
  const dot=length?Math.max(0,(v[0]*f(x)+v[1]*f(y)+v[2]*f(z))/length):0
  const red=ink&255,green=ink>>8&255,blue=ink>>16&255
  const s=this.ambient
  const r=Math.min(255,red*(s[2]+dot))
  const g=Math.min(255,f(f(green*s[1])+green*dot))
  const b2=Math.min(255,f(f(blue*s[0])+blue*dot))
  return (r|0)|(g<<8)|(b2<<16)
 }
}
