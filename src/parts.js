// CAD stores turned parts as an oriented object hierarchy. Play and
// native export must give SCL identical local positions, pivots and axes.
import {lib,unit,scale,sum,spec} from './data.js'
import {dress,settings} from './figures.js'
import {initializeAerial} from './system.js'
import {colourProfile,bodyColour,paintOf,paletteIndex,textureIndex,studTexture} from './colours.js'

import {yaw,rememberVolume} from './turn.js'
export {turnChildren,adjustPivot} from './turn.js'
// A turned Build query needs the same axes and collision extents as
// Play and Save, but must return the original members for link selection.
export function turnedTree(source,rot,changes){
 function copy(node){
  if(node.kind?.startsWith('minifig'))node=dress(node,changes)
  return {...node,original:node,children:node.children?.map(copy)}
 }
 const root=copy(source)
 root.pos=[0,0,0]
 for(let q=0;q<rot;q++)yaw(root,root.size[0],true)
 return root
}
export function preparePart(b,offset,covered){
 const meta=spec(b.key)
 const profile=colourProfile(meta.root)
 function copy(source,path=[],part,turn=b.rot){
  part??=profile.bodies.get(path.join('.'))
  if(part&&part.id===source.id){
   if(b.changes)part=bodyColour(source)
   if(b.shelfTurn&&!part.oriented)turn=(turn-b.shelfTurn)&3
  }
  const paint=paintOf(b,part)
  if(source.kind?.startsWith('minifig'))source=dress(source,b.changes)
  const n={...source}
  if(b.resumed!=null&&n.id===b.resumed)n.resumed=true
  if(b.consumed?.includes(n.id)&&n.flags){
   n.flags=n.flags.slice()
   n.flags[4]&=~1
  }
  if(b.hingeReset&&(n.flags?.[0]&0x807)===0x802){
   n.flags=n.flags.slice()
   n.flags[0]&=~0x800
  }
  delete n.meta
  if(n.volumes&&(b.turned||(!b.changes?.$figure&&(b.rot||part?.orientation)))){
   n.volumes=n.volumes.map(v=>rememberVolume(v.slice()))
  }
  if(n.children){
   // A moving child keeps its body's saved facing while the parent turns.
   const axis=part&&part.id!==n.id&&n.pivot
   const next=axis?(part.oriented&&b.shelfTurn||0):turn
   n.children=n.children.map((child,i)=>copy(child,[...path,i],part,next))
  }
  if(n.shape!=null&&(n.colors||n.ownColors)&&part){
   const mesh=lib.meshes[n.shape]
   if(mesh.colors)n.colors=(n.colors||mesh.colors).map((_,i)=>paletteIndex(mesh,n,i+1,paint,turn,part))
  }
  if(n.tex&&(covered||part)){
    const next={}
    for(const [face,uv] of Object.entries(n.tex)){
     const [id,...values]=uv
     next[face]=[studTexture(textureIndex(id,paint,turn,part,b.decals?.[part?.id],b.sides?.includes(n.id)),covered?.has(n.id)),...values]
    }
    n.tex=next
  }
  return n
 }
 const root=copy(meta.root)
 if(root.props)root.props={...root.props,...settings(b.changes),...b.playFields}
 if(root.kind==='aerial'&&b.changes)initializeAerial(root)
 if(root.kind==='hinge'&&b.propertiesRead)root.propertiesRead=true
 root.pos=[0,0,0]
 for(let q=0;q<b.rot;q++)yaw(root,root.size[0],true)
 root.pos=sum(root.pos,sum(scale(b.pos,unit).map(Math.round),offset))
 const flags=root.flags?.slice()||[0,0,0,0,0]
 if(!(flags[0]&6))flags[0]|=2
 root.flags=flags
 return root
}
