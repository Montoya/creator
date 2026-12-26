// Port of the integer calculations in LEGO CAD's RotBrick and MoveBy.
// The native functions work in absolute VRT units. Keep IDIV (toward
// zero) and the order of candidate positions used for contact tests.
const grid=[40,32,40]
const truncate=(n,step)=>n-n%step

// 10004ca0 chooses a grid intersection inside the selection and keeps
// that point fixed while turning toward -Z rotation in the X/Z plane.
export function rotationCentre(pos,size,heading){
 const half=(a,sign)=>{
  const side=size[a]
  const offset=(Math.trunc(side/40)&1)?sign*20:0
  return truncate(Math.trunc(side/2)+offset,40)
 }
 const x=pos[0]+half(0,heading<2?1:-1)
 let z=pos[2]+half(2,heading===1||heading===2?-1:1)
 if((Math.trunc(x/40)^Math.trunc(z/40))&1)z+=heading&1?-40:40
 return [x,pos[1],z]
}
export function quarterTurn(pos,size,heading){
 const [x,,z]=rotationCentre(pos,size,heading)
 return [x+z-pos[2]-size[2],pos[1],z-x+pos[0]]
}

// Checkers return 1 for a volume intersection, 2 for a stud mismatch,
// and 0 for a legal placement. Only a mismatch triggers the adjacent
// half-stud search (1000d727). A volume collision instead retreats along
// the requested displacement, then tries each axis independently.
export function moveBy(pos,heading,delta,check){
 const start=pos.map((v,i)=>truncate(v,grid[i]))
 const shift=delta.map((v,i)=>truncate(Math.trunc(v),grid[i]))
 if(((shift[0]/40)^(shift[2]/40))&1){
  const i=Math.abs(delta[2]-shift[2])>Math.abs(delta[0]-shift[0])?2:0
  shift[i]+=delta[i]>shift[i]?40:-40
 }
 const target=start.map((v,i)=>v+shift[i])
 const hit=check(target)
 if(!hit)return target
 if(hit===2){
  const step=heading&1?-40:40
  for(let u=-1;u<=1;u++)for(let v=-1;v<=1;v++){
   if(u===0&&v===0)continue
   const p=[target[0]+u*step,target[1],target[2]+v*step]
   if(!check(p))return p
  }
 }
 const strides=shift.map((v,i)=>v/grid[i])
 const length=Math.max(...strides.map(Math.abs))
 for(let j=1;j<Math.min(10,length);j++){
  const p=target.map((v,i)=>v-Math.trunc(j*strides[i]/length)*grid[i])
  if(!check(p))return p
 }
 const p=[...start]
 for(let i=0;i<3;i++){
  if(!strides[i])continue
  for(let j=Math.min(length,10);j>=0;j--){
   p[i]=start[i]+Math.trunc(j*strides[i]/length)*grid[i]
   if(!check(p)){
    if(!strides.slice(i+1).some(Boolean))return p
    break
   }
  }
 }
 return start
}
