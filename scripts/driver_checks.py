"""Run isolated GRMIX software drawing routines on a private pixel buffer."""
import json,random,struct,vrt
from pathlib import Path
import pefile
from unicorn import Uc,UC_ARCH_X86,UC_MODE_32,UC_PROT_READ,UC_PROT_WRITE,UC_PROT_EXEC,UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_FPCW
from native_checks import Reference,base,arena
from engine import root

pixels=arena+0x10000
points=arena+0x1000
cfg=arena+0x2000
style=arena+0x3000

class DisplayReference(Reference):
 instruction_limit=1000000
 stride=4
 def rgb555(self):
  # Windows supplied 0x7c00, 0x03e0, 0x001f channel masks.
  # Prepare the same tables used after 10005c67 without a DirectDraw surface.
  self.stride=2
  for addr,v in [(0x580c4,16),(0x273cc,16),(0x562ec,self.w*2),
                 (0x56398,10),(0x563a0,5),(0x542cc,0),(0x2954c,1)]:
   self.set(base+addr,'I',v)
  for addr in (0x54014,0x56348,0x56360):self.set(base+addr,'I',31)
  for addr in (0x54010,0x54018,0x52fc8):self.set(base+addr,'I',3)
  self.execute(0x9c60,0,256,arena+0x6000,16)
 def rgb565(self):
  # GRMIX 10005c67 through 10005d56, for the alternative DirectDraw
  # masks 0xf800, 0x07e0 and 0x001f used by the 16-bit desktop.
  self.stride=2
  self.six_green=True
  for addr,v in [(0x580c4,16),(0x273cc,16),(0x562ec,self.w*2),
                 (0x56398,11),(0x563a0,5),(0x542cc,0),(0x29550,1),
                 (0x56348,31),(0x56360,63),(0x54014,31),
                 (0x54010,3),(0x54018,2),(0x52fc8,3)]:
   self.set(base+addr,'I',v)
  self.execute(0x9c60,0,256,arena+0x6000,16)

 def pack_colour(self,v):
  if getattr(self,'six_green',False):
   return struct.pack('<H',((v>>8)&0xf800)|((v>>5)&0x07e0)|((v>>3)&31))
  if self.stride==2:
   return struct.pack('<H',((v>>9)&0x7c00)|((v>>6)&0x03e0)|((v>>3)&31))
  return struct.pack('<I',v&0xffffff)

 def __init__(self,w,h):
  self.w=w
  self.h=h
  pe=pefile.PE(str(root/'grmix.dev'))
  assert pe.OPTIONAL_HEADER.ImageBase==base
  self.cpu=cpu=Uc(UC_ARCH_X86,UC_MODE_32)
  # The 16-bit glass path saves and restores the control word at
  # 1000E391 / 1000E6C8. Unicorn starts with a zero control word,
  # so the first restore would silently switch to 24-bit precision.
  cpu.reg_write(UC_X86_REG_FPCW,0x37f)
  cpu.mem_map(base,(pe.OPTIONAL_HEADER.SizeOfImage+4095)&~4095,UC_PROT_READ|UC_PROT_WRITE)
  cpu.mem_write(base,bytes(pe.get_memory_mapped_image()))
  cpu.mem_protect(base+0x1000,0x23000,UC_PROT_READ|UC_PROT_EXEC)
  cpu.mem_map(arena,0x100000,UC_PROT_READ|UC_PROT_WRITE)
  self.hooks={0x23210:self.truncate}
  cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+0x23210,end=base+0x23210)
  self.set(base+0x29564,'I',pixels)
  self.set(base+0x562ec,'I',w*4)
  self.set(base+0x580a8,'4I',w,0,h,0)
  self.set(base+0x273c0,'2H',w,h)
  self.set(base+0x580c4,'I',32)
  self.set(base+0x580b8,'I',cfg)
  self.set(base+0x273e8,'I',0)
  self.set(base+0x56398,'I',16)
  self.set(base+0x563a0,'I',8)
  self.set(base+0x542cc,'I',0)
  for addr in [0x54014,0x56348,0x56360]:self.set(base+addr,'I',255)
  self.set(cfg,'H',0x200)
  # Engine API and processor generation (software Pentium path).
  self.set(base+0x5b75c,'I',arena+0x4000)
  self.set(arena+0x4848,'I',arena+0x5000)
  self.set(arena+0x5000,'I',5)
  self.set(arena+0x4290,'I',arena+0x5010)
  self.set(arena+0x5010,'I',arena+0x6000)
  self.set(arena+0x4424,'I',arena+0x5020)
 def palette(self,rgb,patterns):
  self.cpu.mem_write(arena+0x6000,rgb)
  self.cpu.mem_write(arena+0x7000,patterns)
  self.set(arena+0x5800,'2HI',0,256,arena+0x7000)
  self.execute(0x7980,arena+0x5800)
  return list(self.get(base+0x57180,'256I'))
 def draw(self,vertices,colour=0xffffff,flags=0,include=False,background=0):
  self.cpu.mem_write(pixels,struct.pack('<I',background)*(self.w*self.h))
  self.set(style+2,'B',flags)
  self.set(base+0x2955c,'I',int(include))
  for i,(x,y)in enumerate(vertices):
   self.set(points+20*i,'2h3fI',x,y,100.,0.,0.,colour)
  try:self.execute(0xd460,len(vertices),points,style)
  except Exception:
   print('Driver draw stopped at',hex(self.cpu.reg_read(UC_X86_REG_EIP)),vertices)
   raise
  return self.cpu.mem_read(pixels,self.w*self.h*4)

def lines(out):
 w,h=128,128
 display=DisplayReference(w,h)
 rng=random.Random(0x1000ea10)
 tests=[]
 for a in [[0,0],[64,64],[117,62],[7,110]]:
  for b in [[0,0],[64,64],[0,127],[127,0],[122,80],[7,110],[48,64],[64,127]]:
   tests.append([a,b])
 for _ in range(1000):
  tests.append([[rng.randrange(w),rng.randrange(h)]for _ in range(2)])
 cases=[]
 for vertices in tests:
  raw=display.draw(vertices)
  hits=[i for i,v in enumerate(raw[::4])if v]
  cases.append([vertices,hits])
 (out/'line-pixels.json').write_text(json.dumps([w,h,cases],separators=(',',':')))
 print(len(cases),'GRMIX line probes covering',sum(len(c[1]) for c in cases),'pixels')

 polygons(out)
 palettes(out)

def palettes(out):
 display=DisplayReference(8,8)
 data=vrt.section(vrt.read('analysis/game/content/world/creator.vrt'),'PAL')
 offset=256
 banks=[]
 paints=[]
 rect=[[1,1],[1,7],[7,7],[7,1]]
 while offset+4<=len(data):
  tag,length=struct.unpack_from('<2H',data,offset)
  if tag==65535:break
  body=data[offset+4:offset+length]
  if tag==0:rgb=body
  if tag==1:
   values=display.palette(rgb,body)
   banks.append(values)
   for i,value in enumerate(values):
    if not value>>24:continue
    for bg in [0,0x663300,0xffffff,0x10632f]:
     raw=display.draw(rect,value,flags=0x20,background=bg)
     dest=struct.unpack_from('<I',raw,9*4)[0]
     paints.append([len(banks)-1,i,bg,dest])
  offset+=length
 (out/'palette-colours.json').write_text(json.dumps([banks,paints],separators=(',',':')))
 print(len(banks),'GRMIX palettes,',len(paints),'blends')

def polygons(out):
 w,h=32,32
 display=DisplayReference(w,h)
 rng=random.Random(0x10019590)
 tests=[
  [[3,4],[3,12],[11,12],[11,4]],
  [[3,4],[11,12],[11,4]],
  [[3,4],[3,12],[11,12]],
  [[4,12],[11,4],[3,4]],
  [[1,4],[4,5],[4,4]],
  [[0,0],[1,1],[1,0]],
  [[4,4],[4,5],[5,5]],
  [[0,0],[0,31],[31,31],[31,0]],
  [[8,0],[0,9],[8,31],[21,26],[31,1]],
 ]
 while len(tests)<1024:
  n=rng.choice([6,12,20,32])
  a,b,c=[[rng.randrange(n),rng.randrange(n)] for _ in range(3)]
  area=(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
  if area:tests.append([a,b,c]if area<0 else[a,c,b])
 cases=[]
 for vertices in tests:
  raw=display.draw(vertices,flags=0x20)
  hits=[i for i,v in enumerate(raw[::4])if v]
  cases.append([vertices,hits])
 (out/'polygon-pixels.json').write_text(json.dumps([w,h,cases],separators=(',',':')))
 print(len(cases),'GRMIX solid polygon probes covering',sum(len(c[1]) for c in cases),'pixels')

 w,h=320,240
 display=DisplayReference(w,h)
 cases=[]
 while len(cases)<64:
  a,b,c=[[rng.randrange(w),rng.randrange(h)] for _ in range(3)]
  area=(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
  if not area:continue
  vertices=[a,b,c] if area<0 else [a,c,b]
  raw=display.draw(vertices,flags=0x20)
  hits=[i for i,v in enumerate(raw[::4])if v]
  cases.append([vertices,hits])
 (out/'slope-pixels.json').write_text(json.dumps([w,h,cases],separators=(',',':')))
 print(len(cases),'GRMIX large triangle probes covering',sum(len(c[1]) for c in cases),'pixels')

if __name__=='__main__':lines(Path('analysis/cad'))
