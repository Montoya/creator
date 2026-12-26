"""Observe SS3D's per-frame script order after native StartPlay.

The original traversal runs to completion. At each interpreter entry
record the object receiving the call, without modifying the scene.
"""
from pathlib import Path
import json
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP,UC_X86_REG_ESP
from native_checks import stack
import vrt

def order(vm):
 calls=[]
 def dispatch():
  obj=vm.get(0x54f890,'H')[0]
  attribute=vm.get(0x535d40,'H')[0]
  assert vm.arg(0)==vm.lookup[obj][attribute]+(4 if attribute==6 else 6)
  calls.append(vm.name(obj))
  return 0
 vm.hooks[0x422130]=dispatch
 handle=vm.cpu.hook_add(UC_HOOK_CODE,vm.callback,begin=0x422130,end=0x422130)
 try:
  vm.set(stack,'II',vm.stop,vm.lookup[0][0])
  vm.cpu.reg_write(UC_X86_REG_ESP,stack)
  vm.cpu.emu_start(0x421e20,vm.stop,count=4000000)
  assert vm.cpu.reg_read(UC_X86_REG_EIP)==vm.stop
 finally:
  vm.cpu.hook_del(handle)
  del vm.hooks[0x422130]
 return calls

def record(out,main,master):
 frames={}
 for key in ['start']+[f'world/world_{i:03d}'for i in range(10)]+['myworlds/u0001-target']:
  vm=master(main)
  if key!='start':vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
  vm.cad(0x3610,40,32,16,821,1123)
  build=order(vm)
  vm.cad(0x3720,1)
  play=order(vm)
  assert 913 in build and 913 in play
  frames[key]=[build,play]
  print(key,len(build),len(play),'scheduled scripts',flush=True)
 (out/'schedule.json').write_text(json.dumps(frames,separators=(',',':')))

if __name__=='__main__':
 from play_checks import Master
 record(Path('analysis/cad'),vrt.read('analysis/game/content/world/creator.vrt'),Master)
