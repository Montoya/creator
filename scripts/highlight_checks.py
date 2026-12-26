"""Isolated outline generator from the embedded Creator CAD extension."""
from native_checks import base,arena,item,UC_HOOK_CODE,stack
from pointer_checks import PointerReference,state,console
from unicorn.x86_const import UC_X86_REG_ESP,UC_X86_REG_ESI,UC_X86_REG_EDI,UC_X86_REG_EAX,UC_X86_REG_EBX,UC_X86_REG_EIP
from pathlib import Path
import json, random
edge=arena+0x19000

class Highlight(PointerReference):
 instruction_limit=150000000
 def __init__(self):
  super().__init__()
  self.hooks[0x1260]=self.apos
  self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+0x1260,end=base+0x1260)
 def apos(self):
  assert self.arg(3)&65535==self.index
  for i in range(3):
   addr=self.arg(i)
   self.set(addr,'i',self.get(addr,'i')[0]+self.position[i])
  return 1
 def outline(self,boxes):
  self.set(base+0x1bcd8,'III',edge,0,8192)
  self.set(base+0x3c9b0,'3f',0,0,0)
  for index,box in enumerate(boxes,1):
   self.index=index
   self.position=box[:3]
   self.set(item+6,'H',index)
   self.set(item+0x1a,'6i',*box[3:],*self.position)
   self.execute(0x10fe0,item)
  count=self.get(base+0x1bcdc,'H')[0]
  return [tuple(map(int,self.get(edge+36*i,'6f6H'))) for i in range(count)]
 def fragment(self,a,b):
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  self.cpu.emu_start(base+a,base+b,count=5000)
  assert self.cpu.reg_read(UC_X86_REG_EIP)==base+b
 def view(self,w,h,eye,angles):
  self.set(state+0x3200,'2H',w,h)
  self.execute(0x40a650-base,console)
  self.set(console+8,'4h',0,w-1,0,h-1)
  self.set(console+0x36,'3i',*eye)
  self.set(console+0x4e,'6h',*angles)
  self.set(base+0x1bcd4,'I',console)
  self.set(base+0x3c9cc,'I',0)
  self.set(stack,'3f',*[n/16384 for n in self.get(console+0x30,'3H')[::-1]])
  self.fragment(0xe60a,0xe6a3)
  self.cpu.reg_write(UC_X86_REG_EAX,state)
  self.fragment(0x17a58,0x17b06)
  ptr=self.execute(0xe490)
  self.set(base+0x3c9bc,'I',ptr)
  return self.get(ptr,'16f')
 def line(self,near,a,b):
  # One CAD line record, after the edge finder and before the display driver.
  info=edge+0x30000
  p=info+0x100
  self.set(stack+0x10,'f',near)
  self.set(stack+0x34,'6f',*a,*b)
  self.set(stack+0x28,'I',p-10)
  self.set(info,'3H',8,6,0)
  self.cpu.reg_write(UC_X86_REG_EBX,state)
  self.cpu.reg_write(UC_X86_REG_ESI,p)
  self.cpu.reg_write(UC_X86_REG_EDI,info)
  self.fragment(0xff28,0x10235)
  if self.get(info+4,'H')[0]:return [*self.get(p-4,'hhf'),*self.get(p+16,'hhf')]

def projected(h):
 rng=random.Random(0x1000fc50)
 for width,height in [(476,355),(610,455),(465,252),(597,325),(477,354),(607,452)]:
  for i in range(60):
   eye=[rng.randrange(1990000,2020000),rng.randrange(50,22100),rng.randrange(1990000,2020000)]
   angles=[0,rng.randint(-32768,32767),0,rng.randint(-13000,16000),0,0]
   if i%4==0:angles=[rng.randint(-32768,32767)for _ in range(6)]
   if i==1:angles=[0]*6
   near=rng.choice([1,5,10,40])
   args=[width,height,eye,angles]
   mat=h.view(*args)
   lines=[]
   for j in range(40):
    size=rng.choice((100,500,7000,30000))
    a=[v+rng.randint(-size,size)for v in eye]
    b=a.copy()
    b[j%3]+=rng.randint(5,size*2)
    lines.append([a,b,h.line(near,a,b)])
   yield args,near,mat,lines

def examples():
 block=[0,0,0,160,96,320]
 yield [block]
 yield [[0,0,0,160,0,320]]
 for pos in [(160,0,0),(0,96,0),(0,0,320),(160,0,320),(0,96,320),(160,96,0)]:
  for size in [(160,96,320),(240,32,80),(400,0,160),(80,192,480)]:
   yield [block,[*pos,*size]]
 for w in range(1,4):
  for h in range(1,4):
   for d in range(1,4):
    yield [[x*80,y*32,z*80,80,32,80]for x in range(w)for y in range(h)for z in range(d)]
 r=random.Random(1998)
 for n in range(160):
  cells=set()
  boxes=[]
  for _ in range(r.randrange(1,40)):
   x,y,z=[r.randrange(k)for k in (7,4,5)]
   a,b,c=[r.randrange(1,k)for k in (5,4,4)]
   points={(x+i,y+j,z+k)for i in range(a) for j in range(b) for k in range(c)}
   if cells&points:continue
   cells|=points
   boxes.append([(x-3)*80,y*32,(z-2)*80,a*80,b*32,c*80])
  r.shuffle(boxes)
  yield boxes

if __name__=='__main__':
 import sys
 if sys.argv[1:2]==['--trace']:
  from trace_surface import trace
  trace(sys.argv[2:])
  sys.exit(0)
 import floor_checks
 floor_checks.record(Path('analysis/cad'))
 import bitmap_checks
 bitmap_checks.record(Path('analysis/cad'))
 import hardware_checks
 hardware_checks.record(Path('analysis/cad'))
 if sys.argv[1:2]==['--hardware']:sys.exit(0)
 import driver_sky
 driver_sky.record(Path('analysis/cad'))
 import display_checks
 display_checks.record(Path('analysis/cad'),'indexed',display_checks.Model.indexed)
 display_checks.record(Path('analysis/cad'),'rgb555',display_checks.Model.rgb555)
 display_checks.record(Path('analysis/cad'),'rgb565',display_checks.Model.rgb565)
 import lens_checks
 lens_checks.record(Path('analysis/cad'))
 import spring_checks
 spring_checks.record(Path('analysis/cad'))
 display_checks.record(Path('analysis/cad'))
 import model_checks
 model_checks.record(Path('analysis/cad'))
 h=Highlight()
 cases=[]
 for boxes in examples():
  # Render callback 0x1000fc50 emits nonzero axes with mask % 3 != 0.
  edges=[e[:6]for e in h.outline(boxes)if e[6]and e[8]%3]
  cases.append([boxes,edges])
 p=Path('analysis/cad/highlight-reference.json')
 p.parent.mkdir(exist_ok=True,parents=True)
 p.write_text(json.dumps(cases,separators=(',',':')))
 print(len(cases),'highlight groups,',sum(len(e)for _,e in cases),'visible segments')
 lines=list(projected(h))
 (p.parent/'outline-projection.json').write_text(json.dumps(lines,separators=(',',':'),allow_nan=False))
 print(len(lines),'cameras,',sum(sum(bool(e[-1])for e in rows)for *_,rows in lines),'on-screen segments')
 import driver_checks
 driver_checks.lines(p.parent)
 import scene_checks
 scene_checks.record(p.parent)
