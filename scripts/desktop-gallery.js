const $=id=>document.getElementById(id)
const report=JSON.parse($('data').textContent)
const number=n=>n.toLocaleString('en-US')
const titleFor={
 clockdash1024:'Driving after a crash · Returning to Standard',
 cabintrack1024:'Track the pilot and walker · Large layout',
 cabintrack800:'Track the pilot and walker · Small layout',
 cabinmix1024:'Changing seats · Three camera modes, large layout',
 cabinmix800:'Changing seats · Driver, pilot and walker',
 cabinclock800:'Selecting the driver · A saved world',
 rockclock1024:'Build and Play · Divider in the large layout',
 focusclock32:'Live views · Zoom and pan in true colour',
 rockclock800:'Build and Play · Last Build pixel and first Play pixel',
 clockfocus800:'Live views · Steering buttons on a small screen',
 focusclock1024:'Live views · Zoom and pan after a crash',
 clockfocus16:'Live views · Zoom and pan in 16-bit colour',
 cabinets:'Toy Box · Cupboards and drawers after a reload',
 painted:'Toy Box · Repaint a revolving door and save a copy',
 springangles:'Forklift and catapult · Save after turning the camera',
 'cabinet-early':'Toy Box · Door detail after an earlier camera step',
 legacyroles:'Toy Box · New jobs for older figures',
 neighbour1:'Toy Box · Truck collision and chain reaction',
 neighbour1order:'Toy Box · Flying cargo and wheels',
 neighbour1sort:'Toy Box · Overlapping blasts on the highway',
 neighbour1before:'Toy Box · Return during ignition',
 neighbour1early:'Toy Box · Return with cargo in flight',
 neighbour1return:'Toy Box · Return after landing',
 neighbour1reload:'Toy Box · Reopen the crash and drive again',
 neighbour2:'Toy Box · Remote aircraft over loose parts',
 neighbour3:'Toy Box · Three drivers on winding roads',
 neighbour4:'Toy Box · Traffic on the test track',
 neighbour5:'Toy Box · Flashing beacons by the garage',
 neighbour6:'Toy Box · Town with the striped tower',
 clocksites:'Town traffic · Two crashes',clockcars:'Town traffic · Flying bricks',
 clockwide:'Town traffic · Large RGB565',clockstreet:'Town traffic · Small RGB565',
 clocktown:'Town traffic · Large true colour',
 clockglass:'Truck · Three cameras',clockride:'Truck · Boarding',clockmirrors:'Truck · Six live cameras',
 clockempty:'Viewpoints · Empty monitors',clockdash:'Truck · Manual and automatic',clockview:'Viewpoints · Change seats',
 sortchopper:'Live cameras · A crash on the road',
 clockpilot:'Live cameras · Empty seat after impact',clockrotor:'Live cameras · Two cars collide',
 lampglass:'Helicopter · Switching the beacon',
 ignition1:'Starting the car · Early clicks',
 ignition3:'Starting the car · Driver and wheels',ignition4:'Starting the car · Large layout',
 clockflight:'Helicopter · Following a crash',clockheli:'Helicopter · Through the windscreen',
 'monitor-return':'Return from Viewpoints',
 'monitor-hit':'Clicking a charge through a monitor',
 'back-shelf':'Return to the shelf','hand-pass':'Moving into Play','hand-world':'World choice in Play',
 'hand-click':'Click into the scene','hand-move':'Hover before placing a brick',
 'hand-out':'Moving a loose brick outside the scene','hand-focus':'Shortcuts while browsing categories',
 'hand-tools':'Editing while picking','hand-keys':'Keyboard focus in the Toy Box',
 'import-paint':'Play with a painted truck','import-live':'Changing modes during import','import-swap':'Switch the chosen world',
 catalogue:'Toy Box categories','shelf-pick':'Picking and scrolling','my-box':'My Toy Box',
 alert:'Using controls under an alert','quit-input':'Editing with the exit question open',
 '32':'Build and Play · True colour','16':'Build and Play · RGB565',
 edits:'Build with bricks',cards:'Toy box categories',vehicle:'Paint and turn the truck',combined:'Combine models',
 shortcuts:'Keyboard shortcuts',reopened:'Reopen the stack',truck:'Reopen the truck',multiple:'Multiple selection',
 instructions:'Building instructions',climb:'Lift a stack',drag:'Drag bricks','key-timing':'Hold and release keys',
 'key-overlap':'Overlapping shortcuts · Turn and colour',
 'key-modifiers':'Overlapping shortcuts · Undo and redo',
 'stackbuttons':'Two-button drag · Changing height',
 'stackshift':'Stud guides · Moving with Shift',
 'stacklock':'Stud joins · Holding both buttons',
 'mouse-camera':'Mouse camera · Middle button',
 'mouse-edge':'Mouse camera · Cross the border',
 'roadclass':'Trainer · Driving and daylight',
 'linkclass':'Trainer · Advanced selection and explosions',
 'dressclass':'Trainer · Editing a minifigure',
 'chooseclass':'Trainer · Choosing and editing',
 'moveclass':'Trainer · Navigation and cameras',
 'firstbuild':'Trainer · Building a world',
 'steerroad':'Steering and braking',
 swaps:'My Toy Box · Five saves and four world changes',
 aimsave:'Target world · Save and reopen in My Toy Box',
 bullseye:'Target world · Four catapult launches',
 bullseyehi:'Target world · Aiming the rotating catapult',
 bullseyetrack:'Target world · Six drags along the firing line',
 bullseyeflight:'Target world · Flying pieces after a direct hit',
 bullseyelanding:'Target world · Every bounce and landing',
 bullseyepool:'Target world · When 62 pieces take flight',
 salvolo:'Catapults · Two shots land together',
 salvohi:'Catapults · Two shots land separately',
 radioroad:'Remote control aerial · Car without a driver',
 radioflight:'Remote control aerial · Aircraft without a pilot',
 'steeringclock':'Home and Wizard steering',
 'extra-buttons':'Mouse presses and confirmations',
 'target-keys':'Shortcuts while targeting',
 'target-repeat':'Repeated Target clicks',
 'right-edits':'Right-click editing',
 'middle-menu':'Middle mouse button',
 'right-menu':'Right-click menus',
 'advanced':'Advanced Choose buttons',
 'version':'Hidden CD version panel',
 'key-change':'Changing direction during a move',
 'key-paint':'Colour while lifting',
 'key-motion':'Turning during a move',
 'key-priority':'Overlapping shortcuts · Copy and delete',
 'instruction-keys':'Keyboard in Building Instructions',
 edges:'Button edges · Choose, Toy Box, Undo and Redo',
 examkeys:'Examine · Press another control during a turn',
 targetbuttons:'Target · Hold and release',
 targetedge:'Target · Leave the viewer before picking',
 nav:'Move and zoom',aim:'Target a model',day:'Day and night',rocker:'Build and Play switch',pin:'Join pins',studs:'Join studs',
 return:'Return from Play',repeat:'Repeat Play',sliders:'Settings sliders',figure:'Design a minifigure',place:'Place two pieces',
 arena:'Turning and placing at the world edge',
 roadcopy:'Copy a curved road near the wall',
 carry:'Lift a chain and move it over a truck',
 pairride:'Move the van and helicopter together',
 pairturn:'Rotate two vehicles and lift out the driver',
 pairmodel:'Save the helicopter, both vehicles, and the driver',
 solomodel:'Save a brick, turn it, copy it, and change the colour',
 copytrash:'Delete the lower brick and copy the upper brick',
 copybranch:'Copy after Undo and replace the redo history',
 deleteafter:'Delete the last brick and save the world again',
 charges:'Detonator panel',charge:'Single charge',unlit:'Unlit charge',chargepoint:'Detonate a group',
 action:'Action bricks',early:'Initial orbit',tower:'Tower in motion',camera:'Cameras at dusk and dawn',
 wheel:'Driver cameras',street:'Driving down the lane',runway:'Flying a helicopter',walkway:'Walking between posts',
 dash:'Driving controls',cabin:'Choose a driver',prompt:'Lessons and prompts','prompt-disc':'Confirmation prompts',
 props:'Moving parts',fixedback:'Return from a fixed view',joints:'Hinges in motion',driverback:'Return from driving',
 springs:'Forklift and catapult',ball:'Navigation ball',wand:'Wizard help',lens:'Camera controls',
 sweep:'Dragging across lights',chords:'With both mouse buttons',turn:'Turning with two buttons',tap:'Door and drawer timing',palms:'Bending two palms',lamps:'Flashing lights',powered:'Powered hinges',fuse:'Timed explosion',noweb:'Blocked browser window'
}
const words=s=>s.replace(/-/g,' ').replace(/^./,letter=>letter.toUpperCase())
const scenes=Object.entries(report.checks).flatMap(([profile,list])=>{
 const [w,...parts]=profile.split('-'),category=parts.join('-'),width=Number(w),height=width*3/4
 const world=category.match(/^stock(\d+)(-disc)?$/)
 const display=category.match(/^display(play)?(\d+)$/)
 let label=titleFor[category]||words(category)
 if(world)label='World '+(Number(world[1])+1)+(world[2]?' · Disc view':'')
 if(display){
  const number=Number(display[2])
  const angle=Math.floor(number/10)*90
  label='Mixed catalogue · Set '+String(1+number%10).padStart(2,'0')+
   (angle?' · Turned '+angle+'°':' · Starting angles')+
   (display[1]?' · Return from Play':'')
 }
 return list.map(([name,guest,web,count,mask])=>({
  id:profile+'/'+name,profile,label,width,height,name,guest,web,count,mask,
  keywords:[label,w,height,profile,name,words(name),guest.split('/')[2]].join(' ').toLowerCase()
 }))
})
for(const name of Object.keys(report.engines))$('engine').add(new Option(name,name))
$('totals').textContent=number(report.full)+' full screens · '+number(report.panels)+' controls only'
$('report').textContent='The last check compared '+number(report.pixels)+' RGB pixels per browser across '+number(report.full)+' full screens and '+number(report.panels)+' sets of controls. All compared pixels matched in '+Object.keys(report.engines).join(', ').replace(/, ([^,]+)$/,' and $1')+'.'
$('date').textContent='Verified '+new Date(report.date).toLocaleString('en-GB')+' local time. This report describes the saved images at that time.'
$('about').onclick=()=>document.querySelector('dialog').showModal()

let current,visible,sequence=0,percent=50
const frame=$('frame'),split=$('split')
function divide(n){
 percent=Math.max(0,Math.min(100,n))
 frame.style.setProperty('--pos',percent+'%')
 split.setAttribute('aria-valuenow',Math.round(percent))
 split.setAttribute('aria-valuetext',Math.round(percent)+'% Windows')
}
function mode(value){
 frame.dataset.mode=value
 split.hidden=value!=='split'
 if(split.hidden)frame.style.removeProperty('--pos')
 else divide(percent===0||percent===100?50:percent)
 for(const button of document.querySelectorAll('[data-mode]:is(button)')){
  button.setAttribute('aria-pressed',button.dataset.mode===value)
 }
}
for(const button of document.querySelectorAll('#modes button'))button.onclick=()=>mode(button.dataset.mode)
mode('split')
function slide(e){
 const box=frame.getBoundingClientRect()
 divide((e.clientX-box.left)/box.width*100)
}
frame.onpointerdown=e=>{
 if(e.button!==0||split.hidden)return
 frame.setPointerCapture(e.pointerId)
 slide(e)
}
frame.onpointermove=e=>{if(frame.hasPointerCapture(e.pointerId))slide(e)}
split.onkeydown=e=>{
 const pos={ArrowLeft:percent-2,ArrowRight:percent+2,Home:0,End:100}[e.key]
 if(pos!==undefined){e.preventDefault();e.stopPropagation();divide(pos)}
}

function activate(s){
 current=s
 const selector='a[data-profile="'+s.profile+'"]'
 $('scenes').querySelector('a[aria-current]')?.removeAttribute('aria-current')
 const row=$('scenes').querySelector(selector)
 if(row){
  row.setAttribute('aria-current','page')
  const container=$('scenes').getBoundingClientRect(),box=row.getBoundingClientRect()
  if(box.bottom>container.bottom||box.top<container.top)$('scenes').scrollTop+=box.top-container.top-container.height/2+box.height/2
 }
 const matches=visible.filter(v=>v.profile===s.profile)
 $('position').textContent=(matches.indexOf(s)+1)+' of '+matches.length
 $('back').disabled=$('next').disabled=visible.length<2
 $('scene').textContent=s.label+' · '+s.width+' × '+s.height
 $('title').textContent=words(s.name)
 document.title=words(s.name)+' · '+s.label+' · Creator'
 document.querySelector('main').style.setProperty('--natural',s.width+'px')
 showPair()
}
async function showPair(){
 const id=++sequence,s=current,engine=$('engine').value
 $('cd').href=s.guest
 $('port').href='frames/'+report.engines[engine]+s.web
 $('port').textContent=engine+' PNG'
 const status=$('result')
 status.textContent='Loading captures…'
 frame.setAttribute('aria-busy','true')
 delete frame.dataset.loaded
 $('exclude').hidden=true
 $('tip').replaceChildren()
 // Load into new image elements, then switch the pair together. Firefox can
 // finish decoding the old src while the replacement is still pending.
 const load=(id,url)=>new Promise((resolve,reject)=>{
  const img=new Image()
  img.id=id
  img.draggable=false
  img.alt=$(id).alt
  img.onload=()=>resolve(img)
  img.onerror=reject
  img.src=url
 })
 try{
  const pair=await Promise.all([load('guest',$('cd').href),load('browser',$('port').href)])
  if(sequence!==id)return
  if(pair.some(i=>i.naturalWidth!==s.width||i.naturalHeight!==s.height))throw Error('Capture size changed')
  for(const img of pair)$(img.id).replaceWith(img)
  if(s.mask){
   const [x,y,w,h]=s.mask
   Object.assign($('exclude').style,{left:x/s.width*100+'%',top:y/s.height*100+'%',width:w/s.width*100+'%',height:h/s.height*100+'%'})
   $('exclude').hidden=false
  }
  status.dataset.kind=s.mask?'panel':'full'
  status.textContent=(s.mask?'Controls only · ':'Full screen · ')+number(s.count)+' pixels matched'
  const tip=$('tip')
  if(s.mask){
   tip.textContent='The dashed box excludes the moving scene. '
   const [target,changed]=report.companions[s.id]
   const link=document.createElement('a')
   link.href='#'+target
   link.textContent='See the full screen in another run'
   tip.append(link,changed?' with different instrument readings.':' with identical controls.')
   link.title=changed?number(changed)+' instrument pixels differ between the two Windows runs.':'All controls match between the two Windows runs.'
  }else tip.textContent='Drag the divider to compare. Use the arrow keys to step through captures.'
  frame.dataset.loaded=s.id+'/'+engine
 }catch(e){
  if(sequence!==id)return
  $('guest').hidden=$('browser').hidden=true
  status.dataset.kind='error'
  status.textContent='Could not open this pair. Check the local PNG files.'
  $('tip').textContent=s.guest+' · '+s.web
 }finally{
  if(sequence===id)frame.setAttribute('aria-busy','false')
 }
}
$('engine').onchange=showPair

function renderList(){
 const terms=$('search').value.toLowerCase().trim().split(/\s+/)
 const size=$('size').value,scope=$('scope').value
 visible=scenes.filter(s=>(!size||size===String(s.width))&&(!scope||scope===(s.mask?'panel':'full'))&&terms.every(t=>s.keywords.includes(t)))
 // Prefer complete words when available. For instance, “second bend”
 // should choose the bend, even if the whole series is called Bending.
 // Keep substring searches for unfinished words and file names.
 if(terms[0]&&visible.length>1){
  const exact=visible.filter(s=>{
   const tokens=s.keywords.split(/\W+/)
   return terms.every(t=>tokens.includes(t))
  })
  if(exact.length)visible=exact
 }
 $('count').textContent=number(visible.length)+' of '+number(scenes.length)+' captures'
 const groups=new Map()
 for(const item of visible){
  if(!groups.has(item.profile))groups.set(item.profile,[])
  groups.get(item.profile).push(item)
 }
 const items=[]
 for(const rows of groups.values()){
  const first=rows[0],link=document.createElement('a')
  link.href='#'+first.id
  link.dataset.profile=first.profile
  link.title=first.profile+' · '+rows.length+' captures'
  const name=document.createElement('span'),size=document.createElement('small')
  name.textContent=first.label
  size.textContent=first.width+'×'+first.height
  link.append(name,size)
  items.push(link)
 }
 if(!items.length){
  const empty=document.createElement('p')
  empty.textContent='No matching scenes. Clear a filter to see more.'
  items.push(empty)
 }
 $('scenes').replaceChildren(...items)
}
// Keep the pictures responsive when typing or holding an arrow key.
// WebKit limits how often a page can replace the current history entry.
let updateURL,lastURL=-Infinity
function remember(){
 clearTimeout(updateURL)
 updateURL=undefined
 if(current&&location.hash!=='#'+current.id){
  history.replaceState(null,'','#'+current.id)
  lastURL=performance.now()
 }
}
function navigate(s,replace=false){
 if(!s)return
 if(!replace&&updateURL)remember()
 if(!replace&&location.hash!=='#'+s.id)location.hash=s.id
 activate(s)
 if(replace&&!updateURL){
  const wait=150-(performance.now()-lastURL)
  if(wait<=0)remember()
  else{
   // An outside link or Back can change the fragment between this
   // request and hashchange. Do not overwrite the new destination.
   const source=location.hash
   updateURL=setTimeout(()=>{
    if(location.hash===source)remember()
    else updateURL=undefined
   },wait)
  }
 }
}
document.addEventListener('click',e=>{
 if(updateURL&&e.target.closest('a[href^="#"]'))remember()
},true)
function filter(){
 renderList()
 if(!visible.length){
  $('back').disabled=$('next').disabled=true
  $('position').textContent='0 of 0'
  return
 }
 const near=current&&visible.find(s=>s.name===current.name&&s.profile.split('-').slice(1).join('-')===current.profile.split('-').slice(1).join('-'))
 navigate(visible.includes(current)?current:near||visible[0],true)
}
function fromHash(){
 clearTimeout(updateURL)
 updateURL=undefined
 const s=scenes.find(s=>s.id===location.hash.slice(1))||scenes.find(s=>s.id==='800-32/build')||scenes[0]
 if(!visible?.includes(s)){
  $('search').value=$('size').value=$('scope').value=''
  renderList()
 }
 if(s!==current)navigate(s,true)
}
function step(delta,repeated=false){
 if(!visible.length)return
 navigate(visible[(visible.indexOf(current)+visible.length+delta)%visible.length],repeated)
}
$('search').oninput=filter
$('size').onchange=$('scope').onchange=filter
$('back').onclick=()=>step(-1)
$('next').onclick=()=>step(1)
window.addEventListener('hashchange',fromHash)
window.addEventListener('keydown',e=>{
 if(e.ctrlKey||e.metaKey||e.altKey||e.target.matches('input,select')||document.querySelector('dialog').open)return
 if(e.key==='/'){e.preventDefault();$('search').focus();$('search').select()}
 if(e.key==='ArrowRight'||e.key==='ArrowLeft'){e.preventDefault();step(e.key==='ArrowRight'?1:-1,e.repeat)}
})
fromHash()
