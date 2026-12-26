"""Observe Superscape's object-to-screen transform before rasterisation."""
import random
from native_checks import base,stack,item,arena,rotation
from unicorn.x86_const import (
 UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_EAX,UC_X86_REG_EBX,
 UC_X86_REG_ECX,UC_X86_REG_EDX,UC_X86_REG_ESI,UC_X86_REG_EDI,
)

vertices=arena+0x38000
raw=arena+0x39000
screen=arena+0x3a000
data=arena+0x3b000
state=arena+0x20000
console=state+0x1000

def fragment(ref,start,end,*registers):
 for reg,value in registers:ref.cpu.reg_write(reg,value)
 ref.cpu.reg_write(UC_X86_REG_ESP,stack)
 ref.cpu.emu_start(start,end,count=5000)
 assert ref.cpu.reg_read(UC_X86_REG_EIP)==end

def project(ref,w,h,eye,angles,pos,size,turn,pivot,points):
 ref.set(state+0x3200,'2H',w,h)
 ref.execute(0x40a650-base,console)
 ref.cpu.mem_write(0x58bae0,bytes(ref.cpu.mem_read(console,0x67)))
 ref.set(0x58bb16,'3i',*eye)
 ref.set(0x58bb2e,'6h',*angles)
 fragment(ref,0x40f3f6,0x40f4a5,(UC_X86_REG_EBX,0))
 view=ref.get(0x583a40,'9h')
 ref.set(0x50d010,'H',0)
 ref.set(0x59bcbc,'I',0)
 ref.set(0x52db20,'H',0)
 ref.set(0x542eae,'H',0)
 ref.set(0x4b41b8,'III',vertices,vertices,raw)
 ref.set(0x4eb6c8,'I',screen+8)
 ref.set(0x4e4610,'4H',0,0,0,0)
 ref.set(item+0x1a,'6i',*size,*pos)
 for a,v in zip((0x54f88c,0x54f884,0x54f894),pos):ref.set(a,'i',v)
 if turn:
  ref.set(rotation+4,'3h',*turn)
  ref.set(rotation+0x12,'3i',*pivot)
  ref.set(stack+0x18,'I',item)
  fragment(ref,0x40f7b3,0x40f8f9,(UC_X86_REG_EAX,pos[0]),(UC_X86_REG_ECX,pos[1]),
           (UC_X86_REG_ESI,pos[2]),(UC_X86_REG_EDX,rotation))
 ref.execute(0x412ec0-base,item,0x4e45f8)
 for i,p in enumerate(points):
  ref.set(data,'H3h',1,*p)
  ref.execute(0x413750-base,data,vertices+(i+8)*16)
 projected=[]
 for i in range(8+len(points)):
  vertex=vertices+i*16
  x,y,d,z=ref.get(vertex,'4h')
  fragment(ref,0x416f9b,0x417017,(UC_X86_REG_ESI,vertex),(UC_X86_REG_EDI,screen))
  projected.append([x,y,d,z,*ref.get(screen,'2h')])
 return [view,ref.get(0x52db20,'H')[0],projected]

def records(ref):
 rng=random.Random(0x412ec0)
 for w,h in [(476,355),(610,455),(465,252),(597,325),(98,68),(117,115)]:
  for i in range(180):
   angles=[rng.randint(-16384,16384),rng.randint(-32768,32767),rng.randint(-16384,16384)if i%4==0 else 0,0,0,0]
   if i%7==0:angles[3:]=[rng.randint(-32768,32767)for _ in range(3)]
   eye=[2000000,1000,2000000]
   size=[rng.choice((16,48,80,1280,10240,193)),rng.choice((16,24,64,96,320,107)),rng.choice((20,160,320,10240,72,538))]
   turn=None if i%3==0 else [0,rng.randrange(-2,2)*16384,0]if i%3==1 else [rng.randint(-32768,32767)for _ in range(3)]
   pivot=[n//2 if i%5 else rng.randint(-n,n)for n in size]
   dist=[300,900,2000,4000,8500,18688,18700,48000,149999][i//3%9]
   mouse=[rng.randint(w//4,3*w//4),rng.randint(h//4,3*h//4)]
   ray=ref.evaluate(w,h,eye,angles,mouse,eye,size,eye)
   pos=[n+round(dist*v)-c for n,v,c in zip(eye,ray,pivot)]
   points=[[8192]*3,[0,16384,3276],[992,3967,3001]]
   points.extend([rng.randint(0,16384)for _ in range(3)]for _ in range(5))
   args=[w,h,eye,angles,pos,size,turn,pivot,points]
   yield [args,project(ref,*args)]
