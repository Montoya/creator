"""Run the three VB5 decisions for replacing or leaving a world.

GetMarker has returned a 16-bit integer in AX. Keep the real VB Boolean
conversions, the global word and the branch. Stop before displaying UI.
"""
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_EDI,UC_X86_REG_ESP,UC_X86_REG_EIP
from toolbar_checks import Form,stack
import json

def record(out):
 vm=Form()
 cpu=vm.cpu
 results=[]
 def stop(cpu,pc,size,user):
  vm.branch=pc
  cpu.reg_write(UC_X86_REG_EIP,vm.stop)
 tests=[('build',0x56ca3f,0x56ca80,0x56cd40),('play',0x55a09a,0x55a0d4,0x55a348),
        ('import',0x5ccc01,0x5ccc3b,0x5ccd7f)]
 for action,start,yes,no in tests:
  for pc in (yes,no):cpu.hook_add(UC_HOOK_CODE,stop,begin=pc,end=pc)
  for change in (-1,0,1,2):
   for clean in (0,-1):
    vm.set(0x5e0072,'h',clean)
    vm.branch=None
    cpu.reg_write(UC_X86_REG_EAX,change&65535)
    cpu.reg_write(UC_X86_REG_EDI,0)
    cpu.reg_write(UC_X86_REG_ESP,stack)
    cpu.emu_start(start,vm.stop,count=200)
    assert vm.branch in (yes,no)
    results.append([action,change,clean,vm.branch==yes])
 (out/'confirm.json').write_text(json.dumps(results,separators=(',',':')))
 print('VB5 world confirmations',len(results),flush=True)
