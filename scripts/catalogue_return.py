"""Record LegoMode(1) and (0) on the mixed worlds saved in Windows.

The load order comes from the original SCL controller. Native CAD is
run without advancing a clock so that the hierarchy can be compared
independently of engine ignition delays, lamps and spring timers.
"""
import json
import argparse
import vrt
from pathlib import Path
from zipfile import ZipFile
from tempfile import TemporaryDirectory
from play_checks import Master

main=vrt.read("analysis/game/content/world/creator.vrt")

def load(i,after=False):
 name='displayplay' if after else 'display'
 with ZipFile(f"analysis/windows/{name}{i}-overlay.zip") as archive:
  f,=[p for p in archive.namelist() if '/myworlds/w' in p and p.lower().endswith('.lca')]
  with TemporaryDirectory() as d:
   path=Path(d)/"test.lca"
   path.write_bytes(archive.read(f))
   return vrt.read(path)

def settings(i):
 # Check all saved program bytes, including continuation words in
 # nested scripts, without duplicating the entire program in each trace.
 from base64 import b64encode
 from hashlib import sha256
 model=vrt.objects(vrt.section(load(i,after=True),'WLD'))
 return sorted([n['id'],n['flags'][4],b64encode(a.get(31,b'')).decode('ascii'),
                sha256(a[6]).hexdigest() if 6 in a else None]
               for n,_,_,a in model.values() if n['flags'][4] or 31 in a or 6 in a)

def detail_bits(data):
 # The sign records the last detail choice in the Windows save.
 return [-n['id'] if n['flags'][3]&512 else n['id']
         for n,*_ in vrt.objects(vrt.section(data,'WLD')).values()]

class Viewer(Master):
 def prepare(self, data):
  self.load_world(data)
  self.detail=detail_bits(data)
  assert not self.remap
  # The extra record is the SaveWorld parent whose children were loaded.
  parent=vrt.objects(vrt.section(data,'WLD'))[256][0]['id']
  self.busy=set(self.lookup)-{parent}
 def create(self):
  slot=next(n for n in range(1,32700) if n not in self.busy)
  self.busy.add(slot)
  oid=super().create()
  self.remap[oid]=slot
  return oid
 def delete(self):
  oid=self.arg(0)&65535
  self.busy.remove(self.name(oid))
  return super().delete()
 # AddBrick visits the file in order. Each child of the file is
 # then at the head of the viewer, ahead of previously loaded ones.
 def order_for_play(self):
  ids=list(self.children(0))
  cut=ids.index(785)
  ordered=ids[:cut][::-1]+ids[cut:cut+1]
  root=self.lookup[0][0]
  self.set(root+8,'i',self.lookup[ordered[0]][0]-root)
  for a,b in zip(ordered,ordered[1:]):
   here=self.lookup[a][0]
   self.set(here+12,'i',self.lookup[b][0]-here)

def load_cad(i,viewer=Viewer,source=None):
 vm=viewer(main)
 vm.prepare(source if source is not None else load(i))
 vm.cad(0x3610,40,32,16,821,1123)
 vm.order_for_play()
 return vm

def actors(source,roots):
 # The articulated trucks run their own code on a type 14 parent.
 # The other drivers and pilots run on the embedded figure instead.
 def ids(row):
  yield row[0]
  for child in row[4]:yield from ids(child)
 other={oid for root in roots if root[1]&255==14 for oid in ids(root)}
 rows=[]
 for node,*_ in vrt.objects(vrt.section(source,'WLD')).values():
  props=node.get('props',{})
  if props.get('VB DIALOGUE')!='minifig_town':continue
  if node['id'] not in other and props.get('TYPE')in (2,3):
   rows.append([node['id'],props['TYPE']])
 return rows

def panel_surfaces(vm):
 # Let each load bed adjust its contact surfaces before traffic
 # moves. The volume on a lowered panel can have zero height.
 for oid,d in list(vm.lookup.items()):
  if oid<825 or 20 not in d or 6 not in d:continue
  if vm.get(d[0]+58,'H')[0]&64:
   vm.set(0x54f890,'H',oid)
   vm.run(d[6]+4)

def approach(i):
 # Move the 100-unit controller box across the edge of each non-flat
 # parent in both directions. Preserve the native ten-pair history.
 from random import Random
 vm=load_cad(i)
 vm.cad(0x3720,1)
 vm.controls()
 panel_surfaces(vm)
 rng=Random(739+i)
 pos=vm.lookup[1023][0]+38
 assert vm.get(pos-12,'3i')==(100,100,100)
 results=[]
 def push(x,y,z):
  vm.set(pos,'3i',x,y,z)
  vm.cad(0x13840,1023)
  results.append([x,y,z,vm.name(vm.return_value)])
 # A side of a van extends outside its parent by one unit.
 if i==32:
  for dx in (-3,-2,-1,0,1,2,1,0,-1,-2,-3):
   push(2004380+dx,206,2014440)
 for h in (-100,-1,0,1):
  push(2000130,h,2010040)
 for oid,flags,bounds,angles,children in vm.tree():
  w,h,d,x,y,z=bounds
  if not h or x<2000000:continue
  axis=rng.randrange(3)
  if axis==1 and y<110:axis=rng.choice((0,2))
  position=[v+rng.randrange(max(1,width))-50 for v,width in zip((x,y,z),(w,h,d))]
  sign=rng.choice((-1,1))
  for shift in (-2,0,1,10,40,90,1,0,-1):
   position[axis]=bounds[axis+3]+(-100 if sign>0 else bounds[axis])+sign*shift
   push(*position)
  push(x+w//2-50,y+h//2-50,z+d//2-50)
 return results

def walking_figures(vm,source):
 # Run the Designer program for the free figures on the floor, without
 # detaching riders or touching the scenery. The TYPE edit enables the
 # movement child AND applies the walking flags before LegoMode(1).
 from native_checks import base
 from scl_checks import counters,markers
 from road_checks import fields
 candidates=[]
 for n,*_ in vrt.objects(vrt.section(source,'WLD')).values():
  props=n.get('props',{})
  if props.get('VB DIALOGUE')!='minifig_town' or props.get('TYPE')!=0:continue
  parent=vm.get(vm.lookup[n['id']][0]+16,'I')[0]
  if n['pos'][1]==0 and parent==vm.lookup[0][0]:candidates.append(n['id'])
 assert candidates
 vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0]for k in ('Minimum X','Minimum Z','Maximum X','Maximum Z')))
 vm.controls()
 vm.bind_intersection()
 vm.test_id=0
 for code,offset in [(1029,0x3a80),(1032,0x3be0),(1034,0x3c30),(1049,0x4080)]:
  vm.set(0x50e8b0+4*(code-1024),'I',base+offset)
 vm.func(744,1,lambda obj:int(obj==oid and changed))
 vm.set(markers+1,'b',0)
 vm.set(counters+4,'i',40)
 vm.set(0x4fc5b0,'II',0,2000)
 vm.clock=2000
 vm.sounds=[]
 vm.channel=0
 vm.clicked=False
 def run(owner):
  vm.set(0x54f890,'H',owner)
  vm.run(vm.lookup[owner][6]+4)
 changed=False
 oid=0
 for i in [970,1130]:run(i)
 for oid in candidates:
  vm.set(*fields(vm,889)[0],oid)
  changed=False
  run(oid)
  changed=True
  vm.set(*vm.prop(oid,'TYPE'),1)
  vm.clock+=40
  run(oid)
  assert vm.get(vm.lookup[oid][0]+58,'H')[0]&0x1020==0x1020,oid
  walk=next(vm.children(oid))
  assert not vm.get(vm.lookup[walk][0]+62,'I')[0]&0x20000000,oid
 return [[oid,1]for oid in candidates]

def handoff_trace(vm,rows,mixer=None,walking=False):
 # Run the first CAD callback before enabling the controls. Change
 # target in automatic mode and then press the form's manual button.
 from scl_checks import markers,counters
 from ride_camera import mount
 from gamepad_checks import Controller,inputs
 if mixer:
  from world_checks import console_pose
  mixer.bind()
 limbs=[]
 if walking:
  # Sweep the held mouse across the row, picking one new walker
  # every second tick. The SCL program measures each turn with Vdist.
  def tick():return (vm.clock-2000)//40
  vm.func(476,0,lambda:206+4*tick())
  vm.func(478,0,lambda:int(2<=tick()<19))
  for oid,_ in rows:
   parts=list(vm.children(oid))[3:]
   assert len(parts)==10
   limbs.append([(vm.lookup[n][3]+4,vm.lookup[n][0]+38)for n in parts])
 def capture(k,clicks):
  row=vm.step(k,clicks)
  for pose,parts in zip(row[1],limbs):
   for rot,pos in parts:
    pose.extend(vm.get(rot,'3h'))
    pose.extend(vm.get(pos,'3i'))
  if mixer:
   mixer.frame()
   row[3]=mixer.frames[-1]
  return row
 initial=capture(0,[])
 order=vm.called.copy()
 frames=[]
 vm.allowed.update((888,1024))
 device=Controller(vm)
 # Stop before the CAD explosion changes the scene, just like the
 # traffic replay. An unbound extension would abort the calling script
 # before its final USER / AUTOMATIC switch. Keep the two raw operands.
 blasts=[]
 vm.func(1054,2,lambda target,radius:blasts.append([target,radius]))
 def focus(driver):
  vm.head=next(vm.children(list(vm.children(driver))[3]))
  cam,lens=mount(vm)
  vm.set(*vm.prop(1024,'TYPE'),1)
  vm.set(0x54f890,'H',1024)
  vm.set(*vm.prop(1024,'USER-CONTROL'),0)
  vm.run(cam)
  vm.set(markers+15,'b',0)
  vm.set(*vm.prop(1024,'USER-CONTROL'),1)
  vm.set(*vm.prop(978,'Joystick'),1)
  return lens
 def present():
  # 0040F343 publishes the rendered eye between traversals. The
  # aircraft limits each movement using vdist on the previous eye.
  p=lens()
  if mixer:
   # Both the parent heading and lens yaw reach the pan calculation
   # at 0042B3C1. The viewpoint rotates around the centre of the box.
   eye,angles=console_pose(vm)
   vm.set(0x58bb34,'3h',*angles[3:])
   assert all(eye[j]==p[j]+p[j+3] for j in range(3))
  else:vm.set(0x58bb16,'3i',*(p[j]+p[j+3] for j in range(3)))
 for k in range(1,321):
  index=(k-1)//80%len(rows)
  if k%80==1:
   lens=focus(rows[index][0])
   present()
  scans,device.reading=inputs(k)
  vm.clock=2000+40*k
  vm.send(scans)
  clicks=[row[0] for j,row in enumerate(rows) if k==2+2*j]
  blasts.clear()
  sample=capture(k,clicks)
  present()
  status=[*vm.get(counters+40,'3i'),vm.get(markers+9,'b')[0],*vm.get(markers+14,'2b')]
  frames.append([index,scans,device.reading,sample,lens(),device.state(),status,blasts.copy()])
  if k==1:callbacks=vm.called.copy()
 return [rows,order,initial,callbacks,frames]

def ignition_trace(vm,rows):
 # Let all the drivers enter their ignition waits together. Clear
 # marker 1 on the next viewer pass as the switch returns to Build.
 from scl_checks import markers
 frames=[]
 for k in range(7):
  if k==6:vm.set(markers+1,'b',0)
  frames.append(vm.step(k,[i for i,_ in rows] if k==2 else []))
  if not k:order=vm.called.copy()
 return [rows,order,frames]

def landings(vm,rows):
 # IntersectTree takes WLD pointers directly, independent of adjacent
 # models and the ten previous pairs. Keep the CAD records where the
 # Play switch left them. Rotate only the SS3D assembly and find the
 # first whole unit where each aircraft clears the plane at object 0.
 from native_checks import base,stack
 from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_ESP,UC_X86_REG_EIP
 vm.step(0,[])
 checks=[]
 for driver,kind in rows:
  if kind!=3:continue
  root=vm.get(vm.lookup[driver][0]+16,'I')[0]
  body=vm.lookup[vm.get(root+6,'H')[0]]
  assert root==body[0]
  def hit(y):
   vm.set(root+42,'i',y)
   # FindCollision first clears the transformed-volume cache.
   vm.set(stack,'8I',vm.stop,0,0,0,0,0,0,0)
   vm.cpu.reg_write(UC_X86_REG_ESP,stack)
   vm.cpu.emu_start(base+0x13180,vm.stop,count=5000)
   assert vm.cpu.reg_read(UC_X86_REG_EIP)==vm.stop
   vm.set(stack,'III',vm.stop,root,vm.lookup[0][0])
   vm.cpu.reg_write(UC_X86_REG_ESP,stack)
   vm.direct=True
   try:
    vm.cpu.emu_start(base+0x13640,vm.stop,count=1000000)
    assert vm.cpu.reg_read(UC_X86_REG_EIP)==vm.stop
    return vm.cpu.reg_read(UC_X86_REG_EAX)
   finally:vm.direct=False
  heights=[]
  for pitch in [0,546,-1092,2184,-2730]:
   for roll in [0,1,-1,546,-1638,3706,-3706,5250,-5460]:
    for yaw in [0,((1139+len(heights)*7159)&65535)-32768]:
     vm.set(body[3]+4,'3h',pitch,yaw,roll)
     low,high=-2048,2048
     while high-low>1:
      mid=(low+high)//2
      if hit(mid):low=mid
      else:high=mid
     assert -2048<low<high<2048
     heights.append([pitch,yaw,roll,high])
  checks.append([driver,heights])
 return checks

def traffic(i,handoff=False,ignition=False,ground=False,spatial=False,walking=False):
 spatial=spatial or walking
 # Run the actual drive, fly and face programs against the entire
 # construction. Keep the other actors at their initial CAD pose.
 from traffic_checks import Traffic
 class Mixed(Viewer,Traffic):
  def prepare(self,data):
   if spatial:
    # Capture the original extension pointers before controls() installs
    # the isolated sound callbacks. Restore them just before the first tick.
    from sound_scene import SoundScene
    self.mixer=SoundScene(self)
   super().prepare(data)
  # The scheduler filters actor callbacks. CFG key commands use the
  # same interpreter entry point and must run before that traversal.
  sending=False
  def send(self,keys):
   self.sending=True
   try:super().send(keys)
   finally:self.sending=False
  def scheduler(self,*args):
   if not self.sending:return super().scheduler(*args)
 source=load(i)
 vm=load_cad(i,Mixed,source)
 if walking:rows=walking_figures(vm,source)
 colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records()}
 vm.cad(0x3720,1)
 if not walking:rows=actors(source,vm.tree())
 if ground and all(kind!=3 for _,kind in rows):return []
 if not rows:return [[],[],[],[],[]] if handoff or spatial else [[],[],[]]
 vm.func(1032,2,lambda oid,request:colours.get(vm.name(oid),-1))
 vm.run()
 handles=[]
 for driver,kind in rows:
  children=list(vm.children(driver))
  me=children[kind-1]
  head=next(vm.children(children[3]))
  handles.append(([driver,me,head],kind))
 vm.begin_motion(handles[0][0][0])
 panel_surfaces(vm)
 vm.follow(handles)
 if ground:return landings(vm,rows)
 if spatial:return handoff_trace(vm,rows,vm.mixer,walking)
 if handoff:return handoff_trace(vm,rows)
 vm.func(1054,2,lambda target,radius:None)
 if ignition:return ignition_trace(vm,rows)
 return [rows,*vm.trace_drivers()]

def record(i):
 vm=load_cad(i)
 before=vm.textures()
 vm.cad(0x3720,1)
 active=vm.tree()
 vm.cad(0x3720,0)
 return {'playing':active,'build':vm.tree(),'textures':vm.texture_changes(before),'detail':vm.detail}

# Script 1125 walks the active graph to choose the first five monitors,
# each following scroll position and the lens attached by a click.
def monitors(i):
 vm=load_cad(i)
 colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records()}
 vm.cad(0x3720,1)
 vm.func(1032,2,lambda oid,request:colours.get(vm.name(oid),-1))
 vm.run()
 result={'events':vm.events.copy()}
 for j,prop in enumerate(('MINIFIGURES','CAMERAS'),13):
  count=vm.get(*vm.prop(1125,prop))[0]
  result[prop]=[vm.name(k)for k in vm.get(vm.fields[j][1]+2,str(count)+'H')]
 result['previews']=vm.previews()
 result['selected']=vm.selected
 return result

# Hand the live CAD assembly to SS3D before its first script tick.
def render(i,renderer):
 vm=load_cad(i)
 vm.cad(0x3720,1)
 renderer.load_data(*vm.export_scene())
 frames=[]
 for yaw,pitch,distance in [(0,4551,10000),(14952,5309,13800),(-16384,7984,7900),(29770,12280,12600)]:
  angles=[0,yaw,0,pitch,0,0]
  renderer.positions=False
  view=renderer.camera(244,182,[2000000,512,2000000],angles,True)
  eye=[v-round(distance*view[4*j+2])for j,v in enumerate([2006019,300,2012400])]
  args=[244,182,eye,angles,[0,0,0]]
  frames.append([args,*renderer.frame(*args)])
 return frames

if __name__=='__main__':
 cli=argparse.ArgumentParser(description=__doc__)
 cli.add_argument('indices',nargs='*',type=int)
 cli.add_argument('--approach',action='store_true',help="Measure the free camera approaching each assembly")
 cli.add_argument('--walking',action='store_true',help="Assign Walk to loose figures and replay mouse and controller input")
 cli.add_argument('--spatial',action='store_true',help="Run the control replay with the original DirectSound driver")
 cli.add_argument('--landings',action='store_true',help="Find the floor contact limit for each bank and pitch")
 cli.add_argument('--ignition',action='store_true',help="Return during simultaneous vehicle starts")
 cli.add_argument('--handoff',action='store_true',help="Alternate driver selection, gamepad and keyboard")
 cli.add_argument('--traffic',action='store_true',help="Record standard vehicles and pilots with the native scheduler")
 cli.add_argument('--monitors',action='store_true')
 cli.add_argument('--frames',action='store_true')
 cli.add_argument('--settings',action='store_true',help="Read just the script fields from the Windows Play saves")
 args=cli.parse_args()
 out=Path('analysis/cad/catalogue-return')
 out.mkdir(parents=True,exist_ok=True)
 if args.frames:
  from model_checks import Model
  from PIL import Image
  renderer=Model()
  with Image.open('public/art/indices.png') as atlas:
   (out.parent/'driver-sprites.bin').write_bytes(atlas.tobytes())
 def save(i,tag,data):
  path=out/f'{i}{tag}.json'
  path.write_text(json.dumps(data,separators=(',',':')))
 for i in args.indices or range(40):
  if not 0<=i<40:cli.error('Use indices from 0 to 39')
  if args.walking:
   replay=traffic(i,walking=True)
   save(i,'-walking',replay)
   print(i,len(replay[0]),'walkers,',len(replay[4]),'frames with sound',flush=True)
   if not any([args.settings,args.frames,args.monitors,args.traffic,args.handoff,args.ignition,args.approach,args.landings,args.spatial]):continue
  if args.spatial:
   replay=traffic(i,spatial=True)
   save(i,'-spatial',replay)
   print(i,len(replay[0]),'drivers and pilots,',len(replay[4]),'frames with sound',flush=True)
   if not any([args.settings,args.frames,args.monitors,args.traffic,args.handoff,args.ignition,args.approach,args.landings]):continue
  if args.landings:
   tests=traffic(i,ground=True)
   if tests:
    save(i,'-landings',tests)
    print(i,sum(len(t)for _,t in tests),'landing angles',flush=True)
   if not any([args.settings,args.frames,args.monitors,args.traffic,args.handoff,args.ignition,args.approach]):continue
  if args.approach:
   positions=approach(i)
   save(i,'-approach',positions)
   print(i,len(positions),'camera positions',flush=True)
   if not any([args.settings,args.frames,args.monitors,args.traffic,args.handoff,args.ignition]):continue
  if args.ignition:
   replay=traffic(i,ignition=True)
   save(i,'-ignition',replay)
   print(i,len(replay[0]),'drivers and pilots,',len(replay[2]),'startup frames',flush=True)
   if not any([args.settings,args.frames,args.monitors,args.traffic,args.handoff]):continue
  if args.handoff:
   replay=traffic(i,True)
   save(i,'-handoff',replay)
   print(i,len(replay[0]),'drivers and pilots,',len(replay[4]),'control frames',flush=True)
   if not args.settings and not args.frames and not args.monitors and not args.traffic:continue
  if args.traffic:
   replay=traffic(i)
   save(i,'-traffic',replay)
   print(i,len(replay[0]),'drivers and pilots,',len(replay[2]),'ticks',flush=True)
   if not args.settings and not args.frames and not args.monitors:continue
  if args.settings:
   fields=settings(i)
   save(i,'-settings',fields)
   print(i,len(fields),'script or activation records',flush=True)
   if not args.frames and not args.monitors:continue
  data=record(i)
  save(i,'',data)
  print(i,len(data['playing']),'Play roots,',len(data['build']),'Build roots,',
        len(data['textures']),'changed texture records',flush=True)
  if args.monitors:
   views=monitors(i)
   save(i,'-monitors',views)
   print(i,len(views['previews']),'screens of previews,',len(views['selected']),'clicks',flush=True)
  if args.frames:
   frames=render(i,renderer)
   save(i,'-frames',frames)
   print(i,len(frames),'native camera views',flush=True)
