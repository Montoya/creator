// Feed the authored child hierarchies to the x86 reader. Neither
// the browser's connector masks nor its derived hulls are exported.
import {readFileSync,writeFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import assert from 'node:assert/strict'
import {Vector3} from 'three'
import {install,lib,make,world,isWorld,spec,unit,scale,sub,expand,walk,dims} from '../src/data.js'
import {localStuds,contact,blocked,connectors} from '../src/connections.js'
import {profilesFor,scanProfile} from '../src/stud-scan.js'

const path='analysis/cad/'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))
const bodies=[],sources=[],index=new Map(),known=new WeakMap()
function child(n){
 const {pos,size,rot,shape,pivot}=n
 const children=n.children?.map(child).filter(Boolean)
 if(!children?.length&&!lib.meshes[shape]?.spec)return
 return {pos,size,rot,shape,pivot,children}
}
function add(n,key){
 if(known.has(n))return known.get(n)
 const children=n.children?.map(child).filter(Boolean)
 if(!children?.length)return
 const body={size:n.size,pos:[0,0,0],flags:[2],children}
 const tag=JSON.stringify(body)
 if(!index.has(tag)){
  index.set(tag,bodies.length)
  sources.push(key)
  bodies.push(body)
 }
 known.set(n,index.get(tag))
 return index.get(tag)
}
for(const [k,n]of lib.roots){
 if(isWorld(k)&&!k.includes('#'))continue
 for(const c of walk(n))if((c.flags?.[0]&7)===2||c===n&&!(c.flags?.[0]&7))add(c,k)
}
const pairs=[]
for(const key of ['start',...lib.categories.world,...lib.categories.myworlds,...lib.categories.models,...lib.categories.transport]){
 const items=isWorld(key)?world(key).filter(b=>!spec(b.key).scenery):expand(make(key))
 for(const a of items)for(const b of items){
  if(a===b)continue
  const l=known.get(spec(a.key).root),r=known.get(spec(b.key).root)
  if(l==null||r==null)continue
  const p=scale(sub(b.pos,a.pos),unit).map(Math.round)
  if(p[1]!==Math.round(dims(a)[1]*unit)||p[1]%32||p[0]%40||p[2]%40)continue
  if([0,2].some(i=>p[i]>=bodies[l].size[i]||p[i]<=-bodies[r].size[i]))continue
  pairs.push([l,r,p])
 }
}
if(process.argv.includes('--export')){
 writeFileSync(path+'contact-input.json',JSON.stringify({bodies,pairs}))
 console.log('Exported',bodies.length,'distinct CAD bodies and',pairs.length,'touching pairs')
}else{
 const input=JSON.parse(readFileSync(path+'contact-input.json'))
 assert.equal(JSON.stringify(input),JSON.stringify({bodies,pairs}),'Rebuild contact cases for the current disc')
 const results=JSON.parse(readFileSync(path+'contact-reference.json'))
 let joins=0,locks=0,hulls=0,surfaces=0
 const failures={}
 function compare(a,b,label,k){
  if(JSON.stringify(a)===JSON.stringify(b))return
  if(!failures[label])console.error(label,sources[k],k,JSON.stringify(a).slice(0,260),JSON.stringify(b).slice(0,260))
  ;(failures[label]??=[]).push(k)
 }
 const name=i=>'check/'+i
 let positions=0
 for(const [index,expected]of Object.entries(results.profiles)){
  const {top,tubes}=connectors(lib.meshes[index])
  const points=top.map(p=>[...p,20,48]).concat(tubes).slice(0,748)
  assert.deepEqual(points,expected,lib.meshes[index].name+' connector profile')
  positions+=points.length
 }
 console.log('Matched',positions,'native stud and tube locations, dimensions and scan order')
 const params={far:1067,sx:.75,sy:1,sz:.5,levels:[100,367,600,1067].map(k=>k*k)}
 let scans=0
 for(const [index,upper,clear,top,cover,[x,y,z,c,s],rows]of results.scans){
  const view=Float32Array.from([1,0,0,0,0,c,-s,0,0,s,c,0,x,y,z,1])
  const list=[]
  const blocked=p=>cover===1&&p[1]===top&&p[0]>=0&&p[0]<120&&p[2]>=0&&p[2]<200
  const emit=(i,p,h,w)=>list.push(i===8?[9]:[i+1,p[0],p[2],h,w])
  for(const region of profilesFor(lib.meshes[index])){
   scanProfile(region,view,params,region.y>=upper,!!clear,blocked,emit,748-list.length)
  }
  compare(list,rows,'stud scan',scans++)
 }
 console.log('Checked',scans,'stud views with grouping, clipping, opaque and clear covers')
 for(const [i,n] of bodies.entries()){
  const key=name(i)
  lib.roots.set(key,n)
  const record=results.bodies[i]
  const data=localStuds(key)
  const rects={top:[],bottom:[]}
  for(const {pattern,plane} of data.surfaces){
   const side=rects[pattern.side]
   for(const op of pattern.ops){
    const a=new Vector3(op.x*40,pattern.level*32,op.z*40).applyMatrix4(plane)
    const b=new Vector3((op.x+op.w-1)*40,pattern.level*32,(op.z+op.d-1)*40).applyMatrix4(plane)
    const p=a.clone().min(b),diff=a.clone().max(b).sub(p)
    side.push([p.y/32,op.code,p.x/40,p.z/40,1+diff.x/40,1+diff.z/40].map(Math.round))
    surfaces++
   }
  }
  compare(rects.top,record.top,'top',i)
  compare(rects.bottom,record.bottom,'bottom',i)
  const volumes=data.boxes.filter(v=>v.topology)
  compare(volumes.length,record.hulls.length,'hulls',i)
  for(const [j,v]of volumes.entries()){
   const other=record.hulls[j]
   if(!other)continue
   hulls++
   compare(v.points.map(p=>p.toArray().map(c=>Math.round(c*unit))),other.points,'vertices',i)
   compare(v.topology.edges,other.edges,'edges',i)
   compare(v.topology.faces,other.faces,'faces',i)
  }
 }
 for(const [l,r,p,value]of results.pairs){
  const a=make(name(l)),b=make(name(r),scale(p,1/unit))
  const actual=blocked(a,b)?-1:+!!contact(a,b)
  if(value===1)joins++
  if(value===-1)locks++
  compare(actual,value,'join',l)
 }
 if(Object.keys(failures).length){
  for(const [kind,ids]of Object.entries(failures))console.error(kind,ids.length,ids.slice(0,18))
  assert.fail('CAD comparison mismatch')
 }
 console.log('Matched',surfaces,'regions,',hulls,'hulls,',results.pairs.length,'stud contacts including',joins,'joins and',locks,'rejections')
}
