"""Run the SS3D world traversal with 913 and only the live Destructa scripts.

The selected master and fuse scripts execute in place. The CAD extension
can move a detonated item to a different position in the sibling list
while the original scene traversal is in progress.
"""
from pathlib import Path
import json
import vrt
from collections import Counter
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_ESP,UC_X86_REG_EIP
from native_checks import base,stack
from mouse_checks import Controller
from scl_checks import counters,markers
from road_checks import fields,read
from blast_checks import bind,fragments,spin
from fixtures import compressed_reference

def trial(main,folder,i,row,signal,mode):
 vm=Controller(main)
 vm.setup(vrt.read(folder/f'{i}.lca'))
 ids=list(vm.children(0))[:len(row)]
 index={oid:j for j,oid in enumerate(ids)}
 vm.cad(0x3720,1)
 bind(vm)
 colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records() if oid in ids}
 assert [colours[oid]for oid in ids]==[part[2]for part in row],colours
 counts=Counter(colours.values())
 for n in range(8):vm.set(counters+4*(21+n),'i',counts[n])
 vm.set(markers+1,'b',1)
 vm.set(*vm.locals[25],1)
 vm.buttons=vm.modifier=0
 vm.set(0x50e8b0+4*30,'I',base+0x16d0)
 vm.func(1032,2,lambda oid,_:colours.get(oid,-1))
 vm.func(640,0,lambda:1)
 vm.func(1262,2,lambda *args:events.append(args))
 def click(oid,_):
  if oid not in clicks:return 0
  clicks.remove(oid)
  return 1
 vm.func(324,2,click)
 vm.call(0x4460a0,128)
 slots=[fields(vm,oid) for oid in ids]
 def entry(cpu,addr,size,data):
  oid=vm.get(0x54f890,'H')[0]
  if oid==913 or oid in index:
   visits.append(index.get(oid,-1))
   return
  vm.callback(cpu,addr,size,data)
 vm.hooks[0x422130]=lambda:0
 vm.cpu.hook_add(UC_HOOK_CODE,entry,begin=0x422130,end=0x422130)
 def fire(cpu,addr,size,data):
  source=cpu.reg_read(UC_X86_REG_ESP)
  oid,r=vm.get(source+4,'Ii')
  blasts.append([index[oid&65535],r])
 vm.cpu.hook_add(UC_HOOK_CODE,fire,begin=base+0x19e0,end=base+0x19e0)
 frames=[]
 for frame in range(256 if signal and mode==2 else 12):
  events,visits,blasts=[],[],[]
  vm.blast_sounds.clear()
  clicks={ids[mode]} if frame==1 and not signal else set()
  vm.clock=2000+40*frame
  vm.set(markers+4,'bb',signal if frame==1 else 0,mode if signal else 0)
  spin(vm)
  vm.set(stack,'II',vm.stop,vm.lookup[0][0])
  vm.cpu.reg_write(UC_X86_REG_ESP,stack)
  vm.cpu.emu_start(0x421e20,vm.stop,count=20000000)
  pc=vm.cpu.reg_read(UC_X86_REG_EIP)
  assert pc==vm.stop and not vm.get(0x59dc44,'h')[0],(i,frame,hex(pc),visits,blasts)
  statuses=[]
  for oid,refs in zip(ids,slots):
   flags,mask=vm.get(vm.lookup[oid][0]+58,'II')
   statuses.append([*read(vm,refs),vm.get(*vm.prop(oid,'EXPLODE'))[0],int(bool(flags&0x4000)),int(bool(mask&0x20000000))])
  flying=[[index[oid],start-2000,*rest]for oid,wrap,start,*rest in fragments(vm)]
  frames.append([visits,blasts,events,vm.get(counters+84,'8i'),statuses,flying,len(vm.blast_sounds)])
 return frames

def record(main,out):
 folder=out/'chains'
 cases=json.loads((folder/'cases.json').read_bytes())
 result=[]
 for i,(row,signal,mode)in enumerate(cases):
  frames=trial(main,folder,i,row,signal,mode)
  result.append([row,signal,mode,frames])
  print('Charge chain',i,[(k,r[1])for k,r in enumerate(frames)if r[1]],flush=True)
 with compressed_reference(out/'chain-timing.json.gz')as stream:
  json.dump(result,stream,separators=(',',':'))

if __name__=='__main__':
 record(vrt.read('analysis/game/content/world/creator.vrt'),Path('analysis/cad'))
