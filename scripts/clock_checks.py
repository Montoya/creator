"""Probe every pixel of the VB5 time-of-day Image control."""
from pathlib import Path
import json
from unicorn.x86_const import UC_X86_REG_ESP
from engine_checks import arena
from instrument_checks import NumericForm

class Clock(NumericForm):
 def com(self,slot):
  arg=self.arg
  kind,name=self.objects[arg(0)]
  if name=='frmButsEd.But_clock' and slot in (0x70,0x78):
   self.set(arg(1),'f',self.width if slot==0x70 else self.height)
   return 0,2
  if name=='frmButsEd' and slot in (0x2dc,0x2e0):
   assert arg(4)==3 and arg(8)==1
   n=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+8,'f')[0]
   self.set(arg(10),'f',n*15)
   return 0,11
  return super().com(slot)
 def position(self,x,y):
  form=self.obj('Form','frmButsEd')
  pos=arena+0x75000
  self.set(pos,'hhff',0,0,x*15,y*15)
  self.set(form+0x38,'I',0)
  self.invoke(0x56e3a0,form,pos,pos+2,pos+4,pos+8)
  return self.text(self.get(form+0x38,'I')[0])[0]

def record(folder):
 ref=Clock()
 controls=json.loads(Path('public/art/timers.json').read_text())['controls']
 out={}
 for size in ('800','1024'):
  _,_,ref.width,ref.height=controls[size]['frmButsEd']['But_clock']
  out[size]=[''.join(ref.position(x,y)for x in range(ref.width)) for y in range(ref.height)]
  print('VB5 clock',size,ref.width*ref.height,flush=True)
 (folder/'clock.json').write_text(json.dumps(out,indent=1))
if __name__=='__main__':record(Path('analysis/cad'))
