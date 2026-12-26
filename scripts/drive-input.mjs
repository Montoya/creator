// A native route dispatches one actor, the system cursor and the
// viewpoint in scene order. Only the sample and key states are inputs.
// Read the intermediate counters as well as the final camera and pose.
import {make,world,origin,unit} from '../src/data.js'
import {Vehicle,roadData} from '../src/vehicle.js'
import {scriptRandom} from '../src/random.js'

const word=x=>Math.round(x*65536/360)<<16>>16
export const scene=key=>key.startsWith('transport/')?[make(key,[75,0,60])]:world(key)
export const dispatchOrder=(order,driver)=>order.filter(id=>[driver,888,1024].includes(id))

export function observeDriver(play,driver,items){
 const actor=play.units.find(a=>a.runtime?.driver.node.id===driver)
 if(!actor)throw Error('Missing actor '+driver)
 actor.origin=actor.runtime.initialCorner.map((n,i)=>(n-origin[i])/unit+actor.size[i]*.5)
 actor.eye.lenses.clear()
 scriptRandom.seed(128)
 const a=actor.runtime=new Vehicle(play,actor,roadData(items,play.view))
 play.schedule=play.schedule.filter(e=>e.system||e.actor===actor)
 const order=dispatchOrder(play.schedule.map(e=>e.id),driver)
 const state=()=>[...[10,11,12].map(k=>a.counters[k]||0),...[9,14,15].map(k=>a.markers[k]||0)]
 let stages
 for(const vm of [a.program,a.scripts[888]]){
  const run=vm.run.bind(vm)
  vm.run=(...args)=>{
   const result=run(...args)
   stages.push(state())
   return result
  }
 }
 play.choose(actor)
 play.takeControl()
 const rig=play.rig
 const pad={connected:true,axes:[0,0],buttons:Array.from({length:16},()=>({pressed:false}))}
 let calls=0,unplugged=0
 const host=a.scripts[978].host,joystick=host.Joystick
 host.Joystick=(...args)=>{
  calls++
  if(!pad.connected)unplugged++
  return joystick(...args)
 }
 function step(index,axes){
  stages=[]
  a.clicked=index===2&&!actor.walker
  pad.connected=!!axes
  if(axes){
   pad.axes=axes.slice(0,2).map(n=>n/32767.5-1)
   pad.buttons.forEach((b,i)=>b.pressed=!!(axes[2]&(1<<i)))
  }
  play.step()
  return [stages,state(),[...a.root.pos,...a.root.rot.map(word)],a.props.SPEED,
   [...rig.pos,...rig.offs,...rig.rot.map(word),word(rig.yaw[0]),rig.type],
   [calls,+play.input.joystick,...play.input.nJoy]]
 }
 return {order,pad,step,counts:()=>[calls,unplugged]}
}
