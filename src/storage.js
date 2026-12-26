// Only keep thumbnails and labels in memory. A saved model can include
// thousands of complete object definitions imported from a Windows save.
const boxKey='creator-shelf-1'
const sceneKey='creator-scene-2'
const types=['world','models']

function legacy(key){
 try{return JSON.parse(localStorage.getItem(key))}catch{return null}
}
function openDatabase(){
 return new Promise((resolve,reject)=>{
  const req=indexedDB.open('creator-saves',1)
  req.onupgradeneeded=()=>{
   for(const name of ['cards','models','autosave'])req.result.createObjectStore(name)
  }
  req.onerror=()=>reject(req.error)
  req.onblocked=()=>reject()
  req.onsuccess=()=>{
   const db=req.result
   db.onversionchange=()=>db.close()
   resolve(db)
  }
 })
}
function transaction(db,stores,action){
 return new Promise((resolve,reject)=>{
  const tx=db.transaction(stores,'readwrite')
  tx.onabort=()=>reject(tx.error)
  try{
   action(tx)
   tx.oncomplete=()=>resolve()
  }catch(error){
   tx.abort()
   reject(error)
  }
 })
}
function read(db,store,key){
 return new Promise((resolve,reject)=>{
  const table=db.transaction(store).objectStore(store)
  const query=key===undefined?table.getAll():table.get(key)
  query.onsuccess=()=>resolve(query.result)
  query.onerror=()=>reject(query.error)
 })
}
function insert(tx,kind,item){
 const {model,...card}=item
 tx.objectStore('cards').put({...card,kind},item.id)
 tx.objectStore('models').put(JSON.stringify(model),item.id)
 return card
}
export class Saves{
 static async load(){
  const storage=new Saves()
  storage.cards={world:[],models:[]}
  const previous=legacy(boxKey)
  storage.scene=legacy(sceneKey)
  if(storage.scene?.database)storage.scene=null
  try{
   const db=await openDatabase()
   if(previous){
    // Remove the previous copy only after both stores commit.
    await transaction(db,['cards','models'],tx=>{
     for(const type of types)for(const item of previous[type]||[])insert(tx,type,item)
    })
    localStorage.removeItem(boxKey)
   }
   if(!storage.scene){
    const scene=await read(db,'autosave','current')
    if(scene){
     storage.scene=JSON.parse(scene)
     storage.large=true
    }
   }
   const cards=await read(db,'cards')
   for(const {kind,...item} of cards)storage.cards[kind].push(item)
   storage.db=db
  }catch{
   for(const type of types)storage.cards[type]=previous?.[type]||[]
  }
  storage.revision=storage.scene?.revision
  return storage
 }
 async lookup(card){
  if(card.model)return card
  return {...card,model:JSON.parse(await read(this.db,'models',card.id))}
 }
 async change(kind,item,remove=false){
  const entries=this.cards[kind]
  if(this.db){
   let card
   await transaction(this.db,['cards','models'],tx=>{
    if(remove){
     tx.objectStore('cards').delete(item.id)
     tx.objectStore('models').delete(item.id)
    }else card=insert(tx,kind,item)
   })
   this.cards[kind]=remove?entries.filter(e=>e.id!==item.id):entries.concat(card)
  }else{
   const next=remove?entries.filter(e=>e.id!==item.id):entries.concat(item)
   localStorage.setItem(boxKey,JSON.stringify({...this.cards,[kind]:next}))
   this.cards[kind]=next
  }
 }
 async store(scene,{passive=false}={}){
  // The launcher can open a second tab on the same origin. A deliberate
  // edit takes over the autosave. A camera move or closing the tab must
  // only update the scene this tab loaded or wrote itself.
  const revision=crypto.getRandomValues(new Uint32Array(4)).join('-')
  const data=JSON.stringify({...scene,revision})
  if(!this.large){
   if(passive&&legacy(sceneKey)?.revision!==this.revision)return
   // A synchronous write survives closing immediately after an edit.
   try{localStorage.setItem(sceneKey,data);this.revision=revision;return}
   catch(error){if(!this.db)throw error}
   this.large=true
  }
  // Oversized worlds are serialized in IndexedDB. Check ownership in
  // the same transaction as the write, including when localStorage is
  // completely full and there is no room even for the small pointer.
  let saved=false
  const previous=legacy(sceneKey)?.revision
  await transaction(this.db,'autosave',tx=>{
   const table=tx.objectStore('autosave')
   const put=()=>{
    table.put(data,'current')
    table.put(revision,'revision')
    saved=true
   }
   if(!passive)return put()
   const query=table.get('revision')
   query.onsuccess=()=>{
    const local=legacy(sceneKey)
    const latest=local&&!local.database?local.revision:query.result
    if(latest===this.revision)put()
   }
  })
  if(!saved)return
  this.revision=revision
  const current=legacy(sceneKey)
  if(current&&!current.database&&current.revision!==previous)return
  try{localStorage.setItem(sceneKey,JSON.stringify({database:true,revision}))}
  catch{try{localStorage.removeItem(sceneKey)}catch{}}
 }
}
