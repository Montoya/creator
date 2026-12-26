"""Check the CAD choice of controlling figures and steering pivots.

Contact lists and object attributes are synthetic. Emulate 10009d70
with the original Select traversal. Replace group allocation, bounds
refresh and 3D viewer property callbacks with in-memory records. The
test records the inputs to group creation and the resulting pivot, not
the viewer's allocation or reparenting of the children.
"""
from pathlib import Path
from graph_checks import GraphReference,synthetic,table,arena,base,selection,globals_addr
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EBX
import random
import json

packed=arena+0x60000
groups=arena+0x70000

class AssemblyReference(GraphReference):
 def __init__(self):
  super().__init__()
  self.hooks[0x1370]=self.property
  for off,hook in [(0x8f90,self.group),(0x84e0,lambda:0),(0x9170,lambda:0)]:
   if off not in self.hooks:
    self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+off,end=base+off)
   self.hooks[off]=hook
  self.cpu.hook_add(UC_HOOK_CODE,self.driver,begin=base+0x9f71,end=base+0x9f71)
 def property(self):
  i=self.arg(0)&0xffff
  if self.arg(1)==3:return self.pivots.get(i,0)
  return self.props.get(i,0)
 def group(self):
  index=len(self.records)
  n=self.get(globals_addr,'I')[0]
  members=list(self.get(selection,f'{n}I'))
  addr=groups+index*256
  self.cpu.mem_write(addr,bytes(256))
  key=300+index
  self.props[key]=addr
  self.pivots[key]=addr+128
  self.set(addr+0x3a,'I',4)
  self.records.append([members[0] if self.arg(0) else 0,members,None])
  return key
 def driver(self,cpu,*args):
  self.records[-1][0]=cpu.reg_read(UC_X86_REG_EBX)&65535
  self.records[-1][2]=self.pivots[299+len(self.records)]+0x12
 def run(self,rows,types,pivots):
  self.init(rows)
  self.pointer=arena+0x80000
  self.set(globals_addr,'5I',0,240,selection,0,0)
  self.set(base+0x1bc5c,'I',packed)
  self.set(base+0x1bc6c,'I',len(rows))
  self.pivots={}
  self.records=[]
  for i,(kind,pivot) in enumerate(zip(types,pivots),1):
   p=self.props[i]
   self.set(p+0x3a,'I',2 | [0,0x1020,0x20,0x20][kind])
   dest=packed+(i-1)*0x98
   self.cpu.mem_write(dest,bytes(self.cpu.mem_read(p-0x100,0x98)))
   self.set(table+4*i,'I',dest)
   if pivot is not None:
    self.pivots[i]=p+128
    self.set(p+128+0x12,'3i',*pivot)
  self.execute(0x9d70)
  for who,members,addr in self.records:
   if who:
    assert self.get(self.props[who]+0x3a,'I')[0]&128
    yield [who,members,self.get(addr,'3i') if addr else None]

class VehicleGroup(GraphReference):
 """Create a play group in Select(5) order, including the x86 child links.
 Render attributes and the new group record stand in for the viewer."""
 def __init__(self):
  super().__init__()
  self.hooks[0x1370]=self.attribute
  for off,fn in [(0x1410,lambda:300),(0x18170,lambda:0)]:
   self.hooks[off]=fn
   self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=base+off,end=base+off)

 def attribute(self):
  oid=self.arg(0)&65535
  kind=self.arg(1)
  if kind==3 and oid==300:return groups+128
  return self.props[oid]if not kind else 0

 def assemble(self,rows):
  self.init(rows)
  selected=self.select(1,5)
  assert len(selected)==len(rows)
  self.cpu.mem_write(groups,bytes(256))
  self.props[0]=groups+256
  for i in range(len(rows)):
   self.set(self.props[i]+12,'i',self.props[i+1]-self.props[i])
  self.props[300]=groups
  self.set(groups+6,'H',300)
  self.set(groups+58,'H',6)
  assert self.execute(0x8f90,1)&65535==300
  result=[]
  prev=groups
  step=self.get(groups+8,'i')[0]
  while step:
   prev+=step
   assert self.get(prev+16,'I')[0]==groups
   result.append(self.get(prev+6,'H')[0])
   assert len(result)<=len(selected)
   step=self.get(prev+12,'i')[0]
  assert result==selected[::-1],(selected,result)
  return result

def fixtures():
 rng=random.Random(0x9d70)
 ref=AssemblyReference()
 for i in range(320):
  rows=synthetic(rng,2*i+1)
  kinds=[rng.choice([0,0,0,0,1,2,3]) for _ in rows]
  pivots=[None if rng.randrange(2) else [rng.randrange(80),rng.randrange(h),rng.randrange(80)] for _,_,_,h,*_ in rows]
  yield [rows,kinds,pivots,list(ref.run(rows,kinds,pivots))]

if __name__=='__main__':
 cases=list(fixtures())
 path=Path('analysis/cad/assembly-reference.json')
 path.write_text(json.dumps(cases,separators=(',',':')))
 print('Checked',len(cases),'CAD graphs with',sum(len(groups) for *_,groups in cases),'active controllers')
