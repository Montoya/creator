// Read RIFF chunks in place. A film ends in a WAV subarray that
// need not be word aligned with the start of the file.
export function waveData(buffer){
 const view=ArrayBuffer.isView(buffer)?new DataView(buffer.buffer,buffer.byteOffset,buffer.byteLength):new DataView(buffer)
 const word=i=>view.getUint16(i,true)
 const dword=i=>view.getUint32(i,true)
 const tag=i=>String.fromCharCode(...new Uint8Array(view.buffer,view.byteOffset+i,4))
 if(view.byteLength<12||tag(0)!=='RIFF'||tag(8)!=='WAVE')throw Error('Choose a WAV sound file.')
 let format,data,bytes
 for(let i=12;i+8<=view.byteLength;){
  const name=tag(i),size=dword(i+4)
  const p=i+8
  if(p+size>view.byteLength)throw Error('This WAV file is incomplete.')
  if(name==='fmt '&&size>=16)format=p
  if(name==='data'){data=p;bytes=size;break}
  i=p+size+(size&1)
 }
 if(!format||!data||!bytes)throw Error('This WAV file has no sound data.')
 const channels=word(format+2),rate=dword(format+4),stride=word(format+12),bits=word(format+14)
 const width=bits/8
 if(word(format)!==1||!channels||!rate||stride!==channels*width||!(bits===8||bits===16)||bytes<stride)
  throw Error('Choose an 8-bit or 16-bit uncompressed PCM WAV file.')
 return {view,data,rate,width,channels,frames:Math.floor(bytes/stride),stride}
}

// The disc importer concatenates the 82 effect WAVs, including the
// five replacement files. Keep views into one allocation and decode
// a sample only when the first sound asks for it.
export function effectBank(buffer,names){
 const files=new Map()
 if(!buffer)return files
 const view=new DataView(buffer)
 let offset=0
 for(const name of names){
  const length=view.getUint32(offset,true)
  offset+=4
  const bytes=new Uint8Array(buffer,offset,length)
  const {frames,stride}=waveData(bytes)
  files.set('./art/audio/'+name+'.wav',{bytes,queued:frames*stride})
  offset+=length
 }
 if(offset!==view.byteLength)throw Error('The effect bank does not match the library.')
 return files
}

// Music, help and interface sounds retain every original channel,
// sample and rate. The game-specific slot limits apply only below.
export function pcmBuffer(context,buffer){
 const {view,data,rate,width,channels,frames,stride}=waveData(buffer)
 const clip=context.createBuffer(channels,frames,rate)
 for(let i=0;i<channels;i++){
  const values=clip.getChannelData(i)
  let pos=data+i*width
  for(let j=0;j<frames;j++,pos+=stride)values[j]=width===1?(view.getUint8(pos)-128)/128:view.getInt16(pos,true)/32768
 }
 return clip
}

// LEGOCAD LoadWav, 100171D0. Keep the original File in My Sounds.
// The game converts it to a single signed channel when loading a slot.
export function userWave(buffer){
 const {view,rate,width,channels,frames,data:start}=waveData(buffer)
 let data=start
 const count=Math.min(0x19000/width,frames)
 const samples=width===1?new Int8Array(count):new Int16Array(count)
 for(let i=0;i<count;i++){
  let sum=0
  for(let j=0;j<channels;j++,data+=width)sum+=width===1?view.getUint8(data):view.getInt16(data,true)
  const v=Math.trunc(sum/channels)
  samples[i]=width===1?v-128:v
 }
 // The sound driver uses note 64 for unrecognised rates.
 return {samples,rate:rate===44100||rate===22050?rate:11025}
}

export function slotBuffer(context,buffer){
 const {samples,rate}=userWave(buffer)
 const clip=context.createBuffer(1,samples.length,rate)
 const scale=samples.BYTES_PER_ELEMENT===1?128:32768
 const values=clip.getChannelData(0)
 for(let i=0;i<values.length;i++)values[i]=samples[i]/scale
 return clip
}
