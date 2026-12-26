import assert from 'node:assert/strict'
import {walk,spec} from '../src/data.js'
import {viewHandle,parentSlot,handleAt} from '../src/handles.js'

// These IDs are those of the live viewer. Grouping creates temporary
// parents. Compare the geometry and member order of those groups
// even when their object handles are released on the next mode switch.
export function comparePlay(play,scene,tree){
 const source=b=>play.parts.originals.get(b.id)?.b??b
 const prefix='scene '+scene+' in Play '
 let visited=0
 const groups=new Map()
 function visit(entries,expected,base=[0,0,0]){
  assert.equal(entries.length,expected.length,prefix+'sibling count')
  for(const [i,n]of entries.entries()){
   const [id,flags,bounds,angle,children]=expected[i]
   const slot=n.viewerSlot??parentSlot(n.node)
   const actual=n.b?viewHandle(source(n.b)):slot!=null?handleAt(slot):null
   if(actual!=null)assert.equal(actual,id,prefix+'handle '+id)
   if(n.joint)assert.equal(flags&0x807,0x804,prefix+'hinge '+id)
   assert.deepEqual([...n.size,...n.base.map((v,k)=>v-base[k])],bounds,prefix+'bounds '+id)
   if(n.children)assert.deepEqual(n.pivot??[],angle.slice(3),prefix+'pivot '+id)
   if(n.children){
    groups.set(n.node,id)
    visit(n.children,children,n.base)
   }
   visited++
  }
 }
 visit(play.scene,tree)
 for(const actor of play.units){
  const loads=actor.runtime?.loads
  if(!loads||loads.vehicle.actor!==actor)continue
  const b=source(loads.base.b)
  const root=tree.find(e=>e[0]===viewHandle(b))
  assert(root,prefix+'chassis')
  for(const section of loads.sections){
   const index=[...walk(spec(b.key).root)].findIndex(n=>n.id===section.node.id)
   assert(index>=0)
   const id=viewHandle(b,index)
   const part=root[4].find(q=>q[0]===id)
   assert(part,prefix+'section '+id)
   assert.deepEqual([...section.size,...section.pos],part[2],prefix+'section bounds '+id)
   // The original plate remains at the end of each section.
   visit(section.mounted.children,part[4].slice(0,-1),section.mounted.base)
   visited++
  }
 }
 const known=new Map()
 function handle(row){
  const {node}=row.record
  if(groups.has(node))return groups.get(node)
  const b=source(row.mesh.userData.brick)
  if(!known.has(b))known.set(b,new Map([...walk(spec(b.key).root)].map((n,j)=>[n.id,viewHandle(b,j)])))
  const id=known.get(b).get(node.id)
  assert(id!=null,prefix+'draw handle '+node.id)
  return id
 }
 return {visited,handle}
}
