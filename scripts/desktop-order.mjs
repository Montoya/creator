// Read the game driver's sorted display records at the frame boundary.
// Only the local desktop reference runner installs this observer.
export function observeOrder(mode){
 const traffic=mode==='traffic'
 const pages=new Set(),index=new Map()
 let rescans=0,last=0
 window.observeCreatorDisplay=(storage,log,stamp,ms,eye)=>{
  if(!eye||ms<(traffic?172000:105000))return
  const h=new Uint16Array(storage.buffer)
  const output=log.display??={sizes:[],frames:[]}
  const group=[]
  const byOffset=new Map()
  const address=i=>(h[i]|h[i+1]<<16)>>>0
  const capture=(start,end,find)=>{
   for(let i=start;i<end;i++){
    if(h[i]!==24||h[i-1]!==0||h[i+11]!==8||h[i+12]<6||h[i+13]>512)continue
    const id=h[i+1]
    if(!id||id>=4096||h[i+10]>15)continue
    const home=i-1,offset=(home*2)&4095
    const next=address(i+4),prev=address(i+6)
    if(!next&&!prev)continue
    if(find)pages.add(home>>11)
    const rec={offset,page:home>>11,id,flags:h[i+10],next,prev,child:address(i+8)}
    group.push(rec)
    let opts=byOffset.get(offset)
    if(!opts)byOffset.set(offset,opts=[])
    opts.push(rec)
   }
  }
  const find=(pages.size<4||ms-last>(traffic?5000:26000))&&rescans<6
  if(find){
   last=ms;rescans++
   capture(1,h.length-14,true)
  }else for(const p of pages)capture(p*2048+1,p*2048+2048-14,false)
  // Neighbours link to one another. Following both links also
  // distinguishes equal offsets on different 4 KB guest pages.
  const link=(a,dir,back)=>{
   const n=a[dir]
   if(!n)return
   const targets=byOffset.get(n&4095)
   if(!targets)return
   let candidate
   for(const b of targets){
    if(!b[back]||(b[back]&4095)!==a.offset)continue
    if(index.has(b.page)&&index.get(b.page)!==(n>>>12))continue
    if(index.has(a.page)&&index.get(a.page)!==(b[back]>>>12))continue
    if(candidate)return
    candidate=b
   }
   return candidate
  }
  const code=a=>a.id+(a.flags<<12)
  const lists=[]
  for(const a of group){
   const b=link(a,'next','prev')
   if(!b)continue
   if(!index.has(a.page))index.set(a.page,b.prev>>>12)
   if(!index.has(b.page))index.set(b.page,a.next>>>12)
   a.after=b;b.before=a
  }
  for(const a of group){
   if(a.before||!a.after)continue
   const row=[],slots=[]
   let b=a,tail=a,relevant=false
   for(let j=0;j<256&&b;j++,b=b.after){
    if(traffic?b.id===789||b.id===2646||b.id===2660||b.id===2510||b.id===2555||b.id===2539
               :b.id===1201||b.id===1184||b.id===1216||b.id===1060)relevant=true
    tail=b
    row.push(code(b))
    if(traffic)slots.push({at:index.get(b.page)*4096+b.offset,id:b.id})
   }
   if(relevant){
    const saved=[+!a.prev,+!tail.next,row]
    // Also check construction order. The guest fills a contiguous
    // display buffer before sorting the links in the list. Keep only
    // object numbers in allocation order, independent of relocation.
    if(traffic&&slots.every(s=>Number.isFinite(s.at)))
     saved.push(slots.sort((a,b)=>a.at-b.at).map(s=>s.id))
    lists.push(saved)
   }
  }
  if(find)output.sizes.push([ms,pages.size,index.size,group.length,lists.length])
  if(lists.length)output.frames.push([stamp,eye,lists])
 }
}
