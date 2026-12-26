"""Capture the polygon API selected by GRMIX, including its full-screen fill."""
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP
from horizon_checks import HorizonReference,state
from scene_checks import surface,base,arena
import json,struct

class DriverHorizon(HorizonReference):
 def __init__(self):
  super().__init__()
  self.set(state+0x3208,'I',0x1fa95)
  self.cpu.hook_add(UC_HOOK_CODE,self.emit,begin=0x41c6fa,end=0x41c6fa)
 def emit(self,cpu,address,size,_):
  # SS3D 41C6D0 selects function 2C for drivers with capability bit 0.
  assert address in (0x41c6fa,0x41de1c)
  p=self.get(cpu.reg_read(UC_X86_REG_ESP),'I')[0]
  if address==0x41c6fa:
   n=self.get(p+4,'H')[0]&0x7fff
   assert 1<=n<=16
   self.bands.append((0x7250,bytes(cpu.mem_read(p,6+4*n))))
  else:
   y,count=self.get(p,'2H')
   self.bands.append((0x7230,bytes(cpu.mem_read(p,10+10*(y+count)))))
  cpu.reg_write(UC_X86_REG_EIP,address+size)

def render(s,w,h,spans):
 step=s.stride
 size=w*h*step
 s.set(base+0x29564,'I',surface)
 s.set(base+0x2956c,'I',0)
 s.set(base+0x562ec,'I',w*step)
 s.set(base+0x580a8,'4I',w,0,h,0)
 s.set(base+0x273c0,'2H',w,h)
 previous=s.get(base+0x58060,'H')[0]
 s.set(base+0x58060,'H',4)
 s.cpu.mem_write(surface,bytes(size))
 p=arena+0xc0000
 for address,data in spans:
  s.cpu.mem_write(p,data)
  s.execute(address,p)
 s.set(base+0x58060,'H',previous)
 return bytes(s.cpu.mem_read(surface,size))

def describe(spans):
 rows=[]
 for addr,data in spans:
  if addr==0x7250:rows.append([data[3],list(struct.iter_unpack('<2h',data[6:]))])
  else:rows.append([data[4],[]])
 return rows

def use_indices(s):
 # Diagnostic palette. The red byte contains the index, avoiding
 # ambiguous output for entries that have the same rendered colour.
 s.set(base+0x57180,'256I',*range(256))
 s.instruction_limit=max(s.instruction_limit,20000000)

def indices(s,w,h,spans):
 return render(s,w,h,spans)[2::4]

def record(out):
 from scene_checks import Scene
 from model_checks import packed
 ref=DriverHorizon()
 s=Scene()
 use_indices(s)
 cases=json.loads((out.parent/'engine/horizon-reference.json').read_text())
 rows=[]
 for i,(args,edges,_) in enumerate(cases):
  w,h,*words=args
  ref.cpu.mem_write(0x4ebf20+56,bytes(88))
  spans=ref.draw(w,h,*words)
  image=indices(s,w,h,spans)
  rows.append([args,describe(spans),packed(image)])
  if (i+1)%100==0:print(i+1,'driver horizons',flush=True)
 (out/'driver-sky.json').write_text(json.dumps(rows,separators=(',',':')))
