"""Record frmWiz gesture choices using the supplied VB5 runtime in isolation."""
import json
from collections import Counter
from pathlib import Path

import pefile
from unicorn import UC_HOOK_CODE, UC_PROT_READ, UC_PROT_EXEC
from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_EBP,UC_X86_REG_ESP,UC_X86_REG_EIP,UC_X86_REG_FPCW
from engine_checks import Engine,root,stack,item

class Wizard(Engine):
 def __init__(self):
  super().__init__('../msvbvm50.dll')
  cpu=self.cpu
  pe=pefile.PE(str(root.parent/'creator.exe'))
  main=pe.OPTIONAL_HEADER.ImageBase
  assert main==0x400000 and self.base==0xf000000
  cpu.mem_map(main,0x200000,UC_PROT_READ)
  cpu.mem_write(main,bytes(pe.get_memory_mapped_image()[:0x200000]))
  cpu.mem_protect(0x5aa000,4096,UC_PROT_READ|UC_PROT_EXEC)
  # Bound __vbaFreeVar releases the omitted argument on the same
  # path as the original timer, inside VB5's ENGINE code section.
  assert self.get(0x5ea2d8,'I')[0]==0xf0fd0d2
  cpu.mem_protect(0xf0fd000,4096,UC_PROT_READ|UC_PROT_EXEC)
  # Bind Randomize, Rnd and Int. The only OS call is GetLocalTime.
  for p,addr in [(0x5ea34c,0xf03ae08),(0x5ea33c,0xf004a95),(0x5ea4d4,0xf0e112f)]:
   self.set(p,'I',addr)
  self.hooks={0xf004a55:lambda:item}
  cpu.hook_add(UC_HOOK_CODE,self.callback,begin=0xf004a55,end=0xf004a55)
  cpu.hook_add(UC_HOOK_CODE,self.time,begin=0xf022d7f,end=0xf022d7f)
  # Initial seed at MSVBVM50 0f0040d5.
  self.set(item+4,'I',0x50000)
  cpu.reg_write(UC_X86_REG_FPCW,0x133f)
 def time(self,cpu,pc,size,data):
  sp=cpu.reg_read(UC_X86_REG_ESP)
  h,mm=divmod(self.ms,3600000)
  m,ss=divmod(mm,60000)
  s,ms=divmod(ss,1000)
  self.set(self.get(sp,'I')[0],'8H',1998,10,4,1,h,m,s,ms)
  cpu.reg_write(UC_X86_REG_ESP,sp+4)
  cpu.reg_write(UC_X86_REG_EIP,pc+size)
 def gesture(self,ms):
  self.ms=ms
  cpu=self.cpu
  cpu.reg_write(UC_X86_REG_EBP,stack+0x800)
  cpu.reg_write(UC_X86_REG_ESP,stack)
  try:
   cpu.emu_start(0x5aad93,0x5aae09,count=1024)
  except Exception:
   print('at',hex(cpu.reg_read(UC_X86_REG_EIP)),ms)
   raise
  assert cpu.reg_read(UC_X86_REG_EIP)==0x5aae09
  return [ms,self.get(item+4,'I')[0],cpu.reg_read(UC_X86_REG_EAX)&65535]

def record(folder):
 ref=Wizard()
 times=[0,0,1,9,149,150,60000,43200000,86399999,0]
 times+=[(63013215+i*150)%86400000 for i in range(512)]
 times+=[(i*5173649)%86400000 for i in range(4096)]
 cases=[ref.gesture(ms) for ms in times]
 counts=Counter(r[2] for r in cases)
 assert set(counts)==set(range(1,21)),counts
 (folder/'wizard.json').write_text(json.dumps(cases,separators=(',',':')))
 print(len(cases),'VB5 gesture timer decisions',counts)
