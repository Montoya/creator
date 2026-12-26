"""Measure contact boundaries in the original CAD DLL, with the original
Superscape matrix and vector routines. The primitive test cases are synthetic.
"""
import json
import random
from pathlib import Path
from native_checks import base,arena,item,table,cad,UC_HOOK_CODE
from pointer_checks import PointerReference,state

class CollisionReference(PointerReference):
 instruction_limit=500000

 def __init__(self):
  super().__init__()
  self.hooks[0x1370]=self.prop
  self.hooks[0x1260]=self.apos
  self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+0x1260,end=base+0x1260)
  self.data={}
  self.set(base+0x1bad8,'H',0)
  # The viewer callback table at 4DAB50 exposes both matrix orders.
  # Use its wrappers, including the inverse order chosen by Wrap.
  for off in (0x14,0x18,0x20):
   self.set(state+off,'I',self.get(0x4dab50+off,'I')[0])

 def prop(self):
  return self.data.get((self.arg(0)&65535,self.arg(1)&65535),0)

 def apos(self):
  obj=self.data[(self.arg(3)&65535,0)]
  for i,v in enumerate(self.get(obj+0x26,'3i')):
   p=self.arg(i)
   self.set(p,'i',self.get(p,'i')[0]+v)
  return 1

 def write_object(self,index,record):
  ident=index+1
  p=item+index*0x100
  info=cad+index*0x100
  rot=arena+0x10000+index*0x1000
  size,pos,flags,angles,volumes=record
  self.set(table+4*ident,'I',info)
  self.set(p+6,'H',ident)
  self.set(p+0x10,'I',state+0x3000)
  self.set(p+0x1a,'6i',*size,*pos)
  self.set(p+0x3a,'I',flags|2)
  self.data[ident,0]=p
  self.data[ident,3]=rot
  self.set(rot+4,'3h',*angles)
  self.set(rot+0x12,'3i',*(n//2 for n in size))
  self.set(info+0x7c,'2I',0,0)
  if volumes=='slope':
   # A right triangular prism, stored as in 10006EB4. Face records
   # give the first three directed vertex indices of each polygon.
   x,y,z=size
   pts=[(0,0,0),(x,0,0),(0,0,z),(x,0,z),(0,y,0),(x,y,0)]
   edges=[(0,1),(0,2),(0,4),(3,1),(3,2),(3,5),(1,5),(2,4),(4,5)]
   faces=[(0,4,1),(0,1,2),(0,2,4),(3,1,5),(3,5,4)]
   addr=rot+0x404
   self.set(info+0x7c,'2I',1,addr-4)
   self.set(addr,'4i',16+12*len(pts)+4*len(edges)+6*len(faces),len(pts),len(edges),len(faces))
   addr+=16
   for fmt,group in [('3i',pts),('2h',edges),('3h',faces)]:
    for row in group:
     self.set(addr,fmt,*row)
     addr+=len(row)*(4 if fmt=='3i' else 2)
  elif volumes:
   addr=rot+0x100
   self.data[ident,20]=addr
   self.set(addr+4,'H',len(volumes))
   for i,v in enumerate(volumes):
    self.set(addr+6+i*48,'12i',*v,*v)
  return p

 def test(self,a,b):
  self.data.clear()
  self.set(base+0x3b980,'I',0)
  v=self.execute(0x11640,self.write_object(0,a),self.write_object(1,b))
  assert v in (0,1),v
  return v

 def wrap(self,root,sections):
  self.data.clear()
  self.cpu.mem_write(item,bytes(0x800))
  self.set(item+6,'H',1)
  self.set(item+8,'I',0x100)
  self.set(item+0x26,'3i',*root)
  for i,(size,pos,pivot,rot,hidden)in enumerate(sections):
   p=item+(i+1)*0x100
   r=p+0x80
   self.set(p+6,'H',i+2)
   if i+1<len(sections):self.set(p+0xc,'I',0x100)
   self.set(p+0x10,'I',item)
   self.set(p+0x1a,'6i',*size,*pos)
   self.set(p+0x3e,'I',hidden<<31)
   self.data[(i+2,3)]=r
   self.set(r+4,'3h',*rot)
   self.set(r+0x12,'3i',*pivot)
  self.execute(0x18170,item,0)
  return [self.get(item+0x1a,'3i'),self.position(),[self.get(item+(i+1)*0x100+0x26,'3i')for i in range(len(sections))]]

def envelopes():
 r=random.Random(18170)
 for i in range(1100):
  sections=[]
  for j in range(1+i%4):
   size=[r.randint(1,maxval)for maxval in [720,850,2240]]
   pos=[r.randint(-220,220),r.randint(0,64),j*800]
   pivot=[r.randint(-n,n*2) for n in size]if i%3 else[n//2 for n in size]
   rot=[r.randint(-32768,32767)for _ in range(3)]if i%5 else[0,r.randrange(-2,2)*16384,0]
   sections.append([size,pos,pivot,rot,int(j and r.random()<.1)])
  yield [2000000+r.randint(0,3000),0,2000000+r.randint(0,5000)],sections

def block(size=(160,96,320),pos=(0,0,0),flags=0,angles=(0,0,0),volumes=None):
 return [size,pos,flags,angles,volumes]

def cases():
 wall=block((160,96,160),(320,0,0))
 for angle in range(91):
  yield 'turntable',block((320,64,320),(0,32,0),0x200,(0,round(angle*65536/360),0)),wall
 for flags in [0,0x200,0x400,0x600,0xa00,0xe00]:
  for explicit in [False,True]:
   size=(160,96,320)
   v=[[*size,0,0,0]] if explicit else None
   for axis in range(3):
    for sign in [-1,1]:
     for inset in range(-2,11):
      pos=[0,0,0]
      pos[axis]=sign*(size[axis]-inset)
      a=block(size,flags=flags,volumes=v)
      b=block(size,pos)
      yield 'box',a,b
      yield 'box',b,a
 for y in [0,1,32]:
  for other in [0,1,32]:
   for x in [-161,-160,-159,-1,0,1,159,160,161]:
    yield 'plate',block((160,0,320),(0,y,0)),block((160,0,320),(x,other,0))
    yield 'plate',block((160,0,320),(0,y,0)),block((160,32,320),(x,other,0))
 for z in range(-42,323,2):
  for dy in [-1,0,1]:
   y=max(0,min(96,round(96*(1-z/320))))+dy
   a=block(volumes='slope')
   b=block((80,32,80),(40,y,z))
   yield 'ramp',a,b
   yield 'ramp',b,a
 # SCL 226 sets the flatbed side wall's height to zero. A rotating
 # Destructor Brick can still cross it. Vary the spin, height and
 # distance on either side and test both collision argument orders.
 for size,origin in [((1,0,720),(-1,224,0)),((720,0,1),(0,224,-1))]:
  wall=block((480,832,2080),flags=0x40,volumes=[[*size,*origin]])
  for dx in range(-103,4,3):
   for dy in (-64,-1,0,26,46):
    point=(dx,224+dy,681)
    if size[2]==1:point=point[::-1]
    for angles in [(26290,-32459,3379),(0,0,0)]:
     charge=block((80,32,160),point,0x8000,angles)
     yield 'panel',wall,charge
     yield 'panel',charge,wall
 r=random.Random(11640)
 for i in range(3600):
  pair=[]
  for j in range(2):
   size=r.choice([(160,96,320),(80,96,80),(320,32,320),(160,32,80),(160,192,80)])
   pos=[0,0,0] if not j else [r.randint(-180,180),r.randint(-100,100),r.randint(-240,240)]
   d=r.choice([0,0x200,0x400,0x800])
   rot=[0,0,0]
   if not j or i%2:
    if i%5==0:rot=[r.randrange(-2,2)*16384 for _ in range(3)]
    elif i%3==1:rot=[r.randint(-32768,32767)for _ in range(3)]
    else:rot[1]=r.randint(-32768,32767)
   x,y,z=size
   volume=r.choice([None,None,[[x//2,y,z,0,0,0],[x//2,y//2,z//2,x//2,0,0]],'slope'])
   pair.append(block(size,pos,d,rot,volume))
  yield 'mixed',*pair

if __name__=='__main__':
 import truck_checks,clearance_checks
 clearance_checks.record(Path("analysis/cad"))
 truck_checks.record(Path('analysis/cad'))
 ref=CollisionReference()
 results=[]
 for tag,a,b in cases():
  results.append([tag,a,b,ref.test(a,b)])
  if len(results)%1500==0:print('Compared',len(results),flush=True)
 path=Path('analysis/cad/collision-reference.json')
 path.write_text(json.dumps(results,separators=(',',':')))
 print(len(results),'native collision tests,',sum(row[-1] for row in results),'intersections')
 wraps=[[root,sections,ref.wrap(root,sections)]for root,sections in envelopes()]
 path.with_name('wrap-reference.json').write_text(json.dumps(wraps,separators=(',',':')))
 print(len(wraps),'articulated assembly bounds')
