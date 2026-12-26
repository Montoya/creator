"""Observe shadow casters and polygon clipping in the embedded CAD module."""
from pathlib import Path
import json,struct,pefile,vrt
from unicorn import UC_PROT_READ,UC_PROT_EXEC,UC_PROT_WRITE,UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_EIP
from model_checks import Model,base,world,display,shapes,head,tables
from scene_checks import api,console,globals_
from native_checks import stack
cad=0x11000000
delta=cad-base
scratch=0x2300000
box=scratch+0x1000
blocks=scratch+0x3000
points=scratch+0x10000
table=scratch+0x20000

class Shadow(Model):
 def __init__(self):
  super().__init__()
  pe=pefile.PE(data=vrt.section(self.main,'DLL'))
  pe.relocate_image(cad)
  self.cpu.mem_map(cad,0x41000,UC_PROT_READ|UC_PROT_WRITE)
  self.cpu.mem_write(cad,bytes(pe.get_memory_mapped_image()))
  self.cpu.mem_protect(cad+0x1000,0x19000,UC_PROT_READ|UC_PROT_EXEC)
  self.cpu.mem_map(scratch,0x50000,UC_PROT_READ|UC_PROT_WRITE)
  self.set(cad+0x3d1f0,'I',api)
  self.set(cad+0x1bcd4,'I',console)
  self.set(cad+0x1bc58,'I',table)
  self.set(cad+0x1bce8,'I',3)
  self.set(cad+0x3b998,'6I',0,0xf000,0,points,300,blocks)
  self.set(api+0x1cc,'I',scratch)
  self.set(scratch,'I',shapes)
  self.set(api+0x2dc,'I',scratch+4)
  self.set(api+0x330,'I',scratch+8)
  self.set(scratch+8,'I',scratch+0x20)
  self.set(scratch+0x3c,'I',scratch+0x50)
  self.set(scratch+0x50,'I',0x10)
  self.set(api+0x5b4,'I',scratch+0x60)
  self.set(api+0x2d4,'I',globals_+0x2d4)
  self.set(api+0x2e0,'I',globals_+0x2e0)
  for offset,fn in [(0x1370,self.property),(0x19e30,self.truncate),(0xe920,self.ground)]:
   self.hooks[delta+offset]=fn
   self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=cad+offset,end=cad+offset)
  # Camera coordinates here are absolute, so skip the viewpoint lookup.
  self.cpu.hook_add(UC_HOOK_CODE,lambda cpu,*args:cpu.reg_write(UC_X86_REG_EIP,cad+0xe60a),begin=cad+0xe5ad,end=cad+0xe5ad)
  self.set(api+0xd0,'I',0x47d710)
  self.set(0x4b41b4,'II',tables+4,scratch+0x48000)
  self.trace=[]

 def ground(self):
  if self.arg(0)==8:
   p=self.arg(1)
   ink,n=self.get(p+3,'BH')
   assert ink==226 and self.arg(2)==n*20+6
   self.ground_rings.append([list(self.get(p+6+20*i,'hh'))for i in range(n)])
  return 0

 def overlay(self,p):
  self.set(cad+0x3b998,'I',0)
  self.set(cad+0x3b9a0,'I',0)
  self.cpu.reg_write(UC_X86_REG_EAX,api)
  self.fragment(delta+0x17a58,delta+0x17b06)
  self.set(cad+0x3ba40,'3f',*self.boxes[0][:3])
  self.set(cad+0x3ba34,'I',32000)
  self.set(cad+0x3c9b0,'3f',*self.boxes[0][:3])
  self.set(cad+0x1bc8c,'I',int(bool(self.motion)))
  parent=0
  if self.motion:
   pos,size,pivot,angles=self.motion
   parent=box-256
   turn=parent+68
   self.set(api+0x1c8,'I',scratch+0x300)
   self.set(scratch+0x300,'I',parent-256)
   self.objects[31999]={0:parent,3:turn}
   self.set(0x563b40+31999*4,'I',scratch+0x400)
   self.set(scratch+0x400,'4I',parent,0,0,turn)
   self.set(0x58bd40+31999*2,'h',3)
   self.set(parent,'4HI',0,68,0,31999,256)
   self.set(parent+26,'6i',*size,*pos)
   self.set(parent+58,'H',8)
   self.set(turn,'HH3h',3,30,0,0,0)
   self.set(turn+18,'3i',*pivot)
  for j,dims in enumerate(self.boxes):
   oid=32000+j
   addr=box+j*80
   body={0:addr}
   records=scratch+0x800+j*16
   self.set(0x563b40+oid*4,'I',records)
   if self.tilts:
    axes,center=self.tilts[j]
    axis=body[3]=box+0x1000+32*j
    self.set(axis,'HH3h',3,30,*axes)
    self.set(axis+18,'3i',*center)
   self.objects[oid]=body
   self.set(records,'4I',addr,0,0,body.get(3,0))
   self.set(0x58bd40+oid*2,'h',max(body))
   self.set(addr,'4H3I',0,68,0,oid,0,80 if j+1<len(self.boxes)else 0,parent)
   self.set(addr+26,'6i',*dims[3:],*dims[:3])
   self.set(addr+58,'H',2)
   if not self.motion:self.execute(delta+0x16010,addr)
  if self.motion:
   self.execute(delta+0x14b80)
   assert self.get(cad+0x3b998,'I')[0]>0
   self.set(turn+4,'3h',*angles)
  else:self.execute(delta+0x16600,0)
  self.set(scratch+4,'I',display+0x400000)
  self.set(api+0x2d4,'I',head+18)
  self.set(api+0x2e0,'I',globals_+0x2d4)
  self.execute(delta+0x14d70)
  self.ground_rings=[]
  self.execute(delta+0xf5d0)
  self.set(api+0x2d4,'I',globals_+0x2d4)
  self.set(api+0x2e0,'I',globals_+0x2e0)
  self.footprints=[]
  for i in range(self.get(cad+0x3b998,'I')[0]):
   oid,flags,n,_,corners,normals,*extent=self.get(blocks+68*i,'HH4I6i')
   if flags&2:continue
   polys=[list(self.get(corners+12*j,'3i'))for j in range(n)]
   self.footprints.append([extent,polys])
  self.trace.append(self.get(scratch+4,'I')[0]-display-0x400000)
  return self.get(head+18,'I')[0]

def cases(r):
 import random
 rng=random.Random(0x10014d70)
 keys=['bricks/00020403_l300100','bricks/10020203_l303900','bricks/01010203_l300400_188','bricks/13010206_l486400_190','bricks/16020417_chain','transport/18020202_wheel2type3','action/040_ladder','action/010_mug']
 for key in keys:
  size=r.load(key)
  uniform=rng
  layers=random.Random(0x16600+sum(size))
  w,h=117,91
  pos=[2000000,0,2000000]
  for i in range(108):
   rng=uniform if i<32 else layers
   yaw,pitch=[(-4700,5500),(0,9103),(14120,3500),(32767,15112)][i] if i<4 else [rng.randint(-32768,32767),rng.randint(1400,15500)]
   angles=[0,yaw,0,pitch,0,0]
   r.positions=False
   view=r.camera(w,h,[2000000,512,2000000],angles,True)
   distance=round(max(400,max(size)*[1.94,1.5,1.1,2.6][i%4]))
   eye=[p+n//2-round(distance*view[4*j+2])for j,(p,n)in enumerate(zip(pos,size))]
   if i==0:boxes=[[2000040,180,2000040,160,96,160]]
   elif i==1:boxes=[[1999860,2*size[1]+100,1999860,size[0]+280,96,size[2]+280]]
   else:
    boxes=[]
    for j in range(1 if i<20 else 2+i%3):
     x,z=[rng.randint(-dim//4,dim//2)for dim in (size[0],size[2])]
     width,length=[rng.randint(max(20,dim//5),max(90,dim))for dim in (size[0],size[2])]
     height=size[1]+64 if i%4!=2 else size[1]//2
     boxes.append([pos[0]+x,height,pos[2]+z,width,96,length])
   if i>=32:
    if i==32:
     boxes=[[pos[0],size[1]+128,pos[2],size[0],96,size[2]],[pos[0],size[1]//2,pos[2],size[0]//2,96,size[2]//2]]
    elif i==33:
     boxes=[[pos[0]+(j%3)*80,128+64*(j//6),pos[2]+((j//3)%2)*80,80,64,80]for j in range(12)]
    else:
     for j,b in enumerate(boxes):b[1]=rng.choice((32,64,96,size[1]+64,size[1]+160))
   r.motion=None
   r.tilts=[]
   if i>=84:
    # Carry a tilted body above a receiver. Use angles from the chain
    # links, bicycles and seated drivers, including one-word differences.
    tilts=[(0,0,3458),(0,0,-3459),(0,0,1456),(0,0,-1456),(1820,0,0),
           (-1821,0,0),(3640,0,0),(-5462,0,0),(0,0,-1820),(0,0,1820)]
    if i<94:boxes=boxes[:1]
    for j,b in enumerate(boxes):
     b[1]+=size[1]
     r.tilts.append([tilts[(i-84+3*j)%len(tilts)],[v//2 for v in b[3:]]])
   elif i>=72:
    # CollectShadowFootprints rejects zero- and one-unit dimensions.
    # Exercise each axis at the cutoff and mix a road with a brick.
    axis,thickness=divmod(i-72,3)
    tile=[pos[0]-80,0 if axis==3 else size[1]+96,pos[2]-80,2560,0,2560]
    if axis==3:
     boxes=[tile,[pos[0]+40,64,pos[2]+40,160,96,240]]
     tile[4]=thickness
    else:
     boxes=[[pos[0]-20,size[1]+64,pos[2]-20,size[0]+60,96,size[2]+60]]
     boxes[0][3+axis]=thickness
   elif i>=56:
    start=[min(b[j]for b in boxes)for j in range(3)]
    span=[max(b[j]+b[j+3]for b in boxes)-start[j]for j in range(3)]
    pivot=[k//2 for k in span]
    for b in boxes:b[:3]=[a-x for a,x in zip(b,start)]
    ang=[0,0,0]if i==56 else [0,rng.randint(-32768,32767),0] if i<64 else [rng.randint(-30000,30000)for _ in range(3)]
    r.motion=[start,span,pivot,ang]
   r.boxes=boxes
   r.footprints=[]
   args=[w,h,eye,angles,pos]
   try:
    result=r.frame(*args)
   except Exception:
    print(key,i,'at',hex(r.cpu.reg_read(UC_X86_REG_EIP)),flush=True)
    raise
   yield [key,args,boxes,*result,r.footprints,r.ground_rings,r.motion,r.tilts]
  rng=uniform

def record(out):
 r=Shadow()
 rows=list(cases(r))
 (out/'driver-shadows.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'CAD shadow views,',sum(map(bool,r.trace)),'with clipped polygons',flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
