"""Compare automatic driving loops, coupling and articulation angles."""
from pathlib import Path
import json,random,math
import vrt
from native_checks import table
from scl_checks import Interpreter,markers
from road_checks import fields,read,write

def record(out):
 vm=Interpreter(vrt.read('analysis/game/content/world/creator.vrt'))
 vm.world()
 vm.set(markers+1,'b',1)
 def run(oid):
  vm.set(0x54f890,'h',oid)
  vm.run(vm.lookup[oid][6]+4)
 rng=random.Random(982)
 path=fields(vm,982)
 result=[]
 for i in range(1536):
  length,width,radius=[80*rng.randrange(1,n) for n in [160,120,66]]
  eight=i%2
  perimeter=int(2*(length+width)+radius*(3*math.pi+4 if eight else 2*math.pi))
  distance=rng.randint(0,perimeter-1)
  if i%16<5:distance=[0,width//2,width//2+radius,perimeter-1,perimeter//2][i%16]
  args=[length,width,radius,eight,(i>>1)%2,distance]
  yaw=rng.randint(-32768,32767)
  reverse=(i>>2)%2
  vm.obj(2,[0,0,0],[160,96,480],[0,yaw,0],[80,48,240])
  write(vm,path,args+[0,2,0,0,0])
  vm.set(*path[14],reverse)
  run(982)
  values=read(vm,[path[n]for n in [6,8,9,10,12,13,14]])
  result.append([[args,yaw,reverse],values])
 (out/'driver-loops.json').write_text(json.dumps(result,separators=(',',':')))
 print(len(result),'automatic route positions and turns',flush=True)
 angle=fields(vm,977)
 couple=fields(vm,976)
 rows=[]
 for i in range(768):
  bodies=[]
  group=vm.obj(4,[2006000,0,2014000],[4000,1400,4000])
  for oid in (2,3):
   size=[80*rng.randrange(1,13),32*rng.randrange(1,8),80*rng.randrange(2,16)]
   pivot=[n//2 if i%3 else rng.randrange(n)for n in size]
   pos=[rng.randint(-500,500),rng.randint(0,250),rng.randint(-500,500)]
   rot=[rng.randint(-6000,6000)if i%4==0 else 0,rng.randint(-32768,32767),rng.randint(-6000,6000)if i%5==0 else 0]
   p=vm.obj(oid,pos,size,rot,pivot)
   vm.set(p,'HH',0,68)
   vm.set(p+16,'IIH',group,table+oid*128,4)
   vm.set(p+58,'I',0x20000006)
   vm.set(table+oid*128+32,'HH',3,30)
   bodies.append([size,pos,pivot,rot])
  args=[rng.randint(0,60),rng.randint(50,1800),i%4,(i//4)%2]
  write(vm,couple,[2,3,0,*args])
  run(976)
  angles=[]
  for axis in range(3):
   write(vm,angle,[2,3,axis])
   run(977)
   angles.append(vm.get(*angle[3])[0])
  state=[*vm.get(p+38,'3i'),*vm.get(table+3*128+36,'3h'),*angles]
  rows.append([[bodies,args],state])
 (out/'coupling-reference.json').write_text(json.dumps(rows,separators=(',',':')))
 print(len(rows),'section poses and',3*len(rows),'angles',flush=True)
if __name__=='__main__':record(Path('analysis/cad'))
