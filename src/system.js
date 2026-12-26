// World initialization scripts and the browser's virtual device list.
import {lib} from './data.js'
import {Script,field} from './scl.js'

// Aerial command 00135–00670 runs during Build as soon as a model
// loads. Its local control handles are only needed by the Play runtime.
// Keep the derived physics and display flags for the next native save.
export function initializeAerial(node){
 if(!node.props||!node.script||!(node.props['MAXIMUM SPEED']>0&&node.props['MAXIMUM ACCELERATION']>0))return
 const flags=node.flags=node.flags?.slice()||[0,0,0,0,0]
 const program=new Script('aerial',{
  me:1,first:true,objects:{1:node.props,998:{},1007:{}},
  child:()=>2,gsibling:(id,n)=>id+n,kill(){},unkill(){},
  dflags:()=>field(flags,0),'prpchng?':()=>0
 })
 program.run(0)
 node.propertiesRead=true
}

// Palm SCL 02492–02665 runs once on entering Build. It restores six
// joints from the program's local coordinates, even if CAD turned
// them before SaveWorld. The base and the shape rotations stay put.
export function initializePalm(node){
 const binding=lib.mechanisms?.[node.record]
 if(binding?.[0]!=='palm')return
 const links=new Map()
 for(const n of node.children||[]){
  const rot=(n.rot||[0,0,0]).map(a=>a*360/65536)
  links.set(n.templateId??n.id,{pos:n.pos,rot})
 }
 const host={me:node.templateId??node.id,markers:{1:0}}
 const zero=[0,0,0]
 for(const [i,axis]of ['x','y','z'].entries()){
  host[axis+'pos']=id=>field(links.get(id)?.pos??zero,i,99)
  host[axis+'rot']=id=>field(links.get(id)?.rot??zero,i,98)
  // resolveShapes has already restored the initial rotation, also
  // used by this script's X and Z assignments.
  host['i'+axis+'rot']=host[axis+'rot']
 }
 new Script(binding[1],host).run()
}

// 953 passes the limits to LEGOCAD.SetArena. Retain the camera's other
// properties alongside them for the Navigation and Viewpoint programs.
export function setArena(system){
 let arena
 const script=new Script('setArena',{
  me:953,first:true,objects:{953:system},
  SetArena:(x,z,right,far)=>{
   arena={...system,'Minimum X':x,'Minimum Z':z,'Maximum X':right,'Maximum Z':far}
  }
 })
 script.run()
 return arena
}

// frmViz 005CC5DA passes the installation's content\Av\ directory.
// LoadWav names an effect slot, not the catalogue's alphabetical index.
export function userSounds(path='content\\Av\\'){
 const slots=new Map()
 const script=new Script('loadSounds',{
  me:1567,first:true,objects:{1567:{...lib.systems[1567],'LOAD SOUND':path}},
  LoadWav:(name,id)=>{
   const file=name.read().slice(path.length)
   slots.set(id,{file,effect:lib.effects[id-1]})
   return 1
  }
 })
 script.run()
 return slots
}

// The original hardware entry can occupy any slot after the default
// renderer. The port provides its GRMIX Direct3D implementation as slot 1.
export class GraphicsMode{
 constructor(high,modes,activate=n=>n){
  const fields=lib.scl.programs.graphicsMode.fields
  modes??=[null,[fields[0][1],fields[1][1]]]
  this.properties={...lib.systems[1027],graphicmode:+!!high}
  this.index=0
  this.changed=false
  this.script=new Script('graphicsMode',{
   me:1027,first:true,objects:{1027:this.properties},
   numgrcfg:()=>modes.length,
   grinfo:(i,x,y,name,config)=>{
    name.write(modes[i][0])
    config.write(modes[i][1])
   },
   getgrcfg:()=>this.index,
   setgrcfg:i=>{this.index=activate(i)},
   'prpchng?':()=>+this.changed,
   fireevnt:(id,n)=>{if(id===8)this.index=n}
  })
  this.script.run()
 }
 get hardware(){return this.index>0}
 set(high){
  if(this.properties.graphicmode<2&&this.properties.graphicmode!==+!!high){
   this.properties.graphicmode=+!!high
   this.changed=true
   this.script.run()
   this.changed=false
  }
  return this.hardware
 }
}
