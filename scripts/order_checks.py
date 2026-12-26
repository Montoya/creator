"""Record display-list ordering from the Superscape viewer."""
from native_checks import base,arena
from pointer_checks import PointerReference
from pathlib import Path
import json,random

head=arena+0x30000
parts=arena+0x40000
bounds=arena+0x50000
order=arena+0x60000
cached=arena+0x70000

class Order(PointerReference):
 instruction_limit=5000000
 def __init__(self):
  super().__init__()
  self.set(0x536040,'I',head)
  self.set(0x4eb7a4,'I',512)
  self.set(0x4eb7a8,'I',bounds)
  self.set(0x4eb7ac,'I',512)
  self.set(0x4eb7b0,'I',order)
  self.set(0x542ec0,'I',cached)
  self.set(cached+8,'I',0x1fa95)
  self.set(0x50d0c8,'I',cached+16)
  self.set(cached+16,'I',0x208)
  # Use an existing callback trampoline for the status array memmove.
  self.set(0x4a6a1c,'I',base+0x19510)
  self.hooks[0x19510]=self.move
 def move(self):
  dest,src,length=[self.arg(j)for j in range(3)]
  assert order<=src<=order+512 and order<=dest<=order+512 and length<512
  self.cpu.mem_write(dest,bytes(self.cpu.mem_read(src,length)))
  return dest
 def sort(self,eye,boxes,pairs=False):
  self.set(0x58bb16,'3i',*eye)
  for i,box in enumerate(boxes):
   x,y,z,w,h,d,flags=box
   p=head+32*(i+1)
   item=parts+80*i
   self.set(p,'3H4I2H',0,24,i+1,item,p+32 if i+1<len(boxes)else 0,p-32 if i else 0,0,flags,65535)
   self.set(item+6,'H',i+1)
   self.set(item+26,'6i',w,h,d,x,y,z)
  if pairs:
   self.set(0x4eb728,'3i',*eye)
   self.execute(0x41ab80-base,head+32)
   return [self.execute(0x41a2f0-base,head+32*(i+1),head+32*(j+1))for i in range(len(boxes))for j in range(len(boxes))if i!=j]
  self.set(head+18,'I',head+32)
  self.execute(0x419be0-base)
  result=[]
  p=self.get(head+18,'I')[0]
  while p:
   assert len(result)<len(boxes)
   result.append([self.get(p+4,'H')[0]-1,self.get(p+22,'H')[0]])
   p=self.get(p+10,'I')[0]
  assert len(result)==len(boxes)
  return result

def cases(r):
 rng=random.Random(0x419c40)
 for i in range(288):
  n=[2,4,8,12,16,32][i%6]
  dist=[160,640,5000,20000,80000,0][(i//6)%6]
  eye=[rng.choice((-1,1))*rng.randint(dist//2,dist)for _ in range(3)]
  boxes=[]
  for j in range(n):
   pos=[rng.randrange(-7,8)*80,rng.randrange(-3,4)*32,rng.randrange(-7,8)*80]
   if i%7==0:pos=[rng.randint(-45000,45000)for _ in range(3)]
   size=[80*rng.randrange(1,5),32*rng.randrange(1,5),80*rng.randrange(1,5)]
   boxes.append([*pos,*size,rng.choice([0,0,0,8])])
  yield [eye,boxes,r.sort(eye,boxes,True)if i<72 else [],r.sort(eye,boxes)]

def record(out):
 rows=list(cases(Order()))
 (out/'driver-order.json').write_text(json.dumps(rows,separators=(',',':')))
 print(len(rows),'SS3D display lists,',sum(len(r[2])for r in rows),'pair comparisons')

if __name__=='__main__':record(Path('analysis/cad'))
