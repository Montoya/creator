"""Capture the viewer's sky polygon clipping and scan conversion.

The only output driver is a local Python function that reads the colour
and line spans. The viewer runs isolated from the operating system.
"""
from pointer_checks import PointerReference,base,console,state
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP
import json
from pathlib import Path
import random
import vrt

class HorizonReference(PointerReference):
 instruction_limit=1200000
 def __init__(self):
  super().__init__()
  main=vrt.read('analysis/game/content/world/creator.vrt')
  cfg=next(vrt.records(vrt.section(main,'CFG')))[1][0]
  params=next(vrt.records(vrt.section(main,'WLD')))[1][1]
  for address,value in zip((0x55d7e0,0x52d7c8,0x58bac0,0x52ac44,0x59dc48,0x53ec24),params):
   self.set(address,'B',value)
  self.set(0x52c680,'I',int.from_bytes(cfg[23:27],'little'))
  self.hooks[0x4a3500-base]=self.truncate
  self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=0x4a3500,end=0x4a3500)
  self.set(0x50cff4,'B',0)
  self.set(0x50d010,'H',1)
  self.set(0x59d720,'I',state+0x3400)
  for address in [0x41c9ab,0x41de1c]:
   self.cpu.hook_add(UC_HOOK_CODE,self.emit,begin=address,end=address)

 def emit(self,cpu,address,size,_):
  start,n,colour=self.get(0x588960,'hhB')
  rows=[]
  for y in range(start,start+n):
   m,*intervals=self.get(0x58896a+y*10,'5h')
   if m:
    assert m in (2,4),(y,m,intervals)
    rows.append([y,*intervals[:m]])
    self.set(0x58896a+y*10,'h',0)
  if rows:self.bands.append([colour,rows])
  cpu.reg_write(UC_X86_REG_EIP,address+size)

 def draw(self,width,height,pitch,yaw,roll,window=None):
  self.bands=[]
  self.set(state+0x3200,'2H',width,height)
  self.execute(0x40a650-base,console)
  if window:self.cpu.mem_write(console,window)
  self.cpu.mem_write(0x58bae0,bytes(self.cpu.mem_read(console,0x67)))
  self.set(0x58bae8,'4h',0,width-1,0,height-1)
  self.set(0x58bb34,'3h',pitch,yaw,roll)
  self.set(0x588962,'H',0)
  self.execute(0x41d010-base)
  return self.bands

def samples():
 rng=random.Random(0x41d010)
 ref=HorizonReference()
 for width,height in ((476,355),(610,455),(465,252),(597,325),(477,354),(607,452),(98,68),(117,115)):
  for i in range(100):
   if i<10:
    pitch=[0,-2000,1000,5000,2000,-100,16384,-16384,8000,0][i]
    yaw=[0,0,0,500,2000,1000,0,0,3000,-8000][i]
    roll=[0,0,0,0,180,-2100,0,0,0,16384][i]
   else:
    pitch=rng.randint(-16384 if i%4==0 else -5200,16384 if i%4==0 else 5200)
    yaw=rng.randint(-32768,32767)
    roll=0 if i%3==0 else rng.randint(-5400,5400) if i%3==1 else rng.randint(-32768,32767)
   ref.cpu.mem_write(0x4ebf20+56,bytes(88))
   bands=ref.draw(width,height,pitch,yaw,roll)
   edges=[list(ref.get(0x4ebf20+8*j,'4h'))for j in range(7,18)]
   yield [[width,height,pitch,yaw,roll],edges,bands]

if __name__=='__main__':
 cases=list(samples())
 path=Path('analysis/engine/horizon-reference.json')
 path.write_text(json.dumps(cases,separators=(',',':')))
 print(len(cases),'native horizon orientations and',sum(len(r)for _,_,b in cases for _,r in b),'scan lines')
