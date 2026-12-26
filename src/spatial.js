// Candidate search for stationary Build pieces. The final decision still
// belongs to the CAD stud masks or hulls. Each query restores catalogue
// order because it breaks ties in both Select and BuildIns.
import {dims,plate,spec,unit} from './data.js'

// A model can remain live in Undo long after its contact queries stop.
// Bound the cached rows independently of the native undo byte limit.
let indices=new WeakMap(),indexed=0
function extent(b,index){
 const low=b.pos.slice(),size=dims(b)
 const high=[low[0]+size[0],low[1]+size[1],low[2]+size[2]]
 return {b,index,low,high,key:b.key,rot:b.rot,seat:b.changes?.SEATED}
}
function tree(rows){
 const low=[Infinity,Infinity,Infinity],high=[-Infinity,-Infinity,-Infinity]
 for(const row of rows){
  for(let i=0;i<3;i++){
   low[i]=Math.min(low[i],row.low[i])
   high[i]=Math.max(high[i],row.high[i])
  }
 }
 if(rows.length<=8)return {low,high,rows}
 let axis=0
 for(let i=1;i<3;i++)if(high[i]-low[i]>high[axis]-low[axis])axis=i
 rows.sort((a,b)=>a.low[axis]+a.high[axis]-b.low[axis]-b.high[axis])
 const half=rows.length>>1
 return {low,high,left:tree(rows.slice(0,half)),right:tree(rows.slice(half))}
}
// Link uses the truncated height in plates. Allow candidates up to
// one plate apart so an unsnapped pin can reach the contact test.
// A cargo wall can lie one unit outside either object's WLD size.
const clearance=2/unit
function close(a,b){
 return a.low[0]<b.high[0]+clearance&&a.high[0]+clearance>b.low[0]&&
        a.low[2]<b.high[2]+clearance&&a.high[2]+clearance>b.low[2]&&
        a.low[1]-b.high[1]<plate&&b.low[1]-a.high[1]<plate
}
function query(node,box,hits){
 if(!close(node,box))return
 if(node.rows){
  for(const row of node.rows)if(close(row,box))hits.push(row)
 }else{
  query(node.left,box,hits);query(node.right,box,hits)
 }
}
function same(row,b){
 const p=b.pos
 return b===row.b&&b.rot===row.rot&&b.key===row.key&&b.changes?.SEATED===row.seat&&
  p[0]===row.low[0]&&p[1]===row.low[1]&&p[2]===row.low[2]
}

// A move usually replaces just one piece. Share unaffected branches
// with the previous version. Refitting the bounds up to the root does
// not change query order: results are sorted by input index.
function refit(node,rows){
 if(node.rows){
  for(const row of node.rows)if(rows[row.index]!==row)return tree(node.rows.map(r=>rows[r.index]))
  return node
 }
 const left=refit(node.left,rows),right=refit(node.right,rows)
 if(left===node.left&&right===node.right)return node
 const low=[],high=[]
 for(let i=0;i<3;i++){
  low[i]=Math.min(left.low[i],right.low[i])
  high[i]=Math.max(left.high[i],right.high[i])
 }
 return {low,high,left,right}
}

function geometry(items,base){
 const n=items.length
 if(base&&n===base.rows.length&&n>=192){
  let changed=base.changed
  const rows=base.rows.slice()
  for(let i=0;i<n;i++){
   if(same(rows[i],items[i]))continue
   // Repartition after many edits so long moves cannot cause an
   // unbounded degradation in the quality of the search tree.
   if(++changed>n/8)break
   rows[i]=extent(items[i],i)
  }
  if(changed<=n/8)return {rows,root:refit(base.root,rows),changed}
 }
 const rows=items.map(extent)
 return {rows,root:tree(rows.slice()),changed:0}
}

export function nearby(items,before){
 if(items.length<48)return ()=>items
 const previous=indices.get(items)
 if(previous&&previous.rows.length===items.length&&previous.rows.every((r,i)=>same(r,items[i])))return previous.find
 const index=geometry(items,previous||indices.get(before))
 const {root,rows}=index
 const region=(low,high)=>{
  const hits=[]
  query(root,{low,high},hits)
  if(hits.length>1)hits.sort((a,b)=>a.index-b.index)
  return hits.map(row=>row.b)
 }
 const find=b=>{
  if(b.link)return items
  const box=extent(b)
  return region(box.low,box.high)
 }
 find.region=region
 // A raised plate invalidates placement even outside the selected area.
 find.raised=rows.some(r=>Math.abs(r.low[1])>.004&&spec(r.key).hasPlate)
 if(indexed+items.length>32768){indices=new WeakMap();indexed=0}
 indexed+=items.length
 index.find=find
 indices.set(items,index)
 return find
}
