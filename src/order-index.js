// Bound possible occlusion using two angular intervals per object.
// If two boxes lie strictly on the same side of an eye plane, the
// 16-bit viewer comparisons on that plane are exactly comparisons of
// slopes. Test everything that crosses the eye or needs a signed shift.
function slope(bounds,axis,near,far,t,p){
 const lo=bounds[axis],hi=bounds[axis+1]
 t[p]=lo/(lo<0?near:far)
 t[p+1]=hi/(hi>0?near:far)
}

export class OrderIndex{
 constructor(){
  this.matches=[]
  this.capacity=0
 }
 allocate(n){
  const size=this.capacity=2**Math.ceil(Math.log2(n))
  this.leafAt=new Int32Array(size);this.location=new Int32Array(size)
  this.starts=new Int32Array(4*size)
  this.cells=new Float64Array(4*size)
  this.farX=new Int32Array(size)
  this.farYZ=new Int32Array(size)
  this.limits=new Int32Array(2*size)
  this.tree=new Float64Array(8*size)
  this.end=new Int32Array(4*size)
  this.ids=new Int32Array(size)
  this.prev=new Int32Array(size)
  this.next=new Int32Array(size)
  this.rank=new Float64Array(size)
  this.items=[]
  this.leaves=new Uint8Array(size)
 }
 build(list,depth){
  const n=this.n=list.length
  if(n>this.capacity)this.allocate(n)
  const {rank,items,prev,next,ids,cells}=this
  let x=0,y=0,z=0
  for(let i=0;i<n;i++){
   const a=items[i]=list[i],v=a.bounds
   a.done=false
   if(depth)a.flags|=4
   x+=v[0]+v[1];y+=v[2]+v[3];z+=v[4]+v[5]
   rank[i]=ids[i]=i
   next[i]=i+1
   prev[i]=i-1
  }
  next[n-1]=-1
  x/=n;y/=n;z/=n
  const axis=Math.abs(z)>=Math.max(Math.abs(x),Math.abs(y))?4:Math.abs(x)>=Math.abs(y)?0:2
  const side=(axis===0?x:axis===2?y:z)>0
  let nValid=0
  for(let i=0;i<n;i++){
   const v=list[i].bounds
   const near=side?v[axis]:-v[axis+1]
   // Closer() treats negative-to-zero as crossing the eye.
   // The comparison can then accept a box on either side.
   if(v[1]===0||v[3]===0||v[5]===0)continue
   if(near<=0||v[0]<-32767||v[1]>32767||v[2]<-32767||v[3]>32767||v[4]<-32767||v[5]>32767)continue
   const far=side?v[axis+1]:-v[axis]
   slope(v,(axis+2)%6,near,far,cells,4*i)
   slope(v,(axis+4)%6,near,far,cells,4*i+2)
   ids[i]=ids[nValid]
   ids[nValid++]=i
  }
  this.valid=nValid
  if(nValid<n/2){items.length=0;return false}
  this.nodes=0
  this.regular=nValid>=512&&this.buildBins()
  if(!this.regular)this.divide(0,nValid)
  // All three far endpoints of an indexed record are in [0,32767].
  // Keep Y and Z in one word in leaf order. Most candidates fail
  // here, before a lookup of the original item or its screen bounds.
  for(let j=0;j<n;j++){
   const i=ids[j]
   this.leaves[i]=j<nValid
   if(j>=nValid)continue
   const v=list[i].bounds
   this.farX[i]=Math.max(-v[0],v[1])
   this.farYZ[j]=Math.max(-v[2],v[3])<<16|Math.max(-v[4],v[5])
  }
  if(this.regular)for(let g=0;g<this.binCount;g++)this.updateLimit(g)
  return true
 }
 // A cell cannot occlude the current record when even its furthest
 // surviving endpoints fall short. Keep the same two signed lanes.
 updateLimit(g){
  const {end,farYZ}=this
  let y=0,z=0
  const stop=end[2*g+1]
  for(let j=end[2*g];j<stop;j++){
   const far=farYZ[j]
   y=Math.max(y,far&0x7fff0000)
   z=Math.max(z,far&0x7fff)
  }
  this.limits[g]=y|z
 }
 // A regular grid has very few occupied neighbours for a large build
 // with similarly sized bricks. Retain the tree for irregular scenery.
 // Assign each object only to its lower corner. Measure the largest
 // span in *integer cells* so shared boundaries cannot be rounded away.
 buildBins(){
  const {cells,valid,ids,leafAt,location,end,starts}=this
  let left=Infinity,top=Infinity,right=-Infinity,bottom=-Infinity
  let width=0,height=0
  for(let i=0;i<valid;i++){
   const p=4*ids[i]
   left=Math.min(left,cells[p]);right=Math.max(right,cells[p+1])
   top=Math.min(top,cells[p+2]);bottom=Math.max(bottom,cells[p+3])
   width=Math.max(width,cells[p+1]-cells[p])
   height=Math.max(height,cells[p+3]-cells[p+2])
  }
  const cols=Math.min(192,1+Math.floor(2*(right-left)/(width||1)))
  const rows=Math.min(192,1+Math.floor(2*(bottom-top)/(height||1)))
  if(cols*rows<256||cols*rows>this.capacity*2)return false
  const x=(cols-1)/(right-left||1),y=(rows-1)/(bottom-top||1)
  const count=this.binCount=cols*rows
  end.fill(0,0,2*count)
  let dx=0,dy=0
  for(let k=0;k<valid;k++){
   const i=ids[k],p=4*i
   const l=starts[p]=((cells[p]-left)*x)|0
   const r=starts[p+1]=((cells[p+1]-left)*x)|0
   const t=starts[p+2]=((cells[p+2]-top)*y)|0
   const b=starts[p+3]=((cells[p+3]-top)*y)|0
   dx=Math.max(dx,r-l)
   dy=Math.max(dy,b-t)
   const g=leafAt[i]=l+t*cols
   end[2*g+1]++
  }
  for(let k=0,p=0;k<2*count;k+=2){
   const size=end[k+1]
   end[k]=end[k+1]=p
   p+=size
  }
  // Use the tree's storage to scatter IDs. Place them back alongside
  // any unindexed records so both strategies share a leaf iterator.
  for(let k=0;k<valid;k++){
   const i=ids[k],p=4*i
   starts[p]=Math.max(0,starts[p]-dx)
   starts[p+2]=Math.max(0,starts[p+2]-dy)*cols
   starts[p+3]*=cols
   const j=location[i]=end[2*leafAt[i]+1]++
   this.tree[j]=i
  }
  for(let k=0;k<valid;k++)ids[k]=this.tree[k]
  this.width=cols
  return true
 }
 divide(from,to){
  const {cells,ids,tree,end}=this
  const index=this.nodes++
  let a=Infinity,b=-Infinity,c=Infinity,d=-Infinity
  for(let i=from;i<to;i++){
   const p=4*ids[i]
   a=Math.min(a,cells[p]);b=Math.max(b,cells[p+1])
   c=Math.min(c,cells[p+2]);d=Math.max(d,cells[p+3])
  }
  const k=index*4
  tree[k]=a;tree[k+1]=b;tree[k+2]=c;tree[k+3]=d
  if(to-from>10){
   const offset=b-a>=d-c?0:2
   const split=offset?c+d:a+b
   let j=from
   for(let i=from;i<to;i++){
    const id=ids[i],p=id*4+offset
    if(cells[p]+cells[p+1]<split){
     ids[i]=ids[j]
     ids[j++]=id
    }
   }
   if(Math.min(j-from,to-j)<(to-from)/8)j=from+((to-from)>>1)
   this.divide(from,j)
   this.divide(j,to)
   end[2*index]=-1
  }else{
   for(let j=from;j<to;j++){this.location[ids[j]]=j;this.leafAt[ids[j]]=index}
   end[2*index]=from
   end[2*index+1]=to
   return
  }
  end[2*index+1]=this.nodes
 }
 candidates(i,forward=false){
  const {cells,ids,tree,end,rank,matches,farX,farYZ}=this
  const box=this.items[i].bounds
  // If a candidate ends at or before the near face on any axis,
  // closer() cannot move it in front of this record. Keep the
  // undirected query available for validating the angular index.
  const x=forward?Math.max(box[0],-box[1]):-1
  const y=forward?Math.max(box[2],-box[3]):-1
  const z=forward?Math.max(box[4],-box[5]):-1
  // Subtract the minimum acceptable endpoints simultaneously.
  // Each difference fits in a signed halfword. A borrow from Z
  // into Y only occurs when Z has already failed the comparison.
  const minYZ=Math.max(0,y+1)<<16|Math.max(0,z+1)
  const p=i*4,l=cells[p],r=cells[p+1],t=cells[p+2],b=cells[p+3],v=rank[i]
  let n=0
  if(this.leaves[i]){
   if(this.regular){
    const {starts,width,limits}=this,l0=starts[p],r0=starts[p+1]
    for(let row=starts[p+2];row<=starts[p+3];row+=width){
     for(let k=row+l0;k<=row+r0;k++){
      if((limits[k]-minYZ)&0x80008000)continue
      const last=end[2*k+1]
      for(let j=end[2*k];j<last;j++){
       if((farYZ[j]-minYZ)&0x80008000)continue
       const id=ids[j],h=id*4
       if(x<farX[id]&&rank[id]>v&&l<=cells[h+1]&&r>=cells[h]&&t<=cells[h+3]&&b>=cells[h+2])matches[n++]=id
      }
     }
    }
   }else for(let k=0;k<this.nodes;){
    const q=4*k,from=end[k*2],to=end[k*2+1]
    if(l>tree[q+1]||r<tree[q]||t>tree[q+3]||b<tree[q+2]){
     k=from<0?to:k+1
     continue
    }
    k++
    if(from<0)continue
    for(let j=from;j<to;j++){
     if((farYZ[j]-minYZ)&0x80008000)continue
     const id=ids[j],h=id*4
     if(x<farX[id]&&rank[id]>v&&l<=cells[h+1]&&r>=cells[h]&&t<=cells[h+3]&&b>=cells[h+2])matches[n++]=id
    }
   }
   for(let j=this.valid;j<this.n;j++){
    const id=ids[j]
    if(rank[id]>v)matches[n++]=id
   }
  }else for(let id=this.next[i];id>=0;id=this.next[id])matches[n++]=id
  matches.length=n
  return matches
 }

 // The viewer moves dependencies to the front, preserving their relative
 // order. Give each such run a lower rank. Completed items behind that run
 // can still request depth tests, but can no longer change position.
 sort(list,depth,pair){
  if(!this.build(list,depth))return false
  const {rank,items,next,prev,n}=this
  let i=0,k=0,front=0
  const compare=(u,v)=>rank[u]-rank[v]
  while(i>=0){
   const a=items[i]
   if(!a.done){
    const matches=this.candidates(i,true)
    let count=0
    for(let j=0;j<matches.length;j++){
     const id=matches[j],b=items[id]
     if(a.flags&b.flags&4&&!((a.flags|b.flags)&8))continue
     const rel=pair(a,b)
     if(rel){
      b.rel=rel
      matches[count++]=id
     }
    }
    matches.length=count
    if(count>1)matches.sort(compare)
    let moved=-1
    for(let j=0;j<count;j++){
     const id=matches[j],b=items[id],rel=b.rel
     if(a.flags&b.flags&4&&!((a.flags|b.flags)&8))continue
     if((rel&2)||((rel&1)&&b.done)){a.flags|=4;b.flags|=4}
     if((rel&1)&&!b.done){
      next[prev[id]]=next[id]
      if(next[id]>=0)prev[next[id]]=prev[id]
      if(moved<0){moved=id;front-=n}
      rank[id]=front+j
      prev[id]=prev[i]
      if(prev[i]>=0)next[prev[i]]=id
      next[id]=i
      prev[i]=id
     }
    }
    a.done=true
    if(moved>=0){i=moved;continue}
   }
   list[k++]=a
   // No later comparison can consider a finished item. Remove it from
   // its cell or leaf in constant time. Rank still determines move order.
   if(this.leaves[i]){
    const {ids,end,location,leafAt}=this
    const last=--end[2*leafAt[i]+1],id=ids[last]
    this.farYZ[location[i]]=this.farYZ[last]
    ids[location[i]]=id
    location[id]=location[i]
    // An overestimate stays conservative. Limit the cost of removals
    // when an irregular cluster happens to land in a single cell.
    if(this.regular&&last-end[2*leafAt[i]]<=64)this.updateLimit(leafAt[i])
   }
   rank[i]=-Infinity
   i=next[i]
   if(i>=0)prev[i]=-1
  }
  items.length=0
  return true
 }
}
