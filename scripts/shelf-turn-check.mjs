// After loading a Toy Box card or an exported file, turn the model
// three more times. Compare the CAD records after each edit.
import assert from 'node:assert/strict'
import {readFileSync,writeFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {install,lib,make,expand,world,walk,bounds,sub,spec,unit,startViewer} from '../src/data.js'
import {writeLca,installTemplates,sceneFromLca} from '../src/lca.js'
import {shelfPieces} from '../src/shelf.js'
import {restorePieces} from '../src/backup.js'
import {coverage} from '../src/coverage.js'
import {preparePart} from '../src/parts.js'
import {rotate} from '../src/connections.js'
import {allocateParts} from '../src/handles.js'
const data=stem=>JSON.parse(gunzipSync(readFileSync('public/art/'+stem+'.bin')))
install(data('library'))
const native=data('native')
installTemplates(native)
startViewer()
function record(n){
 const mesh=lib.meshes[n.shape]
 return [n.size,n.pos,n.rot?.some(Boolean)?n.rot:null,n.pivot,n.volumes,
  n.colors??(n.ownColors?mesh.colors:null),n.tex,n.kind,n.props]
}
const none=new Set()
function records(items){
 const masks=coverage(items)
 return items.map(b=>[...walk(preparePart(b,[0,0,0],masks.get(b)??none))])
}
let edits=0,parts=0,objects=0,renamed=0
function compare(label,shelf,file){
 const left=records(shelf),right=records(file)
 assert.equal(left.length,right.length,label)
 edits++
 for(const [i,a]of left.entries()){
  const b=right[i]
  assert.equal(a.length,b.length,label)
  parts++
  objects+=a.length
  for(const [j,n]of a.entries()){
   const m=b[j]
   if(n.shape!==m.shape){
    // The rotor and Flash 2 R can acquire a bracketed name in a
    // Windows file. All shape attributes must still agree byte for byte.
    assert.deepEqual(native.models[n.shape],native.models[m.shape],label)
    assert.ok(lib.meshes[m.shape].name.startsWith(lib.meshes[n.shape].name+'['),label)
    renamed++
   }
   const x=record(n),y=record(m)
   if(JSON.stringify(x)!==JSON.stringify(y))assert.deepEqual(x,y,label+' part '+i+' node '+j)
  }
 }
}

// These two assemblies have different D1 shapes for the same cupboard.
// A saved parent can also carry an editor name for a later LoadBrick.
for(const order of [false,true]){
 const group=[make('bricks/13020306_cupboardl'),make('models/6329-truck#12',[8,0,0])]
 if(order)group.reverse()
 const box=bounds(group)
 group[0].savedAssembly={id:1,flags:[4,16384,0,0,0],size:box.size.map(x=>Math.round(x*unit)),
  objectLabels:{1194:34},children:group.map(b=>({partKey:b.key,pos:b.pos.map(x=>Math.round(x*unit))}))}
 const local=restorePieces(JSON.parse(JSON.stringify(shelfPieces(group))))
 const parent=local[0].savedAssembly
 assert.deepEqual(parent.objectLabels,{1194:34})
 assert.deepEqual(parent.children.map(n=>n.partKey),local.map(b=>b.key))
 assert.equal(local[0].key,group[0].key)
 assert.notEqual(local[1].key,group[1].key)
 const level=part=>[...walk(spec(part.key).root)].find(n=>lib.shapeGroups[n.shape]===735).shape
 assert.equal(level(local[1]),level(group[0]))
}

const keys=Object.keys(lib.catalog).filter(key=>!/^(start$|world\/|myworlds\/)/.test(key))
const base=world('world/world_000')
for(const key of keys)for(let turn=0;turn<4;turn++){
 const raw=expand(make(key,[70,0,140],turn))
 allocateParts(base,raw)
 const offset=bounds(raw).min
 let a=restorePieces(JSON.parse(JSON.stringify(shelfPieces(raw)))).map(b=>({...b,pos:sub(b.pos,offset)}))
 let b=sceneFromLca(writeLca(raw,true,{lastImport:key})).model
 for(let i=0;i<4;i++){
  compare(key+' '+turn+' '+i,a,b)
  if(i<3){
   a=rotate(a)
   b=rotate(b)
  }
 }
}
assert.deepEqual({edits,parts,objects,renamed},{edits:8352,parts:26128,objects:214288,renamed:64})
console.log(edits,'model orientations after a shelf or file import,',parts,'parts,',objects,'matching CAD objects')
