function rotatePoint([x,y,z],width){return [z,y,width-x]}
function rotatedBox(pos,size,width){
 return [[pos[2],pos[1],width-pos[0]-size[0]],[size[2],size[1],size[0]]]
}
export const turnChildren=(node,outer)=>node.shape==null&&(outer||!node.pivot||node.flags?.[0]&6)
// 10007420 turns a shape using the integer half-size on one axis
// and the rotation pivot on the other. In Build a single outer mesh
// supplies the rotation, so accumulate the difference in local space.
export function adjustPivot(m,node,turns){
 if(!turns||!node.pivot)return m
 let x=(node.size[0]>>1)-node.pivot[0],z=(node.size[2]>>1)-node.pivot[2]
 for(let i=0;i<turns;i++){
  m.elements[12]+=x
  m.elements[14]+=z
  ;[x,z]=[-z,x]
 }
 return m
}
// CAD rotates a part's box on the grid and the geometry about its own
// pivot. A quarter turn uses 16384 Superscape angle units.
export function yaw(node,width,body=false){
 // A few grid groups (e.g. plate 1444 on the kart) carry a slight
 // authored roll or pitch. Turn the local axes along with the box.
 // In the disc catalogue only one horizontal axis is tilted at a time.
 // 10007420 also turns the invisible orientation nodes. A zero angle
 // still has a pivot and is distinct from a group without attribute 3.
 // 10007420 descends through grouping records without a pivot.
 // Those records keep their box and the next level uses the CAD
 // body's extent, even where an intermediate origin is nonzero.
 if(!body&&!node.pivot){
  for(const c of node.children||[])yaw(c,width)
  return
 }
 if(body){
  const w=node.size[0]
  for(const c of node.children||[])yaw(c,w,!!(node.flags?.[0]&4))
  if(node.rot){
   const [x,y,z]=node.rot
   node.rot=[z,y,-x]
  }
  if(node.pivot)node.pivot=rotatePoint(node.pivot,w)
  // Only the terminal body goes through 100050E9. An assembly
  // rotates its children and retains its own authored volumes.
  if(node.volumes&&!(node.flags?.[0]&4))node.volumes=node.volumes.map(v=>{
   const out=[]
   for(const k of [0,6]){
    const [p,s]=rotatedBox(v.slice(k+3,k+6),v.slice(k,k+3),w)
    out.push(...s,...p)
   }
   return out
  })
  ;[node.pos,node.size]=rotatedBox(node.pos,node.size,width)
 }else{
  const pivot=node.pivot||node.size.map(v=>Math.trunc(v/2))
  const [x0,y0,z0]=node.pos
  // Positive web yaw is the inverse of the CAD quarter turn.
  node.pos=[z0+(node.size[2]>>1)-pivot[0],y0,width-x0-(node.size[0]>>1)-pivot[2]]
  node.pivot=pivot
  const [x,y,z]=node.rot||[0,0,0]
  node.rot=[x,((y+16384+32768)&65535)-32768,z]
 }
}

// Rotating a CAD body copies the current X/Z coordinates and extents
// into the second half of attribute 20. Its vertical data stays intact.
export function rememberVolume(v){
 for(const i of [0,2,3,5])v[i+6]=v[i]
 return v
}
