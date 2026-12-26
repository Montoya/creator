// Record the engine's own timing counters in the isolated BoxedWine
// reference tests. No clock, seed, script or player input is changed.
// The browser port and the Windows installation never load this file.
export function traceFrameTime(mode){
 const traffic=mode==='traffic'
 const landing=mode==='landing'||traffic
 const fragments=mode==='fragments'||landing,impact=mode==='impact'||fragments
 const flight=mode==='opening'||mode==='flight',lenses=mode==='cabinet'||impact||mode==='console'||mode==='order'||mode==='flight'||mode==='driver'||mode==='pick'||mode==='steering'||mode==='analog'||mode==='navigation'
 const log={viewer:[],frames:[],seed:[],checks:[],draws:[],reads:[],spacing:[],flights:[]}
 const read=performance.now.bind(performance)
 const origin=read()
 const now=()=>Math.round(read()-origin)
 const heap=()=>window.Module?.HEAPU32
 let frame=-1,dice=-1,clock=-1,tries=0,stamp=0,previous=0
 // 0x59d980..0x59d9b0 contain ten samples, the frame duration,
 // and the start/end of the optional frame rate display.
 function viewerTiming(h,i){
  const start=h[i]
  if(start<2000||!h[i+9]||h[i+10]>3000||h[i-24]>>>16!==256)return false
  if(!h[i+4]||!h[i+5]||h[i+4]===start&&h[i+9]===start)return false
  let related=0
  for(let j=1;j<10;j++)if(Math.abs(start-h[i+j])<3000)related++
  return related>=7
 }
 // Match SS3DLEGO's 55-slot game script generator initialised by
 // 0x48c548. The index and the first word follow the startup draw.
 function seeded(h,i){
  const seed=h[i]
  if(seed===0||(seed&7)||(seed&0x3ffff)>8*(320*23+31))return false
  if((seed>>>26)>59||((seed>>>18)&255)>59||h[i+55]!==1)return false
  let v=seed
  for(let j=1;j<55;j++){
   v=Math.imul(v,0x87f58c9)+1
   v^=v<<((v&7)+1)
   v^=v>>((v&7)+1)
   if(j>1&&h[i+j]!==v>>>0)return false
  }
  return h[i+1]===(seed+h[i+32])>>>0
 }
 const generators=new Map(),counter=new Map(),tables=new Map()
 // SS3DLEGO.EXE pages have fixed offsets in the 4 KB guest pages
 // backing the emulator's typed array. Check only the three fields.
 function locate(){
  const h=heap()
  if(!h)return
  tries++
  const t=now()
  for(let base=0;base+1024<=h.length;base+=1024){
   const s=base+0x428/4,r=base+0x980/4,c=base+0x5b0/4
   if(!generators.has(s)&&seeded(h,s)){
    generators.set(s,h[s])
    log.seed.push([t,h[s]])
   }
   if(frame<0&&!tables.has(r)&&viewerTiming(h,r)){
    tables.set(r,[h[r],0])
   }
   if(clock<0&&frame>=0&&!counter.has(c)&&h[c]>=1000&&h[c]<t+10000&&Math.abs(h[c+1]-h[frame])<2000){
    counter.set(c,[h[c],h[c+1],0])
   }
  }
  log.checks.push(['find',t,now()-t,tries,tables.size,generators.size,counter.size])
 }
 // Sample the two guest clocks on each call into the emulator's
 // monotonic timer. The return value always comes from the real clock.
 // Vdist at 0042B387 reads the last position in the active console.
 // Track changes during a monitor switch separately from the timers.
 // These observations are output checks and are never replayed.
 let lens=-1,seekCounter=0
 const read32=(h,word)=>h[word]>>>16|h[word+1]<<16
 function findLens(h){
  if(lens>=0||!lenses||frame<0||now()<85000)return
  for(let i=0xae0/4;i<h.length-64;i+=1024){
   const rx=h[i]&65535,ry=h[i]>>>16
   if(!(rx>=235&&rx<=239&&ry>=175&&ry<=178||rx>=302&&rx<=305&&ry>=224&&ry<=228))continue
   const x=read32(h,i+13),z=read32(h,i+15)
   if(Math.abs(x-2006000)<150&&Math.abs(z-2005000)<600){
    lens=i
    log.eyes=[]
    return
   }
  }
 }
 function checkLens(h,current,active,pc){
  const i=lens,rx=h[i]&65535,ry=h[i]>>>16
  const x=read32(h,i+13),y=read32(h,i+14),z=read32(h,i+15)
  const a=log.eyes.at(-1)
  if(mode==='cabinet'||mode==='analog'||mode==='navigation'){
   const rot=h[i+20],pitch=h[i+19]>>16,yaw=rot<<16>>16
   if(!a||a[0]!==current||a[5]!==x||a[6]!==y||a[7]!==z||a[9]!==pitch||a[10]!==yaw)
    log.eyes.push([current,!!active,point(pc),rx,ry,x,y,z,h[frame+10],pitch,yaw,rot>>16])
   return
  }
  if(a&&a[0]===current&&a[1]===!!active&&a[3]===rx&&a[4]===ry&&a[5]===x&&a[6]===y&&a[7]===z)return
  log.eyes.push([current,!!active,point(pc),rx,ry,x,y,z,h[frame+10]])
 }
 // TriggerPickedObject (0047fb00) reads the handle at 0059d958.
 // Keep these observations in the QA folder, outside the replay.
 const driver=mode==='driver',spring=mode==='spring'
 if(impact||mode==='pick'||mode==='chain'||mode==='shots'||spring||driver)log.picks=[]
 // Inspect the secondary trigger on the lifted chain or the truck
 // driver's body. Match handles and dimensions. Rendering can
 // temporarily change the high status bits on these records.
 // Observe the viewer's own last PickConsoleSurface result at
 // 00504510 in the same guest. Search at the record's page offset
 // only while the pointer is held over one of the selected parts.
 let cursorAt=driver?148500:spring?179000:190000
 const cursorWords=new Map()
 function cursorSurface(h,current,t){
  if(!cursorWords.size&&t>=cursorAt){
   cursorAt=t+300
   for(let i=0x510/4;i<h.length-32;i+=1024){
    const value=h[i]&65535
    if(driver?value!==2292&&value!==2281:spring?value!==851&&value!==848:value!==892&&value!==866)continue
    cursorWords.set(i,{n:cursorWords.size})
   }
  }
  for(const [i,r]of cursorWords){
   const v=h[i]
   if(r.v===v)continue
   r.v=v
   ;(log.surfaces??=[]).push([Math.round(t),current,r.n,v&65535,v>>16])
  }
 }
 // During InputDispatch the native viewer stores six-byte commands
 // at 0053ED20. Look up the first slot on each candidate page.
 let nextQueue=driver?148000:spring?180300:194900
 const untilQueue=driver?161000:spring?243000:210000
 const fields=new Map()
 function observeQueue(h,t){
  if(t<nextQueue||t>untilQueue)return
  const words=new Uint16Array(h.buffer)
  if(fields.size===0||t>=scanAt){
   scanAt=t+350
   for(let page=0;page+2048<=words.length;page+=2048){
    const start=page+0xd20/2
    for(let i=start;i<start+12;i+=3){
     if(words[i+1]!==0x4600||words[i]!==0x32&&(words[i]&0xfff0)!==0x110)continue
     if(!fields.has(i))fields.set(i,{n:fields.size,off:i%2048})
    }
   }
  }
  nextQueue=t+(fields.size?4:90)
  for(const [i,row]of fields){
   const op=words[i],id=words[i+2],time=h[frame]
   if(row.op===op&&row.id===id&&row.time===time)continue
   Object.assign(row,{op,id,time})
   ;(log.commands??=[]).push([Math.round(t),time,row.n,2*row.off,op,id])
  }
 }
 let scanAt=0
 // GRMIX retains the last pixel and hit depth (10054004..08).
 // Compare a cursor pass with a queued button at the very same pixel.
 const depths=new Map()
 let nextDepth=driver?146500:spring?179000:191800
 function observeDepth(h,t){
  if(t>untilQueue||t<nextDepth)return
  const f=new Float32Array(h.buffer)
  if(!depths.size){
   const word=driver?425+361*65536:spring?321+326*65536:317+410*65536
   for(let i=1;i<h.length-1024;i+=1024){
    if(h[i]!==word)continue
    depths.set(i,{n:depths.size})
   }
   if(!depths.size)nextDepth=t+120
  }
  for(const [i,r]of depths){
   const d=f[i+1],xy=h[i]
   if(r.d===d&&r.xy===xy)continue
   r.d=d;r.xy=xy
   ;(log.hitDepth??=[]).push([Math.round(t),h[frame],r.n,xy&65535,xy>>>16,d])
  }
 }
 const links=[]
 let nextCheck=driver?100000:170000
 if(mode==='chain'||driver)log.triggers=[]
 function observeLinks(h,current,t){
  cursorSurface(h,current,t)
  observeQueue(h,t)
  observeDepth(h,t)
  if(!links.length&&t>nextCheck){
   nextCheck=t+4100
   // Imported records can begin at odd addresses. Search for
   // 00 00 44 00 (the live WLD header) and check its size words.
   const bytes=new Uint8Array(h.buffer),u=new DataView(h.buffer)
   for(let p=bytes.indexOf(68,2);p!==-1&&p+70<bytes.length;p=bytes.indexOf(68,p+1)){
    if(bytes[p+1]||bytes[p-1]||bytes[p-2])continue
    const i=p+4,id=u.getUint16(i,true)
    const matches=(w,h,d)=>u.getInt32(i+20,true)===w&&u.getInt32(i+24,true)===h&&u.getInt32(i+28,true)===d
    if(driver){
     if(!(id===2281&&matches(160,128,80)||id===2292&&matches(39,79,104)))continue
    }else{
     if(!(id===866&&matches(33,168,40)||id===892&&matches(122,66,40)))continue
    }
    links.push({i,id,u,value:-1})
   }
   log.checks.push(['links',Math.round(t),links.map(({i,u,id})=>[id,u.getUint16(i+54,true),u.getUint16(i+58,true),i&1])])
  }
  for(let j=0;j<links.length;j++){
   const link=links[j]
   if(link.u.buffer!==h.buffer)link.u=new DataView(h.buffer)
   const value=link.u.getUint16(link.i+60,true)
   if(value===link.value||link.u.getUint16(link.i,true)!==link.id)continue
   log.triggers.push([Math.round(t),current,link.id,value,h[frame-10]&65535,j])
   link.value=value
  }
 }
 // The 913 startup delay (00402) and the 794 figure tag identify
 // SS3D's counter table (0055DBE0). Observe the three driving counters
 // for button and key tests. These values never enter a replay.
 let driving=0,findDriving=0
 if(mode==='steering')log.steering=[]
 function observeSteering(h,current,ms){
  if(!driving){
   if(ms<80000||ms<findDriving)return
   findDriving=ms+650
   const matches=[]
   for(let i=0xbe0/4;i<h.length-32;i+=1024)
    if(h[i+1]===350&&(h[i+20]===794||h[i+20]===0)&&Math.abs(h[i+11]|0)<25&&Math.abs(h[i+12]|0)<25)matches.push(i)
   if(matches.length!==1)return
   driving=matches[0]
  }
  const a=h[driving+10]|0,b=h[driving+11]|0,c=h[driving+12]|0
  const last=log.steering.at(-1)
  if(!last||a!==last[2]||b!==last[3]||c!==last[4])log.steering.push([Math.round(ms),current,a,b,c])
 }
 // VIS.DEV 10003976. Locate the loaded mouse configuration by its
 // two unique words from S3D_DFLT.CFG. Record the device input and its
 // six signed outputs alongside the engine clock for manual comparison.
 let mouse=0,findMouse=0
 if(mode==='analog'||mode==='navigation')log.analog=[]
 function observeAnalog(h,current,ms){
  if(!mouse){
   if(ms<78000||ms<findMouse)return
   findMouse=ms+600
   const matches=[]
   for(let i=0xab8/4;i<h.length-340;i+=1024){
    if(h[i]===0x342402e5&&h[i+1]===0x34a6bc10&&(h[i+2]&65535)===0)matches.push(i)
   }
   if(matches.length!==1)return
   mouse=matches[0]
  }
  const pos=h[mouse+0x508/4],flags=h[mouse+0x50c/4]&7
  const x=pos<<16>>16,y=pos>>16
  const a=h[mouse+5],b=h[mouse+6],c=h[mouse+7]
  const last=log.analog.at(-1)
  if(last&&last[1]===current&&last[2]===x&&last[3]===y&&last[4]===flags&&last[5]===a&&last[6]===b&&last[7]===c)return
  log.analog.push([Math.round(ms),current,x,y,flags,a,b,c,h[mouse+14],h[mouse+15]&65535])
 }
 let priorPC=0
 const slots=new Map()
 const point=n=>{
  if(!n)return 0
  if(!slots.has(n)){
   // Record byte distances to the nearest observed opcodes. A
   // script's relative calls can be recovered from instructions.json
   // even if the interpreter relocated its code between runs.
   let left=0,right=Infinity
   for(const p of slots.keys()){
    if(n>p&&p>left)left=p
    if(n<p&&p<right)right=p
   }
   const dist=[]
   if(n-left<10240)dist.push([slots.get(left),n-left])
   if(right-n<10240)dist.push([slots.get(right),n-right])
   log.spacing.push(dist)
   slots.set(n,slots.size+1)
  }
  return slots.get(n)
 }
 // 936 has two fixed durations and a three-word Home point. The
 // original SCL variable table supplies the byte offsets. Keep all
 // matching copies until a running script identifies itself by moving.
 // None of these output fields are inputs to the browser simulation.
 const orbits=[]
 let nextOrbit=73000
 if(mode==='navigation')log.navigation=[]
 function observeNavigation(h,current,t){
  const data=new DataView(h.buffer)
  // A construction import can relocate 936's live locals. Look
  // once more after the shelf closes in the targetrange trial.
  if(t>=nextOrbit&&(!orbits.length||t<99000||t>=167000&&t<169000)){
   nextOrbit=t+6500
   const u=new Uint8Array(h.buffer)
   for(let p=u.indexOf(16,255);p!==-1&&p+144<u.length;p=u.indexOf(16,p+1)){
    if(u[p+1]!==39||data.getInt32(p,true)!==10000||data.getInt32(p+4,true)!==500)continue
    const b=p-255
    if(data.getInt32(b+229,true)===1000&&data.getInt32(b+243,true)===2006019&&
       data.getInt32(b+251,true)===2014019&&!orbits.some(o=>o.b===b))
      orbits.push({b,last:null})
   }
   log.checks.push(['navigation',Math.round(t),orbits.length])
  }
  for(let i=0;i<orbits.length;i++){
   const o=orbits[i],b=o.b
   if(data.getInt32(b+255,true)!==10000)continue
   const v=[157,161,165,193,233,263,267,271].map(k=>data.getInt32(b+k,true))
   for(const k of [289,303,307,343,355,359])v.push(data.getFloat32(b+k,true))
   if(o.last&&v.every((x,j)=>Object.is(x,o.last[j])))continue
   log.navigation.push([Math.round(t),current,i,...v])
   o.last=v
  }
 }
 // Inspect the original driver's projected detail levels during an orbit.
 // Take only the face headers and projected corners for the two glass doors.
 let lastGlass=-1
 function glassFrame(h,ms){
  const eye=log.eyes?.at(-1)
  if(log.glass?.length||!eye||ms<180000||ms-lastGlass<1200||Math.abs(eye[10]-8192)>2)return
  lastGlass=ms
  const a=new Uint16Array(h.buffer)
  const shots=[]
  const dv=new DataView(h.buffer)
  for(let k=2;k<a.length-15;k++){
   const id=a[k]
   if(id<2512||id>2518||a[k-2]||a[k-1]!==24||a[k+10]!==8||a[k+11]<6||a[k+12]>120)continue
   const size=a[k+11],count=a[k+12]
   let p=k+13
   const faces=[]
   for(let i=0;i<count;i++){
    const n=a[p+2]&32767
    if(n<1||n>160||p+3+10*n>k+10+size/2||p+3+10*n>=a.length)break
    const coords=[]
    for(let j=p+3;j<p+3+10*n;j+=10)
     coords.push([a[j]<<16>>16,a[j+1]<<16>>16,dv.getFloat32(2*j+4,true)])
    faces.push([a[p],a[p+1]&255,a[p+1]>>8,coords])
    p+=3+n*10
   }
   if(faces.length)shots.push([id,a[k+9],count,faces])
  }
  ;(log.glass??=[]).push([ms,eye,shots])
 }
 function monitorTime(){
  const t=read()
  if(frame>=0){
   const h=heap(),current=h[frame],rng=step(h),active=h[frame+177]&65535
   if(log.steering)observeSteering(h,current,t-origin)
   if(log.analog)observeAnalog(h,current,t-origin)
   if(log.triggers)observeLinks(h,current,t-origin)
   if(spring){
    cursorSurface(h,current,t-origin)
    observeQueue(h,t-origin)
    observeDepth(h,t-origin)
   }
   if(log.picks){
    const handle=h[frame-10]&65535
    if(log.picks.at(-1)?.[2]!==handle)log.picks.push([Math.round(t-origin),current,handle])
   }
   if(stamp!==current){
    // A stationary fragment can remain in the table for one update.
    // Sample at the viewer boundary even if several guest steps run
    // between two JavaScript timer callbacks.
    if(mode==='cabinet')glassFrame(h,t-origin)
    if(landing)observeShots(h)
    if(log.navigation)observeNavigation(h,current,t-origin)
    if((mode==='order'||traffic)&&lens>=0)window.observeCreatorDisplay(h,log,stamp,t-origin,log.eyes.at(-1)?.slice(3,8))
    stamp=current
    log.frames.push([Math.round(t-origin),...h.slice(frame,frame+13),rng])
   }
   if(dice>=0&&rng!==log.draws.at(-1)?.[1])log.draws.push([Math.round(t-origin),rng,current])
   const pc=active?h[frame-4]:0
   // Each script opcode is bookmarked by 0042224D. Only label the
   // observed instruction sites. The replay needs their relative
   // order, never any addresses or object values from the guest.
   if(clock>=0&&active&&pc!==priorPC){
    log.reads.push([current,rng,h[clock+1],point(pc)])
   }
   if(clock>=0&&previous!==h[clock]){
    previous=h[clock]
    log.viewer.push([Math.round(t-origin),previous,h[clock+1],current,rng,point(priorPC),point(pc)])
   }
   if(lens>=0)checkLens(h,current,active,pc)
   priorPC=pc
  }
  return t
 }
 Object.defineProperty(performance,'now',{value:monitorTime})
 const step=h=>dice<0?-1:h[dice+55]
 // Optional diagnostics on the opening world's first collisions only.
 // Read the 32-byte LEGOCAD records bound to WLD 1126's spin wrappers.
 // These are output checks, never inputs to playback.
 const launches=new Map()
 let found=false,checked=0,lastCheck=-1,place=0
 function checkFlight(h){
  if(!flight||clock<0||dice<0||h[frame]===lastCheck)return
  lastCheck=h[frame]
  if(++checked%6)return
  const ms=h[clock]
  if(!found){
   for(let i=0;i<h.length-48;i++){
    if(h[i]>>>16!==1399||h[i+8]>>>16!==1564||h[i+16]>>>16!==1565)continue
    if(ms<h[i+1]||ms-h[i+1]>6000||h[i+1]!==h[i+9])continue
    if(Math.abs(h[i+5]-2000000)>65536||Math.abs(h[i+7]-2000000)>65536)continue
    found=true;place=i;break
   }
  }
  if(!found)return
  for(let j=0;j<50;j++){
   const i=place+8*j,oid=h[i]&65535,spin=h[i]>>>16
   if(oid<1||oid>4095||spin<1300||spin>1600||!h[i+1]||ms+50<h[i+1])break
   if(Math.abs(h[i+5]-2000000)>65536||Math.abs(h[i+7]-2000000)>65536)break
   if(launches.has(oid))continue
   launches.set(oid,true)
   log.flights.push([ms,oid,spin,...Array.from(h.slice(i+1,i+8),n=>n|0)])
  }
 }
 // After the first shot, look for a stock Destructa part and its
 // 1126 wrapper in the 32-byte flight table. A second launch can
 // reuse the same storage. Record changes including the first bounce.
 let table,cycle=-1,nextScan=0
 const seen=new Map()
 // LEGOCAD 10002310 grows a table of 32-byte records in groups
 // of 20. A strike can relocate the table even during one frame.
 // Resolve each 4 KiB guest page separately, by offset and contents.
 // Duplicate observations are fine. Only the host checks these values.
 let state=-1,priorAddress,capacity=0,tracked=0
 const pages=new Map()
 function fragmentTable(h,ms,valid){
  if(state<0){
   if(ms<nextScan)return
   nextScan=ms+40
   for(let i=0xbe4/4;i<h.length-44;i+=1024){
    const n=h[i+1],size=h[i+2]
    // 50 limits the number of spinning parents, not the number
    // of pieces. A close hit on the Target can eject more than 50.
    if(!n||size<n||size>32700||size%20||!h[i]||(h[i]&3))continue
    if(h[i+(0xc8c-0xbe4)/4]!==1||!h[i+(0xc58-0xbe4)/4])continue
    state=i
    break
   }
   if(state<0)return
  }
  const address=h[state],n=h[state+1],size=h[state+2]
  if(!n)return
  if(size>32700||size%20||n>size){state=-1;return}
  if(address!==priorAddress||capacity!==size||!tracked){
   log.checks.push(['flight list',ms,n,size])
   pages.clear()
   capacity=size
   priorAddress=address
  }
  tracked=n
  for(let k=0;k<n;){
   const ptr=address+k*32,offset=(ptr&4095)>>>2
   const room=Math.min(n-k,(1024-offset)>>3)
   if(room<1){k++;continue}
   const page=ptr>>>12
   let index=pages.get(page)
   if(index==null||!valid(index+offset)){
    let best=0
    index=null
    for(let i=offset;i<h.length-8*room;i+=1024){
     if(!valid(i))continue
     let count=1
     while(count<room&&valid(i+8*count))count++
     if(count>best){best=count;index=i-offset}
     if(count===room)break
    }
    if(index==null){state=-1;return}
    pages.set(page,index)
    log.checks.push(['flight page',ms,k,room,best])
   }
   for(let a=0;a<room;a++){
    const i=index+offset+a*8
    if(valid(i))recordArc(h,i,ms)
   }
   k+=room
  }
 }
 function recordArc(h,i,ms){
  const id=h[i]&65535,wrap=h[i]>>>16
  if(seen.get(id)===h[i+1])return
  seen.set(id,h[i+1])
  log.flights.push([ms,id,wrap,...Array.from(h.slice(i+1,i+8),n=>n|0)])
 }
 function observeShots(h){
  if(clock<0||dice<0||h[frame]===cycle)return
  cycle=h[frame]
  const ms=h[clock]
  if(impact&&log.draws.length<(fragments?1:2))return
  const valid=i=>{
   const id=h[i]&65535,wrap=h[i]>>>16
   // Stock 1126 has 50 objects. Three shells in the salvo test use
   // the first wrappers. A Target impact can also eject the bricks.
   const spinner=impact?(wrap===id||wrap===4||wrap>=1025&&wrap<=1566):[1399,1564,1565,1566].includes(wrap)
   return id>0&&id<4096&&spinner&&
    h[i+1]&&ms>=h[i+1]&&ms-h[i+1]<11000&&
    Math.abs(h[i+5]-2000000)<32768&&Math.abs(h[i+7]-2000000)<32768
  }
  if(fragments)return fragmentTable(h,ms,valid)
  if(table==null){
   if(ms<nextScan)return
   nextScan=ms+280
   for(let i=0;i<h.length-32;i++){
    if(h[i]>>>16!==1399||!valid(i))continue
    const id=h[i]&65535
    if(id===1582||id===1597||impact&&id===2744||valid(i+8)){table=i;break}
   }
  }
  if(table==null)return
  for(let k=0;k<(impact?50:4);k++){
   const i=table+k*8
   if(!valid(i))break
   recordArc(h,i,ms)
  }
 }
 function observe(){
  const h=heap()
  if(!h)return
  if(frame<0){
   for(const [i,v]of tables){
    const diff=h[i]-v[0]
    if(diff===0)continue
    v[0]=h[i]
    if(diff<5||diff>3000||!viewerTiming(h,i))continue
    if(++v[1]<3)continue
    frame=i
    log.checks.push(['frame',now(),...h.slice(i,i+13),h[i-24]>>>16])
    break
   }
  }
  if(dice<0)for(const [i,seed]of generators){
   if(h[i+55]>1&&h[i+55]<55&&h[i]===seed){
    dice=i
    log.checks.push(['dice',now(),seed])
    break
   }
  }

  if(clock<0)for(const [i,state]of counter){
   const delta=h[i]-state[0]
   if(!delta)continue
   const valid=delta>0&&delta<10000&&delta===h[i+1]-state[1]&&Math.abs(h[i+1]-h[frame])<2000
   state[0]=h[i];state[1]=h[i+1]
   if(!valid){state[2]=0;continue}
   if(++state[2]<3)continue
   clock=i
   log.checks.push(['clock',now(),h[i],h[i+1]])
   break
  }
  monitorTime()
  if(lenses&&lens<0&&++seekCounter%130===0)findLens(h)
  checkFlight(h)
  if(!landing&&(impact||mode==='shots'))observeShots(h)
 }
 function seek(){
  if(!heap()||now()<60000)return
  if(frame<0||!generators.size||clock<0)locate()
  if(tries>=(mode==='navigation'?280:120)||frame>=0&&generators.size&&clock>=0)clearInterval(finding)
 }
 const finding=setInterval(seek,800)
 setInterval(observe,4)
 window.readCreatorTime=()=>log
}
