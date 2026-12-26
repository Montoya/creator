"""Exercise LEGOCAD's RoadSeg callback and both SS3D road programs."""
from pathlib import Path
import re,json,random
import vrt
from native_checks import Reference,arena,base,table
from scl_checks import Interpreter,markers,program

def fields(vm,oid):
 p=vm.lookup[oid][6]+4
 out=[]
 for i in range(vm.get(p+1,'B')[0]):
  kind,off=vm.get(p+4+3*i,'BH')
  out.append((p+4+off,'bbhiiifh'[kind-95]if 96<=kind<=102 else 'i'))
 return out

def read(vm,refs):
 return [vm.get(*ref)[0]for ref in refs]

def write(vm,refs,values):
 for ref,value in zip(refs,values):vm.set(*ref,value)

def circuit(vm):
 cad=Reference()
 roads=[]
 for letter in 'csxt':
  key='transport/19323200_'+letter+'-road'
  b=vrt.read('analysis/game/content/'+key+'.lca')
  codes=re.search(rb'ROAD:\s*\{(.*?)\}',b)[1].split()
  yaw=next(n.get('rot',[0,0,0])[1]for n,_,_,a in vrt.objects(vrt.section(b,'WLD')).values()if 3 in a)
  for turn in range(4):
   ordinal=len(roads)
   x=2000000+(ordinal%4)*2560
   z=2000000+(ordinal//4)*2560
   oid=2+ordinal
   body=arena+0x20000+ordinal*152
   cad.set(table+4*oid,'I',body)
   cad.set(body+12,'i',(-turn-(yaw>>14))&3)
   cad.set(body+144,'i',sum(1<<int(x)for x in codes))
   cad.set(arena+0x9000+2*ordinal,'h',oid)
   vm.obj(oid,[x,0,z],[2560,0,2560])
   roads.append([key,turn,x,z])
 cad.set(base+0x1bc8c,'4I',1,len(roads),len(roads),arena+0x9000)
 def segment(n):
  oid=cad.execute(0xbfe0,n,arena+0x8000)&65535
  return oid,cad.get(arena+0x8000,'i')[0]
 def callback(n,ptr):
  assert 0x700000<=ptr<0x900000
  oid,mask=segment(n)
  vm.set(ptr,'i',mask)
  return oid
 vm.func(1058,2,callback,1)
 for n,road in enumerate(roads):
  oid,mask=segment(n)
  assert oid==n+2
  road.append(mask)
 return roads

def record(out):
 rng=random.Random(1138)
 vm=Interpreter(vrt.read('analysis/game/content/world/creator.vrt'))
 vm.world()
 roads=circuit(vm)
 vm.set(markers+1,'b',1)
 road=fields(vm,1139)
 track=fields(vm,1138)
 assert len(road)==15 and len(track)==23
 def run(oid):
  vm.set(0x54f890,'h',oid)
  vm.run(vm.lookup[oid][6]+4)
 run(1138)
 paths=[]
 for i in range(960):
  n=i%16
  x,z=roads[n][2:4]
  u,v=[rng.randint(-200,2760)for _ in range(2)]
  if i<80:u,v=(i%4)*640,((i//4)%4)*640
  args=[i%20,n+2,x+u,z+v]
  write(vm,road,args)
  run(1139)
  paths.append([args,read(vm,road[4:8])])
 (out/'road-curves.json').write_text(json.dumps([roads,paths],separators=(',',':')))
 print(len(paths),'road geometry comparisons',flush=True)
 vm.call(0x4460a0,128)
 results=[]
 for i in range(720):
  n=rng.randrange(16)
  x,z=roads[n][2:4]
  p=rng.choice([c for c in range(20)if roads[n][4]&(1<<c)])
  u,v=[rng.randrange(2561)for _ in range(2)]
  write(vm,road,[p,n+2,x+u,z+v])
  run(1139)
  direction,px,pz,d=read(vm,road[4:8])
  if i%6:
   x,z=px+rng.randrange(-82,83),pz+rng.randrange(-82,83)
   rot=direction+rng.randrange(-44,45)+rng.choice([0,180])
  else:
   x,z=x+u,z+v
   rot=rng.randrange(-180,180)
  captured=i%3==1
  args=[x,z,rng.randint(1,125),rng.randint(20,190),int(((rot+180)%360-180)*65536),n+2 if captured else 0,p if captured else -1,-1 if i%4 else 1<<p]
  write(vm,track,args)
  run(1138)
  result=read(vm,track[:8])
  results.append([args,result])
 (out/'road-track.json').write_text(json.dumps(results,separators=(',',':')))
 print(len(results),'road steering comparisons',flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
