import {strict as assert} from 'node:assert'
import {readFileSync} from 'node:fs'
import {crc32} from 'node:zlib'
import {Film} from '../src/film.js'
const reference=JSON.parse(readFileSync('analysis/films.json'))
const media=JSON.parse(readFileSync('public/art/trainer/files.json')).filter(name=>name.endsWith('.film'))
assert.deepEqual(media,Object.keys(reference))
let total=0,bytes=0,peak=0
for(const name of media){
 const expected=reference[name]
 const film=new Film(readFileSync('public/art/trainer/'+name))
 const {width,height,count,fps}=film
 assert.deepEqual([width,height,count,fps],[expected.width,expected.height,expected.frames.length,expected.fps])
 assert.equal(crc32(film.wav),expected.audio)
 assert(film.wav.length>=44+count*44100/fps)
 const pixels=width*height,rgba=new Uint8ClampedArray(pixels*4),rgb=new Uint8Array(pixels*3)
 const frames=Array.from({length:count},(_,i)=>i)
 for(const i of [...frames,count-1,0,Math.floor(count/2),Math.min(fps,count-1),fps-1]){
  film.rgba(await film.frame(i),rgba)
  for(let j=0,k=0;j<rgba.length;j+=4){
   rgb[k++]=rgba[j];rgb[k++]=rgba[j+1];rgb[k++]=rgba[j+2]
   if(rgba[j+3]!==255)assert.fail('transparent pixel')
  }
  assert.equal(crc32(rgb),expected.frames[i],name+' frame '+i)
  assert(film.cache.size<=2)
 }
 total+=count
 bytes+=film.raw.byteLength
 peak=Math.max(peak,film.size*film.fps*2)
}
if(media.length)assert.equal(total,2598)
console.log(media.length,'films,',total,'RGB frames and PCM tracks verified,',bytes,'bytes, peak frame cache',peak)
