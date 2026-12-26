import {strict as assert} from 'node:assert'
import {readFileSync} from 'node:fs'
import {gunzipSync} from 'node:zlib'
import {expand,install,lib,make,spec} from '../src/data.js'
import {canPlace} from '../src/connections.js'
import {DragLoop,onBoard,seed,mouseWindow} from '../src/drag.js'
import {countSelection,stepCommand,undoCommand,propertyTarget,selectCommand} from '../src/commands.js'
install(JSON.parse(gunzipSync(readFileSync('public/art/library.bin'))))

const rect={left:13,top:11,width:952,height:710}
const inside=mouseWindow(476,355)
for(const [x,y,ok] of [[13,11,false],[965,16,false],[12,32,false],[855,721,false],[964,720,false],[15,16,false],[17,13,true],[961,715,true],[963,719,false]]){
 assert.equal(inside({clientX:x,clientY:y},rect),ok)
}
let attempts=0
for(const kind of ['models','bricks','transport','minifig','action','scenery','mymodels']){
 for(const key of lib.categories[kind]){
  for(let turn=0;turn<4;turn++){
   const pieces=expand(make(key,[0,0,0],turn))
   const eligible=pieces.filter(b=>spec(b.key).controller||['aerial','destructa','hinge'].includes(spec(b.key).kind))
   assert.equal(propertyTarget(pieces),eligible.length===1?eligible[0]:null)
   assert.equal(countSelection(pieces),pieces.reduce((n,b)=>n+spec(b.key).parts.length,+(pieces.length>1)))
   for(const copy of [false,true]){
    const rest=copy?pieces:[]
    const trial=seed(pieces,[90,0,168],rest,copy)
    assert(trial&&canPlace(trial,rest),key+' turn '+turn)
    if(trial.every(b=>!spec(b.key).hasPlate))assert(onBoard(trial),key+' parity')
    attempts++
   }
  }
 }
}
const road=make('transport/19161600_l3022500_1')
assert.deepEqual(seed([road],[0,0,0],[road],true)[0].pos,[0,0,16])
const brick=make('bricks/00020403_l300100',[70,0,120])
const anchor=[71,1.2,121]
for(const [normal,expected] of [
 [[0,1,0],[79,6,122]],[[0,-1,0],[79,4.8,122]],
 [[-1,0,0],[78,5.2,122]],[[1,0,0],[80,5.2,122]],
 [[0,0,1],[79,5.2,124]],[[0,0,-1],[79,5.2,120]],
 [[0,0,0],[79,5.2,122]]
]){
 const op=new DragLoop('dragFree',[brick],[],anchor)
 assert.deepEqual(op.sample([brick],{point:[80,6,124],normal})[0].pos,expected)
 assert.equal(op.script.stack.length,0)
}
const other=make(brick.key,[75,0,120])
const contact=[]
const drag=new DragLoop('dragPlane',[brick],[other],anchor,key=>contact.push(key))
const dragTo=x=>drag.sample(drag.items,{point:[x,1.2,121]})
dragTo(74)
assert.equal(drag.grab[0],74)
assert.equal(dragTo(75)[0].pos[0],73)
assert.equal(drag.grab[0],74)
assert.deepEqual(contact,['B0003','B0003'])
let selection=selectCommand('single',brick,[brick,other],[],false)
selection=selectCommand('single',other,[brick,other],selection,true)
assert.deepEqual(selection,[other.id,brick.id])
assert.deepEqual(selectCommand('single',brick,[brick,other],selection,true),[other.id])
const sound=[]
assert.equal(stepCommand(2,2,true),2)
assert.equal(stepCommand(2,2,false,key=>sound.push(key)),1)
assert.equal(stepCommand(1,2,true,key=>sound.push(key)),2)
assert.deepEqual(sound,['B0002','B0002','B0001','B0001'])
const events=[]
const press=undoCommand(back=>events.push(back))
press(true,false,false,1000)
press(true,false,true,1200)
press(false,true,false,1350)
press(false,true,false,1351)
assert.deepEqual(events,[true,false])
console.log('Checked',attempts,'starting positions, property targets, undo sizes, seven hit faces and contact audio')
