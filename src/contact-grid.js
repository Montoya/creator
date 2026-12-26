// A Play scene can have several movers among thousands of stationary
// bodies. Use the X and Z intervals only to skip separated pairs. Each
// set bit represents an original position in either the piece list or
// the viewer's target list. Their ordering breaks ties between hits.
const columns=96
const cell=x=>Math.max(0,Math.min(columns-1,Math.floor(x/8)+32))

class Member{
 constructor(grid){
  this.grid=grid
  this.indices=[]
  this.left=1;this.right=0
  this.near=1;this.far=0
 }
 replace(axis,start,end,a,b){
  if(start===a&&end===b)return
  const data=this.grid[axis],size=this.grid.words
  for(const i of this.indices){
   const pos=i>>>5,mask=1<<(i&31)
   for(let k=start;k<=end;k++)data[k*size+pos]&=~mask
   for(let k=a;k<=b;k++)data[k*size+pos]|=mask
  }
 }
 move({min,max}){
  const left=cell(min.x),right=cell(max.x),near=cell(min.z),far=cell(max.z)
  this.replace('x',this.left,this.right,left,right)
  this.replace('z',this.near,this.far,near,far)
  this.left=left;this.right=right;this.near=near;this.far=far
 }
}

export class ContactGrid{
 constructor(pieces,targets){
  // Keep the two lists on separate word boundaries. One solid can
  // supply several target bodies or appear in just one of the lists.
  this.pieces=pieces
  this.targets=targets
  const split=this.split=(pieces.length+31)>>>5
  const words=this.words=split+((targets.length+31)>>>5)
  this.x=new Uint32Array(columns*words)
  this.z=new Uint32Array(columns*words)
  this.hits=[]
  const tracked=new Set()
  function add(body,i,grid){
   if(!tracked.has(body)){
    tracked.add(body)
    body.member=new Member(grid)
   }
   body.member.indices.push(i)
  }
  for(let i=0;i<pieces.length;i++)add(pieces[i].current,i,this)
  for(let i=0;i<targets.length;i++)add(targets[i].s.current,32*split+i,this)
  for(const body of tracked)body.member.move(body.bounds)
 }
 // OR neighbouring cells on each axis before intersecting the axes.
 // Visit the lowest surviving bit first, including the sign bit of a
 // full word. Only the caller performs the exact 3D contact test.
 collect({min,max},target){
  const {words,x,z,hits}=this
  const left=cell(min.x)*words,right=cell(max.x)*words
  const near=cell(min.z)*words,far=cell(max.z)*words
  const list=target?this.targets:this.pieces
  const first=target?this.split:0,end=target?words:this.split
  let count=0
  for(let i=first;i<end;i++){
   let a=0
   for(let p=left;p<=right;p+=words)a|=x[p+i]
   if(!a)continue
   let b=0
   for(let p=near;p<=far;p+=words)b|=z[p+i]
   for(let bits=a&b;bits;bits&=bits-1){
    const bit=31-Math.clz32(bits&-bits)
    hits[count++]=list[(i-first)*32+bit]
   }
  }
  hits.length=count
  return hits
 }
}
