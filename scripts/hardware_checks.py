"""Capture GRMIX's transformed, lit vertices and Direct3D execute buffers.

The original projection, sort, traversal and primitive assembly run on the
supplied files. Stand in for the locked Direct3D buffer and texture handles
in RAM. Nothing is submitted to Windows, a video driver or a GPU.
"""
import json,random
from pathlib import Path
from driver_checks import base,points,style,cfg
from model_checks import Model,cases,packed,UC_PROT_READ,UC_PROT_WRITE

vertices=0x2600000
instructions=0x2e00000

class Hardware(Model):
 def __init__(self):
  super().__init__()
  self.cpu.mem_map(vertices,0x1000000,UC_PROT_READ|UC_PROT_WRITE)
  # GRMIX 1000B665 checks the device's texture capability before fetching
  # the object's image and remapping properties.
  self.set(base+0x5a480,'I',1)
  for index in range(self.get(base+0x292ec,'I')[0]):
   self.set(0x700000+56*index+40,'3I',index,0,1)
  self.reset()

 def reset(self):
  # Equivalent to a successful Lock followed by the initial PROCESSVERTICES
  # at 1000199B. Leave the instruction and vertex start addresses separate.
  for off,value in [(0x273e8,0x20),(0x29260,1),(0x2890c,1),(0x29570,1),
                     (0x28918,0xffffffff),(0x28914,0),(0x292d8,0),
                     (0x25030,0xffffffff),(0x5b758,0x40000),(0x5b6c8,0),
                     (0x5b714,vertices),(0x5b720,vertices),(0x5b670,instructions),
                     (0x5b71c,instructions+20),(0x288f8,instructions+4)]:
   self.set(base+off,'I',value)
  self.set(instructions,'BBH4I',9,16,1,2,0,0,0)
 def capture(self):
  n=self.get(base+0x5b6c8,'I')[0]
  assert self.get(base+0x5b714,'I')[0]==vertices+n*32
  end=self.get(base+0x5b71c,'I')[0]
  return packed(self.cpu.mem_read(vertices,n*32)),packed(self.cpu.mem_read(instructions,end-instructions))
 def frame(self,*args):
  self.reset()
  order,*_=super().frame(*args)
  return order,*self.capture()
 def primitive(self,flags,force,tex,ring):
  self.reset()
  self.set(base+0x292d8,'I',2 if force else 0)
  self.set(base+0x443b4,'f',50.)
  if tex:
   self.set(points,'h',tex)
   self.set(points+19,'B',0)
   self.set(style+2,'B',16)
   self.execute(0xd460,1,points,style)
  for j,p in enumerate(ring):self.set(points+20*j,'hhfffI',*p)
  self.set(style+2,'B',flags)
  self.execute(0xd460,len(ring),points,style)
  return self.capture()

def samples(dev):
 rng=random.Random(0x100011b0)
 for i in range(2048):
  flags=i&255&~16
  if i>=512:flags&=~0x48
  tex=1+rng.randrange(100)if flags&128 else 0
  ring=[]
  first=rng.getrandbits(32)&0xffffff
  if i%7==0:first|=0x80000000
  if i%37==0:first|=0xff000000
  for j in range(1+i%11):
   x,y=rng.randrange(476),rng.randrange(355)
   if j and rng.randrange(4)==0:x,y=rng.choice((ring[-1],ring[0]))[:2]
   colour=first if i&8 or j==0 else rng.getrandbits(32)
   ring.append([x,y,rng.uniform(50,100000),rng.random(),rng.random(),colour])
  args=[flags,bool(i&256),tex,ring]
  yield [*args,*dev.primitive(*args)]

def record(out):
 out.mkdir(parents=True,exist_ok=True)
 dev=Hardware()
 rows=list(samples(dev))
 (out/'driver-hardware.json').write_text(json.dumps(rows,separators=(',',':')))
 print(len(rows),'GRMIX hardware primitives',flush=True)
 rows=list(cases(Hardware()))
 (out/'driver-hardware-models.json').write_text(json.dumps(rows,separators=(',',':')))
 print(len(rows),'GRMIX hardware display lists',flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
