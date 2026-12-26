"""Capture the saved 98 x 68 console through the game's CAD and GRMIX.

Controller 913 calls SetWSize, and LegoMode(3) for a model, then hides
the outline. Use the original console header for the stud, sky and mesh
stages. The camera remains wherever the user was looking.
"""
import json,math
from pathlib import Path
from play_checks import Master
from stud_checks import init_pool,settings,console,driver_api
from model_checks import Model
from driver_sky import DriverHorizon,render
from floor_checks import Ground
from native_checks import base
import vrt

def sizes(main):
 # Execute the initial nWin assignments and both SetWSize calls in
 # Controller 913, in the original console on the two VB5 forms.
 for w,h in [(476,355),(610,455),(475,354),(608,453),(465,252),(597,325)]:
  vm=Master(main)
  vm.set(0x50d034,'h',0)
  vm.set(0xa70000,'HH',w,h)
  vm.set(0x59dbd0,'B',0)
  vm.set(0x542f70,'B',4)
  vm.set(console+0x5b,'H',0x23)
  vm.set(console+0x65,'H',0)
  vm.set(console+0x34,'H',8192)
  vm.set(0x4dab50+0x194,'I',console)
  vm.call(0x40a650,console)
  # Roster normally substitutes a single standard-width monitor.
  vm.set(0x4b1138+4*644,'II',0x437c3e,0x437c52)
  vm.bind_intersection()
  vm.direct=False
  vm.set(0x50e8b0+4*28,'I',base+0x13920)
  vm.set(0x54f890,'H',913)
  vm.test_id=0
  p=vm.lookup[913][6]+4
  script=vm.source[913]
  header=4+int.from_bytes(script[2:4],'little')
  def state():return [*vm.get(console,'8H'),*vm.get(console+0x30,'3H')]
  def command(start,stop):
   vm.cpu.mem_write(p+header,script[start:stop]+bytes(4))
   vm.run(p)
   return state()
  before=command(403,427)
  thumb=command(2549,2558)
  after=command(4591,4608)
  print('Console through save',w,h,before,thumb,after,flush=True)
  yield [w,h,before,thumb,after]

def slope_samples(renderer):
 # Nearly level runs on this white slope expose a change in UV stepping.
 # Compare an isolated console with each original Build window.
 renderer.load('bricks/10030403_l329700_152')
 pos=[2009440,0,2009200]
 eye=[2006019,4226,2004956]
 angles=[0,0,0,4551,0,0]
 for size in [(98,68),(475,354),(608,453)]:
  _,pixels,depth=renderer.frame(98,68,eye,angles,pos,sky=bytes(98*68*4),window=size)
  yield [size,pixels,depth]

def record(out):
 main=vrt.read('analysis/game/content/world/creator.vrt')
 (out/'saved-console.json').write_text(json.dumps(list(sizes(main))))
 speeds=settings(Master(main))
 renderer=Model()
 horizon=DriverHorizon()
 floor=Ground()
 result=[]
 for k in range(-1,10):
  vm=Master(main)
  key='start' if k<0 else f'world/world_{k:03d}'
  if k>=0:vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
  init_pool(vm)
  _,mode,detail,_=speeds[50]
  vm.set(0xa72004,'h',detail)
  vm.cad(0x17960,mode)
  vm.set(0x50d034,'h',0)
  vm.set(0xa70000,'HH',476,355)
  vm.set(console+0x34,'h',8192)
  vm.cad(0x13920,0,0,98,68)
  scale=[*vm.get(console,'4H'),*vm.get(console+0x30,'3H')]
  renderer.saved_window=bytes(vm.cpu.mem_read(console,0x36))
  renderer.set(renderer.get(driver_api+0x414,'I')[0],'h',detail)
  reverse={j:i for i,j in vm.remap.items()}
  choices=[]
  for label,parent,colour,x,y,z,w,h,d,*rest in vm.records():
   if label in (0,302,1023):continue
   oid=reverse.get(label,label)
   if vm.get(vm.lookup[oid][0]+58,'H')[0]&7!=2:continue
   if not 1987850<x<2024150 or not 1995850<z<2032150:continue
   choices.append((oid,[x+w//2,y+h//2,z+d//2],max(650,w,h,d)))
  for t in range(4+(5 if choices else 0)):
   ids=[]
   if t>=4:
    oid,focus,size=choices[(t-4)*len(choices)//5]
    vm.cad(0x3c30,oid,5 if t%2 else 0)
    n,_,ptr=vm.get(base+0x1bc78,'3I')
    if not n:continue
    ids=[vm.name(i)for i in vm.get(ptr,f'{n}I')]
    vm.cad(0x3720,3)
    distance=round(size*(1.1+0.25*(t-4)))
   else:
    focus=[2006019,0,2014019]
    distance=[10000,27400,6000,19500][t]
   yaw=[0,-2943,14952,7308,3470,-2800,16226,-16108,32002][t]
   pitch=[4551,7317,5309,2500,5012,6192,10217,7134,900][t]
   a,b=pitch*math.pi/32768,yaw*math.pi/32768
   eye=[focus[0]+round(distance*math.cos(a)*math.sin(b)),focus[1]+round(distance*math.sin(a)),focus[2]-round(distance*math.cos(a)*math.cos(b))]
   angles=[0,yaw,0,pitch,0,0]
   vm.set(console+0x42,'3i6h',*eye,*angles)
   vm.set(vm.lookup[302][0]+38,'3i',(eye[0]-2000)//80*80,0,(eye[2]-2000)//80*80)
   vm.cad(0x17a50)
   used=vm.get(base+0x3b9e8,'I')[0]
   renderer.load_data(*vm.export_scene())
   horizon.cpu.mem_write(0x4ebf20+56,bytes(88))
   bands=list(horizon.draw(98,68,pitch,yaw,0,renderer.saved_window))
   sky=render(renderer,98,68,bands)
   if mode&1:sky=floor.paint(renderer,98,68,eye,angles,renderer.saved_window)
   order,pixels,depth=renderer.frame(98,68,eye,angles,[0,0,0],sky,window=(475,354))
   result.append([key,ids,eye,pitch,yaw,scale,used,pixels,depth])
   if ids:vm.cad(0x3720,0)
  print('Saved console',key,scale,len(result),flush=True)
 (out/'thumbnails.json').write_text(json.dumps(result,separators=(',',':')))
 (out/'saved-slope.json').write_text(json.dumps(list(slope_samples(renderer)),separators=(',',':')))

if __name__=='__main__':record(Path('analysis/cad'))
