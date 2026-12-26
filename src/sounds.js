import {userSounds} from './system.js'
import {modal,notice} from './controls.js'
import {userWave} from './wave.js'

// The shipped Load User Sounds script maps 1.WAV through 5.WAV onto
// effects 1 through 5. Store replacements in a local IndexedDB database.
export class SoundSlots{
 constructor(audio){
  this.audio=audio
  this.slots=userSounds()
  this.files=new Map()
  this.urls=new Map()
  this.queued=new Map()
  this.loaded=this.open().catch(()=>null)
 }
 open(){
  return new Promise((resolve,reject)=>{
   const request=indexedDB.open('creator-sounds',1)
   request.onupgradeneeded=()=>request.result.createObjectStore('clips')
   request.onerror=()=>reject(request.error)
   request.onsuccess=()=>{
    this.db=request.result
    this.db.onversionchange=()=>this.db.close()
    const tx=this.db.transaction('clips')
    tx.oncomplete=resolve;tx.onerror=reject
    const clips=tx.objectStore('clips').openCursor()
    clips.onsuccess=()=>{
     const cursor=clips.result
     if(cursor){
      if(!this.slots.has(cursor.key)){cursor.continue();return}
      const record=cursor.value
      // Previous versions stored a File directly.
      const file=record instanceof Blob?record:new File([record.data],record.name,{type:record.type,lastModified:record.lastModified})
      this.use(cursor.key,file,record.queued)
      cursor.continue()
     }
    }
   }
  })
 }
 use(slot,file,queued){
  const key=this.slots.get(slot).effect+'.wav'
  this.queued.delete(key)
  if(queued)this.queued.set(key,queued)
  if(this.urls.has(key)){
   const old=this.urls.get(key)
   this.audio.cache.delete(old)
   URL.revokeObjectURL(old)
  }
  if(file){
   this.files.set(slot,file)
   this.urls.set(key,URL.createObjectURL(file))
  }else{
   this.files.delete(slot)
   this.urls.delete(key)
  }
 }
 change(slot,file){return this.changeMany([[slot,file]])}
 async changeMany(entries){
  await this.loaded
  try{
   // Validate the entire selection before opening a transaction. For
   // example, a bad 3.WAV must leave an earlier replacement for 1.WAV alone.
   const records=await Promise.all(entries.map(async([slot,file])=>{
    if(!file)return [slot,null]
    const data=await file.arrayBuffer()
    const queued=userWave(data).samples.byteLength
    // Store a copy. WebKit can abort writes of host-backed File objects.
    return [slot,{name:file.name,type:file.type,lastModified:file.lastModified,data,queued}]
   }))
   if(this.db)await new Promise((resolve,reject)=>{
    const tx=this.db.transaction('clips','readwrite')
    tx.oncomplete=resolve
    tx.onabort=()=>reject(Error(tx.error?.name==='QuotaExceededError'?'Insufficient storage for these sounds.':'Could not save sounds in this browser.'))
    const clips=tx.objectStore('clips')
    for(const [slot,record]of records){
     if(record)clips.put(record,slot)
     else clips.delete(slot)
    }
   })
   for(const [slot,record]of records){
    this.use(slot,record&&new File([record.data],record.name,{type:record.type,lastModified:record.lastModified}),record?.queued)
   }
   if(entries.length===1&&entries[0][1])this.audio.play(this.slots.get(entries[0][0]).effect)
   this.menu()
  }catch(error){notice(error.message)}
 }
 numbered(files){
  const names=new Map([...this.slots].map(([i,{file}])=>[file.toLowerCase(),i]))
  const selection=new Map()
  for(const file of files){
   const slot=names.get(file.name.toLowerCase())
   if(!slot)return notice('Choose numbered WAV files from 1.WAV to 5.WAV.')
   if(selection.has(slot))return notice('Choose only one file for slot '+slot+'.')
   selection.set(slot,file)
  }
  return this.changeMany([...selection])
 }
 pick(slot){
  const input=document.createElement('input')
  input.type='file';input.accept='.wav,audio/wav'
  input.multiple=slot==null
  input.onchange=()=>{
   if(!input.files.length)return
   if(input.multiple)this.numbered(input.files)
   else this.change(slot,input.files[0])
  }
  input.click()
 }
 menu(){
  const rows=[]
  for(const [i,{file,effect}]of this.slots){
   const label=i+'. '+(this.files.get(i)?.name||'Original '+file)
   const actions=[['Play '+i,()=>{this.audio.play(effect);this.menu()}],['Replace '+i,()=>this.pick(i)]]
   if(this.files.has(i))actions.push(['Restore '+i,()=>this.change(i,null)])
   rows.push([label,actions])
  }
  const tip='Choose 8-bit or 16-bit PCM WAVs at 11,025, 22,050 or 44,100 Hz. Creator plays up to 100 KiB in mono. Click a sound type in the Minifigure Designer to cycle through LEGO and slots 1 to 5.'
  const storage=this.db?'Sounds stay in this browser.':'Sounds last until you close or reload the page.'
  modal('My Sounds',[tip,storage],[['Load numbered WAVs',()=>this.pick()],['Return']],rows)
 }
}
