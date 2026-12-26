// The importer groups the original RGB frames by second. Decode one
// group ahead, keeping memory proportional to frame size at any duration.
export class Film{
 constructor(bytes){
  this.raw=bytes
  const header=new DataView(bytes.buffer,bytes.byteOffset,bytes.byteLength)
  const kind=String.fromCharCode(...bytes.subarray(0,4))
  this.width=header.getUint16(4,true)
  this.height=header.getUint16(6,true)
  this.count=header.getUint16(8,true)
  this.fps=header.getUint16(10,true)
  if(!['RGB1','PAL1'].includes(kind)||!this.fps||!this.count||!this.width||!this.height||this.width>324||this.height>244||this.fps>15)throw Error('Invalid film header')
  const n=Math.ceil(this.count/this.fps)
  this.offsets=Array.from({length:n+1},(_,i)=>header.getUint32(12+4*i,true))
  if(kind==='PAL1'){
   const start=12+this.offsets.length*4
   this.palette=bytes.subarray(start,start+768)
  }
  this.size=this.width*this.height*(this.palette?1:3)
  this.wav=bytes.subarray(this.offsets[n])
  this.cache=new Map()
 }
 async decode(second){
  const start=this.offsets[second],end=this.offsets[second+1]
  const delta=this.raw[start]
  const stream=new Blob([this.raw.subarray(start+1,end)]).stream().pipeThrough(new DecompressionStream('deflate'))
  const block=new Uint8Array(await new Response(stream).arrayBuffer())
  const length=this.size*Math.min(this.fps,this.count-second*this.fps)
  if(block.length!==length)throw Error('Incomplete video frames')
  if(delta)for(let i=this.size;i<block.length;i++)block[i]+=block[i-this.size]
  return block
 }
 async frame(index){
  if(!Number.isInteger(index)||index<0||index>=this.count)throw Error('Invalid frame number')
  const second=Math.floor(index/this.fps)
  for(const key of this.cache.keys())if(key<second||key>second+1)this.cache.delete(key)
  for(let i=second;i<=second+1&&i+1<this.offsets.length;i++)if(!this.cache.has(i)){
   const block=this.decode(i)
   block.catch(()=>{}) // A failed prefetch is reported when that second plays.
   this.cache.set(i,block)
  }
  const bytes=await this.cache.get(second)
  const start=index%this.fps*this.size
  return bytes.subarray(start,start+this.size)
 }
 // Write the source bytes directly into an opaque ImageData. Canvas
 // performs no palette interpolation, YUV conversion or chroma resampling.
 rgba(frame,out){
  const palette=this.palette,source=palette||frame
  for(let i=0,k=0,j=0;i<out.length;i+=4,k++){
   if(palette)j=3*frame[k]
   out[i]=source[j++]
   out[i+1]=source[j++]
   out[i+2]=source[j++]
   out[i+3]=255
  }
 }
}
