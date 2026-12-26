"""Measure the original VB5 deck, steering wheel and walking compass.

Only the game timers and numeric routines run in the test CPU. The host
supplies typed vehicle properties and records control writes in memory.
"""
import json
from pathlib import Path
import pefile
from unicorn import UC_PROT_READ, UC_PROT_EXEC, UC_PROT_WRITE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_ECX,UC_X86_REG_EDX
import vb5
from engine_checks import root,arena,stack,signed
from toolbar_checks import Form

class NumericForm(Form):
 def __init__(self):
  super().__init__()
  runtime=pefile.PE(str(root.parent/'msvbvm50.dll'))
  base=runtime.OPTIONAL_HEADER.ImageBase
  cpu=self.cpu
  cpu.mem_map(base,runtime.OPTIONAL_HEADER.SizeOfImage,UC_PROT_READ|UC_PROT_WRITE)
  cpu.mem_write(base,bytes(runtime.get_memory_mapped_image()))
  for section in runtime.sections:
   if section.Name.rstrip(b'\0') in (b'.text',b'ENGINE'):
    cpu.mem_protect(base+section.VirtualAddress,(section.Misc_VirtualSize+4095)&~4095,UC_PROT_READ|UC_PROT_EXEC)
  # Runtime scratch VARIANTs. No host API bindings.
  self.set(0xf10f06c,'I',arena+0x60000)
  from toolbar_checks import gates
  self.imports[gates+0x2ff0]='VariantChangeTypeEx'
  self.set(0xf001a3c,'I',gates+0x2ff0)
  self.imports[gates+0x2fe0]='VariantClear'
  self.set(0xf001980,'I',gates+0x2fe0)
  exports={s.name.decode():base+s.address for s in runtime.DIRECTORY_ENTRY_EXPORT.symbols if s.name}
  game=pefile.PE(str(root.parent/'creator.exe'))
  use='FpI2 FpI4 FpR8 FpCDblR4 FpCDblR8 R4Var R8Var I4Var I2Var VarAbs VarInt VarMul VarDiv VarSub VarAdd VarTstEq VarTstGt VarTstLt VarForInit VarForNext R8Sgn FpR4 FPInt I2I4 I2ErrVar I4Sgn I4Abs VarCmpEq VarTstNe VarCmpGt VarCmpLt VarAnd BoolVarNull'.split()
  numeric={'__vba'+s for s in use}|{'rtcCos','rtcSin','rtcAtn','rtcSqr'}
  for slot,fn in vb5.imports(game,root.parent).items():
   if fn in numeric:self.set(int(slot,16),'I',exports[fn])
 def vb(self,fn):
  arg=self.arg
  if fn=='VariantClear':
   self.set(arg(0),'I',0)
   return 0,1
  if fn=='VariantChangeTypeEx':
   source,dest=self.get(arg(1),'H')[0],arg(4)&65535
   types={2:'h',3:'i',4:'f',5:'d'}
   value=self.get(arg(1)+8,types[source])[0] if source else 0
   self.set(arg(0),'4I',dest,0,0,0)
   self.set(arg(0)+8,types[dest],round(value) if dest<4 else value)
   return 0,5
  if fn=='__vbaStrCopy':
   x=self.cpu.reg_read(UC_X86_REG_ECX)
   y=self.cpu.reg_read(UC_X86_REG_EDX)
   self.set(x,'I',y)
   return y,0
  if fn=='__vbaStrVarMove':
   assert self.get(arg(0),'H')[0]==8
   return self.get(arg(0)+8,'I')[0],1
  if fn in ('__vbaVarCopy','__vbaVarDup'):
   x=self.cpu.reg_read(UC_X86_REG_ECX)
   y=self.cpu.reg_read(UC_X86_REG_EDX)
   self.cpu.mem_write(x,bytes(self.cpu.mem_read(y,16)))
   return x,0
  if fn=='__vbaVarSetObj':
   self.set(arg(0),'4I',9,0,arg(1),0)
   return arg(0),2
  return super().vb(fn)
 def invoke(self,method,*args):
  self.caller=0
  self.string=arena+0x8000
  self.events=[]
  self.set(stack,'I'*(1+len(args)),self.stop,*args)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  try:
   self.cpu.emu_start(method,self.stop,count=30000)
   assert self.cpu.reg_read(UC_X86_REG_EIP)==self.stop
   assert self.cpu.reg_read(UC_X86_REG_ESP)==stack+4+4*len(args)
  except Exception:
   print('VB5 at',hex(self.cpu.reg_read(UC_X86_REG_EIP)),hex(self.caller),self.events,flush=True)
   raise

class Deck(NumericForm):
 def __init__(self):
  super().__init__()
  self.walker=self.obj('Form','frmWalker')
  self.set(self.walker+0x64,'I',arena+0x55000)
  self.set(self.walker+0x90,'4I',2,0,100,0) # Form_Load 005a09a5
  self.design=json.loads(Path('public/art/timers.json').read_text())['instruments']
 def vb(self,fn):
  arg=self.arg
  if fn=='__vbaLateIdCallLd':
   kind,name=self.objects[arg(1)]
   if name=='frmViz.Viz':
    if arg(2)==24:
     assert arg(6)==10
     self.set(arg(0),'4i',3,0,self.props['throttle'],0)
    else:
     key=self.text(arg(6))
     if arg(2)==30:self.set(arg(0),'IIfI',4,0,self.props[key],0)
     else:
      assert arg(2)==28
      self.set(arg(0),'4i',3,0,self.props[key],0)
    return arg(0),0
   if (name,arg(2))in (('frmWalker.AIclip',14),('frmWalker.AIclip2',6)):
    self.set(arg(0),'4I',9,0,self.obj('picture',name),0)
    return arg(0),0
  if fn=='__vbaLateIdSt':
   assert self.objects[arg(0)][1]=='frmWalker.AIclip'
   if arg(1)==1:self.values['image']=self.objects[arg(4)][1][1]
   elif arg(1)==5:self.values['clip']=signed(arg(4))
   else:raise ValueError(arg(1))
   return 0,6
  return super().vb(fn)
 def com(self,slot):
  arg=self.arg
  kind,name=self.objects[arg(0)]
  if name=='frmWiz.modeswitch' and slot==0x1b8:
   self.set(arg(1),'I',self.bstr('Play'))
   return 0,2
  if name=='frmViz' and slot==0x754:
   self.set(arg(1),'4I',8,0,self.bstr('Vehicle'),0)
   return 0,2
  if kind=='Line' and slot==0x40:
   self.set(arg(2),'I',self.obj('Line',name+str(signed(arg(1)))))
   return 0,3
  if kind=='Line' and 0x60<=slot<=0x7c:
   line=self.values[name[10:]]
   index=(slot-0x60)//8
   if slot&4:line[index]=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+8,'f')[0]
   else:self.set(arg(1),'f',line[index])
   return 0,2
  if kind=='Shape' and slot in (0x74,0x84):
   self.values[name[10:]+('Top' if slot==0x74 else 'Height')]=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+8,'f')[0]
   return 0,2
  if kind=='IImages' and slot==0x3c:return 0,2
  if kind=='IImages' and slot==0x2c:
   self.set(arg(4),'I',self.obj('IImage',name))
   return 0,5
  if name=='frmWalker.glassAH' and slot==0x64:return 0,2
  return super().com(slot)
 def run(self,size,method,**props):
  self.set(0x5e0088,'H',size)
  self.props=props
  self.values={k:[n/15 if size==1024 else int(n/15*.78) for n in v['coords']] for k,v in self.design.items()if 'width'in v}
  self.invoke(method,self.walker)
  return self.values

def record(folder):
 import random
 rng=random.Random(0x5a4750)
 deck=Deck()
 rows={}
 for size in (800,1024):
  compass=[]
  for i in range(4096):
   bearing=i%360 if i<360 else rng.uniform(-360,360)
   values=deck.run(size,0x5a6f50,BEARING=bearing)
   compass.append([bearing,*map(int,values['gnomon'])])
  dashboard=[]
  for i in range(2048):
   speed=(i-256)/4 if i<512 else rng.uniform(-100,100)
   friction=rng.choice([0,.01,.05,.07,.125,.25,.7,1,rng.random()])
   maximum=rng.choice([0,1,30,45,55,100])
   throttle=rng.randint(-100,100)
   values=deck.run(size,0x5a6150,SPEED=speed,FRICTION=friction,throttle=throttle,**{'MAXIMUM SPEED':maximum})
   power=None
   if 'powerplusHeight'in values:
    power=values['powerplusHeight']-values['powerminusHeight']
    assert values['powerplusTop']==126-max(0,power)
   dashboard.append([speed,friction,maximum,throttle,*values['dial2'],power])
  pilot=[]
  for i in range(3700):
   roll=(i-240)/4 if i<481 else rng.uniform(-90,90)
   pitch=((i*7)%601-300)/4 if i<601 else rng.uniform(-90,90)
   height=i%201 if i<601 else rng.uniform(-2,200)
   values=deck.run(size,0x5a4750,ROLL=roll,PITCH=pitch,HEIGHT=height)
   # The timer also moves dial(2) hidden behind the pilot console.
   # Its next visible position is shared with the car speedometer.
   pilot.append([roll,pitch,height,*values['dial3'],values['image']-1,values['clip'],values['altitudeneedleTop'],*values['dial2']])
  rows[size]=dict(compass=compass,dashboard=dashboard,pilot=pilot)
  print('VB5',size,'compass',len(compass),'dashboard',len(dashboard),'flight deck',len(pilot),flush=True)
 (folder/'instruments.json').write_text(json.dumps(rows,separators=(',',':')))
if __name__=='__main__':record(Path('analysis/cad'))
