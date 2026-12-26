"""Measure real StrucDim boxes used by Target, preserving native attachments."""
from fixtures import compressed_reference
import json,math,random,vrt
from pathlib import Path
from play_checks import Master
from native_checks import base

def targets(main,key):
 vm=Master(main)
 if key!='start':
  vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'),key.startswith('models/'))
 vm.cad(0x3610,40,32,16,821,1123)
 vm.intercept(base+0x13d0,lambda:vm.args.pop())
 buf=vm.alloc(24)
 reverse={j:i for i,j in vm.remap.items()}
 samples=[]
 for label,*_ in vm.records():
  oid=reverse.get(label,label)
  if oid in (0,302,1023):continue
  flags=vm.get(vm.lookup[oid][0]+58,'H')[0]
  if flags&7!=2 or flags&0x4000:continue
  vm.cad(0x4410,oid,*range(buf,buf+24,4))
  samples.append([label,*vm.get(buf,'6i')])
 return samples

def record(main,out):
 keys=['start']+[f'world/world_{i:03d}'for i in range(10)]
 keys+=['models/'+p.stem for p in sorted(Path('analysis/game/content/models').glob('*.lca'))]
 target=out/'targets.json.gz'
 with compressed_reference(target) as f:
  for key in keys:
   samples=targets(main,key)
   print('Target',key,len(samples),flush=True)
   f.write(json.dumps([key,samples],separators=(',',':'))+'\n')
   f.flush()

def clicks_at(vm,pick,samples,initial,reverse,rng):
 from cursor_checks import aim,console
 # Take several views of different structures. Favour bodies which
 # have moved since Play started. Include a closer camera and the
 # limited ray that SCL uses to start a forklift or catapult drag.
 boxes={tuple(row[1:]):row for row in samples}
 changed=[row for row in boxes.values() if initial.get(row[0])!=row]
 others=[row for row in boxes.values() if initial.get(row[0])==row]
 rng.shuffle(changed)
 rng.shuffle(others)
 state=vm.cpu.context_save()
 save=[(p,bytes(vm.cpu.mem_read(p,n))) for p,n in ((console+0x42,24),(base+0x1bcb0,20))]
 views=[]
 try:
  for j,(label,x,y,z,w,h,d) in enumerate((changed+others)[:5]):
   yaw=rng.randrange(-32768,32768)
   pitch=rng.randrange(1100,12400)
   radius=round(max(300,max(w,h,d))*(1.4,.86,1.05,1.3,1.8)[j])
   angle=math.pi/32768
   r=radius*math.cos(angle*pitch)
   pose=(x+w//2-2000000+round(r*math.sin(angle*yaw)),
         y+h//2+round(radius*math.sin(angle*pitch)),
         z+d//2-2000000-round(r*math.cos(angle*yaw)),yaw,pitch)
   eye,angles=aim(vm,pose)
   points=[(122,91),(91,91),(153,91),(122,60),(122,122)]
   points.extend((rng.randrange(42,202),rng.randrange(11,171)) for _ in range(7))
   shots=[[*pick(*p),0] for p in points]
   hit=shots[0][3]
   if hit and hit in initial:
    shots.append([*pick(122,91,reverse.get(hit,hit)),hit])
   views.append([eye,angles,shots])
 finally:
  for p,data in save:vm.cpu.mem_write(p,data)
  vm.cpu.context_restore(state)
 return views

def play_targets(main,out):
 # Ask the real StrucDim entry point for each body, including parts
 # in a moving or rotating group. Don't rely on the renderer or
 # convert the coordinates using a port of AbsolutePosition here.
 from world_checks import Town,programmes
 from cursor_checks import cursor
 from unicorn import UC_HOOK_CODE
 target=out/'play-targets.json.gz'
 with compressed_reference(target) as f, compressed_reference(out/'play-cursors.json.gz') as g:
  for key,labels in programmes():
   if key=='world/world_000':continue
   vm=Town(main)
   vm.prepare(key,labels)
   pick=cursor(vm,live=True)
   rng=random.Random('Mouse3D/'+key)
   # The crash script also calls PopReference from inside the game.
   # Supply the test buffer only on direct calls from the harness.
   pop=base+0x13d0
   vm.hooks[pop]=lambda:vm.args.pop()
   def pop_output(cpu,addr,size,user):
    if vm.direct:vm.callback(cpu,addr,size,user)
   vm.cpu.hook_add(UC_HOOK_CODE,pop_output,begin=pop,end=pop)
   buf=vm.alloc(24)
   reverse={v:k for k,v in vm.remap.items()}
   bodies=[]
   for label,*_ in vm.records():
    oid=reverse.get(label,label)
    flags=vm.get(vm.lookup[oid][0]+58,'H')[0]
    if label not in (0,302,1023) and flags&7==2 and not flags&0x4000:
     bodies.append((label,oid))
   frames=(0,10,19,53,82,139,210) if labels else (0,)
   print(key,len(bodies),'bodies',flush=True)
   for i in range(frames[-1]+1):
    clicks=vm.step(i)[0]
    if i not in frames and not clicks:continue
    samples=[]
    if i in frames:
     for label,oid in bodies:
      if oid not in vm.lookup:continue
      vm.cad(0x4410,oid,*range(buf,buf+24,4))
      samples.append([label,*vm.get(buf,'6i')])
    f.write(json.dumps([key,i,clicks,samples],separators=(',',':'))+'\n')
    f.flush()
    if i==0:initial={t[0]:t for t in samples}
    views=clicks_at(vm,pick,samples,initial,reverse,rng) if samples else []
    g.write(json.dumps([key,i,clicks,views],separators=(',',':'))+'\n')
    g.flush()
    if samples:print(key,'frame',i,len(samples),flush=True)

if __name__=='__main__':
 import argparse
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--play',action='store_true',help='Measure the same CAD boxes after starting Play')
 parser.add_argument('--edges',action='store_true',help='Aim at each edge of every world in Build')
 args=parser.parse_args()
 source=vrt.read('analysis/game/content/world/creator.vrt')
 directory=Path('analysis/cad')
 if args.edges:
  import cursor_checks
  cursor_checks.record(source,directory,Master,edges=True)
 elif args.play:play_targets(source,directory)
 else:record(source,directory)
