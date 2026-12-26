// Compare every yield of SCL 913, from Viz_MouseEnter through both
// mouse buttons or cancellation, including frames outside the viewport.
import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {lib,expand,bounds,unit,origin,scale,sub} from '../src/data.js'
import {insertBytes} from '../src/history.js'
import {ImportLoop} from '../src/drag.js'

export function importCheck(scene,native){
 const data=JSON.parse(readFileSync('analysis/cad/load-brick.json'))
 let frames=0
 const problems={}
 for(const [key,turn,path,steps]of data){
  const {loose,rest}=scene(key,turn)
  const others=rest.flatMap(expand)
  let sounds,calls,events
  const loop=new ImportLoop(expand(loose),others,(name,p)=>sounds.push([lib.effects.indexOf(name)+1,p.pitch,p.level]))
  const vm=loop.script
  const mouse=vm.host.Mouse3D
  vm.host.Mouse3D=(mode,...args)=>{calls.push(mode);return mouse(mode,...args)}
  vm.host.fireevnt=(...args)=>events.push(args)
  for(const [i,[dx,y,dz,buttons,inside,command]]of path.entries()){
   sounds=[];calls=[];events=[]
   const point=scale(sub([2006400+dx,y,2011200+dz],origin),1/unit)
   const b=loop.frame({point,normal:[0,1,0],brick:others[0]},buttons,inside,command)
   const coords=loop.undone?[0,0,0]:native(bounds(b||[loose]).min)
   // START and END are six bytes each. END is written on placement.
   const bytes=b&&!loop.undone?insertBytes(others,[],b,loop.history)-(vm.offset===7939?6:0):0
   const actual=[vm.offset,loop.file.Load,vm.markers[0],vm.markers[13]||0,calls,sounds,events,coords,bytes]
   for(const [k,want]of steps[i].entries())if(JSON.stringify(actual[k])!==JSON.stringify(want)){
    const label=['offset','load','marker','dirty','mouse','audio','events','position','bytes'][k]
    if(!problems[label])console.error(key,i,label,actual[k],'expected',want)
    problems[label]=(problems[label]||0)+1
   }
   frames++
  }
  assert(vm.stack.length===0&&loop.finished)
 }
 console.log('Master import',data.length,'sequences,',frames,'frames, differences',problems)
 assert.deepEqual(problems,{})
}
