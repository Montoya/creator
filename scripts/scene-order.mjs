import assert from 'node:assert/strict'

// Native group IDs come from the viewer allocator, which is separate
// from the catalogue. Map only newly allocated parents by tree location.
export function compareTree(scene,tree,ids=new Map(),base=[0,0,0]){
 assert.equal(scene.length,tree.length)
 for(const [i,e]of scene.entries()){
  const [id,flags,bounds,rotation,children]=tree[i]
  if(e.node.id==null){
   assert.equal(e.node.flags[0],flags)
   ids.set(e.node,id)
  }else assert.equal(e.node.id,id,'Play node '+id)
  assert.deepEqual([...e.size,...e.base.map((v,k)=>v-base[k])],bounds,'Play bounds '+id)
  if(e.joint||e.children&&e.actor)assert.deepEqual(e.pivot,rotation.slice(3),'pivot '+id)
  if(e.children)compareTree(e.children,children,ids,e.base)
 }
 return ids
}
