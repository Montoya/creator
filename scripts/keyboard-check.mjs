import assert from 'node:assert/strict'

// Functional shortcuts need distinct presses outside the native delay.
// Tests of the delay itself send consecutive keys without this helper.
export async function waitForCommand(page,value){
 await page.waitForFunction(value=>creator.commandTimers.remaining(value,performance.now())<0,value)
}
export async function pressCommand(page,key){
 const value={Enter:1,F6:1,Tab:2,F7:2,F3:21,F4:22,'Control+z':21,'Control+y':22,
  'Control+Shift+z':21,'Meta+z':21,'Meta+Shift+z':22,F8:8,Insert:8,F5:9,Delete:9,Backspace:9}[key]
 if(value)await waitForCommand(page,value)
 await page.keyboard.press(key)
}
export async function commandDelayCheck(page){
 await page.evaluate(async()=>{
  const {make}=await import('/src/data.js')
  const b=make('bricks/00020403_l300100',[74,0,121])
  creator.ed.commit([b],[b.id])
 })
 const trace=keys=>page.evaluate(keys=>{
  const {ed}=creator
  return keys.map(key=>{
   const input={key,code:key,bubbles:true,cancelable:true}
   document.body.dispatchEvent(new KeyboardEvent('keydown',input))
   document.body.dispatchEvent(new KeyboardEvent('keyup',input))
   const b=ed.selected[0]
   return [b?.rot??-1,b?.color??0,ed.model.length]
  })
 },keys)
 const r=[3,0,1],c=[3,1,1],two=[3,0,2]
 assert.deepEqual(await trace(['F6','F6','F7','F3','F4','F8','F8','F5']),
  [r,r,c,r,r,two,two,two])
 await waitForCommand(page,9)
 assert.deepEqual(await trace(['F5','F3','F8']),[[-1,0,1],two,two])
 await waitForCommand(page,8)
 assert.deepEqual(await trace(['F8','F5']),[[3,0,3],[3,0,3]])
 console.log('Repeat taps and shared Copy / Delete and Undo / Redo deadlines passed')
}
export async function keyboardCheck(page){
 const keyboard=page.keyboard
 const press=key=>pressCommand(page,key)
 const initial=await page.evaluate(async()=>{
  const {make,world}=await import('/src/data.js')
  const {view,ed}=creator
  const b=make('bricks/00020403_l300100',[74,0,121])
  ed.commit([...world('world/world_000'),b],[b.id])
  view.home()
  return ed.history.length
 })
 const read=()=>page.evaluate(()=>{
  const {ed,view}=creator
  return {pos:ed.selected[0].pos,preview:view.items.get(ed.selected[0].id).userData.brick.pos,
   active:!!ed.stepping,history:ed.history.length}
 })
 await keyboard.down('ArrowUp')
 await keyboard.down('ArrowUp') // Native browser repeat must be ignored.
 await page.waitForFunction(()=>creator.ed.stepping?.op.items[0].pos[2]>=125)
 const moving=await read()
 assert(moving.active&&moving.preview[2]>=125)
 assert.equal(moving.history,initial)
 await keyboard.up('ArrowUp')
 const held=await read()
 assert(!held.active&&held.pos[2]>=moving.preview[2])
 assert.equal(held.history,initial+1)
 assert.deepEqual(held.pos,held.preview)
 await press('F3')
 assert.deepEqual((await read()).pos,[74,0,121])
 await press('F4')
 assert.deepEqual((await read()).pos,held.pos)
 await keyboard.down('PageUp')
 await page.waitForFunction(()=>creator.ed.stepping?.op.items[0].pos[1]>=.8)
 await page.evaluate(()=>window.dispatchEvent(new Event('blur')))
 const blurred=await read()
 assert(!blurred.active&&blurred.pos[1]>=.8)
 await keyboard.up('PageUp')
 assert.deepEqual(await read(),blurred)
 await press('Control+z')
 assert.deepEqual((await read()).pos,held.pos)
 await press('Control+z')
 // 941 tries half a stud first. The synthetic floor rejects the
 // shifted sockets of a 2x4 and the diagonal retry moves a full stud.
 // macOS can suppress the ArrowUp release inside Command chords.
 await keyboard.down('Meta')
 await keyboard.down('ArrowUp')
 assert((await read()).active)
 await keyboard.up('Meta')
 const released=await read()
 assert(!released.active)
 assert.deepEqual(released.pos,[75,0,122])
 await keyboard.up('ArrowUp')
 assert.deepEqual(await read(),released)
 await press('F3')
 await press('Control+ArrowUp')
 assert.deepEqual((await read()).pos,[75,0,122])
 await press('F3')
 await press('PageUp')
 await press('Control+ArrowUp')
 assert.deepEqual((await read()).pos,[74.5,.4,121.5])
 await press('F3')
 await press('F3')
 await press('PageDown')
 assert.equal((await read()).history,initial+1)
 assert.deepEqual((await read()).pos,[74,0,121])
 await press('F3')
 assert.equal((await read()).history,initial)
 await keyboard.down('ArrowRight')
 await keyboard.down('ArrowUp')
 await keyboard.up('ArrowRight')
 assert((await read()).active)
 // The next direction waits for 941 to close the first group.
 const waitDirection=arrow=>page.waitForFunction(arrow=>creator.ed.stepping?.op.arrow===arrow,arrow)
 await waitDirection(1)
 await keyboard.up('ArrowUp')
 await page.waitForFunction(()=>!creator.ed.stepping)
 const travelled=(await read()).pos
 assert(travelled[0]>=75&&travelled[1]===0&&travelled[2]>=122)
 assert.equal((await read()).history,initial+2)
 // An already-held lower scan resumes when the higher key comes up.
 // Two keys mapped to one direction make just one history record.
 const heldDirection=()=>page.evaluate(()=>creator.ed.stepping?.op.arrow||0)
 for(const [a,b,first,second,after,records] of [
  ['ArrowLeft','ArrowRight',4,3,4,3],
  ['ArrowRight','ArrowLeft',3,3,3,1],
  ['ArrowUp','Numpad8',1,1,1,1],
  ['Numpad4','ArrowLeft',4,4,4,1],
  ['Numpad6','PageUp',3,9,3,3]
 ]){
  const start=(await read()).history
  await keyboard.down(a)
  assert.equal(await heldDirection(),first)
  await keyboard.down(b)
  await waitDirection(second)
  assert.equal(await heldDirection(),second)
  await keyboard.up(b)
  await waitDirection(after)
  assert.equal(await heldDirection(),after)
  await keyboard.up(a)
  // Release the key immediately. Under load 941 can already be
  // waiting on a queued 40 ms input and commits it after the delay.
  const latch=await page.evaluate(()=>{
   const op=creator.ed.stepping?.op
   return !creator.directions.active&&(!op||(op.released&&op.pending))
  })
  assert(latch,a+' '+b+' remained held')
  await page.waitForFunction(()=>!creator.ed.stepping)
  assert.equal(await heldDirection(),0)
  assert.equal((await read()).history,start+records,a+' '+b)
  for(let i=0;i<records;i++)await press('F3')
  assert.deepEqual((await read()).pos,travelled)
 }
 console.log('Held steps, opposite keys, keypad aliases, direction changes, diagonal taps, blocked steps, grouped undo and blur passed')
 const before=(await read()).history
 const state=()=>page.evaluate(()=>{
  const {ed,pressed}=creator
  const b=ed.selected[0]
  return {history:ed.history.length,rot:b.rot,color:b.color??0,repeat:!!pressed}
 })
 const until=n=>page.waitForFunction(n=>creator.ed.history.length===n,n)
 await waitForCommand(page,1)
 await keyboard.down('Enter')
 await keyboard.down('Enter')
 assert.deepEqual(await state(),{history:before+1,rot:3,color:0,repeat:true})
 await until(before+2)
 await keyboard.up('Enter')
 assert.deepEqual(await state(),{history:before+2,rot:2,color:0,repeat:false})
 await press('Tab')
 assert.equal((await state()).color,1)
 await press('Shift+Tab')
 assert.equal((await state()).color,1)
 assert.equal((await state()).history,before+3)
 await press('Control+Shift+z')
 assert.equal((await state()).color,0)
 await press('Meta+Shift+z')
 assert.equal((await state()).color,1)
 await keyboard.down('Control')
 await keyboard.down('z')
 await until(before+2)
 await keyboard.up('Control')
 assert.equal((await state()).repeat,true)
 await keyboard.up('z')
 assert.equal((await state()).repeat,false)
 await waitForCommand(page,21)
 await keyboard.down('F3')
 await page.evaluate(()=>window.dispatchEvent(new Event('blur')))
 assert.equal((await state()).repeat,false)
 await keyboard.up('F3')
 await press('F3')
 assert.deepEqual(await read(),{pos:[75,0,122],preview:[75,0,122],active:false,history:before})
 const target=page.getByRole('button',{name:'Target',exact:true})
 const armed=()=>page.evaluate(()=>creator.ed.targeting)
 await target.click()
 assert(await armed())
 await target.click()
 assert(await armed(),'Clicking Target again keeps it armed')
 await page.getByRole('button',{name:'Home view',exact:true}).click()
 assert(!await armed())
 // During a Home move a click can light the button while script 936
 // is still busy. Exercise Escape once the picker can accept a point.
 await page.waitForFunction(()=>!creator.view.navigator)
 await target.click()
 assert(await armed())
 await press('Escape')
 assert(await armed(),'Escape only cancels placement')
 await press('Home')
 assert(!await armed())
 console.log('Rotation and undo repeats, modifier release, colour keys and Target passed')
 await waitForCommand(page,1)
 await waitForCommand(page,2)
 await page.waitForFunction(()=>!creator.view.navigator)
 // Enter / F6 and Tab / F7 write marker zero. Order is physical,
 // even when the losing command would have a separate repeat delay.
 const mix=await page.evaluate(async()=>{
  const {world,make}=await import('/src/data.js')
  const {ed}=creator
  const brick=make('bricks/00020403_l300100',[74,0,121])
  ed.commit([...world('world/world_000'),brick],[brick.id])
  const initial=ed.history.length
  const trace=[]
  for(const event of ['+F7','+Enter','+F6','-F6','-F7','+F6','-Enter','-F6']){
   const code=event.slice(1)
   document.body.dispatchEvent(new KeyboardEvent(event[0]==='+'?'keydown':'keyup',{key:code,code,bubbles:true,cancelable:true}))
   const b=ed.selected[0]
   trace.push([b.rot,b.color??0,ed.history.length-initial,creator.shortcuts.active?.id||null])
  }
  return trace
 })
 assert.deepEqual(mix,[
  [0,1,1,'F7'],[0,1,1,'F7'],[0,1,1,'F7'],[0,1,1,'F7'],
  [3,1,2,'Enter'],[3,1,2,'F6'],[3,1,2,'F6'],[3,1,2,null]
 ])
 console.log('Overlapping commands, scan order and shared Turn aliases passed')
}

// The PC CFG has separate scans for cursor keys and the number pad.
// Exercise the browser's default handling of Tab, F5 and the Home key too.
export async function shortcutCheck(page){
 const {keyboard}=page
 const press=key=>pressCommand(page,key)
 const idle=()=>page.waitForFunction(()=>!creator.view.navigator)
 await idle()
 await page.evaluate(async()=>{
  const {make}=await import('/src/data.js')
  const b=make('bricks/00020403_l300100',[74,0,121])
  creator.ed.commit([b],[b.id])
  creator.view.home()
 })
 const result=()=>page.evaluate(()=>{
  const {ed}=creator
  const b=ed.selected[0]
  return {pose:b?.pos,rot:b?.rot,c:b?.color??0,n:ed.model.length,held:!!ed.held}
 })
 const before=await result()
 for(const [name,pad,x,z,a,b]of [['Up',8,0,1,1,1],['Down',2,0,-1,-1,-1],['Left',4,-1,0,-1,1],['Right',6,1,0,1,-1]]){
  for(const key of ['Arrow'+name,'Numpad'+pad]){
   for(const [command,dx,dz]of [[key,x,z],['Control+'+key,a,b]]){
    await press(command)
    assert.deepEqual((await result()).pose,[74+dx,0,121+dz],command)
    await press('F3')
    assert.deepEqual(await result(),before)
   }
  }
 }
 // The viewer records modifiers on the key itself, including an OS
 // repeat. The command remains unchanged at a modifier-only event.
 const direction=()=>page.evaluate(()=>creator.directions.active?.markers[11]||0)
 await keyboard.down('ArrowUp')
 assert.equal(await direction(),1)
 await keyboard.down('Control')
 assert.equal(await direction(),1)
 await keyboard.down('ArrowUp')
 assert.equal(await direction(),5)
 await page.waitForFunction(()=>creator.ed.stepping?.op.arrow===5)
 await keyboard.up('Control')
 assert.equal(await direction(),5)
 await keyboard.down('ArrowUp')
 assert.equal(await direction(),1)
 await page.waitForFunction(()=>creator.ed.stepping?.op.arrow===1)
 await keyboard.up('ArrowUp')
 await page.waitForFunction(()=>!creator.ed.stepping)
 for(let i=0;i<3;i++)await press('F3')
 assert.deepEqual(await result(),before)
 await keyboard.down('ArrowRight')
 await keyboard.down('Shift')
 await keyboard.down('ArrowRight')
 assert.equal(await direction(),0)
 await keyboard.up('Shift')
 await keyboard.up('ArrowRight')
 await press('F3')
 for(const ignored of ['Shift+Enter','Shift+Delete','Control+Delete','Shift+F8','Control+F6','Shift+PageUp']){
  await press(ignored)
  assert.deepEqual(await result(),before,ignored)
 }
 await press('F6')
 // RotBrick keeps the 2x4's centre fixed. Its bounding corner moves
 // (-80,0,+80) in the Windows trace for 00020403_l300100.
 const rotated={pose:[73,0,122],rot:3,c:0,n:1,held:false}
 assert.deepEqual(await result(),rotated)
 await press('F7')
 const painted={...rotated,c:1}
 assert.deepEqual(await result(),painted)
 // A QWERTZ browser reports swapped character values. Exercise both
 // routes through the actual Build history and the key-release latch.
 for(const [code,key,mac,command,expected] of [
  ['KeyZ','y',false,21,rotated],['KeyY','z',false,22,painted],
  ['KeyY','z',true,21,rotated],['KeyZ','y',true,22,painted]
 ]){
  await waitForCommand(page,command)
  const released=await page.evaluate(([code,key,mac])=>{
   const input={key,code,ctrlKey:!mac,metaKey:mac,bubbles:true,cancelable:true}
   const consumed=!document.body.dispatchEvent(new KeyboardEvent('keydown',input))
   const up=mac?{code:'MetaLeft',key:'Meta',bubbles:true}:input
   document.body.dispatchEvent(new KeyboardEvent('keyup',up))
   return consumed&&!creator.pressed&&!creator.keys.held.has(code)
  },[code,key,mac])
  assert.equal(released,true,code+' release')
  assert.deepEqual(await result(),expected)
 }
 // Page Down is blocked by the floor. The step still has an open
 // history group, so changing colour here must keep the colour even
 // though the final position and rotation equal the original values.
 await waitForCommand(page,2)
 const history=()=>page.evaluate(()=>creator.ed.history.length)
 const base=await history()
 await keyboard.down('PageDown')
 await keyboard.press('Tab')
 assert.equal(await history(),base)
 await keyboard.up('PageDown')
 await page.waitForFunction(()=>!creator.ed.stepping)
 const recoloured=await result()
 assert.notEqual(recoloured.c,painted.c)
 assert.deepEqual({...recoloured,c:painted.c},painted)
 assert.equal(await history(),base+1)
 await press('F3')
 assert.deepEqual(await result(),painted)
 for(const key of ['Insert','F8']){
  await press(key)
  assert.deepEqual(await result(),{...painted,pose:[73,1.2,122],n:2},key)
  await press('F3')
  assert.deepEqual(await result(),painted)
 }
 for(const key of ['F5','Delete','Backspace']){
  await press(key)
  assert.equal((await result()).n,0,key)
  await press('Control+z')
  assert.equal((await result()).n,1)
  await press('Control+y')
  assert.equal((await result()).n,0)
  await press('F3')
 }
 for(const key of ['F2','Home']){
  await page.evaluate(()=>creator.view.orbit(.34,.17))
  await press(key)
  await idle()
  assert(Math.abs(await page.evaluate(()=>creator.view.azimuth))<.001,key)
 }
 console.log('Keypad and cursor keys in eight directions, F2–F8, Insert, Delete and Home passed')
}

// Hold the simulation clock still between keyboard events so the same
// sequence is exercised on a fast desktop and a software WebGL runner.
export async function drivingKeys(page){
 const {keyboard}=page
 await page.evaluate(async()=>{
  const {make}=await import('/src/data.js')
  const b=make('transport/18031810_motorbike',[75,0,150])
  const pads=innerWidth===800?[]:[{connected:true,axes:[0,0],buttons:[]}]
  Object.defineProperty(navigator,'getGamepads',{configurable:true,value:()=>pads})
  creator.ed.commit([b],[b.id])
  creator.switch()
  const p=creator.play
  p.paused=true
  p.choose(p.units[0])
  p.takeControl()
  p.subject.runtime.clicked=true
  for(let i=0;i<14;i++)p.step()
 })
 assert.equal(await page.evaluate(()=>creator.play.input.joystick),true)
 // Browser reload and Find must not receive Build-only function keys
 // while Play has the keyboard. Dispatch cancellable events so a
 // regression reports the specific key without reloading the test.
 const ignored=await page.evaluate(()=>{
  const keys=['F3','F4','F5','F6','F7','F8','Delete','Insert','Tab','Enter']
  const defaults=[]
  for(const key of keys){
   const event={key,code:key,bubbles:true,cancelable:true}
   if(document.body.dispatchEvent(new KeyboardEvent('keydown',event)))defaults.push(key)
   document.body.dispatchEvent(new KeyboardEvent('keyup',event))
  }
  return [defaults,creator.ed.model.length,creator.play.controlled]
 })
 assert.deepEqual(ignored,[[],1,true])
 const advance=count=>page.evaluate(n=>{
  const p=creator.play,rt=p.subject.runtime
  for(let i=0;i<n;i++)p.step()
  const {markers,counters,props}=rt
  return {turn:counters[11]||0,pending:markers[15]||0,thrust:counters[10]||0,speed:props.SPEED,heading:rt.root.rot[1]}
 },count)
 const drift=await advance(0)
 const unplugged=page.viewportSize().width===800
 if(unplugged){
  assert(drift.turn<0&&drift.heading<0&&drift.speed>0,JSON.stringify(drift))
  assert.deepEqual(await page.evaluate(()=>creator.play.input.nJoy),[0,0,0])
 }else{
  assert.deepEqual(await page.evaluate(()=>creator.play.input.nJoy),[32768,32768,0])
  assert.equal(drift.turn,0)
 }
 await keyboard.down('ArrowUp')
 const straight=await advance(54)
 assert.equal(await page.evaluate(()=>creator.play.input.joystick),false)
 await keyboard.down('ArrowRight')
 const queued=await advance(10)
 // Full deflection has already reached the keyboard throttle cap.
 if(unplugged)assert.deepEqual([drift.thrust,straight.thrust,queued.thrust],[151,120,120])
 else assert(queued.thrust>straight.thrust)
 assert(queued.speed>straight.speed)
 assert.equal(queued.turn,0)
 assert.equal(queued.pending,1)
 await keyboard.up('ArrowUp')
 const first=await advance(1)
 assert.equal(first.turn,1)
 assert.equal(first.pending,0)
 const turned=await advance(31)
 assert.equal(turned.turn,14)
 assert.notEqual(turned.heading,straight.heading)
 await keyboard.up('ArrowRight')
 await keyboard.press('Space')
 const braked=await advance(1)
 assert.equal(braked.speed,0)
 assert.equal(braked.thrust,0)
 await keyboard.press('ArrowDown')
 const reverse=await advance(36)
 assert(reverse.speed<0)
 assert.equal(reverse.turn,0)
 // The measured Windows steering counter ticks once, both when
 // using a modified Home press and when asking the Wizard for help.
 const form=title=>page.getByRole('button',{name:title,exact:true})
 const pending=()=>page.evaluate(()=>[creator.play.cursor.markers[15]||0,creator.play.input.joystick])
 for(const modifier of [null,'Shift','Control','Alt','Meta']){
  const home=form('Home view')
  await home.hover()
  if(modifier)await keyboard.down(modifier)
  await page.mouse.down()
  assert.deepEqual(await pending(),[modifier?1:0,false],modifier)
  await page.mouse.up()
  if(modifier)await keyboard.up(modifier)
  assert.equal((await advance(1)).turn,modifier?1:0,modifier)
  assert.equal((await advance(18)).turn,0,modifier)
 }
 await form('Wizard help').click()
 assert.deepEqual(await pending(),[1,false])
 assert.equal((await advance(1)).turn,1)
 assert.equal((await advance(18)).turn,0)
 await form('Wizard help').click()
 assert.deepEqual(await pending(),[0,false])
 await page.evaluate(()=>creator.stopHelp())
 console.log('Modified Home and Wizard clicks reached the steering counter once')
 await keyboard.press('j')
 await advance(1)
 assert.equal(await page.evaluate(()=>creator.play.input.joystick),true)
 await keyboard.press('Numpad8')
 await advance(1)
 assert.equal(await page.evaluate(()=>creator.play.input.joystick),false)
 // A connected stick can take control with no preceding J or button.
 await page.evaluate(()=>{
  const pad={connected:true,axes:[.7,-1],buttons:[{pressed:false}]}
  Object.defineProperty(navigator,'getGamepads',{configurable:true,value:()=>[null,pad]})
 })
 try{
  await page.getByRole('button',{name:'User control',exact:true}).click()
  // The bike runs before 888. Its joystick writes counter 11,
  // changes the heading, then 888 recentres 11 in the same tick.
  const initial=await advance(0)
  const driven=await advance(24)
  const axes=()=>page.evaluate(()=>creator.play.input.nJoy)
  assert.deepEqual(await axes(),[55705,0,0])
  await page.evaluate(()=>{navigator.getGamepads()[1].connected=false})
  await advance(2)
  assert.deepEqual(await axes(),[55705,0,0])
  await page.evaluate(()=>{navigator.getGamepads()[1].connected=true})
  assert(driven.thrust>0&&driven.heading!==initial.heading,JSON.stringify(driven))
  assert.equal(driven.turn,0)
  await keyboard.press('ArrowLeft')
  await advance(1)
  assert.equal(await page.evaluate(()=>creator.play.subject.runtime.input.pad),false)
  await page.evaluate(()=>navigator.getGamepads()[1].buttons[0].pressed=true)
  await advance(1)
  assert.deepEqual(await axes(),[55705,0,1001])
  assert.equal(await page.evaluate(()=>creator.play.subject.runtime.input.pad),false)
  await advance(1)
  assert.equal(await page.evaluate(()=>creator.play.subject.runtime.input.pad),true)
  // Windows doesn't clear the last successful joyGetPosEx result
  // when LegoMode detaches the vehicle and returns to Build.
  const resumed=await page.evaluate(()=>{
   const pad=navigator.getGamepads()[1]
   pad.connected=false
   creator.switch()
   creator.switch()
   const p=creator.play
   p.paused=true
   p.choose(p.units[0])
   p.takeControl()
   p.subject.runtime.clicked=true
   for(let i=0;i<14;i++)p.step()
   return [p.input.nJoy,p.subject.runtime.input.connected,p.input.held.size,p.input.taps.size]
  })
  assert.deepEqual(resumed,[[55705,0,1001],false,0,0])
  await page.evaluate(()=>{
   const pad=navigator.getGamepads()[1]
   pad.connected=true
   pad.axes=[0,0]
   pad.buttons[0].pressed=false
  })
  await advance(2)
  assert.deepEqual(await axes(),[32768,32768,0])
  const mapped=await page.evaluate(()=>{
   const p=creator.play,pad=navigator.getGamepads()[1]
   return Array.from({length:17},(_,number)=>{
    pad.buttons=Array.from({length:16},(_,i)=>({pressed:i+1===number}))
    p.input.joystick=false
    p.step()
    const id=p.input.nJoy[2],changed=p.input.joystick
    p.step()
    return [id,changed,p.subject.runtime.input.pad]
   })
  })
  for(const [i,result]of mapped.entries()){
   const value=({1:1001,2:1002,4:1003,8:1004})[i]||0
   assert.deepEqual(result,[value,!!value,!!value],'WinMM button '+i)
  }
  const denied=await page.evaluate(()=>{
   Object.defineProperty(navigator,'getGamepads',{configurable:true,value:()=>{throw new DOMException('Denied','SecurityError')}})
   const p=creator.play
   p.step()
   return [p.subject.runtime.input.connected,p.input.nJoy]
  })
  assert.deepEqual(denied,[false,[32768,32768,0]])
  console.log('Controller button numbers 1–16, handoff and restricted gamepad access passed')
 }finally{
  await page.evaluate(()=>{delete navigator.getGamepads})
 }
 await page.evaluate(()=>creator.switch())
 assert.equal(await page.evaluate(()=>creator.ed.selected[0].key),'transport/18031810_motorbike')
 console.log('Throttle, pending steering, release, brake, reverse and Build selection passed')
}
