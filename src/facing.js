// 4199E0 tests the first three directed edges against the eye. The native
// winding points into the solid. One plane per polygon keeps concave and
// non-planar faces together even when WebGL splits them into triangles.
export function writePlane(src,start,plane){
 const i=start*3
 const x=src[i],y=src[i+1],z=src[i+2]
 const a=src[i+3]-x,b=src[i+4]-y,c=src[i+5]-z
 const d=src[i+6]-x,e=src[i+7]-y,f=src[i+8]-z
 const nx=b*f-c*e,ny=c*d-a*f,nz=a*e-b*d
 plane[0]=nx
 plane[1]=ny
 plane[2]=nz
 plane[3]=x*nx+y*ny+z*nz
}
export function facingEye(values,start,eye){
 const i=start*4
 return values[i+3]>values[i]*eye.x+values[i+1]*eye.y+values[i+2]*eye.z
}

// 4158DC–415A9B. Flag 40h inherits the previous plane. Flag 20h
// stores its orientation. Flag 02h keeps both sides, as do lines.
export class FaceGroups{
 constructor(){
  this.rows=[]
  this.source=-1
  this.direction=0
 }
 begin(){
  this.source=-1
  this.direction=0
 }
 add(start,end,flags){
  const line=end-start<3
  if(!(flags&64)){
   this.source=line?-1:start
   this.direction=flags&32
  }
  const ref=line||flags&2?-1:this.source
  this.rows.push(start,end,ref,(flags&32)===this.direction?1:-1)
 }
}
const plane=new Float64Array(4)
export function updateFacing(geometry){
 const src=geometry.attributes.position.array
 const target=geometry.attributes.facing
 const data=target.array
 const rows=geometry.userData.faceGroups
 let last=-2
 for(let p=0;p<rows.length;p+=4){
  const ref=rows[p+2]
  if(ref!==last){
   if(ref<0){
    plane[0]=plane[1]=plane[2]=0
    plane[3]=1
   }else writePlane(src,ref,plane)
   last=ref
  }
  const sign=ref<0?1:rows[p+3]
  const x=plane[0]*sign,y=plane[1]*sign,z=plane[2]*sign,w=plane[3]*sign
  for(let i=rows[p]*4,end=rows[p+1]*4;i<end;i+=4){
   data[i]=x
   data[i+1]=y
   data[i+2]=z
   data[i+3]=w
  }
 }
 target.needsUpdate=true
}

// The InstancedMesh path for studs has separate width and height scales.
// Batch matrices for repeated bricks already include the camera transform.
export const facingShader=`
 attribute vec4 facing;
 bool facesCamera(){
   #ifdef VIEW_INSTANCES
   vec3 minusEye=instanceMatrix[3].xyz*mat3(instanceMatrix);
   #else
   vec3 minusEye=modelViewMatrix[3].xyz*normalMatrix;
   #ifdef USE_INSTANCING
   mat3 m=mat3(instanceMatrix);
   vec3 lengths=vec3(dot(m[0],m[0]),dot(m[1],m[1]),dot(m[2],m[2]));
   minusEye=((minusEye+instanceMatrix[3].xyz)*m)/lengths;
   #endif
   #endif
   return dot(minusEye,facing.xyz)+facing.w>0.;
 }`
