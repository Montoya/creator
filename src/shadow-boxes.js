export function shadowBounds(points){
 const a=points[0].slice(),b=a.slice()
 for(let i=1;i<points.length;i++)for(let j=0;j<3;j++){
  const k=points[i][j]
  if(a[j]>k)a[j]=k
  if(b[j]<k)b[j]=k
 }
 return [...a,...b]
}

// LEGOCAD 10016600 compares the extents of the four bottom points.
// A tilted body has a different height at each end. Keep those values
// in the polygon, even as the merge splits or extends its X/Z edges.
const sides=[[0,3],null,[0,1],[1,2],null,[2,3]]
function limit(profile,index,value){
 const axis=index%3,[i,j]=sides[index]
 profile.box[index]=value
 profile.corners[i][axis]=profile.corners[j][axis]=value
}
function split(all,high,low,axis){
 const a=high.box,b=low.box
 const end=axis+3
 for(const edge of [axis,end]){
  if(edge===axis?b[axis]>=a[axis]:b[end]<=a[end])continue
  const part={box:b.slice(),corners:low.corners.map(p=>p.slice())}
  limit(part,edge===axis?end:axis,a[edge])
  limit(low,edge,a[edge])
  all.push(part)
 }
}

function covers(a,b){
 return a[0]<=b[0]&&a[3]>=b[3]&&a[2]<=b[2]&&a[5]>=b[5]
}

function subsume(a,b,layers){
 if(layers&&b[4]>a[4]){
  b[1]=a[4]
  return false
 }
 if(a[1]!==a[4])a[1]=b[1]===b[4]?a[4]:b[1]
 return true
}

function intersect(a,b){
 return a[0]<b[3]&&a[3]>b[0]&&a[2]<b[5]&&a[5]>b[2]
}

function merge(all,layers){
 let changed=false
 for(let i=0,end=all.length-1;i<end;i++){
  const a=all[i]?.box
  if(!a)continue
  for(let j=i+1,until=all.length;j<until;j++){
   const b=all[j]?.box
   if(!b||(!layers&&a[4]!==b[4]))continue
   if(a[0]>b[3]||a[3]<b[0]||a[2]>b[5]||a[5]<b[2])continue
   if(covers(a,b)){
    if(!subsume(a,b,layers))continue
   }else if(covers(b,a)){
    if(!subsume(b,a,layers))continue
    all[i]=null
    changed=true
    break
   }else if(!layers&&b[0]<=a[0]&&b[3]>=a[3]){
    limit(all[i],2,Math.min(a[2],b[2]))
    limit(all[i],5,Math.max(a[5],b[5]))
    split(all,all[i],all[j],0)
   }else if(!layers&&b[2]<=a[2]&&b[5]>=a[5]){
    limit(all[i],0,Math.min(a[0],b[0]))
    limit(all[i],3,Math.max(a[3],b[3]))
    split(all,all[i],all[j],2)
   }else{
    if(!intersect(a,b))continue
    const reverse=layers&&a[4]<=b[4]
    const hi=all[reverse?j:i],lo=all[reverse?i:j]
    if(layers&&hi.box[1]!==hi.box[4]&&hi.box[1]>=lo.box[4])continue
    split(all,hi,lo,0)
    split(all,hi,lo,2)
    if(reverse){
     all[i]=null
     changed=true
     break
    }
   }
   all[j]=null
   changed=true
  }
 }
 return changed
}

export function mergeProfiles(all,stacked=true){
 for(const layers of [false,true]){
  if(layers&&!stacked)break
  while(merge(all,layers)){}
 }
 const result=all.filter(Boolean)
 for(const {box:a} of result){
  if(a[1]!==a[4]&&!result.some(({box:b})=>a!==b&&a[1]>=b[4]&&intersect(a,b)))a[4]=a[1]
 }
 return result
}

// ProjectShadowFaces extends the column down to -10 only at display time.
export function shadowBoxes(boxes,stacked=true){
 const rows=boxes.map(([x,y,z,w,h,d])=>({
  box:[x,y,z,x+w,y,z+d],corners:[[x,y,z],[x+w,y,z],[x+w,y,z+d],[x,y,z+d]]
 }))
 const result=mergeProfiles(rows,stacked)
 for(const {box} of result)if(box[1]===box[4])box[1]=-10
 return result
}

