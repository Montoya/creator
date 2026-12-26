// The software driver projects in floating point. SS3D sorts its
// display lists separately in the original WLD integer coordinates.
import {rotationWords,rotatePoint} from './numeric.js'

// 419C40. On entry to a rotated parent the viewer transforms the eye
// back into the parent's axes. The intermediate point in 419860 has
// signed 16-bit components. Scale all three together for distant eyes.
export function childEye(record,eye,out,translation){
 const {rot,pos,pivot}=record
 for(let i=0;i<3;i++)out[i]=(translation?-translation[12+i]:eye[i])-pos[i]
 if(!rot||!(rot[0]|rot[1]|rot[2]))return
 let x=out[0]-pivot[0],y=out[1]-pivot[1],z=out[2]-pivot[2]
 let n=0,k=Math.max(Math.abs(x),Math.abs(y),Math.abs(z))
 while(k>0x4900){k>>=1;n++}
 x>>=n;y>>=n;z>>=n
 if(record.inverseFor!==rot){
  record.inverseFor=rot
  record.inverse=rotationWords([-rot[0],-rot[1],-rot[2]],true)
 }
 const m=record.inverse
 for(let i=0,j=0;i<3;i++,j+=3){
  const v=(m[j]*x+m[j+1]*y+m[j+2]*z+8192)>>14
  out[i]=pivot[i]+(v<<n)
 }
}

// 41ACC0 maps just four points with Apos. It constructs all the
// other corners from those rounded edges. Transforming a floating
// box and rounding its extremes can change the order of two pieces.
export function localBox(record){
 const {rot,node,pos,size,pivot}=record
 const box=[]
 if(!rot||!(node.flags?.[1]&128)||!(rot[0]|rot[1]|rot[2])){
  for(let i=0;i<3;i++)box.push(pos[i],pos[i]+size[i])
  return box
 }
 const m=rotationWords(rot)
 const base=rotatePoint(m,[-pivot[0],-pivot[1],-pivot[2]])
 for(let k=0;k<3;k++){
  const p=pos[k]+pivot[k]+base[k]
  box.push(p,p)
 }
 for(let i=0;i<3;i++){
  const point=[-pivot[0],-pivot[1],-pivot[2]]
  point[i]+=size[i]
  const edge=rotatePoint(m,point)
  for(let k=0;k<3;k++){
   const delta=edge[k]-base[k]
   box[2*k+(delta>0?1:0)]+=delta
  }
 }
 return box
}
