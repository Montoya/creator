// Exercise the same path as Finder, with a clean browser and no GUI launch.
import assert from 'node:assert/strict'
import {execFile, spawn} from 'node:child_process'
import {once} from 'node:events'
import {get} from 'node:http'
import {tmpdir} from 'node:os'
import {resolve} from 'node:path'
import {pathToFileURL} from 'node:url'
import {promisify} from 'node:util'
export const gameRoot=resolve(process.env.CREATOR_GAME_DIR||'.')
export const offline=process.argv.includes('--offline')
export const htmlFolder=resolve(process.env.CREATOR_HTML||'analysis/Creator Offline')
const file=resolve(gameRoot,'Play Creator.command')
const options={cwd:tmpdir(),timeout:8000}
export async function localCreator(){
 if(offline){
  const url=pathToFileURL(resolve(htmlFolder,'Play Creator.html')).href
  return {resolvedUrls:{local:[url]},async close(){}}
 }
 const child=spawn(file,['--port','0','--no-open'],{cwd:tmpdir(),stdio:['ignore','pipe','inherit']})
 const stopped=once(child,'exit')
 const began=Date.now()
 const close=async()=>{child.kill();await stopped}
 try{
  const url=await Promise.race([
   once(child.stdout,'data').then(([data])=>data.toString().split('\n')[0]),
   stopped.then(()=>null),
   new Promise((_,reject)=>setTimeout(()=>reject(Error('Launcher timed out')),8000).unref())
  ])
  console.log('Finder ready after',Date.now()-began,'ms')
  assert.match(url,/^http:\/\/127\.0\.0\.1:\d+\/$/)
  assert.equal((await fetch(url)).status,200)
  const port=new URL(url).port
  const {stdout}=await promisify(execFile)(file,['--port',port,'--no-open'],options)
  assert(stdout.includes(url)&&stdout.includes('existing Creator'))
  for(const path of ['art/','analysis/','art/.DS_Store','Creator.iso','src/data.js','art/game.exe','assets/foo.cab']){
   assert.equal((await fetch(url+path,{method:'HEAD'})).status,404,path)
  }
  const request=get(url,{headers:{Host:'unrelated.invalid'}})
  const [response]=await once(request,'response')
  response.resume()
  assert.equal(response.statusCode,403)
  console.log('Finder launcher, existing server reuse and built file scope passed')
  return {resolvedUrls:{local:[url]},close}
 }catch(err){
  await close()
  throw err
 }
}
