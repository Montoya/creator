// LEGO CAD stores a colour mask, a template colour and a current colour
// per part. Assemblies (4 and 6) pass ColBrick to each child. The lock bit
// on a child prevents changing that part, e.g. the trim on a finished kit.
import {lib,codes,walk,spec} from './data.js'

const cache=new WeakMap(), bodyColours=new WeakMap()
const quarter=n=>-((n.rot?.[1]||0)>>14)&3
const colIndex=byte=>(byte>>3)-2
// Every COL section resets the component mask (100062bc). Its
// first recognized colour is the base for faces from there onwards.
// 10005b80 only reads a current shade from private WLD property 1.
export function bodyColour(n){
 if(bodyColours.has(n))return bodyColours.get(n)
 let base,current,orientation=0,oriented=false
 const choices=new Set()
 for(const node of walk(n)){
  const shape=lib.meshes[node.shape]
  if(!shape)continue
  if(shape.spec!=null){
   oriented=true
   orientation=quarter(node)
   for(const m of shape.spec.matchAll(/COL:\s*\{([^}]+)\}/gi)){
    choices.clear()
    base=undefined
    for(const code of m[1].trim().split(/\s+/)){
     const c=codes.indexOf(code)
     if(c<0)continue
     base??=c;choices.add(c)
    }
   }
  }
  if(base==null||!shape.lit||!node.colors&&!node.ownColors)continue
  const colors=node.colors||shape.colors
  const width=shape.lightWidth??shape.colors.length
  const start=orientation*width
  for(let i=0;i<Math.min(colors.length,width);i++){
   if(colIndex(shape.lit[start+i])!==base)continue
   const c=colIndex(colors[i])
   if(c>=0&&c<21)current=c
   break
  }
 }
 const matched=choices.has(current)
 if(!matched&&!(n.flags?.[1]&1))current=base
 const details=n.children?.filter(c=>c.tex&&Object.values(c.tex).some(([v])=>(v&4095)>=21&&(v&4095)<=60)).map(c=>c.id)
 const part={id:n.id,details,base:base??-1,current:current??-1,orientation,oriented,choices,matched,locked:!!(n.flags?.[1]&1)}
 bodyColours.set(n,part)
 return part
}
export function colourProfile(root){
 if(cache.has(root))return cache.get(root)
 const parts=[],byPath=new Map(),bodies=new Map(),all=new Set()
 function visit(n,path){
  const flags=n.flags?.[0]&7
  if(flags===4||flags===6){
   // ColBrick(-1) walks each assembly separately (10005553). Keep
   // the last fixed child until a variable one succeeds. An assembly's
   // own CAD colour mask is zero, so its first successful result wins.
   let variable,fixed
   n.children?.forEach((child,i)=>{
    const candidate=visit(child,[...path,i])
    if(!candidate)return
    if((child.flags?.[0]&4)||candidate.choices.size!==1)variable??=candidate
    else fixed=candidate
   })
   return variable??fixed
  }
  if(path.length&&flags!==2)return
  const part=bodyColour(n)
  bodies.set(path.join('.'),part)
  if(part.locked||part.base<0)return
  for(const c of part.choices)all.add(c)
  parts.push(part)
  byPath.set(path.join('.'),part)
  return part
 }
 const primary=visit(root,[])
 const result={parts,byPath,bodies,allowed:[...all],primary}
 cache.set(root,result)
 return result
}

export function paintOf(b,part){
 if(!part||part.locked||b.color==null)return
 if(part.choices.has(b.color))return b.color
 // A second pass over a group may affect only a subset of its parts.
 return b.priorColours?.find(c=>part.choices.has(c))
}
export function defaultColour(b){
 const {root}=spec(b.key)
 const {primary}=colourProfile(root)
 if(primary)return paintOf(b,primary)??primary.current
 if(b.color!=null)return b.color
 for(const n of walk(root)){
  const col=(n.colors||lib.meshes[n.shape]?.colors)?.find(c=>c>=16&&c<184)
  if(col!=null)return colIndex(col)
 }
 return 0
}
// 1000BB40 rewrites all mapped faces while a stud is covered.
// Later link checks (1000BF20) restore only the directional rows,
// so side decals keep the visibility of the last turn or paint.
export function rememberSides(b,covered,changed){
 if(!covered?.size&&!b.sides)return b
 const sides=changed?new Set(b.sides):new Set()
 for(const part of colourProfile(spec(b.key).root).bodies.values()){
  if(changed&&!changed.has(part.id))continue
  for(const id of part.details||[]){
   if(covered?.has(id))sides.add(id)
   else sides.delete(id)
  }
 }
 if(sides.size)b.sides=[...sides]
 else delete b.sides
 return b
}
export function paintBrick(b,next,covered){
 const {parts}=colourProfile(spec(b.key).root)
 if(!parts.some(p=>p.choices.has(next)&&(paintOf(b,p)??p.current)!==next))return
 const result={...b,color:next}
 const prior=[]
 // Clear plastic suppresses a decal in-place. Its saved low bits
 // still describe the last opaque colour and direction (1000bba8).
 const decals={...b.decals},changed=new Set()
 for(const p of parts){
  if(p.choices.has(next)){
   const previous=paintOf(b,p)??p.current
   if(previous===next)continue
   changed.add(p.id)
   if(next<15)delete decals[p.id]
   else if(previous>=0&&previous<15)decals[p.id]=previous+21*b.rot
   continue
  }
  const c=paintOf(b,p)
  if(c!=null&&c!==p.current&&!prior.includes(c))prior.push(c)
 }
 if(Object.keys(decals).length)result.decals=decals
 else delete result.decals
 if(prior.length){
  // Keep the previous ordering when a component accepts several colours.
  result.priorColours=[b.color,...b.priorColours||[]].filter(c=>prior.includes(c))
 }else delete result.priorColours
 return rememberSides(result,covered,changed)
}

// GRMIX 1000B80D resolves private colours before the first SHP
// colour table. Some objects have a private copy equal to the default
// colours but different from table 1, so its presence matters.
export function displayIndex(mesh,node,id){
 const i=Math.max(0,id-1)
 if(node.colors)return node.colors[i]??node.colourTail?.[i-node.colors.length]??mesh.colors[i]??0
 if(!node.ownColors)return mesh.lit?.[i]??mesh.firstTable?.[i]??mesh.colors[i]??0
 return mesh.colors[i]??0
}

// SHP property 8 contains pre-lit colour lists. In mode 2 the game first
// copies a list, then changes only the matching group (10005c7c).
export function paletteIndex(mesh,node,id,paint,turn=0,part){
 const original=displayIndex(mesh,node,id)
 const width=mesh.lightWidth??mesh.colors.length
 if(!part||!node.colors&&!node.ownColors||id>width||id>(node.colors||mesh.colors).length)return original
 const q=(part.orientation-turn)&3
 const shade=mesh.lit?.[q*width+id-1]??(q===0?mesh.firstTable?.[id-1]:undefined)
 if(shade==null)return original
 return colIndex(shade)===part.base?16+8*(paint??part.current)+shade%8:shade
}

// CAD 1000bb40 selects directional decals from the table at 1001b858.
// The two non-directional rows stay on their original sheet. Transparent
// colours suppress the texture while preserving its index in a saved file.
// 1000BB40 first resets the old suppress flag. 1000BF20 then
// suppresses directional stud tiles on fully covered opaque tops.
// The other two rows contain side details, which stay visible.
export function studTexture(value,covered){
 if(!value||covered==null)return value
 const id=value&4095,flags=value&0xf000
 if(id>121||flags&&flags!==0x6000)return value
 if(id>=21&&id<61)return value
 return covered?id|0x6000:id
}
const directional=[1,101,81,61]
export function textureIndex(value,paint,turn=0,part,previous,hidden=false){
 if(!value)return 0
 const sprite=value&4095
 if(!part||sprite>121||!sprite)return value
 const colour=paint??part.current
 if(colour<0)return value
 if(colour>=15){
  if(previous!=null)value=textureIndex(value,previous%21,Math.floor(previous/21),part)
  return value|0x7000
 }
 const row=1+20*Math.floor((sprite-1)/20)
 const start=row===21||row===41?row:directional[(part.orientation-turn)&3]
 return start+colour+(hidden&&(row===21||row===41)?0x6000:0)
}
