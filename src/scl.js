// Superscape Control Language. The disc importer resolves branch byte offsets
// into instruction indices. No native code or generated JavaScript is run.
import {lib} from './data.js'
import {atn} from './numeric.js'
import {scriptRandom} from './random.js'

// SS3D 004A6D50 and 004A6D68 use this decimal approximation of pi
// in the SCL trigonometric functions. The viewer uses a separate table.
const degrees=3.1415926/180
const toDegrees=180/3.1415926
const integer=v=>Math.trunc(v)
const value=r=>r?.read?r.read():r
// The VM stores comparisons as an all-ones word for true. Scripts may
// feed them into bitwise operations as well as conditional branches.
export function operation(op,a,b,kind=0){
 let n
 switch(op){
  case 48:n=a+b;break
  case 49:n=a-b;break
  case 50:if(!kind)return Math.imul(a,b);n=a*b;break
  case 51:n=a/(b||1);break
  // 4248d1 always pops integer operands, even for angles.
  case 52:{
   const toInt=kind===3?Math.floor:Math.trunc
   return (toInt(a)%(toInt(b)||1))|0
  }
  // 425272 compares pointer bits when either address is zero.
  // null() is a typed zero. An allocated empty string is non-null.
  case 80:return (a??0)===(b??0)?-1:0
  case 81:return (a??0)!==(b??0)?-1:0
  case 82:return a<b?-1:0
  case 83:return a>b?-1:0
  case 84:return a<=b?-1:0
  case 85:return a>=b?-1:0
 }
 if(kind===4)return Math.fround(n)
 if(kind===3)return (n*65536|0)/65536
 return n|0
}
export const reference=(read,write,kind)=>({read,write,kind})
const signedAngle=v=>(Math.trunc(v*65536/360)<<16>>16)*360/65536
export const frameRate=dt=>Math.fround(dt>0?1/dt:1000/lib.frameMs)
export function field(obj,key,kind=0){
 return reference(()=>obj[key]??0,v=>{
  if(typeof v==='number'){
   if(kind===101)v=Math.fround(v)
   else if(kind===100)v=(v*65536|0)/65536
   else if(kind===99)v|=0
   else if(kind===98)v=signedAngle(v)
   else if(kind===97)v=v<<16>>16
   else if(kind===96)v=v<<24>>24
   // An indirect byte variable (e.g. Master Controller's filename
   // pointer) requires a reference. A numeric write leaves it alone.
   else if(kind===224)return obj[key]??0
  }
  obj[key]=v
  return v
 },kind)
}
// SS3D 42757e and 427910 convert the right operand to the destination
// representation *before* adding. This affects pans and negative deltas.
function increment(ref,delta){
 // A bare array on the left (e.g. SCL Angle's fTheta += 360)
 // addresses element zero. Retain the array and its element type.
 const array=ref.read()
 if(Array.isArray(array))ref=field(array,0,arrayKind.get(array))
 switch(ref.kind){
  case 96:case 97:case 99:delta|=0;break
  case 98:delta=signedAngle(delta);break
  case 100:delta=(delta*65536|0)/65536;break
  case 101:delta=Math.fround(delta);break
 }
 return ref.write(ref.read()+delta)
}
// Keep every original branch and WAIT target. An encoded local access
// starts with an integer literal, then Address (142) and often Read
// (113). Reduce dispatches without removing any entry points.
const localAddress=-1,localRead=-2,assignment=-3
const prepared=new WeakMap()
const arrayKind=new WeakMap()
const localKinds=new WeakMap()
function prepare(program){
 if(prepared.has(program))return prepared.get(program)
 const {code}=program
 const match=new Map()
 for(let i=0;i<code.length;i++){
  const [k,end]=code[i]
  if(k===12){
   const branches=new Map()
   for(let j=i+1;j<end;j++){
    if(code[j][0]===13){branches.set(code[j][1],j+1);match.set(j,end)}
   }
   match.set(i,branches)
  }
 }
 const result=code.map(([op,arg],i)=>{
  const [name,pop,push]=lib.scl.ops[op]
  let fast=op
  if((op===240||op>=40&&op<=42)&&code[i+1]?.[0]===142){
   if(op!==240)arg=op-40
   if(Number.isInteger(arg)&&arg>=0&&arg<program.fields.length)fast=code[i+2]?.[0]===113?localRead:localAddress
  }else if(op===66&&code[i+1]?.[0]===33)fast=assignment
  return {op,fast,arg,name,pop,push,match:match.get(i)}
 })
 prepared.set(program,result)
 return result
}
export class Script{
 constructor(name,host={}){
  const src=lib.scl.programs[name]
  this.name=name
  this.host=host
  this.code=prepare(src)
  this.preamble=src.preamble
  this.waits=src.waits
  this.fields=src.fields
  this.locals=src.fields.map(([type,v])=>Array.isArray(v)?[...v]:v)
  localKinds.set(this.locals,src.fields)
  for(const [i,v] of this.locals.entries()){
   if(Array.isArray(v))arrayKind.set(v,96+(src.fields[i][0]&31))
  }
  this.refs=this.locals.map((v,i)=>field(this.locals,i,this.fields[i][0]))
  this.stack=[];this.loops=[];this.pc=0
  this.markers=host.markers||{}
  this.counters=host.counters||{}
  this.globals=host.globals||{}
  this.objects=host.objects||{}
  this.me=host.me||-1
  this.fresh=host.first??false
 }
 get offset(){return this.waits?.[this.pc]??0}
 run(time=0){
  // A RESUME record can follow executable opcodes. The master samples
  // MouseB there before continuing the loop that yielded last frame.
  const resume=this.preamble?this.pc:0
  if(resume)this.pc=0
  const s=this.stack,c=this.code,h=this.host
  let count=0
  const budget=h.budget||50000
  while(++count<=budget){
   const instruction=c[this.pc++],arg=instruction.arg
   // Count every original instruction. Run singly at the budget limit.
   const k=count+2<=budget?instruction.fast:instruction.op
   let a,b
   switch(k){
    case localRead:
     this.pc+=2;count+=2
     s.push(this.locals[arg]??0)
     break
    case localAddress:
     this.pc++;count++
     s.push(this.refs[arg])
     break
    case assignment:
     b=s.pop();s.pop().write(b)
     this.pc++;count++
     break
    case 0:this.pc=0;this.fresh=false;return true
    case 1:case 5:case 6:if(!s.pop())this.pc=arg;break
    case 2:case 7:case 18:this.pc=arg;break
    case 3:case 4:case 16:break
    case 14:if(resume)this.pc=resume;break
    // SS3DLEGO 4228ca, 422924. REPEAT clamps a negative count to zero
    // and NEXT tests it after the loop body, including for zero.
    case 8:this.loops.push(Math.max(0,s.pop()|0));break
    case 9:
     if(--this.loops[this.loops.length-1]>0)this.pc=arg
     else this.loops.pop()
     break
    case 12:this.pc=instruction.match.get(s.pop())??arg;break
    case 13:this.pc=instruction.match;break
    case 239:s.push(h.handles?.get(arg)??arg);break
    case 19:case 236:case 238:
    case 240:case 241:case 242:case 243:case 244:case 245:case 246:case 247:
      s.push(arg);break
    case 21:{
     // An inline alloc operand refers to persistent storage at this
     // instruction. The script can assign its address to a pointer.
     const buffers=this.buffers??={}
     buffers[this.pc]??=''
     s.push(field(buffers,this.pc))
     break
    }
    case 33:s.pop();break
    case 40:case 41:case 42:s.push(k-40);break
    case 43:case 44:s.push(42-k);break
    case 47:s.push(this.me);break
    case 48:case 49:case 50:case 51:case 52:
    case 80:case 81:case 82:case 83:case 84:case 85:
     b=s.pop();s.push(operation(k,s.pop(),b,arg));break
    case 54:b=s.pop();s.push(s.pop()<<b);break
    case 55:b=s.pop();s.push(s.pop()>>b);break
    case 63:b=s.pop();s.push(atn(s.pop(),b));break
    case 58:s.push((h.random||scriptRandom).sample(s.pop()));break
    case 66:b=s.pop();s.push(s.pop().write(b));break
    case 67:s.push(Math.fround(Math.sqrt(s.pop())));break
    case 68:s.push(-s.pop());break
    case 69:case 356:s.push(Math.abs(s.pop()));break
    case 74:s.push(null);break
    case 75:case 76:b=s.pop();s.push(increment(s.pop(),k===75?b:-b));break
    case 77:b=s.pop();a=s.pop();s.push(a.write(a.read()&b));break
    case 78:b=s.pop();a=s.pop();s.push(a.write(a.read()|b));break
    case 86:s.push(s.pop()?0:-1);break
    case 96:b=s.pop();s.push(s.pop()&b);break
    case 97:b=s.pop();s.push(s.pop()|b);break
    case 99:s.push(~s.pop());break
    case 100:b=s.pop();s.push(s.pop()|(1<<b));break
    case 104:b=s.pop();s.push(s.pop()&&b?-1:0);break
    case 105:b=s.pop();s.push(s.pop()||b?-1:0);break
    case 111:{
     b=integer(s.pop())
     const base=s.pop()
     a=value(base)
     if(typeof a==='string'){
      // Indexing a string leaves a pointer. An integer dereference
      // reads one byte, but strcat reads the remaining characters.
      const offset=b
      const ptr=reference(()=>value(base).charCodeAt(offset)||0,n=>{
       const text=value(base)
       base.write(text.slice(0,offset)+(n?String.fromCharCode(n&255)+text.slice(offset+1):''))
       return n
      })
      ptr.suffix=()=>value(base).slice(offset)
      s.push(ptr)
     }else s.push(field(a,b,arrayKind.get(a)))
     break
    }
    case 113:s.push(value(s.pop()));break
    case 116:case 117:a=s.pop();s.push(a.write(a.read()+(k===116?1:-1)));break
    case 123:case 124:break
    case 125:s.push(integer(s.pop()));break
    case 127:s.pop();break
    case 128:this.waited=true;this.fresh=false;return false
    case 132:
     // 428738 retains the count on the VM stack and resumes at
     // WAITFS itself until the requested number of frames has passed.
     a=integer(s.pop())
     if(a>0){s.push(a-1);this.pc--;this.waited=true;this.fresh=false;return false}
     break
    case 140:s.push(field(this.markers,s.pop()));break
    case 141:s.push(field(this.counters,s.pop(),99));break
    case 142:s.push(this.refs[s.pop()]);break
    case 143:s.push(this.loops.at(-1));break
    case 147:s.push(h.fps??frameRate(0));break
    case 150:
     b=s.pop();a=s.pop();b=this.globals[b]??=[]
     s.push(field(b,a,localKinds.get(b)?.[a]?.[0]));break
    // VRTime is read for each opcode. Most hosts use a fixed tick,
    // but the millisecond clock can advance within a single call.
    case 157:s.push(((h.clockBase??0)+(h.vrtime?h.vrtime():time))|0);break
    case 352:b=s.pop();s.push(Math.fround(Math.pow(s.pop(),b)));break
    case 353:s.push(Math.fround(Math.log(s.pop())));break
    case 355:s.push(Math.fround(Math.exp(s.pop())));break
    case 671:b=s.pop();s.push(s.pop().write(String(b|0)));break
    case 672:
     b=s.pop();a=s.pop()
     s.push(a.write(value(a)+(b?.suffix?b.suffix():value(b))))
     break
    case 674:case 679:{
     const len=k===679?s.pop():undefined
     b=String(value(s.pop())).slice(0,len)
     a=String(value(s.pop())).slice(0,len)
     s.push(a===b?0:a<b?-1:1)
     break
    }
    case 675:b=value(s.pop());s.push(s.pop().write(b));break
    case 357:s.push(Math.fround(Math.sin(s.pop()*degrees)));break
    case 358:s.push(Math.fround(Math.cos(s.pop()*degrees)));break
    case 359:s.push(Math.fround(Math.tan(s.pop()*degrees)));break
    case 360:s.push(Math.fround(Math.asin(Math.min(1,Math.max(-1,s.pop())))*toDegrees));break
    case 367:b=s.pop();s.push(Math.fround(Math.atan2(s.pop(),b)*toDegrees));break
    case 379:s.push(this.fresh?-1:0);break
    case 746:
     b=s.pop();a=s.pop()
     // WLD numeric properties are signed integers unless the importer
     // marked a Single. In particular, an expression like the wall-clock
     // brightness must lose its fraction at assignment, before comparisons.
     s.push(field(this.objects[a]??={},b,arg??99));break
    default:{
     const {name,pop,push}=instruction
     const fn=h[name]
     if(typeof fn!=='function')throw Error(this.name+' has no host binding for '+name+' at '+(this.pc-1))
     // Parent, Child and ActChild account for most host calls in a busy
     // world. Pop their arguments directly, in the original call order.
     let result
     if(pop===1)result=fn(s.pop())
     else if(pop===2){b=s.pop();result=fn(s.pop(),b)}
     else if(!pop)result=fn()
     else result=fn(...s.splice(s.length-pop,pop))
     if(push)s.push(result??0)
    }
   }
  }
  throw Error('SCL execution limit in '+this.name)
 }
}
