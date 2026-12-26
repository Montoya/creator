"""Trace form property reads and writes alongside CAD history."""
import json
import struct
from pathlib import Path
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP,UC_X86_REG_EAX
from native_checks import base
from undo_checks import Editing
import vrt

content=Path('analysis/game/content')

def bits(value):
 return struct.unpack('<I',struct.pack('<f',value))[0]

class Properties(Editing):
 def __init__(self,main):
  super().__init__(main)
  # Simulate GlobalGetAtomName and the selected object handle. Leave
  # lookup of the field, type checking and the actual writes intact.
  self.intercept(0x488b20,lambda:self.oid)
  for addr in [0x48b3e2,0x48b3f5]:
   self.cpu.hook_add(UC_HOOK_CODE,self.atom,begin=addr,end=addr)
 def atom(self,cpu,pc,size,data):
  sp=cpu.reg_read(UC_X86_REG_ESP)
  atom,dest,limit=self.get(sp,'3I')
  name=(b'Object' if (atom&65535)==1 else self.field.encode('ascii'))
  assert len(name)<limit
  cpu.mem_write(dest,name+b'\0')
  cpu.reg_write(UC_X86_REG_EAX,len(name))
  cpu.reg_write(UC_X86_REG_ESP,sp+12)
  cpu.reg_write(UC_X86_REG_EIP,pc+size)
 def value(self,field,kind,v=None):
  self.field=field
  a={0:0x48b4c0,2:0x48b530,3:0x48b630}[kind]
  if v is not None:self.call(a+0x30,0x20001,bits(v) if kind==2 else v)
  raw=self.call(a,0x20001,0)
  if kind==2:return struct.unpack('<f',struct.pack('<I',raw))[0]
  return bool(raw)if kind==3 else raw

def trial(main,key,field,kind,values):
 vm=Properties(main)
 vm.load_world(vrt.read(content/(key+'.lca')),True)
 vm.oid=next(k for k in vm.lookup if vm.name(k)==1 and 31 in vm.lookup[k])
 raw=vm.prop(vm.oid,field)
 vm.cad(0x3610,40,32,16,821,1123)
 vm.do(2)
 frames=[]
 def save(cmd):
  result=vm.value(field,kind)
  assert result==vm.get(*raw)[0] or kind==3 and bool(vm.get(*raw)[0])==result
  start,end=vm.get(base+0x3b9ec,'II')
  frames.append([cmd,result,len(vm.selected()),end-start])
 def setfield(value):
  vm.value(field,kind,value)
  save(['edit',value])
 def travel(back):
  vm.do(0 if back else 1)
  save(['undo' if back else 'redo'])
 # The VB target can be an invisible assembly head (type 6), while
 # the selected object in SCL is a picked child body (type 2).
 def hit(oid):
  if vm.get(vm.lookup[oid][0]+58,'H')[0]&7==2:return oid
  for child in vm.children(oid):
   part=hit(child)
   if part:return part
 picked=hit(vm.oid)
 assert picked
 vm.choose(picked,0,False)
 vm.cad(0x3d60)
 root=vm.return_value
 save(['pick'])
 setfield(values[0])
 vm.do(3)
 vm.cad(0xd5c0,root,80,0,0)
 vm.do(4)
 save(['move'])
 setfield(values[1])
 travel(True)
 setfield(values[2])
 travel(False)
 travel(True)
 travel(True)
 travel(False)
 travel(False)
 return [key,field,frames]

def record(folder):
 main=vrt.read(content/'world/creator.vrt')
 rows=[]
 for name,field,kind,values in [
 ('action/990_destructa','STRENGTH',0,[30,100,17]),
 ('action/400_040403_l9260','Period',2,[-250,1250,5000]),
 ('action/400_040403_l9260','LastRot',0,[30,60,16]),
 ('minifig/minifig_0','FACE',0,[1,3,2]),
 ('minifig/minifig_0','SEATED',3,[1,0,1]),
 ('transport/18031810_motorbike','PATH WIDTH',0,[400,480,560])]:
  rows.append(trial(main,name,field,kind,values))
 vm=Properties(main)
 readings=[]
 for oid,attrs in vm.lookup.items():
  if 31 not in attrs:continue
  vm.oid=oid
  maximum=vm.value('MAXIMUM SPEED',2)
  if maximum or vm.value('MAXIMUM SPEED',0):
   readings.append([oid,maximum,vm.value('MAXIMUM SPEED',0),vm.value('SPEED',2),vm.value('FRICTION',2),vm.value('HEIGHT',2)])
 print(len(rows),'property histories, dashboard readings',readings[:7],flush=True)
 (folder/'properties.json').write_text(json.dumps(dict(history=rows,meters=readings),separators=(',',':')))
