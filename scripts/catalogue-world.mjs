// A test build containing the entire placeable catalogue. For Windows
// reference runs, split the same pieces into ten worlds about the size
// of the disc scenes. Keep all members of a model together.
import {lib,world,make,expand,dims,isWorld,spec} from '../src/data.js'

export const displaySets=10,displayCount=displaySets*4
export const displayBase='world/world_000'
const categories=[['bricks'],['action'],['minifig'],['models','mymodels'],['transport'],['scenery']]
const shape=(key,rot)=>{
 const [x,h,z]=dims(make(key,[0,0,0],rot))
 return {key,rot,w:Math.ceil(x),d:Math.ceil(z),h}
}

function partitions(keys,turn){
 const bins=Array.from({length:displaySets},()=>({weight:0,parts:[]}))
 const sorted=keys.map(key=>({key,weight:spec(key).parts.length}))
 sorted.sort((a,b)=>b.weight-a.weight)
 for(const {key,weight} of sorted){
  const bin=bins.reduce((a,b)=>a.weight<=b.weight?a:b)
  bin.parts.push(shape(key,(bin.parts.length+turn)&3))
  bin.weight+=weight
 }
 return bins
}

export function catalogueDisplay(index){
 const keys=Object.keys(lib.catalog).filter(k=>!isWorld(k))
 const items=world(displayBase),entries=[]
 let z=index==null?6:109
 const width=index==null?275:104
 function place(list,margin){
  list.sort((a,b)=>a.h-b.h||a.d-b.d)
  const rows=[]
  for(const o of list){
   let row=rows.at(-1)
   if(!row||row.width+margin+o.w>width){
    row={width:0,d:0,parts:[]}
    rows.push(row)
   }
   o.x=row.width+(row.parts.length?margin:0)
   row.width=o.x+o.w
   row.d=Math.max(row.d,o.d)
   row.parts.push(o)
  }
  for(const row of rows){
   const start=75-Math.floor(row.width/2)
   for(const o of row.parts){
    const src=make(o.key,[start+o.x,0,z+Math.floor((row.d-o.d)/2)],o.rot)
    const group=expand(src)
    entries.push({key:o.key,rot:o.rot,start:items.length,length:group.length})
    items.push(...group)
   }
   z+=row.d+margin
  }
  z+=5
 }
 if(index==null){
  for(const [i,set] of categories.entries())
   place(keys.filter(k=>set.includes(k.split('/')[0])).map(k=>shape(k,0)),[2,3,3,4,4,4][i])
 }else place(partitions(keys,Math.floor(index/displaySets))[index%displaySets].parts,2)
 return {entries,items}
}
