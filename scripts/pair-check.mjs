// Repeat the opening-world Ctrl selections against Select, RotBrick,
// the live CAD surface lists and both directions of LegoUndo.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,startViewer,world,walk,spec,origin,memberOrder} from '../src/data.js'
import {move} from '../src/connections.js'
import {Editor} from '../src/editor.js'
import {selectModes} from '../src/commands.js'
import {coverage} from '../src/coverage.js'
import {routeTargets} from '../src/guides.js'
import {preparePart} from '../src/parts.js'

const unpack=name=>gunzipSync(readFileSync(name)).toString()
install(JSON.parse(unpack('public/art/library.bin')))
startViewer()
const id=b=>spec(b.key).root.id
let steps=0,bodies=0,decals=0,contacts=0
const check=assert.deepEqual
for(const line of unpack('analysis/cad/pairs.json.gz').trim().split('\n')){
 const ed=new Editor({sync(){}},{play(){},pair(){}},{async store(){}})
 ed.model=world()
 ed.mode=selectModes[5]
 const handles=new Map()
 for(const [op,root,picks,members,surfaces,texture]of JSON.parse(line)){
  steps++
  const index=new Map()
  for(const b of ed.editable)for(const node of walk(spec(b.key).root))index.set(node.id,[b,node])
  if(op[0]==='select'){
   const [b,n]=index.get(op[1])
   ed.mode=selectModes[op[3]??5]
   ed.select(b,op[2],n)
  }else if(op[0]==='turn')ed.turn()
  else if(op[0]==='move')ed.finishMotion(move(ed.selected,ed.rest,[0,op[1],0]),42)
  else ed.travel(op[0]==='undo',false,steps*500)
  const selected=ed.selected
  check(selected.map(id),[...new Set(picks.map(handle=>id(index.get(handle)[0])))],'selection '+steps)
  check(memberOrder(selected).map(id),members,'order '+steps)
  const targets=routeTargets(selected,ed.model).map(id)
  if(root===2266)check(targets,selected[0].pos[1]===3.2?[2266]:[])
  else check(targets,members.length===31?[1088]:members.length===14?[2266]:[2266,1088])
  // The isolated harness issues descending synthetic handles.
  // The viewer instead fills free VRT slots and reuses them after
  // dropping an empty parent. A surviving parent must keep its ID.
  const parent=ed.assembly.source(selected[0].id)
  if(root===992)assert.equal(parent.id,root)
  else if(root!==2266){
   if(!handles.has(root)){
    assert.equal(root,4095-handles.size)
    handles.set(root,parent.objectName)
   }
   assert.equal(parent.objectName,handles.get(root))
  }
  const masks=coverage(ed.model,(b,body,hidden,rows,part)=>{
   const oid=body.node.id
   assert.ok(surfaces[oid],'Unrecognised CAD body '+oid)
   const [hide,overlays,box]=surfaces[oid]
   const label=steps+' '+oid
   check(+hidden,hide,'hidden '+label)
   check([...body.size,part.x,part.y,part.z],box,'bounds '+label)
   const current=rows.map(r=>[r.id,r.x,r.z,r.right-r.x,r.back-r.z])
   check(current,overlays.map(([handle,,, ...rest])=>[handle,...rest]),'overlay '+label)
   contacts+=rows.length
   bodies++
  })
  for(const b of ed.editable){
   const tree=preparePart(b,origin,masks.get(b)??new Set())
   for(const node of walk(tree)){
    if(!node.tex)continue
    for(const [face,[code]]of Object.entries(node.tex)){
     check(code,texture[node.id]?.[face],'decal '+steps+' '+node.id+' '+face)
     decals++
    }
   }
  }
 }
 check([...handles.values()],handles.size===4?[5,789,790,5]:[5,789,5,790,5])
}
assert.equal(steps,96)
console.log('Vehicle pairs',steps,'states,',bodies,'bodies,',contacts,'contacts and',decals,'texture indices matched')
