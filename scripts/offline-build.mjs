// Emit one module for insertion into the page. A local HTML document
// can run inline modules without any cross-origin module requests.
import {build} from 'vite'
import {resolve} from 'node:path'
import {writeFile} from 'node:fs/promises'
import assert from 'node:assert/strict'

const result=await build({
 configFile:false,publicDir:false,
 plugins:[{
  name:'creator-local-files',
  enforce:'pre',
  resolveId(id,from){
   if(from&&id.endsWith('/resources.js')&&resolve(from,'..',id)===resolve('src/resources.js'))
    return resolve('scripts/offline-resources.js')
  }
 }],
 build:{
  write:false,modulePreload:false,target:'es2022',
  rollupOptions:{input:resolve('main.js'),output:{inlineDynamicImports:true}}
 }
})
const [chunk]=result.output
assert.equal(result.output.length,1)
assert.equal(chunk.type,'chunk')
assert(!chunk.imports.length&&!chunk.dynamicImports.length)
assert(chunk.code.includes('creator-data'))
assert(!/<\/script/i.test(chunk.code))
await writeFile(process.argv[2],chunk.code)
