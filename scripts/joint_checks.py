"""Replay loaded hinges and nested turntables through the original HingeRot."""
import json
import random
import vrt
from fixtures import compressed_reference
from native_checks import base,UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EBX,UC_X86_REG_EDI,UC_X86_REG_EAX,UC_X86_REG_ESP

def observe(vm):
 # 13640 tests each pair of enclosing assemblies before descending.
 # Keep all 12810 oriented-box comparisons for the contact regression.
 hits,pairs,tests=[],[],[]
 def visit(cpu,addr,size,user):
  a,b=[vm.get(cpu.reg_read(r)+6,'H')[0]for r in (UC_X86_REG_EBX,UC_X86_REG_EDI)]
  if addr==base+0x1380b:hits.append([a,b])
  else:pairs.append([a,b,cpu.reg_read(UC_X86_REG_EAX)])
 def boxes(cpu,addr,size,user):
  if addr==base+0x123ea:
   tests[-1].append(cpu.reg_read(UC_X86_REG_EAX))
   return
  a,b=vm.get(cpu.reg_read(UC_X86_REG_ESP),'II')
  def read(p):
   n,vertices=vm.get(p,'II')
   assert n==8
   return [int(v)for v in vm.get(vertices,'24f')]
  tests.append([read(a),read(b)])
 for off,fn in [(0x1365e,visit),(0x1380b,visit),(0x123e5,boxes),(0x123ea,boxes)]:
  vm.cpu.hook_add(UC_HOOK_CODE,fn,begin=base+off,end=base+off)
 return hits,pairs,tests

def record(main, out, master):
 restore(out)
 folder=out/'joints'
 cases=json.loads((folder/'cases.json').read_bytes())
 result=[]
 for i,(row,joints) in enumerate(cases):
  vm=master(main)
  vm.load_world(vrt.read(folder/f'{i}.lca'))
  ids=list(vm.children(0))[:len(row)]
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  states=[]
  hits,pairs,tests=observe(vm)
  samples={}
  compound=len(joints)>1
  rng=random.Random(0xb790+i)
  for step in range(110):
   j=joints[step%len(joints)]
   axis=vm.get(*vm.prop(ids[j],'Axis'))[0]
   angle=(step//len(joints))*5 if step<18 else rng.randrange(0,360)
   if axis!=1:angle=angle%181-90 if step>=18 else angle*(1 if step%4<2 else -1)
   hits.clear();pairs.clear();tests.clear()
   _,_,_,accepted=vm.turn(ids[j],angle)
   load=vm.lens(ids[2]) if compound else None
   states.append([j,axis,angle,accepted,load])
   samples[step]=[list(hits),list(pairs),list(tests)]
  result.append([row,states])
  with compressed_reference(folder/f'{i}.json.gz')as f:
   json.dump(samples,f,separators=(',',':'))
  if i%10==0:print('Articulated saves',i+1,'of',len(cases),flush=True)
 (out/'joints.json').write_text(json.dumps(result,separators=(',',':')))
 print('HingeRot',sum(len(s)for _,s in result),'native turns',flush=True)

def manual(out):
 # Replay the actual waitf loop in SCL 913 against HingeRot. The
 # control selected by Mouse3D is already known for each saved world.
 from road_checks import fields
 from play_checks import Master
 from scl_checks import markers
 main=vrt.read('analysis/game/content/world/creator.vrt')
 folder=out/'joints'
 cases=json.loads((folder/'manual.json').read_bytes())
 results=[]
 for i,(row,j)in enumerate(cases):
  vm=Master(main)
  vm.load_world(vrt.read(folder/f'manual{i}.lca'))
  oid=list(vm.children(0))[j]
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  vm.controls()
  vm.bind_intersection()
  vm.test_id=0
  vm.set(0x50e8b0+4*26,'I',base+0x4250)
  vm.func(476,0,lambda:x)
  vm.func(477,0,lambda:y)
  vm.func(1054,2,lambda *_:0)
  vm.set(markers+1,'b',1)
  vm.set(0x54f890,'H',913)
  vm.set(0x4fc5b0,'II',0,2000)
  vm.clock=2000
  vm.channel=0
  program=vm.lookup[913][6]+4
  script=vm.source[913]
  header=4+int.from_bytes(script[2:4],'little')
  vm.cpu.mem_write(program,script[:header]+script[249:276]+script[8511:9260]+bytes(4))
  loc=fields(vm,913)
  vm.set(*loc[0],oid)
  vm.set(*loc[17],1)
  vm.set(*loc[20],1)
  x=y=0
  assert vm.run(program)
  rng=random.Random(913+i)
  # Compare a one-pixel drag, a return, and a longer hold with and
  # without a pair of bricks beside the turntable.
  path=[[-1,0],[0,0]]+[[-90,0]]*6 if i<2 else [[rng.randint(-225,225),rng.randint(-115,115)]for _ in range(28)]
  states=[]
  for x,y in path:
   vm.hits.clear()
   vm.clock+=40
   assert vm.run(program)
   states.append([x,y,vm.get(*loc[4])[0],vm.get(*loc[6])[0],list(vm.hits)])
  vm.set(*loc[20],0)
  assert not vm.run(program)
  last=vm.get(*vm.prop(oid,'LastRot'))[0]
  results.append([row,j,states,last])
  if i<2 or not i%10:print('Manual hinge',i,'LastRot',last,'first',states[0],flush=True)
 (out/'manual-hinges.json').write_text(json.dumps(results,separators=(',',':')))

def restore(out):
 """Measure the first script call after Play restores a remembered joint."""
 from road_checks import fields,read
 from play_checks import Master
 from scl_checks import markers
 main=vrt.read('analysis/game/content/world/creator.vrt')
 folder=out/'joints'
 cases=json.loads((folder/'manual.json').read_bytes())
 results=[]
 for i,(row,index) in enumerate(cases):
  for mode,request in [(1,35),(1,90),(0,35),(2,0),(3,0)]:
   vm=Master(main)
   vm.load_world(vrt.read(folder/f'manual{i}.lca'))
   oid=list(vm.children(0))[index]
   span=vm.get(*vm.prop(oid,'PhysRRange'))[0]
   if mode==3 and span!=360:continue
   vm.set(*vm.prop(oid,'Mode'),mode)
   vm.set(*vm.prop(oid,'LastRot'),request)
   vm.cad(0x3610,40,32,16,821,1123)
   vm.cad(0x3720,1)
   vm.controls()
   vm.bind_intersection()
   vm.set(0x50e8b0+4*26,'I',base+0x4250)
   vm.set(0x4fc5b0,'II',0,2000)
   vm.clock=2000
   vm.channel=0
   vm.clicked=False
   vm.sounds=[]
   vm.set(0x54f890,'H',oid)
   variables=fields(vm,oid)
   assert len(variables)>=11
   frames=[]
   for frame in range(6 if mode>=2 else 2):
    vm.hits.clear()
    vm.clock=2000+40*frame
    vm.run(vm.lookup[oid][6]+4)
    last=vm.get(*vm.prop(oid,'LastRot'))[0]
    frames.append([read(vm,variables[:11]),last,list(vm.hits)])
   vm.set(markers+1,'b',0)
   vm.cad(0x3720,0)
   restored=vm.get(*vm.prop(oid,'LastRot'))[0]
   results.append([row,index,mode,request,frames,restored])
  if i<2 or i%10==0:
   print('Hinge restore',i,results[-1][4][0],flush=True)
 (out/'restored-hinges.json').write_text(json.dumps(results,separators=(',',':')))

if __name__=='__main__':
 from pathlib import Path
 restore(Path('analysis/cad'))
