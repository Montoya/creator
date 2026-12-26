"""Compare the BMP writer in VISIMG.DLL with web photo and thumbnail saves.

The original image allocation and writing paths use a memory-backed file,
a fixed arena and no Windows APIs. Synthetic pixels exercise interrupted
runs, literals, padding, 255 pixel boundaries and output buffer flushes.
"""
from pathlib import Path
import base64,json,random,zlib
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_EAX
from engine_checks import Engine
from native_checks import stack,arena

image=arena+0x100
name=arena+0x200

class Bitmap(Engine):
 def __init__(self):
  super().__init__('visimg.dll')
  self.hooks={0x410100:lambda:1,0x410160:lambda:0,0x410550:self.seek,
   0x410570:lambda:self.at,0x410520:self.write,0x410a80:self.fill,
   0x411040:lambda:self.alloc(self.arg(0)*self.arg(1)),0x411060:lambda:self.alloc(self.arg(0)),
   0x4110a0:lambda:0}
  for address in self.hooks:
   self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=address,end=address)
  self.cpu.mem_write(name,b'capture.bmp\0')
 def seek(self):
  assert self.arg(0)==1 and self.arg(2)==0
  self.at=self.arg(1)
  return 0
 def write(self):
  buf,size,n,fd=[self.arg(i) for i in range(4)]
  assert fd==1 and size==1 and n<65536
  end=self.at+n
  if len(self.file)<end:self.file.extend(bytes(end-len(self.file)))
  self.file[self.at:end]=self.cpu.mem_read(buf,n)
  self.at=end
  return n
 def fill(self):
  addr=self.arg(0)
  self.cpu.mem_write(addr,bytes([self.arg(1)&255])*self.arg(2))
  return addr
 def alloc(self,n):
  addr=self.next
  self.next+=n+32
  assert self.next<stack-0x1000
  self.cpu.mem_write(addr,bytes(n))
  return addr
 def run(self,address,*args):
  self.set(stack,'I'*(1+len(args)),self.stop,*args)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  self.cpu.emu_start(address,self.stop,count=50000000)
  assert self.cpu.reg_read(UC_X86_REG_EIP)==self.stop
  assert self.cpu.reg_read(UC_X86_REG_EAX)&65535==0
 def encode(self,width,height,rgb,pixels):
  self.file=bytearray()
  self.at=0
  self.next=arena+0x1000
  self.set(image,'II4H',0,0,width,height,0,8)
  self.run(0x412cf0,image)
  data,colours,w,h,stride,bits,slot=self.get(image,'II3H2B')
  assert (w,h,bits,slot)==(width,height,8,0)
  self.cpu.mem_write(colours,rgb)
  for j in range(h):self.cpu.mem_write(data+j*stride,pixels[j*w:(j+1)*w])
  self.run(0x413430,name,image,0)
  self.run(0x412de0,image)
  return bytes(self.file)

def packed(raw):return base64.b64encode(zlib.compress(raw,3)).decode()
def record(out):
 rng=random.Random(0x416b80)
 vm=Bitmap()
 rows=[]
 widths=[1,2,3,4,5,8,9,16,97,98,99,100,126,127,128,129,240,251,252,253,254,255,256,257,258,259,476,509,510,511,512,513,610,764,765,766,952,1024,1220]
 for w in widths+[98,476,610]:
  h=32 if len(rows)<len(widths) else {98:68,476:355,610:455}[w]
  rgb=rng.randbytes(768)
  pixels=[]
  for j in range(h):
   row=b''
   while len(row)<w:
    n=rng.randrange(1,12)if j%6 in(0,1)else rng.randrange(1,w+1)
    if j%6==0:row+=rng.randbytes(n)
    elif j%6==1:row+=rng.randbytes(1)*n
    elif j%6==2:row+=bytes((k+j)&255 for k in range(w))
    elif j%6==3:row+=rng.randbytes(n)+bytes(rng.randrange(1,280))
    elif j%6==4:row+=bytes([j&255])*w
    else:row+=rng.randbytes(1)*n+rng.randbytes(n)
   pixels.append(row[:w])
  raw=b''.join(pixels)
  try:result=vm.encode(w,h,rgb,raw)
  except Exception:
   print('VISIMG',w,h,'at',hex(vm.cpu.reg_read(UC_X86_REG_EIP)),[hex(k)for k in vm.get(vm.cpu.reg_read(UC_X86_REG_ESP),'6I')],flush=True)
   raise
  rows.append([w,h,packed(rgb),packed(raw),packed(result)])
 (out/'bitmaps.json').write_text(json.dumps(rows,separators=(',',':')))
 print(len(rows),'native BI_RLE8 encodings,',sum(w*h for w,h,*_ in rows),'pixels',flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
