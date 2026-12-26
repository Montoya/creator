"""Replay each mechanism's original control program in its own LCA.

Supply pointer and audio callbacks while the viewer executes all WLD
lookups, property changes, coordinate arithmetic and waitf continuations.
The same model can have several scripts communicating through properties.
"""
import json, gzip
import vrt
from unicorn import UC_HOOK_CODE
from rider_checks import RiderInput
from scl_checks import Interpreter


class Mechanisms(RiderInput, Interpreter):
 def click(self, oid, button):
  if button==self.button and oid==self.target:
   self.target=None
   return 1
  return 0

 def prepare(self, key):
  self.world()
  self.controls()
  model=vrt.read('analysis/game/content/'+key+'.lca')
  w=vrt.section(model,'WLD')
  self.shapes=vrt.section(model,'SHP')
  self.length=len(w)
  self.set(0x58bb22,'3i',50,50,50)
  self.map_objects(0x850000,w)
  self.root=vrt.objects(w)[256][0]['id']
  self.set(self.lookup[self.root][0]+38,'3i',2006000,0,2012000)
  self.set(0x4fc5b0,'II',0,2000)
  self.hit=False
  self.channel=0
  self.func(476,0,lambda:self.x)
  self.func(477,0,lambda:self.y)
  self.func(478,0,lambda:self.pressed)
  def paint(*_):
   n=self.get(0x53ed12,'h')[0]-4
   col,start,end,obj=self.get(0x542fe0+4*n,'4i')
   self.paints.append([obj,col,start,end])
  self.cpu.hook_add(UC_HOOK_CODE,paint,begin=0x42f7c5,end=0x42f7c5)

 def part(self,oid):
  row=self.lookup[oid]
  pos=list(self.get(row[0]+38,'3i'))
  if oid==self.root:pos=[0,0,0]
  rot=list(self.get(row[3]+4,'3h'))if 3 in row else [0]*3
  return [pos,rot]

 def run_parts(self,controls,render):
  frames=[]
  for i in range(94):
   self.clock=2000+40*i
   second=i>=46
   j=i%46
   self.pressed=(1+int(second)) if 4<=j<14 else 0
   self.x=225+min(10,max(0,j-4))*3
   self.y=135+min(10,max(0,j-4))*(-6 if second else 4)
   states=[]
   for oid,kind,parts in controls:
    self.target=None
    self.button=0
    if j==4:
     if kind in ('palm','digger'):
      self.target=parts[-1 if second else 0]
      if kind=='palm' and second:self.button=13
     elif kind=='beacon':
      parent=self.get(self.lookup[oid][0]+16,'I')[0]
      self.target=self.get(parent+6,'H')[0]
     else:self.target=oid
    hit=[self.target,self.button]
    self.sounds=[]
    self.paints=[]
    self.set(0x54f890,'H',oid)
    wait=self.run(self.lookup[oid][6]+4)
    moves=[self.part(id)for id in parts]if kind!='pennant' else self.get(self.lookup[parts[0]][7]+23,'B')[0]
    states.append([hit,int(bool(wait)),moves,self.sounds,self.paints])
   frames.append([[i*40,self.pressed,self.x,self.y],states])
   if render and i in (0,6,10,14,17,23,31,42,54,68,90):render(i)
  return frames

def record(main,out):
 with gzip.open('public/art/library.bin','rt')as f:lib=json.load(f)
 def programs(n):
  code=lib['mechanisms'].get(str(n['record']))
  if code:
   kind,name=code
   parts=[]
   if kind in ('door','drawer','palm','digger','jack','pennant'):
    parts=[row[1]for row in lib['scl']['programs'][name]['code']if row[0]==239]
   if kind in ('lever','barrier','dish'):parts=[n['id']]
   yield [n['id'],kind,parts]
  for c in n.get('children',[]):yield from programs(c)
 from model_checks import Model
 r=Model()
 runs=[]
 views=[]
 selected={'13010418_doorlefttb','13010418_doorrighttl','13020306_cupboardlgy','13020306_drawer','16010403_pennant','16010411_pennant_2','16011001_l431900_1','20111128_palmtree','17010207_jack','16050811_digger','ot6330-1','ot6332-2','ot6332-3','ot6566','17010208_policestop'}
 for key,n in lib['catalog'].items():
  if key=='start' or key.startswith(('world/','myworlds/')):continue
  controls=list(programs(n))
  if not controls:continue
  print('Mechanisms',key,controls,flush=True)
  vm=Mechanisms(main)
  vm.prepare(key)
  def render(i):
   data=bytes(vm.cpu.mem_read(0x850000,vm.length))
   size=r.load_data(data,vm.shapes)
   yaw=(i*7729+8245)%65536-32768
   pitch=1000+i*62
   angles=[0,yaw,0,pitch,0,0]
   pos=[2006000,0,2012000]
   r.positions=False
   view=r.camera(193,161,pos,angles,True)
   eye=[v+size[j]//2-round(max(size)*1.6*view[4*j+2]) for j,v in enumerate(pos)]
   args=[193,161,eye,angles,pos]
   views.append([key,args,*r.frame(*args),None,None,i])
  frames=vm.run_parts(controls,render if key.split('/')[-1] in selected else None)
  runs.append([key,controls,frames])
 (out/'driver-mechanisms.json').write_text(json.dumps(views,separators=(',',':')))
 assert sum(len(c)for _,c,_ in runs)==87
 (out/'mechanism-reference.json').write_text(json.dumps(runs,separators=(',',':')))
