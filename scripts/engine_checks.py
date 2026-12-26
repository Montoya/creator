"""Optional local differential tests against isolated Superscape routines.

Only the original text sections are executable in Unicorn. These routines
have synthetic arguments and no access to Windows, DirectX or the machine.
Store numeric observations, never executable or game data, in the report.
"""
import json,random
from pathlib import Path
import pefile
from unicorn import Uc,UC_ARCH_X86,UC_MODE_32,UC_HOOK_CODE,UC_PROT_READ,UC_PROT_EXEC,UC_PROT_WRITE
from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_FP0,UC_X86_REG_FPSW
from native_checks import Reference,arena,item,rotation,table,stack
from engine import root,lighting
import vrt

def signed(n,bits=16):
 return ((n+(1<<(bits-1)))&((1<<bits)-1))-(1<<(bits-1))

class Engine(Reference):
 def __init__(self,name='ss3dlego.exe'):
  pe=pefile.PE(str(root/name))
  base=self.base=pe.OPTIONAL_HEADER.ImageBase
  section=next(s for s in pe.sections if s.Name.startswith((b'.text',b'_TEXT')))
  self.cpu=cpu=Uc(UC_ARCH_X86,UC_MODE_32)
  cpu.mem_map(base,(pe.OPTIONAL_HEADER.SizeOfImage+4095)&~4095,UC_PROT_READ|UC_PROT_WRITE)
  cpu.mem_write(base,bytes(pe.get_memory_mapped_image()))
  stop=self.stop=base+section.VirtualAddress
  cpu.mem_protect(stop,((section.Misc_VirtualSize or section.SizeOfRawData)+4095)&~4095,UC_PROT_READ|UC_PROT_EXEC)
  cpu.mem_map(arena,0x100000,UC_PROT_READ|UC_PROT_WRITE)
  self.hooks={}
  if name=='ss3dlego.exe':
   self.hooks={0x4a3500:self.truncate,0x4a3540:self.power,
               0x4a354c:lambda:abs(signed(self.arg(0),32))}  # MSVCRT labs
   for address in self.hooks:
    cpu.hook_add(UC_HOOK_CODE,self.callback,begin=address,end=address)
 def power(self):
  # _CIpow. On this disc the directional light has attenuation power 2.
  cpu=self.cpu
  sw=cpu.reg_read(UC_X86_REG_FPSW)
  top=(sw>>11)&7
  power,exp=cpu.reg_read(UC_X86_REG_FP0+top)
  assert power==1<<63 and exp==16384,(power,exp)
  top=(top+1)&7
  m,e=cpu.reg_read(UC_X86_REG_FP0+top)
  square=m*m
  n=square.bit_length()-64
  cpu.reg_write(UC_X86_REG_FP0+top,(square>>n,2*((e&32767)-16383)+16383+n-63))
  cpu.reg_write(UC_X86_REG_FPSW,(sw&~0x3800)|(top<<11))
  return 0
 def callback(self,cpu,addr,size,data):
  value=self.hooks[addr]()
  sp=cpu.reg_read(UC_X86_REG_ESP)
  cpu.reg_write(UC_X86_REG_EAX,value&0xffffffff)
  cpu.reg_write(UC_X86_REG_ESP,sp+4)
  cpu.reg_write(UC_X86_REG_EIP,self.get(sp,'I')[0])
 def call(self,address,*args):
  self.set(stack,'I'*(1+len(args)),self.stop,*(i&0xffffffff for i in args))
  cpu=self.cpu
  cpu.reg_write(UC_X86_REG_ESP,stack)
  cpu.emu_start(address,self.stop,count=5000)
  assert cpu.reg_read(UC_X86_REG_EIP)==self.stop,hex(cpu.reg_read(UC_X86_REG_EIP))
  return cpu.reg_read(UC_X86_REG_EAX)
 def op(self,code,args):
  self.set(0x53ed12,'h',len(args))
  for i,(kind,value) in enumerate(args):
   self.set(0x53ec40+2*i,'h',kind)
   self.set(0x542fe0+4*i,'f' if kind==4 else 'i',value)
  self.call(self.get(0x4b1138+code*4,'I')[0])
  assert self.get(0x53ed12,'h')==(1,)
  kind=self.get(0x53ec40,'h')[0]
  value=self.get(0x542fe0,'f'if kind==4 else 'i')[0]
  return [kind,value]
 def obj(self,number,position,size,rot=None,pivot=None,level=None,hidden=False):
  addr=item+number*256
  ptr=table+number*128
  self.set(0x58bd40+number*2,'h',4)
  self.set(0x563b40+number*4,'I',ptr)
  self.set(ptr,'5I',addr,0,0,ptr+32 if rot else 0,ptr+80 if level else 0)
  self.set(addr+6,'H',number)
  self.set(addr+0x1a,'6i',*size,*position)
  self.set(addr+0x3e,'I',0x2000000 if hidden else 0)
  if rot:
   self.set(ptr+36,'3h',*rot)
   self.set(ptr+50,'3i',*pivot)
  if level:self.set(ptr+84,'iiH',*level)
  return addr

def test_angles():
 ref=Engine()
 rng=random.Random(4461)
 cases=[]
 for x in [0,1,-1,40000,-40000,120,567890,-2451260]:
  for z in [0,1,-1,-36,128,500,160000]:
   result=signed(ref.call(0x4461d0,x,z))
   atn=ref.op(63,[(0,x),(0,z)])
   cases.append([x,z,result,atn])
 for i in range(1000):
  size=10**rng.randint(1,7)
  x,z=[rng.randint(-size,size)for _ in range(2)]
  cases.append([x,z,signed(ref.call(0x4461d0,x,z)),ref.op(63,[(0,x),(0,z)])])
 return cases

def test_pitch():
 ref=Engine('dsound.dev')
 return [[p,ref.call(0x10002200,p,52)] for n in range(128)for c in [0,1,23,50,99]for p in [n+256*c]]

def test_rotation():
 ref=Engine()
 rng=random.Random(4187)
 cases=[]
 for i in range(1024):
  rot=[rng.randrange(-2,2)*16384 if i<128 else rng.randint(-32768,32767) for _ in range(3)]
  xyz=[rng.randint(-5000,5000) for _ in range(3)]
  addr=rotation+64
  ref.set(addr,'3i',*xyz)
  fast=ref.call(0x4187c0,*rot,rotation)
  mat=list(ref.get(rotation,'9h'))
  ref.call(0x4189f0,addr,rotation,fast)
  cases.append([rot,xyz,mat,list(ref.get(addr,'3i'))])
 return cases

def test_distance():
 ref=Engine()
 rng=random.Random(260)
 cases=[]
 for i in range(160):
  pos=[rng.randint(-50000,50000)for _ in range(3)]
  camera=[rng.randint(-50000,50000)for _ in range(3)]
  size=[rng.randint(1,5000)for _ in range(3)]
  rot=[rng.randint(-32768,32767)for _ in range(3)]if i%2 else None
  pivot=[rng.randint(-5,v+5)for v in size]if rot else [v>>1 for v in size]
  ref.obj(1,pos,size,rot,pivot)
  ref.set(0x58bb16,'3i',*camera)
  result=ref.op(260,[(1,1)])
  cases.append([pos,camera,pivot,result])
 return cases

def test_lod():
 ref=Engine()
 cases=[]
 size=[160,96,320]
 for scale in [4096,8192,16384]:
  ref.set(0x58bb14,'h',scale)
  for hidden in [True,False]:
   for detail in range(-10,11):
    ref.set(0x52db28,'h',detail)
    for distance in [0,850,999,1000,1061,1062,1676,1999,2000,2040,2123,2124,4260,8910,17132,32000]:
     ref.set(0x58bb16,'3i',80-distance,48,160)
     a=ref.obj(1,[0,0,0],size,level=[1000,1062,2],hidden=hidden)
     b=ref.obj(2,[0,0,0],size,hidden=not hidden)
     ref.call(0x40ffe0,a)
     flags=[int(bool(ref.get(p+0x3e,'I')[0]&0x2000000))for p in [a,b]]
     assert sum(flags)==1,flags
     cases.append([scale,int(hidden),detail,distance,flags[0]])
 return cases

def test_lighting():
 ref=Engine()
 data=lighting(vrt.read('analysis/game/content/world/creator.vrt'))
 rng=random.Random(4144)
 face=arena+0x10000
 edges=face+128
 vertices=edges+128
 span=vertices+128
 ref.set(face,'BB4H',3,0,1,0,1,2)
 ref.set(edges,'6H',0,1,1,2,2,0)
 ref.set(span,'256B',*data['span'])
 ref.set(0x4b41b8,'I',vertices)
 ref.set(0x5430e8,'I',span)
 ref.set(0x58bb10,'hh',16384,16384)
 ref.set(0x52db20,'h',0)
 ref.set(0x563b3d,'B',int(data['ambient']*256))
 ref.set(0x50d0bc,'h',1)
 ref.set(0x54f5a6-4,'3i',*data['vector'])
 ref.set(0x54f5a6+0x14,'4fH',0,0,data['brightness'],data['power'],0xe000)
 cases=[]
 for i in range(1600):
  pts=[[rng.randint(-500,500)for _ in range(3)] for j in range(3)]
  for j,(x,y,z) in enumerate(pts):ref.set(vertices+16*j,'4h',x,y,0,z)
  index=[16,24,129,137,32,56][i%6]
  value=ref.call(0x414480,face,edges,index)&255
  cases.append([index,pts,value])
 return cases

def test_arithmetic():
 ref=Engine()
 cases=[]
 for op in [48,49,50,51,80,81,82,83,84,85]:
  for x,y in [(73,-7),(-13,9),(255,17),(-12345,-32)]:
   for a in [0,3,4]:
    for b in [0,3,4]:
     left=[x,None,None,x*65536+56,x+.125][a]
     right=[y,None,None,y*65536-73,y-.625][b]
     args=[[a,left],[b,right]]
     cases.append([op,args,ref.op(op,args)])
 return cases

def test_variables():
 ref=Engine()
 cases=[]
 for kind in [96,97,98,99,100,101,224]:
  for value in [0,1,-1,14.5,-0.5,-64.01,127.85,255.625,360.0,-280.9765625,4097]:
   ref.op(66,[(kind,item),(4,value)])
   cases.append([kind,value,ref.op(113,[(kind,item)])])
 return cases

def test_positions():
 ref=Engine()
 rng=random.Random(4469)
 cases=[]
 for i in range(500):
  point=[rng.randint(-2000,2000) for _ in range(3)]
  chain=[]
  prev=None
  for j in range(1,2+i%4):
   pivot=[rng.randint(0,400)for _ in range(3)]
   pos=[rng.randint(-2500,2500)for _ in range(3)]
   rot=[rng.randint(-32768,32767)for _ in range(3)]
   addr=ref.obj(j,pos,[100]*3,rot,pivot)
   ref.set(addr+0x10,'I',0)
   if prev:ref.set(prev+0x10,'I',addr)
   prev=addr
   chain.append([pos,pivot,rot])
  ref.set(rotation,'3i',*point)
  ref.call(0x4469b0,rotation,rotation+4,rotation+8,1,0,rotation+12,rotation+16,rotation+20)
  cases.append([point,chain,list(ref.get(rotation,'3i'))])
 return cases

def test_random():
 ref=Engine()
 cases=[]
 for seed in [1,128,884821,1276496315,0xb6498172]:
  first=ref.call(0x4460a0,seed)
  sequence=[]
  for maximum in [0,-1,2,3,5,64,100,9000,100000,2000000000]*30:
   sequence.append([maximum,ref.op(58,[(0,maximum)])[1]])
  cases.append([seed,first,sequence])
 return cases

def test_vector_angles():
 ref=Engine()
 rng=random.Random(447000)
 cases=[]
 points=[[0,0,0],[0,-30,0],[0,5,1],[1,0,1],[0,1,3],[0,-1,3]]
 for i in range(1000):
  limit=10**rng.randint(1,7)
  points.append([rng.randint(-limit,limit) for _ in range(3)])
 for point in points:
  yaw=signed(ref.call(0x447000,*point,rotation))
  cases.append([point,[ref.get(rotation,'h')[0],yaw]])
 return cases

def test_orientation():
 ref=Engine()
 rng=random.Random(44613)
 cases=[]
 for i in range(720):
  chain=[]
  prev=None
  for j in range(1,2+i%4):
   rot=[rng.randrange(-2,2)*16384 if i<192 else rng.randint(-32768,32767) for _ in range(3)]
   addr=ref.obj(j,[0]*3,[100]*3,rot,[50]*3)
   ref.set(addr+0x10,'I',0)
   if prev:ref.set(prev+0x10,'I',addr)
   prev=addr
   chain.append(rot)
  ref.call(0x446d10,1,rotation,rotation+2,rotation+4)
  cases.append([chain,list(ref.get(rotation,'3h'))])
 return cases

if __name__=='__main__':
 import traceback
 dest=Path('analysis/engine')
 dest.mkdir(parents=True,exist_ok=True)
 cases={}
 errors=[]
 for fn in [test_angles,test_pitch,test_rotation,test_distance,test_lod,test_lighting,test_arithmetic,test_variables,test_positions,test_random,test_vector_angles,test_orientation]:
  try:
   rows=fn()
   name=fn.__name__[5:]
   cases[name]=rows
   print(name,len(rows),str(rows[0])[:100],flush=True)
  except Exception as error:
   traceback.print_exc()
   errors.append(fn.__name__)
 if errors:raise RuntimeError(', '.join(errors))
 (dest/'reference.json').write_text(json.dumps(cases,separators=(',',':')))
