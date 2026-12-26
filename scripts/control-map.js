const $=id=>document.getElementById(id)
const {screens,topics,total}=JSON.parse($('data').textContent)
const groups={tools:'Tool bar',panel:'Side panel',world:'3D view',controls:'Navigation',overlay:'Settings'}
const section=c=>['Build / Play','Wizard help'].includes(c.name)?'Wizard':groups[c.area]
const make=(tag,text='')=>{
 const element=document.createElement(tag)
 element.textContent=text
 return element
}
const path=(w,tag,control)=>'#'+[w,tag,encodeURIComponent(control)].join('/')
const source=(id,title)=>{
 const a=make('a',title)
 a.href='index.html#'+id
 return a
}
let width,screenInfo,selected
for(const play of [false,true]){
 const group=make('optgroup')
 group.label=play?'Play':'Build'
 for(const s of screens.filter(x=>x.play===play))group.append(new Option(s.title,s.tag))
 $('scene').append(group)
}
const buttons=[...document.querySelectorAll('[data-width]')]
function visit(w,tag,name){
 const s=screens.find(t=>t.tag===tag)??screens[0]
 const c=s[w].controls.find(r=>r.name===name)?.name||s.focus
 const target=path(w,s.tag,c)
 if(location.hash===target)render()
 else location.hash=target
}
for(const button of buttons)button.onclick=()=>visit(+button.dataset.width,screenInfo.tag,selected.name)
$('scene').onchange=()=>{
 $('query').value=''
 visit(width,$('scene').value)
}
$('outlines').onchange=()=>{ $('spots').classList.toggle('outlined',$('outlines').checked) }

function detail(entry){
 const {name,disabled,key,form,checks,design,rect,help,events,code,scripts}=entry
 $('category').textContent=(screenInfo.play?'Play':'Build')+' · '+section(entry)
 $('name').textContent=name
 $('state').textContent=disabled?'Disabled on this screen':'Available on this screen'
 $('state').classList.toggle('off',disabled)
 $('help').textContent=topics[help]||''
 $('help').hidden=!help
 for(const [id,box] of [['measured',rect],['designed',design]]){
  const row=$(id)
  row.replaceChildren(row.firstElementChild,...box.map(v=>make('td',v)))
 }
 const hits=checks.replaceAll('0','').length
 $('coverage').textContent=hits+' of '+checks.length+' sample points reached this control in the browser.'
 const shifted=rect.some((v,i)=>v!==design[i])
 $('shift').textContent=!shifted?'':name==='3D world'&&screenInfo.tag==='settings'?
  'Settings resizes the 3D view while the panel is open.':'Loaded artwork and panel offsets can change the original form bounds.'
 $('form').replaceChildren(source('forms/'+form,form+'.'+key))
 $('events').replaceChildren(...events.map(([method,address])=>{
   const a=source('vb/'+form+'.'+method,method.slice(method.indexOf('_',key.split('(')[0].length)+1))
   a.title=form+'.'+method
   a.appendChild(make('span',address))
   return a
 }))
 $('code').replaceChildren(...code.map(file=>source('port/'+file,(file==='main'?'':'src/')+file+'.js')))
 const links=scripts.map(id=>source(id,id.split('_').slice(2).filter(t=>t!=='SCL').join(' ')))
 if(help)links.push(source('help/'+help,'Wizard help · '+help))
 $('references').replaceChildren(...links)
 $('other').hidden=!links.length
 $('detail').scrollTop=0
}
function list(){
 const query=$('query').value.trim().toLowerCase()
 const keys=query.split(/\s+/)
 const groups=new Map()
 for(const s of query?screens:[screenInfo]){
  for(const c of s[width].controls){
   const text=[c.name,c.key,c.form,s.title,...c.code,...c.events.flat(),c.help].join(' ').toLowerCase()
   if(query&&!keys.every(k=>text.includes(k)))continue
   const label=query?s.title:section(c)
   if(!groups.has(label))groups.set(label,[])
   const a=make('a',c.name)
   a.href=path(width,s.tag,c.name)
   a.classList.toggle('disabled',c.disabled)
   a.title=c.form+'.'+c.key
   if(c.disabled)a.setAttribute('aria-label',c.name+', disabled in this view')
   if(s===screenInfo&&selected.name===c.name)a.setAttribute('aria-current','true')
   a.addEventListener('click',()=>{
    if(innerWidth<=780)$('viewer').scrollIntoView({block:'start'})
   })
   groups.get(label).push(a)
  }
 }
 const previous=document.activeElement?.closest('#results a')
 const dest=$('results')
 dest.replaceChildren()
 if(!groups.size)dest.append(make('p','No matching controls.'))
 for(const [label,items]of groups)dest.append(make('h2',label),...items)
 const current=dest.querySelector('[aria-current]')
 if(previous&&current)current.focus({preventScroll:true})
 if(document.activeElement!==$('query')&&current&&innerWidth>=1080){
  const pos=current.getBoundingClientRect(),r=dest.getBoundingClientRect()
  if(pos.top<r.top||pos.bottom>r.bottom)dest.scrollTop+=pos.top-r.top-r.height/2
 }
}
$('query').oninput=()=>{ $('results').scrollTop=0;list() }

function image(){
 const data=screenInfo[width]
 const pic=$('picture')
 pic.alt='Windows edition of Creator, '+screenInfo.title
 pic.src='data:image/png;base64,'+data.image
 $('compare').href='../comparison.html#'+data.comparison
 $('hint').textContent='Select a control in the Windows screenshot to inspect its code. Positions and sizes are in pixels from the top left of the screen.'
 $('origin').textContent=data.run+' · Frame '+data.frame+' · '+(data.partial?'Controls compared outside the moving 3D view':'Full screen compared')+' in three browsers'
 const layer=$('spots')
 layer.replaceChildren()
 for(const c of data.controls){
  const b=make('button')
  b.title=c.name
  b.setAttribute('aria-label',c.name)
  b.onclick=()=>visit(width,screenInfo.tag,c.name)
  const [x,y,w,h]=c.rect
  const pc=x=>100*x/width+'%',py=y=>100*y/(width*.75)+'%'
  Object.assign(b.style,{left:pc(x),top:py(y),width:pc(w),height:py(h)})
  layer.append(b)
 }
}

function render(){
 let parts=[]
 try{parts=location.hash.slice(1).split('/').map(decodeURIComponent)}catch{}
 const [size,tag,name]=parts
 const w=size==='1024'?1024:800
 const s=screens.find(t=>t.tag===tag)||screens[0]
 const next=s[w].controls.find(t=>t.name===name)||s[w].controls.find(t=>t.name===s.focus)
 const url=path(w,s.tag,next.name)
 if(location.hash!==url)history.replaceState(null,'',url)
 const changed=s!==screenInfo||w!==width
 screenInfo=s
 width=w
 selected=next
 $('scene').value=s.tag
 for(const b of buttons)b.setAttribute('aria-pressed',String(width===+b.dataset.width))
 if(changed)image()
 for(const b of $('spots').children)b.setAttribute('aria-pressed',String(b.title===selected.name))
 list()
 detail(selected)
 document.title=selected.name+' · '+s.title+' | Creator control map'
 document.body.dataset.current=url.slice(1)
}
window.addEventListener('hashchange',render)
window.addEventListener('keydown',event=>{
 const key=event.key
 const search=$('query')
 if(event.altKey||event.ctrlKey||event.metaKey)return
 const active=document.activeElement
 const links=[...$('results').querySelectorAll('a')]
 if(key==='Escape'){
  search.value=''
  list()
  $('spots').querySelector('[aria-pressed=true]').focus()
  event.preventDefault()
 }else if(key==='/'&&active!==search){
  event.preventDefault()
  search.focus()
  search.select()
 }else if((key==='ArrowDown'||key==='ArrowUp')&&(active===search||links.includes(active))){
  event.preventDefault()
  const i=links.indexOf(active)+(key==='ArrowDown'?1:-1)
  if(i<0)search.focus()
  else links[Math.min(i,links.length-1)]?.focus()
 }else if(key==='Enter'&&active===search){
  event.preventDefault()
  links[0]?.click()
 }
})
render()
