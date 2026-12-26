"""Load small web saves and call each mechanism's actual CAD Intersct."""
import json
import vrt

def sample(main,world,path,case):
 row,kind,oid,targets,parts=case
 vm=world(main)
 vm.load_world(vrt.read(path))
 vm.cad(0x3610,40,32,16,821,1123)
 vm.cad(0x3720,1)
 vm.hit=False
 vm.channel=0
 vm.set(0x4fc5b0,'II',0,2000)
 vm.set(0x58bb22,'3i',50,50,50)
 vm.controls()
 vm.bind_intersection()
 vm.func(476,0,lambda:x)
 vm.func(477,0,lambda:y)
 vm.func(478,0,lambda:int(pressed))
 def click(obj,button):
  if vm.clicked and not button and obj==target:
   vm.clicked=False
   return 1
  return 0
 vm.func(324,2,click)
 frames=[]
 for i in range(84):
  n=i%42
  target=targets[0 if i<42 else -1]
  vm.clock=2000+i*40
  pressed=3<=n<13
  vm.clicked=n==3
  delta=min(10,max(0,n-3))
  x=225+delta*3
  y=135+delta*(4 if i<42 else -6)
  vm.hits.clear()
  vm.sounds=[]
  vm.set(0x54f890,'H',oid)
  wait=vm.run(vm.lookup[oid][6]+4)
  actions=[]
  for uid in parts:
   body=vm.lookup[uid]
   rot=vm.get(body[3]+4,'3h')if 3 in body else [0,0,0]
   actions.append([*vm.get(body[0]+38,'3i'),*rot])
  frames.append([[40*i,int(pressed),x,y,target if n==3 else 0],int(bool(wait)),actions,vm.hits.copy(),vm.sounds])
 print('Obstruction',path.stem,kind,*row[1:],sum(len(f[3])for f in frames),[h for f in frames for h in f[3] if h[1]][:3],flush=True)
 return [row,kind,frames]

def record(main,out,world):
 folder=out/'obstructions'
 cases=json.loads((folder/'cases.json').read_bytes())
 results=[]
 for i,case in enumerate(cases):
  results.append(sample(main,world,folder/f'{i}.lca',case))
 (out/'obstruction-reference.json').write_text(json.dumps(results,separators=(',',':')))
