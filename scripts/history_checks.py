"""Record the byte cost and results of compound Build commands."""
from pathlib import Path
import json,random,vrt
from fixtures import compressed_reference
from native_checks import base
from undo_checks import Editing

def history(main):
 vm=Editing(main)
 # Use the 2x4 test scene, with the first brick isolated from the stack.
 vm.load_world(vrt.read('analysis/cad/placement/2.lca'))
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
 vm.do(2)
 oid=4097
 head=vm.lookup[oid][0]
 frames=[]
 def save(cmd):
  selected=vm.selected()
  vm.cad(0x3d60)
  if selected:assert vm.return_value==oid
  p=vm.get(base+0x1bc58,'I')[0]
  row=vm.get(p+4*oid,'I')[0]
  location=None
  if vm.get(head+16,'I')[0]!=vm.lookup[1123][0]:
   location=[*vm.get(head+38,'3i'),*vm.get(head+26,'3i'),(vm.get(row+6,'B')[0]>>3)-2]
  start,end=vm.get(base+0x3b9ec,'II')
  frames.append([cmd,len(selected),location,end-start])
 def undo(count,redo=0):
  for i in range(count):
   result=vm.do(redo)
   save(['redo'if redo else 'undo',result])
 def apply(cmd):
  if cmd[0]=='pick':
   vm.choose(oid,0,False)
  else:
   vm.do(3)
   if cmd[0]=='move':
    for xyz in cmd[1:]:vm.cad(0xd5c0,oid,*xyz)
   elif cmd[0]=='rotate':
    vm.cad(0x3b90,oid,1)
    vm.cad(0xd5c0,oid,0,0,0)
   elif cmd[0]=='paint':
    vm.cad(0x3be0,oid,cmd[1])
    assert vm.return_value==cmd[1],(cmd,vm.return_value)
   elif cmd[0]=='remove':
    vm.cad(0x3af0,oid)
    vm.cad(0x3c30,0,0x2000)
   vm.do(4)
  save(cmd)
 def run():
  apply(['pick'])
  apply(['move',[0,-32,0]])
  apply(['move',[0,0,0]])
  apply(['move',[80,0,0],[-80,0,0]])
  undo(3)
  undo(3,1)
  apply(['pick'])
  apply(['move',[80,0,0],[0,0,160],[0,0,80]])
  apply(['rotate'])
  apply(['paint',1])
  apply(['move',[0,32,0]])
  apply(['paint',19])
  apply(['rotate'])
  apply(['paint',5])
  apply(['move',[0,-32,0]])
  apply(['remove'])
  undo(13)
  undo(13,1)
  undo(4)
  apply(['paint',11])
  undo(3,1)
  rng=random.Random(931)
  for j in range(242):
   if j%6==0:cmd=['pick']
   elif j%6==1:cmd=['rotate']
   elif j%6 in (2,4):
    old=frames[-1][2][-1]
    cmd=['paint',(old+rng.randrange(1,21))%21]
   else:cmd=['move',rng.choice([[80,0,0],[-80,0,0],[0,0,80],[0,0,-80]])]
   apply(cmd)
  undo(160)
  undo(160,1)
 run()
 return frames

def placements(main,out):
 from seed_checks import trial
 def capture(vm,oid):
  def cost():
   start,end=vm.get(base+0x3b9ec,'II')
   return end-start
  vm.cad(0x3d20,2)
  vm.cad(0x3a80,oid,0)
  vm.cad(0x3d60)
  selected=vm.return_value
  sizes=[cost()]
  count=len(vm.selected())
  for delta in ((0,0,0),(80,0,0),(0,32,0),(-80,0,0)):
   vm.cad(0xd5c0,selected,*delta)
   sizes.append(cost())
  vm.do(4)
  sizes.append(cost())
  return [count,sizes]
 cases=json.loads((out/'placement/cases.json').read_bytes())
 records=[]
 for i,(key,turn,point) in enumerate(cases):
  data=vrt.read(out/'placement'/f'{i}.lca')
  for copy in (False,True):
   count,sizes=trial(main,Editing,data,point,copy,capture)
   records.append([i,key,copy,count,sizes])
   if not i%50:print('Insert',records[-1],flush=True)
 return records

def cancellations(main,out):
 # The escape/delete path in 913 (07994..08024) closes the bracket
 # and calls 1038. Control passes through a second END at 08168.
 from seed_checks import trial
 def play(vm,oid,mode):
  frames=[]
  node=vm.lookup[oid][0]
  def sample():
   vm.cad(0x3d60)
   vm.cad(0x19330)
   start,end=vm.get(base+0x3b9ec,'II')
   frames.append([vm.return_value,len(vm.selected()),end-start,
     vm.get(node+16,'I')[0]==vm.lookup[1123][0],list(vm.get(node+38,'3i'))])
  vm.cad(0x3d60)
  selected=vm.return_value
  for delta in [(0,32,0),(160,0,0),(0,0,80)]:
   vm.cad(0xd5c0,selected,*delta)
  if mode:
   vm.cad(0x3b90,selected,1)
   vm.cad(0xd5c0,selected,0,0,0)
   vm.cad(0x3be0,selected,1)
  vm.do(4)
  vm.do(0)
  sample()
  vm.do(4)
  sample()
  for action in [1,0,1,0]:
   vm.do(action)
   sample()
  return frames
 def capture(vm,oid):
  vm.cad(0x3d20,2)
  vm.cad(0x3a80,oid,0)
  return play(vm,oid,False)
 cases=json.loads((out/'placement/cases.json').read_bytes())
 records=[]
 for index in [0,2,17,60,118,176,200,281,310,327,341,414,457,482,494,509,518,521]:
  key,_,point=cases[index]
  data=vrt.read(out/'placement'/f'{index}.lca')
  for copy in (False,True):
   records.append([key,'copy' if copy else 'insert',trial(main,Editing,data,point,copy,capture)])
 for rotate in (False,True):
  vm=Editing(main)
  vm.load_world(vrt.read(out/'placement/2.lca'))
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
  vm.do(2)
  vm.choose(4097,0,False)
  vm.do(2)
  vm.do(3)
  records.append([cases[2][0],'rotate' if rotate else 'move',play(vm,4097,rotate)])
 (out/'cancellation.json').write_text(json.dumps(records,separators=(',',':')))
 print(len(records),'cancelled 3-D drags',records[:1],flush=True)

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 cancellations(main,out)
 result=history(main)
 print('History',len(result),'actions',result[:5],flush=True)
 with compressed_reference(out/'history.json.gz') as f:
  json.dump(result,f,separators=(',',':'))
 inserts=placements(main,out)
 with compressed_reference(out/'insert.json.gz') as f:
  json.dump(inserts,f,separators=(',',':'))

if __name__=='__main__':record(Path('analysis/cad'))
