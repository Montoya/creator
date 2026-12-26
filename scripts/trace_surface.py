"""Find the GRMIX commands responsible for selected colour and depth pixels."""
import json
from pathlib import Path
from unicorn import UC_HOOK_MEM_WRITE,UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP
from model_checks import Model,surface,depth,base
from display_checks import background,HorizonReference

def trace(args):
 frames=json.loads(Path('analysis/cad/driver-screens.json').read_text())
 index=int(args[0])
 refs=[tuple(map(int,s.split(',')))for s in args[1:]]
 key,w,h,eye,(pitch,yaw,roll),*_=frames[index]
 for mode in [None,Model.rgb555]:
  s=Model()
  if mode:mode(s)
  horizon=HorizonReference()
  import zlib,base64
  def pixel(d,x,y):
   return int.from_bytes(zlib.decompress(base64.b64decode(d))[2*(w*y+x):2*(w*y+x+1)],'little')
  sky=background(s,horizon,w,h,pitch,yaw,roll)
  s.load(key)
  s.positions=False
  s.camera(w,h,[2000000,512,2000000],[0,yaw,0,pitch,0,roll],True)
  commands=[]
  def enter(cpu,addr,size,data):
   esp=cpu.reg_read(UC_X86_REG_ESP)
   n,p,f=s.get(esp+4,'3I')
   commands.append((f,s.get(f,'HBB'),n,s.get(p,'hhf')))
  def write(cpu,access,addr,size,value,data):
   pc=cpu.reg_read(UC_X86_REG_EIP)
   ref,tag=data
   print(s.stride,ref,tag,hex(pc),hex(value),len(commands),commands[-1]if commands else None,s.get(base+0x54290,'6i'))
  s.cpu.hook_add(UC_HOOK_CODE,enter,begin=base+0xd460,end=base+0xd460)
  for xy in refs:
   x,y=xy
   for p,bpp,tag in ((surface,s.stride,'colour'),(depth,2,'z')):
    address=p+(x+w*y)*bpp
    s.cpu.hook_add(UC_HOOK_MEM_WRITE,write,(xy,tag),begin=address,end=address+bpp-1)
  order,_,z=s.frame(w,h,eye,[0,yaw,0,pitch,0,roll],[0,0,0],sky)
  print('draws',len(commands),[pixel(z,*xy)for xy in refs],flush=True)
