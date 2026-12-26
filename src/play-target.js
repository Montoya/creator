// LEGOCAD MeasureStructure (1000C060) follows the original stud
// connections, then asks the viewer for eight absolute positions per
// selected type-2 body. The collision hull can omit a hat, tool or rotor
// and its broad-phase padding also changes the target point.
import {origin,unit} from './data.js'
import {rotatePoint,rotationWords} from './numeric.js'

// ApplyBlast transfers the child, with its current articulation, to a
// spinning parent. The position is absolute again after that parent
// goes back to the pool. In-flight fragments still have CAD records.
export function movingPath(chain,pose,root){
 const f=pose?.debris
 if(!f)return chain
 const {child,parent}=f.frame
 const path=chain.slice(0,chain.indexOf(root))
 path.push(child)
 if(parent&&f.mesh.visible)path.push(parent)
 return path
}

// Apos rounds at every parent pivot. Matrix multiplication with a
// single rounding step at the top gives a different box in motion.
export function absolutePoint(path,p,rotations){
 for(const r of path){
  if(r.rot&&(r.rot[0]|r.rot[1]|r.rot[2])){
   let matrix=rotations.get(r)
   if(!matrix)rotations.set(r,matrix=rotationWords(r.rot))
   for(let i=0;i<3;i++)p[i]-=r.pivot[i]
   p=rotatePoint(matrix,p)
   for(let i=0;i<3;i++)p[i]+=r.pivot[i]
  }
  for(let i=0;i<3;i++)p[i]+=r.pos[i]
 }
 return p
}
function includeBody(path,min,max,rotations){
 const dims=path[0].size
 for(let k=0;k<8;k++){
  const p=absolutePoint(path,[k&1?dims[0]:0,k&2?dims[1]:0,k&4?dims[2]:0],rotations)
  for(let i=0;i<3;i++){
   min[i]=Math.min(min[i],p[i])
   max[i]=Math.max(max[i],p[i])
  }
 }
}

export function playStructureBox(play,pose,node){
 const map=play.structures
 map.display.update()
 const entry=map.entries.get(pose)
 if(!entry)return
 const first=entry.owners.get(node)??entry.records.find(r=>r.node.id===node?.id)??entry.members[0]
 if(!first)return
 const min=[Infinity,Infinity,Infinity],max=[-Infinity,-Infinity,-Infinity]
 const rotations=new Map()
 for(const part of map.connected(first,5)){
  if(part.chain)includeBody(movingPath(part.chain,part.pose,part.entry.root.chain[0]),min,max,rotations)
 }
 if(!Number.isFinite(min[0]))return
 return {min:min.map((v,i)=>(v-origin[i])/unit),size:max.map((v,i)=>(v-min[i])/unit)}
}
