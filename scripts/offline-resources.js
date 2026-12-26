// Local HTML files cannot fetch their neighbours in every browser.
// The offline packer supplies an exact allow-list of disc paths.
// Binary payloads are ordinary local scripts, loaded only on demand.
const table=document.getElementById('creator-data')
const {images,files}=JSON.parse(table.textContent)
table.remove()

function decode(encoded){
 if(Uint8Array.fromBase64)return Uint8Array.fromBase64(encoded)
 const s=atob(encoded),out=new Uint8Array(s.length)
 for(let i=0;i<s.length;i++)out[i]=s.charCodeAt(i)
 return out
}

const pictures=new Map()
export function imageURL(path){
 if(pictures.has(path))return pictures.get(path)
 if(!Object.hasOwn(images,path))return path
 // Canvas and WebGL may read a same-page Blob even on a file: origin.
 const blob=new Blob([decode(images[path])],{type:'image/png'})
 const url=URL.createObjectURL(blob)+'#'+path.slice(2)
 pictures.set(path,url)
 delete images[path]
 return url
}

export async function readAsset(url,{signal}={}){
 // User-supplied sound slots already have a page-local Blob URL.
 if(url.startsWith('blob:'))return fetch(url,{signal})
 if(!Object.hasOwn(files,url))return new Response(null,{status:404})
 if(signal?.aborted)throw signal.reason
 return new Promise((resolve,reject)=>{
  const source=document.createElement('script')
  const release=()=>{
   source.onload=source.onerror=null
   source.remove()
   signal?.removeEventListener('abort',abort)
  }
  const abort=()=>{
   release()
   reject(signal.reason)
  }
  source.onload=()=>{
   release()
   try{
    const bytes=decode(source.payload)
    delete source.payload
    resolve(new Response(bytes))
   }catch(err){
    reject(err)
   }
  }
  source.onerror=()=>{
   release()
   reject(Error('Could not open '+url))
  }
  signal?.addEventListener('abort',abort)
  source.src=files[url]
  document.head.append(source)
 })
}
