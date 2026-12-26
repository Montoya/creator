"""Exercise the two co-operating programs on the target world and the
Destructa world. Feed the SCL pointer coordinate as a vertical drag.
"""
import json
import vrt
import blast_checks

def route(main,world,key,source,pull,turns,renderer,index,views):
    vm=world(main)
    vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
    vm.cad(0x3610,40,32,16,821,1123)
    blast_checks.bind(vm)
    stock=list(vm.children(975))
    assert len(stock)==10
    for oid in stock:vm.cad(0x3a80,oid,0)
    vm.cad(0x3720,1)
    vm.terrain_mode(True)
    actual=next((new for new,old in vm.remap.items()if old==source),source)
    angles=[vm.turn(*turn) for turn in turns]
    vm.hit=vm.clicked=False
    vm.sounds=[]
    vm.channel=0
    vm.set(0x4fc5b0,'II',0,vm.clock)
    vm.controls()
    vm.bind_intersection()
    vm.func(201,2,vm.click)
    vm.func(478,0,lambda:int(pressed))
    def mouse(mode,target,x,y,z):
        for addr,val in zip((x,y,z),(0,0 if mode==3 else height,0)):
            assert 0x700000<=addr<0x900000
            vm.set(addr,'i',val)
        return 1
    vm.func(1033,5,mouse)
    vm.func(379,0,lambda:0)
    vm.call(0x4460a0,128)
    explosions=[]
    vm.func(1054,2,lambda oid,radius:explosions.append([oid,radius]))
    parts=list(vm.children(actual))
    arrow=stock[0]
    def run(oid):
        vm.set(0x54f890,'H',oid)
        return vm.run(vm.lookup[oid][6]+4)
    def part(oid):
        row=vm.lookup[oid][0]
        return [vm.get(row+42,'i')[0],vm.get(row+30,'i')[0],int(not(vm.get(row+62,'I')[0]&0x80000000))]
    frames=[]
    for i in range(224):
        pressed=1<=i<=6
        vm.clicked=i==1
        vm.clock=2000+40*i
        height=0 if i<2 else int(pull/4) if i==2 else int(pull*3/4) if i==3 else pull
        vm.hits.clear()
        vm.sounds.clear()
        wait=run(actual)
        state=None
        launch=vm.prop(arrow,'LAUNCH')
        if vm.get(*launch)[0]:
            run(arrow)
            state=[*vm.get(vm.lookup[arrow][0]+38,'3i'),*vm.get(vm.lookup[arrow][3]+4,'3h'),*[vm.get(*vm.prop(arrow,k))[0] for k in ('LAUNCH','SPEED','X STEP','Y STEP','Z STEP')]]
        parts_now=[part(oid)for oid in parts]
        frames.append([[40*i,pressed,height],int(bool(wait)),parts_now,state,[vm.name(obj)for _,obj in vm.hits],vm.sounds.copy()])
        if renderer and state and not explosions and i in (9,10,13,17,25,37):
            blast_checks.render(vm,renderer,vm.lens(arrow)[0],index,i,views,[arrow])
        if explosions or i>=16 and not state:break
    result=None
    if explosions:
        vm.cad(0x16d0,*explosions[0])
        start=blast_checks.fragments(vm)
        def flags(oid):return vm.get(vm.lookup[oid][0]+62,'I')[0]
        dead=lambda oid:bool(flags(oid)&0x20000000)
        assert dead(arrow)
        alive=not dead(actual)
        end=None
        for delay in range(1,360):
            vm.clock+=40
            if alive:run(actual)
            if not dead(arrow):
                run(arrow)
                end=delay
                break
            if renderer and delay<=33:blast_checks.spin(vm)
            vm.cad(0x16d0,0,0)
            if renderer and delay in (1,5,17,33) and part(arrow)[2]:
                owner=blast_checks.active(vm)[0]
                blast_checks.render(vm,renderer,vm.lens(owner)[0],index,i+delay,views,[owner])
            if not alive and not part(arrow)[2]:break
        result=[start,alive,end,list(vm.children(975))]
    print('Launcher',source,pull,len(frames),frames[-1][4][-1:],([x[0]for x in start],alive,end)if result else None,flush=True)
    return [key,source,pull,frames,explosions,angles,result]

def record(main,out,world):
    from model_checks import Model
    renderer=Model()
    runs=[]
    views=[]
    for key,source,h,v,attempts in [
        ('myworlds/u0001-target',2839,2830,2849,[(0,0,-170),(182,58,-170),(137,58,-290),(215,45,-320),(281,110,-122),(91,8,-60),(194,83,-51),(180,83,-50),(198,90,-120),(190,31,-251)]),
        ('world/world_001',2916,2883,2944,[(181,88,-190),(180,90,-65),(202,67,-291),(100,77,-65),(122,19,-148),(163,43,-283),(196,73,-100),(193,89,-129)])]:
        for yaw,pitch,pull in attempts:
            runs.append(route(main,world,key,source,pull,[(h,yaw),(v,pitch)],renderer if len(runs) in (0,1,2,5,8,10,12,15) else None,len(runs),views))
    (out/'driver-shots.json').write_text(json.dumps(views,separators=(',',':')))
    (out/'launcher-reference.json').write_text(json.dumps(runs,separators=(',',':')))
