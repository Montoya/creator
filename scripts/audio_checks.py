"""Read the exact frequency, volume and stereo pan sent by DSOUND.DEV."""
from engine_checks import Engine,arena,stack
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_ESP,UC_X86_REG_EIP
import json,random
from pathlib import Path
from fixtures import compressed_reference

def effects():
 ref=Engine('dsound.dev')
 cpu=ref.cpu
 def hook(addr,fn):
  ref.hooks[addr]=fn
  cpu.hook_add(UC_HOOK_CODE,ref.callback,begin=addr,end=addr)
 hook(0x10005e30,ref.truncate)
 # The driver keeps a free list of voices. Hand it a spare record
 # and stop at the instruction before the DirectSound buffer is used.
 voice=arena+0x800
 hook(0x100022e0,lambda:voice)
 source=0x10007650+16
 ref.set(source,'II',1,arena+0x900)
 ref.set(arena+0x906,'B',52)
 def run(note,vol,pan,base=52):
  ref.set(arena+0x906,'B',base)
  ref.set(stack,'8I',ref.stop,1,0,note,vol,pan,0xffffffff,arena+0x100)
  cpu.reg_write(UC_X86_REG_ESP,stack)
  cpu.emu_start(0x10001ec0,0x100023d0,count=30000)
  assert cpu.reg_read(UC_X86_REG_EIP)==0x100023d0
  ptr,entry,hz,level,side=ref.get(cpu.reg_read(UC_X86_REG_ESP)+4,'IIiii')
  assert (ptr,entry)==(voice,source)
  return [hz,level,side]
 rng=random.Random(22050)
 rows=[]
 for i in range(128):
  for j in range(128):
   note=rng.randrange(128)+rng.randrange(100)*256
   rows.append([note,i,j,*run(note,i,j)])
 return rows

def positional():
 ref=Engine()
 rng=random.Random(0x42b1fd)
 rows=[]
 for i in range(4096):
  # The main console holds separate body and view angles.
  eye=[2005000,500,2015000]
  xyz=[v+rng.randrange(-25000,25001)for v in eye]
  size=[rng.randrange(1,3500)for _ in eye]
  angles=[rng.randrange(-32768,32768)for _ in eye]if i%2 else None
  pivot=[rng.randrange(-150,v+151)for v in size]if angles else [v//2 for v in size]
  point=[a+b for a,b in zip(xyz,pivot)]
  if i%9==0:
   eye=point.copy()
   eye[i//9%3]+=(-1 if i%2 else 1)*(i+1)
  ref.obj(1,xyz,size,angles,pivot)
  yaw,offset,tilt=[rng.randrange(-32768,32768) for _ in range(3)]
  ref.set(0x58bb16,'3i',*eye)
  ref.set(0x58bb30,'h',yaw)
  ref.set(0x58bb34,'h',tilt)
  ref.set(0x58bb36,'h',offset)
  vol=-rng.randrange(1,10000)
  ref.call(0x42b1fd,1,2,64,vol,i%16)
  message=ref.get(0x4fc148,'9B')
  assert message[0]==8
  rows.append([eye,point,vol,yaw,offset,tilt,message[8],message[3]])
 return rows

def playback():
 # SCL passes an 8-byte edit to the current driver. Route those messages
 # verbatim between the two emulators. Only the IDirectSoundBuffer calls
 # are replaced. Use one live handle and count data in bytes, as the
 # driver does when reporting how much of a voice remains.
 ref=Engine()
 dev=Engine('dsound.dev')
 packet=arena+0x200
 buffer=arena+0x400
 table=arena+0x500
 page=arena+0x800
 voice=page+8
 sample=arena+0xd00
 dev.set(0x10007e58,'I',page)
 dev.set(voice,'7I',1,0,0xffffffff,1,0,2,0)
 dev.set(voice+28,'3I',1,buffer,0)
 dev.set(voice+46,'I',voice)
 dev.set(0x10007660,'II',1,sample)
 dev.set(buffer,'I',table)
 dev.hooks[0x10005e30]=dev.truncate
 dev.cpu.hook_add(UC_HOOK_CODE,dev.callback,begin=0x10005e30,end=0x10005e30)

 def method(slot,n):
  address=0x10001000+slot
  dev.set(table+slot,'I',address)
  def proxy(cpu,addr,size,data):
   from unicorn.x86_const import UC_X86_REG_EAX
   assert dev.arg(0)==buffer
   esp=cpu.reg_read(UC_X86_REG_ESP)
   if slot==0x24:dev.set(dev.arg(1),'I',status)
   elif slot==0x10:
    dev.set(dev.arg(1),'I',cursor)
    dev.set(dev.arg(2),'I',cursor)
   else:events.append([slot,dev.get(esp+4*n,'i')[0]])
   cpu.reg_write(UC_X86_REG_EAX,0)
   cpu.reg_write(UC_X86_REG_ESP,esp+(1+n)*4)
   cpu.reg_write(UC_X86_REG_EIP,dev.get(esp,'I')[0])
  dev.cpu.hook_add(UC_HOOK_CODE,proxy,begin=address,end=address)
 for slot,n in [(0x10,3),(0x24,2),(0x30,4),(0x3c,2),(0x40,2),(0x44,2)]:method(slot,n)
 def relay():
  dev.cpu.mem_write(packet,bytes(ref.cpu.mem_read(ref.arg(0),8)))
  result=dev.call(0x10001430,packet)
  if not result:return 0
  ref.set(packet,'I',dev.get(result,'I')[0])
  return packet
 ref.set(0x59dc00,'B',0)
 ref.set(0x59d7e0,'I',table)
 ref.set(table+0x18,'I',0x401010)
 ref.hooks[0x401010]=relay
 ref.cpu.hook_add(UC_HOOK_CODE,ref.callback,begin=0x401010,end=0x401010)
 ref.set(0x54f890,'I',1)
 rng=random.Random(0x42ba97)
 for i in range(1536):
  kind=i%2
  note=[52,64,40][i%3]
  length=4096+(i%29)*46
  cursor=rng.randrange(length//(1+kind))*(1+kind)
  status=[1,5,0,1,5,1,1][i%7]
  dev.set(sample,'HIH',kind,length+12,note)
  dev.set(voice+36,'I',length)
  events=[]
  eye=[rng.randrange(-2500,2500) for _ in range(3)]
  point=[rng.randrange(-5000,5000)for _ in eye]
  yaw=rng.randrange(-32768,32768)
  ref.obj(1,[v-40 for v in point],[80]*3)
  ref.set(0x58bb16,'3i',*eye)
  ref.set(0x58bb30,'h',yaw)
  volume=-rng.randrange(1,5000)if i%3 else i%128
  pitch=rng.randrange(33,92)+rng.randrange(100)*256
  loop=int(i%4<2)
  def op(code,*args):
   return ref.op(code,[(0,x)for x in args])[1]
  left=op(0x174,1)
  assert not op(0x174,2)
  op(0x173,1,pitch)
  op(0x171,1,volume)
  op(0x2f2,1,loop)
  yield [1+kind,note,length,cursor,status,eye,point,yaw,volume,pitch,loop,left,events]

def waveforms():
 from native_checks import Reference,base
 import wave,io
 ref=Reference()
 ref.instruction_limit=5000000
 def hook(offset,func):
  ref.hooks[offset]=func
  ref.cpu.hook_add(UC_HOOK_CODE,ref.callback,begin=base+offset,end=base+offset)
 # Only expose an in-memory RIFF stream to the six CRT calls.
 def compare():
  n=ref.arg(2)
  return int(ref.cpu.mem_read(ref.arg(0),n)!=ref.cpu.mem_read(ref.arg(1),n))
 def seek():
  stream.seek(ref.arg(1),ref.arg(2))
  return 0
 def read():
  size=ref.arg(1)
  block=stream.read(size*ref.arg(2))
  ref.cpu.mem_write(ref.arg(0),block)
  return len(block)//size
 for i,fn in enumerate([compare,seek,lambda:1,read,lambda:0]):
  off=0x1020+16*i
  ref.set(base+0x1a060+i*4,'I',base+off)
  hook(off,fn)
 result=arena+0x20000
 hook(0x1100,lambda:result)
 rows=[]
 sound=Engine('dsound.dev')
 for rate in [8000,11025,22050,44100,48000]:
  for channels in [1,2]:
   for width in [1,2]:
    stream=io.BytesIO()
    with wave.open(stream,'wb')as w:
     w.setparams((channels,width,rate,0,'NONE','not compressed'))
     count=103000 if (rate,channels,width)==(44100,2,2) else 153
     w.writeframes(bytes((31*i+49*i//3+17)&255 for i in range(channels*width*count)))
    stream.seek(0)
    assert ref.execute(0x171d0,arena)==result
    kind,size,note=ref.get(result,'HIH')
    assert kind==width-1
    pcm=ref.cpu.mem_read(result+12,size-12)
    pitches=[[p,sound.call(0x10002200,p,note)] for p in (40,52,63,64,65,84,96,64+93*256)]
    rows.append([rate,channels,width,count,note,pcm.hex(),pitches])
 return rows

def record(out):
 rows=list(playback())
 print('Live sound edits',len(rows),rows[0],flush=True)
 with compressed_reference(out/'playback.json.gz')as f:
  json.dump(rows,f,separators=(',',':'))
 rows=waveforms()
 print('LoadWav',len(rows),'PCM conversions',flush=True)
 with compressed_reference(out/'wav.json.gz')as f:
  json.dump(rows,f,separators=(',',':'))
 rows=effects()
 print('DirectSound',len(rows),'pitch and stereo commands',rows[:2],flush=True)
 with compressed_reference(out/'mixer.json.gz')as f:
  json.dump(rows,f,separators=(',',':'))
 rows=positional()
 print('SS3D positional sound',len(rows),rows[0],flush=True)
 with compressed_reference(out/'positional.json.gz')as f:
  json.dump(rows,f,separators=(',',':'))

if __name__=='__main__':record(Path('analysis/cad'))
