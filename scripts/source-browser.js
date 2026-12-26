'use strict'

const el=id=>document.getElementById(id)
const pagePayload=JSON.parse(el('payload').textContent)
el('payload').remove()
const cache = new Map()

async function unpack(name) {
  const bytes=Uint8Array.from(atob(pagePayload[name]),c=>c.charCodeAt(0))
  const stream=new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'))
  return new Response(stream).json()
}

function pageGroup(name){
  // Keep decompressed code for only the last few modules.
  const contents=cache.get(name) || unpack(name)
  cache.delete(name)
  cache.set(name,contents)
  if(cache.size>4)cache.delete(cache.keys().next().value)
  return contents
}

function node(type,value,css){
  const result=document.createElement(type)
  if(value != null)result.textContent=value
  if(css)result.className=css
  return result
}

function problem(error){
  el('title').textContent='Could not read this source'
  el('detail').textContent=String(error)
  console.error(error)
}

const keywords=/\b(?:if|then|elseif|end|else|sub|function|return|switch|case|default|break|goto|for|to|next|while|do|loop|struct|const|let|var|class|new|import|export|from|async|await|continue|void|short|int|uint|char|float|double|boolean|byte|unsigned|null|true|false|undefined\d*|push|pop|test|jne|je|jmp|add|mov|cmp|lea|call|ret)\b/iy
const lex=/(?:\/\/|'(?= @)).*|\/\*.*?(?:\*\/|$)|(?:"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*')|#\d+\w*|\b[a-z_]\w*\b|\b(?:0x[0-9a-f]+|[0-9][0-9a-f]*)\b/ig

function colorLine(line,mode){
  const span=node('span',null,'line')
  if(mode.block || (mode.vb && /^\s*'/.test(line))){
    if(line.includes('*/'))mode.block=false
    span.append(node('span',line,'comment'))
    return span
  }
  let position=0
  for(const match of line.matchAll(lex)){
    if(match.index<position)continue
    const word=match[0]
    if(mode.scriptCalls){
      const call=mode.scriptCalls.get(word)
      const object=word.match(/^#(\d+)/)?.[1]
      const target=call&&line[match.index+word.length]==='('?call:
        object?byId.get(mode.script.objects[object]):null
      if(target){
        span.append(line.slice(position,match.index),sourceRef(word,target,call?'Open native operation':'Open object script'))
        position=match.index+word.length
        continue
      }
    }
    if(mode.assembly){
      if(match.index===0&&mode.statements.has(word)){
        span.append(addressLink(word,'vb',word))
        position=word.length
        continue
      }
      if(word.startsWith('0x')&&/^[0-9a-f]{8}\s+call\s+$/.test(line.slice(0,match.index))){
        const routine=mode.calls?.get(Number(word))
        if(routine){
          const link=node('a',word)
          link.href='#'+encodeURI(routine.id)
          link.title='Call '+routine.title
          span.append(line.slice(position,match.index),link)
          position=match.index+word.length
          continue
        }
      }
      if(word.startsWith('0x')&&/^[0-9a-f]{8}\s+j\w+\s+$/.test(line.slice(0,match.index))
        &&mode.assembly.includes(Number(word))){
        span.append(line.slice(position,match.index),addressLink(word,'asm',word.slice(2).padStart(8,'0')))
        position=match.index+word.length
        continue
      }
    }
    if(mode.resources){
      const value=word.startsWith('"')?word.slice(1,-1):word
      const prefix=line.slice(0,match.index)
      const id=/GoTo\($/.test(prefix)?'lessons/'+value:
        /LoadResString\($/.test(prefix)?'strings/'+value:
        /LoadResPicture\($/.test(prefix)?'pictures/'+value.replace('{width}','800').toUpperCase():
        /^"10\d{3}"$/.test(word)?'help/'+value:''
      const asset=mode.resources.get(id)
      if(asset){
        span.append(line.slice(position,match.index))
        const a=node('a',word)
        a.href='#'+encodeURI(id)
        a.title=asset.title
        span.append(a)
        position=match.index+word.length
        continue
      }
    }
    // VB statements and the form tables share qualified names. Only
    // link procedures that the extracted events or call graph identify.
    if((mode.procedures||mode.members)&&line[match.index+word.length]==='.'){
      const qualified=line.slice(match.index).match(/^[a-z_]\w*\.[a-z_]\w*/i)?.[0]
      const field=mode.members?.get(qualified?.replace(/^Me\./,mode.owner+'.'))
      const item=field||mode.procedures?.get(qualified)
      if(item){
        if(match.index>position)span.append(line.slice(position,match.index))
        const a=node('a',qualified)
        a.href='#'+item.id
        a.title=field?'Open '+item.title:'Open procedure at '+item.tag
        span.append(a)
        position=match.index+qualified.length
        continue
      }
    }
    keywords.lastIndex=0
    let css
    if(word.startsWith('/')|| (mode.vb&&word.startsWith("'"))){
      css='comment'
      if(word.startsWith('/*')&&!word.endsWith('*/'))mode.block=true
    }
    else if(word[0]==='"'||word[0]==="'")css='quoted'
    else if(/^\d/.test(word))css='literal'
    else if(keywords.test(word))css='keyword'
    const symbol=mode.variables?.get(word)
    if(symbol&&line[match.index-1]!=='.'){
      if(match.index>position)span.append(line.slice(position,match.index))
      const a=node('a',word)
      a.href='#'+symbol.id
      a.title='Global variable at '+symbol.tag
      span.append(a)
      position=match.index+word.length
      continue
    }
    if(!css)continue
    if(match.index>position)span.append(line.slice(position,match.index))
    if(css==='comment'&&mode.vb){
      span.append(node('span',line.slice(match.index),css))
      return span
    }
    span.append(node('span',word,css))
    position=match.index+word.length
  }
  if(position<line.length)span.append(line.slice(position))
  return span
}

// In a VB procedure an @ label denotes the exact original instruction.
// A merge can produce several recovered statements at one location.
function addressLink(label,view,site){
  const a=node('a',label,'address')
  a.href='#'+encodeURI(active)+'?'+view+'='+site
  a.title=(view==='vb'||view==='scl'?'Show pseudocode at ':'Show instruction at ')+site
  return a
}

function calledRoutines(key,entry){
  // Only direct calls to a known procedure from this module. Include
  // the recursive call omitted by the index's no-self-link rule.
  const ids=[key,...(entry.links.Calls||[])]
  const rows=ids.map(id=>byId.get(id)).filter(t=>t?.instructions)
  return new Map(rows.map(t=>[parseInt(t.tag,16),t]))
}

// Superscape stores an expression as postfix operations. Its statement
// label points to the final instruction. The importer verifies that the
// stack is empty there, so each operand can link back to that statement.
function scriptListing(entry){
  const ops=new Map(),expressions=new Map()
  const labels=new Set(Array.from(entry.tabs[0][1].matchAll(/^(\d{5})\s/gm),m=>m[1]))
  let pending=[]
  for(const line of entry.tabs[1][1].split('\n').slice(1)){
    const [,pc,space,code,body]=line.match(/^(\d{5})( +)(\d+)(.*)$/)
    const target=byId.get(index.operations[code])
    const row={pc,space,code,body,target}
    if(code==='239')row.object=byId.get(entry.objects[body.match(/# (\d+)$/)?.[1]])
    ops.set(pc,row)
    // resume and init carry hidden interpreter data. There is no
    // statement for them in the track of executable expressions.
    if(code==='14'||code==='16')continue
    pending.push(row)
    if(!labels.has(pc))continue
    const calls=new Map()
    for(const part of pending){
      part.statement=pc
      if(part.code>=1024&&part.target)calls.set(part.target.title,part.target)
    }
    expressions.set(pc,calls)
    pending=[]
  }
  return {ops,expressions,objects:entry.objects}
}

function sourceRef(label,target,description){
  const link=node('a',label)
  link.href='#'+encodeURI(target.id)
  link.title=description+' · '+target.title+' · '+target.tag
  return link
}

function operationLine(op){
  const row=node('span',null,'line')
  row.append(op.statement?addressLink(op.pc,'scl',op.statement):node('span',op.pc,'literal'),op.space)
  row.append(op.target?sourceRef(op.code,op.target,'Open native operation'):op.code)
  const dest=op.body.match(/→ (\d{5})$/)?.[1]
  if(dest)row.append(op.body.slice(0,-5),addressLink(dest,'op',dest))
  else if(op.object){
    const id=op.body.slice(op.body.lastIndexOf(' ')+1)
    row.append(op.body.slice(0,-id.length),sourceRef(id,op.object,'Open object script'))
  }else row.append(op.body)
  return row
}

function scriptLine(line,mode,pc){
  if(mode.instructions)return operationLine(mode.script.ops.get(pc))
  const calls=mode.script.expressions.get(pc)
  const row=colorLine(line.slice(5),{...mode,scriptCalls:calls})
  row.prepend(addressLink(pc,'op',pc))
  return row
}

function listingLine(line,mode,site){
  if(mode.shortcuts){
    const parts=line.match(/^([0-9a-f]{4})   (.{19})(.*)$/)
    const target=parts&&byId.get('keys/'+parts[1])
    if(target){
      const row=node('span',null,'line')
      const key=parts[2].trimEnd()
      row.append(node('span',parts[1],'literal'),'   ',sourceRef(key,target,'Inspect command'),parts[2].slice(key.length),parts[3])
      return row
    }
  }
  if(mode.binding&&line.startsWith('Run       CFG program ')){
    const row=node('span',null,'line')
    row.append(line.slice(0,10),sourceRef(line.slice(10),mode.binding,'Inspect script'))
    return row
  }
  const pc=mode.script&&line.match(/^(\d{5})\s/)?.[1]
  if(pc){
    const row=scriptLine(line,mode,pc)
    row.dataset.address=pc
    if(site===pc)row.classList.add('located')
    return row
  }
  const address=mode.assembly?line.match(/^[0-9a-f]{8}\b/)?.[0]:
    mode.pseudocode?line.match(/  ' @([0-9a-f]{8})$/)?.[1]:null
  const row=colorLine(mode.pseudocode&&address?line.slice(0,-9):line,mode)
  if(address){
    row.dataset.address=address
    if(mode.pseudocode)row.append(addressLink('@'+address,'asm',address))
    if(address===site)row.classList.add('located')
  }
  return row
}

let index,byId,matches,active,current,tabText,chunkTimer,searchAt,scriptAt
const query=el('query')
const scope=el('group')
const number=value=>value.toLocaleString('en-US')
const resultList=el('results')
const batchSize=150
let drawn=0

function reference(item,sidebar=false){
  const a=node('a')
  a.href='#'+encodeURI(item.id)
  const where=sidebar&&searchAt&&item.instructions?.includes(searchAt)&&searchAt!==item.instructions[0]
    ?searchAt.toString(16).padStart(8,'0'):null
  if(where)a.href+='?asm='+where
  const offset=sidebar&&scriptAt&&item.tag===scriptAt.tag&&item.offsets?.includes(scriptAt.value)?scriptAt.pc:null
  if(offset)a.href+='?op='+offset
  a.dataset.id=item.id
  a.append(node('strong',item.title))
  if(item.tag!=='JS'||sidebar)a.append(node('small',index.groups[item.group].title+' · '+(offset?item.tag+':'+offset:where||item.tag)))
  if(sidebar&&active===item.id)a.setAttribute('aria-current','page')
  return a
}

function appendBatch(){
  resultList.querySelector('button')?.remove()
  const fragment=document.createDocumentFragment()
  const end=Math.min(drawn+batchSize,matches.length)
  for(;drawn<end;drawn++)fragment.append(reference(matches[drawn],true))
  if(drawn<matches.length){
    const next=node('button','More results')
    next.addEventListener('click',appendBatch)
    fragment.append(next)
  }
  resultList.append(fragment)
}

function filter(){
  const words=query.value.trim().toLowerCase().split(/\s+/).map(w=>w.replace(/^0x(?=[0-9a-f]+$)/,''))
  const address=words.find(w=>/^[0-9a-f]{6,8}$/.test(w))
  searchAt=address?parseInt(address,16):0
  // Script numbers and offsets are decimal and local to one bytecode image.
  const token=words.find(w=>/^\d{1,3}:\d{1,5}$/.test(w))
  scriptAt=null
  if(token){
    const [id,offset]=token.split(':')
    scriptAt={tag:id.padStart(3,'0'),pc:offset.padStart(5,'0'),value:Number(offset)}
  }
  matches=index.items.filter(t=>(!scope.value||t.group===scope.value)&&words.every(w=>
    w===token?t.tag===scriptAt.tag&&t.offsets?.includes(scriptAt.value):
    t.search.includes(w)||w===address&&t.instructions?.includes(searchAt)))
  el('count').textContent=number(matches.length)+(matches.length===1?' match':' matches')
  drawn=0
  resultList.replaceChildren()
  resultList.scrollTop=0
  appendBatch()
}

function showTab(id,site){
  const [name,text]=current.tabs[id]
  tabText=text
  el('copy').textContent='Copy'
  const tabs=el('tabs')
  Array.from(tabs.children).forEach((b,i)=>b.setAttribute('aria-pressed',String(i===id)))
  const pre=el('code')
  const code=node('code')
  const lines=text.split('\n')
  const mode={block:false,vb:name==='Pseudocode'||name==='Statements'}
  const item=byId.get(active)
  if(name==='Shortcuts'&&item.id==='keys/viewer')mode.shortcuts=true
  if(name==='Command')mode.binding=byId.get(current.links['Configuration script']?.[0])
  if((item.group==='scl'||item.group==='cfg')&&id<=1){
    mode.script=scriptListing(current)
    mode.instructions=id===1
    mode.vb=false
  }
  if(item.instructions){
    if(name==='Pseudocode')mode.pseudocode=true
    if(name==='Assembly'){
      mode.assembly=item.instructions
      mode.calls=calledRoutines(active,current)
      mode.statements=new Set(Array.from(current.tabs[0][1].matchAll(/  ' @([0-9a-f]{8})$/gm),m=>m[1]))
    }
  }
  if(['Pseudocode','Events','Helpers','Form binding','Method table'].includes(name)){
    const groups=['Calls','Called by','Event handlers','Form helpers']
    const ids=groups.flatMap(k=>current.links[k]||[]).filter(id=>id.startsWith('vb/'))
    mode.procedures=new Map(ids.map(id=>[byId.get(id).title,byId.get(id)]))
  }
  if(name==='Actions'){
    mode.resources=new Map((current.links['Goes to']||[]).map(key=>[key,byId.get(key)]))
  }
  if(name==='Pseudocode'||name==='Fields'){
    mode.owner=byId.get(active).title.split('.')[0]
    mode.members=new Map((current.links['Object fields']||[]).map(id=>[byId.get(id).title,byId.get(id)]))
  }
  if(name==='Pseudocode'){
    mode.resources=new Map(['Messages','Picture loads','Wizard topics']
      .flatMap(label=>current.links[label]||[]).map(key=>[key,byId.get(key)]))
    mode.variables=new Map((current.links['Global variables']||[]).map(id=>[byId.get(id).title,byId.get(id)]))
  }
  clearTimeout(chunkTimer)
  pre.replaceChildren(code)
  if(name==='Picture'&&current.png){
    const preview=node('span',null,'preview')
    const image=node('img')
    image.alt=byId.get(active).title
    image.src='data:image/png;base64,'+current.png
    preview.append(image)
    pre.prepend(preview)
  }
  pre.scrollTo(0,0)
  let offset=0,located=false
  function render(){
    const part=document.createDocumentFragment()
    const end=Math.min(lines.length,offset+300)
    for(;offset<end;offset++)part.append(listingLine(lines[offset],mode,site))
    code.append(part)
    if(site&&!located){
      const hit=code.querySelector('.located')
      if(hit){
        located=true
        hit.tabIndex=-1
        hit.setAttribute('aria-current','location')
        hit.focus({preventScroll:true})
        const box=hit.getBoundingClientRect()
        pre.scrollTop+=box.top-pre.getBoundingClientRect().top-(pre.clientHeight-box.height)/2
      }
    }
    if(offset<lines.length)chunkTimer=setTimeout(render,0)
  }
  render()
}


async function openEntry(){
  let id
  try{id=decodeURIComponent(location.hash.slice(1))}catch{}
  const route=/^(vb\/[^?]+)\?(?:(asm|vb)=([0-9a-f]{8})|view=(\d+))$/i.exec(id)
    ||/^((?:scl|cfg)\/[^?]+)\?(?:(op|scl)=(\d{5})|view=(\d+))$/i.exec(id)
  if(route)id=route[1]
  const item=byId.get(id)||byId.get('legocad.dll/10004250')||byId.get('scl/004_913_SCL_Master_Controller')||index.items[0]
  if(item.id==='keys/viewer'&&(!active||!active.startsWith('keys/'))){
    scope.value='keys'
    query.value=''
    filter()
  }
  active=item.id
  resultList.querySelector('[aria-current]')?.removeAttribute('aria-current')
  const visible=resultList.querySelector('a[data-id="'+CSS.escape(active)+'"]')
  if(visible)visible.setAttribute('aria-current','page')
  const data=await pageGroup(item.group)
  if(active!==item.id)return
  current=data[item.id]
  const module=index.groups[item.group]
  document.title=item.title+' · Creator'
  el('title').textContent=item.title
  el('context').textContent=module.title+'  /  '+item.tag
  el('location').textContent=current.source
  el('detail').textContent=current.detail
  el('title').parentElement.scrollTop=0
  const refs=el('refs')
  refs.replaceChildren()
  for(const [relation,other] of Object.entries(current.links)){
    const section=node('section')
    section.append(node('h3',relation+' · '+number(other.length)))
    for(const rid of other)section.append(reference(byId.get(rid)))
    refs.append(section)
  }
  if(!refs.firstChild)refs.append(node('p','No direct references in this index.'))
  refs.parentElement.scrollTop=0
  const tabs=el('tabs')
  tabs.replaceChildren()
  current.tabs.forEach(([name],i)=>{
    const b=node('button',name)
    b.addEventListener('click',()=>{
      if(route)location.hash=encodeURI(item.id)+(i?'?view='+i:'')
      else showTab(i)
    })
    tabs.append(b)
  })
  tabs.scrollLeft=0
  const tab=['asm','op'].includes(route?.[2]?.toLowerCase())?1:Number(route?.[4])||0
  showTab(current.tabs[tab]?tab:0,route?.[3]?.toLowerCase())
  document.body.dataset.current=item.id
}

async function copyView(){
  const text=tabText
  let success=false
  try{
    await navigator.clipboard.writeText(text)
    success=true
  }catch{
    const area=node('textarea')
    area.value=text
    area.style.position='fixed'
    area.style.top='0'
    document.body.append(area)
    area.select()
    try{success=document.execCommand('copy')}finally{area.remove()}
    el('copy').focus()
  }
  if(tabText===text)el('copy').textContent=success?'Copied':'Copy failed'
}

async function start(){
  index=await unpack('index')
  byId=new Map(index.items.map(item=>[item.id,item]))
  for(const [name,g] of Object.entries(index.groups)){
    const option=node('option',g.title+' ('+number(g.count)+')')
    option.value=name
    option.title=g.summary
    scope.append(option)
  }
  for(const item of index.items){
    if(item.steps){
      let at=parseInt(item.tag,16)
      const instructions=new Uint32Array(item.steps.length+1)
      instructions[0]=at
      for(const [i,step] of item.steps.entries())instructions[i+1]=at+=step
      item.instructions=instructions
      delete item.steps
    }
    if(item.offsets){
      let pc=0
      item.offsets=Uint32Array.from(item.offsets,delta=>pc+=delta)
    }
    item.search=[item.id,item.title,item.tag,item.extra,index.groups[item.group].title].join(' ').toLowerCase()
  }
  const {events,bodies,scripts,cfgPrograms,web}=index.counts
  el('stats').textContent=number(events)+' VB routines · '+number(bodies)+' native bodies · '+number(scripts+cfgPrograms)+' scripts · '+number(web)+' web files'
  query.addEventListener('input',filter)
  scope.addEventListener('change',filter)
  resultList.addEventListener('scroll',()=>{
    if(resultList.scrollTop+resultList.clientHeight>=resultList.scrollHeight-140&&drawn<matches.length)appendBatch()
  })
  el('copy').addEventListener('click',copyView)
  document.addEventListener('keydown',event=>{
    if(event.altKey||event.metaKey||event.ctrlKey)return
    const focused=document.activeElement
    if(event.key==='/'&&focused!==query){
      event.preventDefault()
      query.focus()
      query.select()
    }
    if(focused===query&&event.key==='Enter'){
      event.preventDefault()
      resultList.querySelector('a')?.click()
    }
    if((focused===query||resultList.contains(focused))&&['ArrowDown','ArrowUp'].includes(event.key)){
      event.preventDefault()
      const offset=focused===query?-1:Array.from(resultList.children).indexOf(focused)
      const dest=Math.max(0,offset+(event.key==='ArrowDown'?1:-1))
      if(offset===0&&event.key==='ArrowUp')query.focus()
      else if(dest<matches.length){
        if(dest>=drawn)appendBatch()
        resultList.children[dest].focus()
      }
    }
  })
  filter()
  window.addEventListener('hashchange',()=>openEntry().catch(problem))
  await openEntry()
}
start().catch(problem)
