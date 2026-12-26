"""Compare isolated CAD calculations from the supplied disc with JavaScript.

Optional development tool. Runs x86 instructions inside Unicorn, with no OS
or Windows bindings. The game-specific callbacks have synthetic inputs. No
part of this module, or the Windows library, ships with the browser build.
"""
from pathlib import Path
import json
import random
import struct
import pefile
from unicorn import Uc, UC_ARCH_X86, UC_MODE_32, UC_HOOK_CODE, UC_PROT_READ, UC_PROT_WRITE, UC_PROT_EXEC
from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_EDI,UC_X86_REG_FP0,UC_X86_REG_FPSW
import vrt

base=0x10000000
arena=0x200000
item=arena+0x1000
rotation=arena+0x2000
table=arena+0x3000
cad=arena+0x4000
region=arena+0x5000
debris=arena+0x6000
spin=arena+0x6100
stop=base+0x1000
stack=arena+0xf0000

class Reference:
 instruction_limit=20000
 def __init__(self):
  source=vrt.read('analysis/game/content/world/creator.vrt')
  dll=vrt.section(source,'DLL')
  pe=pefile.PE(data=dll)
  assert pe.OPTIONAL_HEADER.ImageBase==base and pe.OPTIONAL_HEADER.SizeOfImage==0x41000
  cpu=self.cpu=Uc(UC_ARCH_X86,UC_MODE_32)
  cpu.mem_map(base,0x41000,UC_PROT_READ|UC_PROT_WRITE)
  cpu.mem_write(base,bytes(pe.get_memory_mapped_image()))
  cpu.mem_protect(base+0x1000,0x19000,UC_PROT_READ|UC_PROT_EXEC)
  cpu.mem_map(arena,0x100000,UC_PROT_READ|UC_PROT_WRITE)
  self.set(base+0x1bc58,'I',table)
  self.set(table+4,'I',cad)
  self.set(item+6,'H',1)
  self.set(item+0x3a,'I',2)
  self.set(cad,'H',1)
  self.set(base+0x1a090,'I',base+0x1004)
  self.hooks={
   0x1240:lambda:self.args.pop(),
   0x1370:lambda:self.props.get(self.arg(1),0),
   0x1220:self.result,
   0x19510:lambda:0, # undo log
   0x13390:self.intersection,
   0x84e0:self.link,
   0x19e30:self.truncate,
   0x1004:lambda:self.random.pop(0),
   0x2380:lambda:self.time,
   0x1830:lambda:0, # update the sound mixer
  }
  for off in self.hooks:
   cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+off,end=base+off)
  self.props={0:item,3:rotation,5:spin}
  # Stop before freeing the synthetic object on the final frame.
  cpu.hook_add(UC_HOOK_CODE,lambda cpu,*_:cpu.emu_stop(),begin=base+0x25a5,end=base+0x25a5)
 def truncate(self):
  # The Microsoft runtime's _ftol import takes and pops x87 ST(0).
  cpu=self.cpu
  sw=cpu.reg_read(UC_X86_REG_FPSW)
  top=(sw>>11)&7
  mantissa,e=cpu.reg_read(UC_X86_REG_FP0+top)
  cpu.reg_write(UC_X86_REG_FPSW,(sw&~0x3800)|(((top+1)&7)<<11))
  shift=16383+63-(e&32767)
  v=mantissa>>shift if shift>=0 else mantissa<<(-shift)
  return -v if e&32768 else v
 def get(self,addr,fmt):
  return struct.unpack('<'+fmt,self.cpu.mem_read(addr,struct.calcsize('<'+fmt)))
 def set(self,addr,fmt,*values):
  self.cpu.mem_write(addr,struct.pack('<'+fmt,*values))
 def arg(self,n):
  return self.get(self.cpu.reg_read(UC_X86_REG_ESP)+4*(n+1),'I')[0]
 def result(self):
  self.returned=self.arg(1)
  return 0
 def callback(self,cpu,addr,size,data):
  value=self.hooks[addr-base]()
  sp=cpu.reg_read(UC_X86_REG_ESP)
  cpu.reg_write(UC_X86_REG_EAX,value&0xffffffff)
  cpu.reg_write(UC_X86_REG_ESP,sp+4)
  cpu.reg_write(UC_X86_REG_EIP,self.get(sp,'I')[0])
 def execute(self,off,*args):
  self.set(stack,'I'+'i'*len(args),stop,*args)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  self.cpu.emu_start(base+off,stop,count=self.instruction_limit)
  assert self.cpu.reg_read(UC_X86_REG_EIP)==stop,'instruction budget reached'
  value=self.cpu.reg_read(UC_X86_REG_EAX)
  return value if value<2**31 else value-2**32
 def position(self):
  return list(self.get(item+0x26,'3i'))
 def pose(self,pos,heading,size=(160,96,320)):
  self.set(item+0x1a,'6i',*size,*pos)
  self.set(rotation+6,'H',heading*16384)
  self.set(cad+0x28,'3i',*size)
 def turn(self,pos,heading,size):
  self.pose(pos,heading,size)
  self.execute(0x4ca0,1,1)
  assert self.get(item+0x1a,'3i')==size[::-1]
  return self.position()
 def intersection(self):
  p=self.position()
  status=self.check(p)
  self.trace.append([*p,status])
  return int(status==1)
 def link(self):
  assert self.arg(0)==2
  assert self.trace[-1][:3]==self.position()
  return -int(self.trace[-1][-1]==2)
 def move(self,pos,heading,delta,check):
  self.pose(pos,heading)
  self.args=[1,*delta]
  self.check=check
  self.returned=None
  self.trace=[]
  self.execute(0xd5c0)
  assert self.returned in (0,0xffffffff) and not self.args
  return self.position(), self.trace
 def sample(self,ops,x,z):
  for i,(code,op,u,v,w,d)in enumerate(ops):
   mode={'+':256,'-':512,'':1024}[op]
   self.set(region+i*32,'8i',0,0,code|mode|(4096 if i==len(ops)-1 else 0),u,v,w,d,0)
  return self.execute(0x7570,region,x,z,1)
 def impulse(self,point,pos,size,draws):
  # 10002114 is the start of the per-object impulse calculation.
  self.random=list(draws)
  self.pose(pos,0,size)
  self.set(stack+0x34,'3i',*point)
  self.cpu.reg_write(UC_X86_REG_EDI,item)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  self.cpu.emu_start(base+0x2114,base+0x2267,count=250)
  assert self.cpu.reg_read(UC_X86_REG_EIP)==base+0x2267 and not self.random
  return list(self.get(stack+0x54,'3i'))
 def flight(self,now,start,pos,velocity,omega,draw):
  self.set(base+0x1bbe4,'II',debris,1)
  self.set(debris,'HH7i',1,1,start,*velocity,*pos)
  self.set(spin+4,'3h',*omega)
  self.time=now
  self.random=[draw]
  self.set(stack,'I',stop)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  self.cpu.emu_start(base+0x23c0,stop,count=400)
  pc=self.cpu.reg_read(UC_X86_REG_EIP)
  assert pc in (stop,base+0x25a5)
  return [self.position(),self.get(debris+4,'7i'),self.get(spin+4,'3h'),pc==stop]

def samples(ref):
 cases=[]
 for code in range(10):
  for ox,oz in [(0,0),(1,2),(-2,-1)]:
   for extra in [[],[(5,'-',3+ox,3+oz,3,3)],[(4,'',1+ox,1+oz,2,3)]]:
    ops=[(code,'+',ox,oz,9,7),*extra]
    result=[ref.sample(ops,x+ox,z+oz) for x in range(9)for z in range(7)]
    cases.append([ops,result])
 return cases

def turns(ref):
 cases=[]
 for q in range(4):
  for w in (40,80,120,160,220,239,320,440,625):
   for d in (40,80,120,160,217,320):
    for dx,dz in [(0,0),(0,40),(40,40)]:
     p=[2000000+dx,96,2000000+dz]
     size=(w,96,d)
     cases.append([p,q,size,ref.turn(p,q,size)])
 return cases

def moves(ref):
 rng=random.Random(1998)
 cases=[]
 for i in range(560):
  p=[2000000+rng.choice([0,40,39]),rng.choice([0,32,160,79]),2000000+rng.choice([0,40,12])]
  delta=[rng.randint(-930,930),rng.randint(-100,400),rng.randint(-780,780)]
  if i%3==0:delta[1]=0
  if i%7==0:delta[0]=0
  if i%10==0:delta[2]=0
  heading=i%4
  checks=[
   lambda a:0,lambda a:int(a[1]<0),
   lambda a:1 if a[1]<0 else 2 if (a[0]+a[2])%80 else 0,
   lambda a:int(abs(p[0]-a[0])>200 or abs(p[2]-a[2])>120),
   lambda a:2 if abs(p[0]-a[0])>30 else 0,
   lambda a:1 if a[1]<0 else 2 if a[1]==0 else int(a[0]>p[0]+40),
   lambda a:2 if a!=p else 0,
   lambda a:int(a[1]>p[1]),
   lambda a:int(a[0]<p[0]-40),
  ]
  xyz,trace=ref.move(p,heading,delta,checks[i%len(checks)])
  cases.append([p,heading,delta,xyz,trace])
 return cases

def blasts(ref):
 rng=random.Random(199812)
 cases=[]
 for i in range(240):
  pos=[2000000,rng.randint(0,400),2000000]
  size=[rng.randint(1,720)for _ in pos]
  point=[p+s//2+(rng.randint(-1000,1000)if i else 0)for p,s in zip(pos,size)]
  args=[point,pos,size,[rng.randint(0,32767)for j in range(4)]]
  cases.append([args,ref.impulse(*args)])
 return cases

def flights(ref):
 rng=random.Random(199812)
 cases=[]
 for i in range(640):
  now=10300
  start=now-rng.randint(0,10200 if i%3==0 else 1050)
  pos=[2000000,90000 if i%7==0 else rng.randint(0,600),2000000]
  velocity=[rng.randint(-1000000,1000000)for _ in pos]
  if i%5==0:velocity[1]=rng.choice([15001,15000,0,300000])
  omega=[rng.randint(-2048,2047)for _ in pos]
  args=[now,start,pos,velocity,omega,rng.randint(0,32767)]
  cases.append([args,ref.flight(*args)])
 return cases

if __name__=='__main__':
 ref=Reference()
 cases={'turns':turns(ref),'moves':moves(ref),'samples':samples(ref),'blasts':blasts(ref),'flights':flights(ref)}
 out=Path('analysis/cad/reference.json')
 out.write_text(json.dumps(cases,separators=(',',':')))
 print('Isolated x86 tests:',{k:len(v)for k,v in cases.items()},flush=True)
