"""Compare web-authored action pieces in the original CAD, SCL and driver."""
import json
import vrt
from unicorn import UC_HOOK_CODE

def record(main,out,world):
 from model_checks import Model
 renderer=Model()
 cases=out/'actions'
 result=[]
 views=[]
 for index,(row,kind,programs,children)in enumerate(json.loads((cases/'cases.json').read_bytes())):
  vm=world(main)
  vm.load_world(vrt.read(cases/f'{index}.lca'))
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  root=4097
  colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records()}
  vm.func(1032,2,lambda oid,request:colours.get(oid,-1))
  vm.hit=False
  vm.channel=0
  vm.set(0x4fc5b0,'II',0,2000)
  vm.controls()
  vm.bind_intersection()
  vm.func(478,0,lambda:int(pressed))
  vm.call(0x4460a0,128)
  palette=[]
  def paint(*_):
   n=vm.get(0x53ed12,'h')[0]-4
   col,start,end,oid=vm.get(0x542fe0+4*n,'4i')
   assert oid in children
   palette.append(col)
  vm.cpu.hook_add(UC_HOOK_CODE,paint,begin=0x42f7c5,end=0x42f7c5)
  frames=[]
  center=vm.lens(root)[0]
  size=vm.get(vm.lookup[root][0]+26,'3i')
  # Vdist compares to 2000 (strictly less). Check both sides, as
  # well as small oscillations in the distance used for pitch.
  distance=[1000,1999,2000,2001][row[1]]
  for i in range(201 if kind not in ('lamp','miniradar','klaxxon') else 84):
   vm.clock=2000+40*i
   vm.sounds=[]
   palette.clear()
   vm.hits.clear()
   cycle=i%(40 if kind in ('lamp','miniradar','klaxxon') else 95)
   pressed=4<=cycle<7
   vm.clicked=cycle==4
   d=distance+(i%11)*20 if kind in ('lamp','klaxxon')else distance
   eye=[center[0],center[1],center[2]-d]
   vm.set(0x58bb16,'3i',*eye)
   waits=[]
   for oid in programs:
    vm.set(0x54f890,'H',oid)
    waits.append(int(bool(vm.run(vm.lookup[oid][6]+4))))
   block=vm.lookup[children[0]]
   def shown(oid):return int(not(vm.get(vm.lookup[oid][0]+64,'H')[0]&0x8000))
   if kind=='mug':state=[vm.get(block[0]+30,'i')[0],shown(children[0])]
   if kind=='pizza':state=[shown(n)for n in children]
   if kind=='ladder':state=list(vm.get(block[0]+38,'3i'))
   if kind=='klaxxon':state=[]
   if kind=='miniradar':state=[vm.get(block[3]+6,'h')[0]]
   if kind=='lamp':state=[vm.get(*vm.prop(root,'ON'))[0],*palette]
   frames.append([[i*40,cycle==4,pressed,eye],waits,state,vm.sounds,[h[1]for h in vm.hits]])
   if index in (0,1,4,5,12,13,14,15,16,17,20,21,24,26,27,30,31,32,33,37,38) and i in (0,4,8,11,15,19,27,36,51,78,108,123,134,160):
    renderer.load_data(*vm.export_scene({root}))
    yaw=(i*2631+34728)%65536-32768
    angles=[0,yaw,0,5200,0,0]
    renderer.positions=False
    view=renderer.camera(193,161,center,angles,True)
    eye=[v-round(max(size)*1.5*view[4*j+2])for j,v in enumerate(center)]
    args=[193,161,eye,angles,[0,0,0]]
    views.append([index,args,*renderer.frame(*args),None,None,i])
  print('Action',index,kind,colours.get(root),sum(bool(f[3])for f in frames),sum(any(f[4])for f in frames),flush=True)
  result.append([row,kind,colours.get(root),frames])
 (out/'action-reference.json').write_text(json.dumps(result,separators=(',',':')))
 (out/'driver-actions.json').write_text(json.dumps(views,separators=(',',':')))

def motor_sounds(main,out,world):
 # SCL 980 chooses the first motor by a child / sibling walk after
 # CAD has grouped active hinges. Several kits contain two sound bricks.
 from road_checks import fields
 result=[]
 keys=['6328-police helicopter','6554-fire helicopter','6327-turbo car','6400-kart','6549-police car','6565-dumper truck']
 # The two helicopters have skids on a half-stud offset. Moving the
 # world parent before assembly can leave some pieces on the ground.
 cases=[(name,None) for name in keys]+[(name,[75,0,60]) for name in keys[:2]]
 for name,corner in cases:
  key='models/'+name
  data=vrt.read('analysis/game/content/'+key+'.lca')
  nodes=vrt.objects(vrt.section(data,'WLD'))
  figure=next(n for n,_,_,a in nodes.values()if n['flags'][0]&32 and 31 in a)
  vm=world(main)
  vm.load_world(data,include_root=True)
  if corner:
   parent=nodes[256][0]['id']
   target=next((i for i,j in vm.remap.items()if j==parent),parent)
   x,y,z=corner
   vm.set(vm.lookup[target][0]+38,'3i',2000000+x*80,y*80,2000000+z*80)
  driver=next((i for i,j in vm.remap.items()if j==figure['id']),figure['id'])
  vm.cad(0x3610,40,32,16,821,1123)
  vm.cad(0x3720,1)
  flying=vm.get(*vm.prop(driver,'TYPE'))[0]==3
  vm.begin_motion(driver,pilot=flying)
  vm.tick(0,False,False,0,0,0,0,False)
  def children(parent):
   for oid in vm.children(parent):
    if oid in vm.groups:yield from children(oid)
    else:yield vm.name(oid)
  refs=fields(vm,980)
  count=vm.get(*refs[15])[0]
  assert 0<=count<=10,count
  motors=list(map(vm.name,vm.get(refs[14][0]+2,str(count)+'H')))
  samples=fields(vm,vm.me)[20 if flying else 23][0]
  assert vm.get(samples,'H')[0]==3
  sounds=list(vm.get(samples+2,'3h'))
  order=list(children(vm.root))
  print(key,len(order),'members after StartPlay, motors',motors,sounds,flush=True)
  result.append([key,order,motors,sounds,corner])
 (out/'motor-sounds.json').write_text(json.dumps(result,separators=(',',':')))
