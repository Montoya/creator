"""Check VRT relocation by running Superscape's importer on whole WLD lists.

Inputs here are the supplied CD and the local browser writer. The CPU has
no link to Win32 or the host filesystem. Only native engine text can run.
"""
from collections import Counter
from pathlib import Path
from struct import pack, pack_into, unpack_from
from subprocess import Popen,PIPE
from unicorn import UC_PROT_READ, UC_PROT_WRITE
from unicorn.x86_const import UC_X86_REG_EIP, UC_X86_REG_ESP
from engine_checks import Engine,arena,stack
import saves,scl,vrt

class Loader(Engine):
 stream=0x1000000
 capacity=0x400000

 def __init__(self):
  super().__init__()
  self.cpu.mem_map(self.stream,self.capacity,UC_PROT_READ|UC_PROT_WRITE)
  self.set(0x505d68,'B',0) # No dialog when a target is a controller in creator.vrt
  self.ops=scl.opcode_table(vrt.read(scl.content/'world/creator.vrt'))

 def relocate(self,mode,mapping):
  if not mapping:return
  table=b''.join(pack('<HH',key,value) for key,value in mapping.items())
  assert len(table)<65536
  self.cpu.mem_write(arena,table)
  self.set(stack,'6I',self.stop,self.stream+256,0,arena,len(table)//2,mode)
  self.cpu.reg_write(UC_X86_REG_ESP,stack)
  self.cpu.emu_start(0x45e980,self.stop,timeout=30000000)
  assert self.cpu.reg_read(UC_X86_REG_EIP)==self.stop,hex(self.cpu.reg_read(UC_X86_REG_EIP))

 def check(self,name,raw,stats):
  data=vrt.section(raw,'WLD')
  assert len(data)<=self.capacity
  records=list(vrt.records(data))
  ids=[unpack_from('<H',d[0],2)[0] for _,d in records]
  renumber={old:32000-i for i,old in enumerate(ids)}
  assert len(renumber)==len(ids)
  models=len(list(vrt.records(vrt.section(raw,'SHP'))))-1
  shapes={i:12000-i for i in range(models)}
  expected=bytearray(data)
  for pos,fields in records:
   def replace(offset,mapping,counter):
    handle=unpack_from('<H',data,offset)[0]
    if handle in mapping:
     pack_into('<H',expected,offset,mapping[handle])
     stats[counter]+=1
    elif handle and counter=='code':
     stats['external']+=1
   replace(pos+6,renumber,'objects')
   replace(pos+54,shapes,'geometry')
   for k,b in fields.items():
    assert unpack_from('<H',data,pos)[0]==k
    if k==4:replace(pos+12,renumber,'detail')
    elif k==6:
     for at in saves.object_offsets(b,self.ops):replace(pos+4+at,renumber,'code')
    pos+=len(b)+4
  self.cpu.mem_write(self.stream,data)
  self.relocate(0,renumber)
  self.relocate(1,shapes)
  actual=self.cpu.mem_read(self.stream,len(data))
  if expected!=actual:
   at=next(i for i,(a,b) in enumerate(zip(expected,actual)) if a!=b)
   pos,fields=next((p,d)for p,d in reversed(records)if p<=at)
   for k,b in fields.items():
    if pos+4+len(b)>at:break
    pos+=4+len(b)
   raise AssertionError((name,at,k,at-pos-4,data[at:at+2].hex(),expected[at:at+2].hex(),actual[at:at+2].hex()))
  stats['images']+=1

def check_assembly(name,raw,restored,stats):
 # AddBrick runs on load and rewrites directional face colours. Compare
 # against the actual controller, including the door groups with no COL.
 from play_checks import Master
 vm=Master(vrt.read(scl.content/'world/creator.vrt'))
 vm.load_world(raw)
 vm.cad(0x3610,40,32,16,821,1123)
 before=list(vrt.records(vrt.section(raw,'WLD')))
 after=list(vrt.records(vrt.section(restored,'WLD')))
 assert len(before)==len(after)
 for (_,attrs),(_,saved) in zip(before[1:],after[1:]):
  id=unpack_from('<H',attrs[0],2)[0]
  if 1 not in attrs:continue
  actual=vm.cpu.mem_read(vm.lookup[id][1]+4,len(attrs[1]))
  assert actual==saved[1],(name,id,actual[:8],saved[1][:8])
  stats['colours']+=len(actual)
  stats['relit']+=sum(a!=b for a,b in zip(attrs[1],actual))
 stats['assemblies']+=1

def record(folder):
 loader=Loader()
 disc=Counter()
 for file in sorted(scl.content.glob('*/*.lca')):
  loader.check(file.stem,vrt.read(file),disc)
 print('Superscape import of disc objects',dict(disc),flush=True)
 web=Counter()
 with Popen(['node','scripts/vrt-samples.mjs'],stdout=PIPE)as p:
  for line in iter(p.stdout.readline,b''):
   name,length=line.decode().rsplit(' ',1)
   data=p.stdout.read(int(length))
   if name.endswith('-copy'):first=data
   if name.endswith('-reopen') and first!=data:check_assembly(name,first,data,web)
   loader.check(name,data,web)
  assert p.wait()==0
 assert web['images']==(disc['images']+1)*3
 print('Superscape import of exported objects',dict(web),flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
