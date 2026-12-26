"""Compare concurrent actors, control scripts and the shared random stream.

The original scene walker dispatches every active object in the playable
part of each world. Keep these in one SS3D instance with the same object
heap, clock, input sample and random seed. Leave Windows UI scripts idle.
"""
import gzip
import json
from pathlib import Path

from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EAX, UC_X86_REG_EIP, UC_X86_REG_ESP
import vrt
from blast_checks import bind,fragments,spin
from fixtures import compressed_reference
from native_checks import base, stack
from play_checks import Master
from road_checks import fields
from scl_checks import markers,counters
from schedule_checks import order


def programmes():
    with gzip.open("public/art/library.bin","rt") as f:
        lib=json.load(f)["scl"]
    root=Path("analysis/scl")
    index=json.loads((root/"index.json").read_bytes())["objects"]
    code=json.loads((root/"instructions.json").read_bytes())["programs"]
    def ops(program,k):
        return tuple(op[k] for op in program["code"])
    bycode={ops(p,0):name for name,p in lib["programs"].items()}
    names={f:bycode.get(ops(p,1),f) for f,p in code.items()}
    for key in ["start"]+[f"world/world_{i:03d}" for i in range(10)]:
        yield key,{int(i):names[f] for i,f in index.get(key,{}).items() if int(i) not in lib["systemOrder"]}


class Town(Master):
    def click(self,oid,button):
        if button or oid not in self.clicks:return 0
        self.clicks.remove(oid)
        return 1

    def prepare(self,key,labels):
        if key!="start":self.load_world(vrt.read("analysis/game/content/"+key+".lca"))
        self.cad(0x3610,40,32,16,821,1123)
        self.cad(0x3720,1)
        aliases={value:handle for handle,value in self.remap.items()}
        colours={oid:(c>>3)-2 for oid,parent,c,*_ in self.records()}
        self.func(1032,2,lambda oid,_:colours.get(self.name(oid),-1))
        self.run()
        self.actors=[]
        self.tracked=[]
        self.clicks=set()
        self.hit=False
        self.clicked=False
        self.allowed={}
        self.pending=[]
        for label in order(self):
            if label not in labels:continue
            oid=aliases.get(label,label)
            name=labels[label]
            self.allowed[oid]=name
            if name not in ("minifigure","figure1","figure3","aerial"):continue
            if name!="aerial":
                # v2 is the designer's first property pass, done in Build.
                self.set(*fields(self,oid)[2],0)
            self.actors.append(oid)
            parent=self.get(self.lookup[oid][0]+16,"I")[0]
            pid=self.get(parent+6,"H")[0]
            # A chassis has two section parents below the truck itself.
            # A stationary figure can be nested inside a non-moving group.
            ancestor=self.get(parent+16,"I")[0] if pid else 0
            truck=self.get(ancestor+6,"H")[0] if ancestor else 0
            compound=pid and self.get(parent+58,"H")[0]&8
            if self.name(truck) not in (5,789):truck=0
            root=self.lookup[truck or (pid if compound else oid)]
            outer=[]
            if not compound and not truck:
                while parent and self.get(parent+6,"H")[0]:
                    outer.append(parent)
                    parent=self.get(parent+16,"I")[0]
            props=[]
            for attr in ("SPEED","TOP SPEED","REVERSE","HIT BRAKES","STOPPED","PHASE"):
                try:props.append(self.prop(truck or oid,attr))
                except KeyError:props.append(None)
            self.tracked.append((root,outer,props))
            if compound or truck:self.pending.append(oid)
        charges=[0]*8
        for oid,name in self.allowed.items():
            if name=="detonate":
                col=colours[self.name(oid)]
                if 0<=col<8:charges[col]+=1
        self.set(counters+84,"8i",*charges)
        self.terrain_mode(True)
        self.clock=2000
        self.set(0x4fc5b0,"II",0,self.clock)
        self.axes=[32768,32768,0]
        self.controls()
        self.sounds=[]
        self.channel=0
        self.bind_intersection()
        self.test_id=0
        # Intersct and HingeRot return through the same SCL stack hook.
        # Distinguish the angle result from an object hit.
        push=self.hooks[base+0x1220]
        def result():
            address=self.get(self.cpu.reg_read(UC_X86_REG_ESP),"I")[0]
            value=push()
            if address==base+0x42a2:self.turns.append(self.hits.pop())
            return value
        self.hooks[base+0x1220]=result
        self.set(0x50e8b0+4*35,"I",base+0x44a0)
        roads=[]
        scratch=0xa74000
        for n in range(self.get(base+0x1bc90,"I")[0]):
            road=self.call(base+0xbfe0,n,scratch)&65535
            if not road:break
            roads.append((road,self.get(scratch,"i")[0]))
        def segment(index,paths):
            road,mask=roads[index] if 0<=index<len(roads) else (0,0)
            self.set(paths,"i",mask)
            return road
        self.func(1058,2,segment,1)
        self.set(0x54f890,"H",1138)
        self.run(self.lookup[1138][6]+4)
        self.func(476,0,lambda:210)
        self.func(477,0,lambda:126)
        self.func(478,0,lambda:0)
        self.func(1040,0,lambda:0)
        self.func(1046,0,lambda:0)
        self.func(1026,2,lambda *_:None)
        bind(self)
        self.set(0x50e8b0+4*30,"I",base+0x16d0)
        self.set(0x50e8b0+4*26,"I",base+0x4250)
        self.set(*fields(self,913)[25],1)
        self.allowed[913]="master"
        self.set(counters+4,"i",350)
        self.call(0x4460a0,128)
        self.hooks[0x422130]=lambda:0
        self.cpu.hook_add(UC_HOOK_CODE,self.scheduler,begin=0x422130,end=0x422130)
        self.cpu.hook_add(UC_HOOK_CODE,self.draw,begin=0x424999,end=0x424999)

    def scheduler(self,cpu,addr,size,data):
        oid=self.get(0x54f890,"H")[0]
        if oid in self.allowed:
            self.called.append(self.name(oid))
            return
        self.callback(cpu,addr,size,data)

    def draw(self,cpu,addr,size,data):
        self.random.append([self.called[-1],cpu.reg_read(UC_X86_REG_EAX)])

    def step(self,i):
        self.hits.clear()
        self.sounds.clear()
        self.called=[]
        self.turns=[]
        self.random=[]
        self.events.clear()
        certain=[a for j,a in enumerate(self.pending) if i in (8+2*j,95+3*j,130+3*j)]
        self.clicks=set(certain)
        self.clock=2000+40*i
        spin(self)
        self.blast_sounds.clear()
        self.set(stack,"II",self.stop,self.lookup[0][0])
        self.cpu.reg_write(UC_X86_REG_ESP,stack)
        try:
            self.cpu.emu_start(0x421e20,self.stop,timeout=15000000)
            assert self.cpu.reg_read(UC_X86_REG_EIP)==self.stop
            assert self.get(0x59dc44,"h")[0]==0
        except Exception:
            oid=self.get(0x54f890,"H")[0]
            pos=self.get(0x59d970,"I")[0]-(self.lookup.get(oid,{}).get(6,0)+4)
            print("Frame",i,"at",self.name(oid),"byte",pos,"PC",hex(self.cpu.reg_read(UC_X86_REG_EIP)),"scripts",self.called,"status",self.get(0x59dc44,"8h"),flush=True)
            raise
        states=[]
        for root,outer,refs in self.tracked:
            pos=self.get(root[0]+38,"3i")
            size=self.get(root[0]+26,"3i")
            rot=self.get(root[3]+4,"3h") if 3 in root else (0,0,0)
            pivot=self.get(root[3]+18,"3i") if 3 in root else [v//2 for v in size]
            # Bounding boxes can resize as a helicopter's rotors turn.
            # The pivot in world coordinates is the stable motion origin.
            center=list(map(sum,zip(pos,pivot,*(self.get(p+38,"3i") for p in outer))))
            states.append([*center,*rot,*[self.get(*ref)[0] if ref else None for ref in refs]])
        debris=[[obj,start-2000,*flight] for obj,wrapped,start,*flight in fragments(self)]
        return [list(map(self.name,certain)),states,[[self.name(actor),self.name(other)] for actor,other in self.hits],self.sounds[:],self.random,self.events[:],[[self.name(obj),angle]for obj,angle in self.turns],debris,len(self.blast_sounds),self.called,self.get(counters+84,"8i")]


def picture(vm,renderer,key,i,index,target=None):
    # Evaluate the display list, projected vertices and both image buffers
    # without restarting any of the programs that constructed this pose.
    renderer.load_data(*vm.export_scene())
    if target:
        focus, distance=target
    elif index and vm.actors:
        actor=vm.actors[(index-1)%len(vm.actors)]
        focus=vm.lens(actor)[0]
        distance=[3400,5200,2250][index%3]
    else:
        focus=[2006019,0,2014019]
        distance=13200
    yaw=((i*151+index*4121+32768)%65536)-32768
    angles=[0,yaw,0,[4551,3256,1816,5600][index%4],0,0]
    renderer.positions=False
    w,h=244,182
    view=renderer.camera(w,h,focus,angles,True)
    eye=[n-round(distance*view[4*j+2])for j,n in enumerate(focus)]
    args=[w,h,eye,angles,[0,0,0]]
    return [key,args,*renderer.frame(*args),None,None,i]


def record(main,out,ticks=240,keys=()):
    from model_checks import Model
    renderer=Model()
    out.mkdir(exist_ok=True,parents=True)
    for key,labels in programmes():
        if keys and key not in keys:continue
        vm=Town(main)
        vm.prepare(key,labels)
        actors=list(map(vm.name,vm.actors))
        print(key,len(vm.allowed),"world scripts",actors,flush=True)
        frames=[]
        views=[]
        selected=[0,17,60,117,173,235] if actors else [60]
        targets={}
        if key=="world/world_001":
            # Two mine strikes, the airborne charge and the impact with
            # the cab before the central script advances its trajectory.
            for t in (71,72,84,105):
                targets[t]=([2006500,350,2009650],3100)
            for t in (181,182,183,191,203,226):
                targets[t]=([2004320,360,2013700],4200)
        for i in range(ticks):
            frame=vm.step(i)
            if not i:
                scripts=vm.called
                print("Order",scripts,flush=True)
            frames.append(frame)
            if i in selected or i in targets:views.append(picture(vm,renderer,key,i,len(views),targets.get(i)))
            if i and i%40==0:print(key,i,"ticks",flush=True)
        with compressed_reference(out/("live-"+key.split("/")[-1]+".json.gz")) as f:
            json.dump([actors,scripts,frames],f,separators=(",",":"))
        with compressed_reference(out/("driver-live-"+key.split("/")[-1]+".json.gz")) as f:
            json.dump(views,f,separators=(",",":"),allow_nan=False)
        print("Recorded",key,len(frames),"frames",len(views),"views",sum(len(row[4]) for row in frames),"draws",flush=True)


def fuses(main,out):
    # A random fuse and a ten-second fuse run while both trucks and the
    # foot traffic are still live. The timed button sends its marker only
    # when the hundredth tenth of a second elapses.
    key="world/world_001"
    vm=Town(main)
    vm.prepare(key,dict(programmes())[key])
    vm.pending=[]
    actors=list(map(vm.name,vm.actors))
    frames=[]
    for i in range(320):
        signal={1:(1,2),250:(3,1)}.get(i,(0,0))
        vm.set(markers+4,"bb",*signal)
        frame=vm.step(i)
        frames.append(frame)
        if i%40==0 or frame[5] or i in (1,249,250):print("Fuses",i,len(frame[7]),frame[5],frame[-1],flush=True)
    with compressed_reference(out/"live-fuses.json.gz") as f:
        json.dump([actors,frames[0][9],frames],f,separators=(",",":"))


def console_pose(vm):
    # 0040f343. The console has its own offsets in the rotating parent.
    vm.set(0x58bb16,"3i",*vm.get(vm.buffer(1),"3i"))
    vm.call(0x4469b0,0x58bb16,0x58bb1a,0x58bb1e,1024,0,0x58bb2e,0x58bb30,0x58bb32)
    return vm.get(0x58bb16,"3i"),[*vm.get(0x58bb2e,"3h"),*vm.get(vm.buffer(1)+12,"3h")]


def ride_picture(vm,renderer,key,label,tick):
    renderer.load_data(*vm.export_scene())
    eye,angles=console_pose(vm)
    args=[244,182,eye,angles,[0,0,0]]
    print("Console",label,tick,eye,angles,flush=True)
    return [key,args,*renderer.frame(*args),None,None,[label,tick]]


def tour(main,out,key,label,length=205,fixed=False,audio=False):
    from ride_camera import mount
    from sound_scene import SoundScene
    vm=Town(main)
    mixer=SoundScene(vm)if audio else None
    vm.prepare(key,dict(programmes())[key])
    if mixer:mixer.bind()
    oid=next(x for x in vm.actors if vm.name(x)==label)
    vm.pending=[]
    zero=vm.step(0)
    if mixer:mixer.frame()
    vm.head=next(vm.children(list(vm.children(oid))[3]))
    script,lens=mount(vm)
    vm.allowed[888]="cursor"
    vm.allowed[1024]="viewpoint"
    vm.set(*vm.prop(1024,"TYPE"),1)
    vm.set(0x54f890,"H",1024)
    vm.run(script)
    initial=lens()
    print("Attached",key,label,"to",vm.name(vm.head),initial,flush=True)
    refs=vm.actors.index(oid)
    trials=[]
    from model_checks import Model
    renderer=None if fixed or audio else Model()
    views=[]
    shots={1,32,54,55,59,68,77,86,89,90,117,151,152,176,201}
    if label==869:shots.update((197,198,199,209,226,274,295,296))
    for i in range(1,length+1):
        # Vdist reads the cached console position (0042B387), which
        # 0040F343 updates from the previous frame's viewpoint. Keep a
        # separate fixed-eye trial for the unrendered script sequence.
        if not fixed:
            _,angles=console_pose(vm)
            if mixer:vm.set(0x58bb34,"3h",*angles[3:])
        eye=vm.get(0x58bb16,"3i")
        vm.clock=2000+40*i
        if i in (3,87,97):
            vm.set(*vm.prop(1024,'USER-CONTROL'),int(i!=87))
        if i in (55,90,152):
            vm.set(*vm.prop(1024,'TYPE'),{55:0,90:2,152:1}[i])
        user=bool(vm.get(*vm.prop(1024,'USER-CONTROL'))[0])
        mode=vm.get(*vm.prop(1024,'TYPE'))[0]
        if i in (3,97):
            vm.set(*vm.prop(978,'Joystick'),1)
            vm.set(markers+15,"b",0)
        keys=[]
        vm.axes=[32768,32768,0]
        if 3<=i<64 or 72<=i<84:keys.append(104)
        if 15<=i<37 or 57<=i<76:keys.append(109)
        if 43<=i<56:keys.append(107)
        if i in (65,82,86,135,176):keys.append(57)
        if 97<=i<122:keys.append(112)
        if 108<=i<132:keys.append(107)
        if 138<=i<145:keys.append(72)
        if 145<=i<151:keys.extend([72,75])
        if i==153:keys.append(36)
        if 153<=i<169:vm.axes=[44000,2300,0]
        if 170<=i<186:vm.axes=[7000,41000,0]
        if 186<=i<191:keys.append(104)
        if 191<=i<200:vm.axes=[58000,32768,1]
        if 200<=i:vm.axes=[34000,1800,0]
        vm.send(keys)
        before=[*vm.get(counters+40,"3i"),*vm.get(markers+9,'b')]
        row=vm.step(i)
        if mixer:mixer.frame()
        held=[*vm.get(counters+40,"3i"),*vm.get(markers+9,'b'),*vm.get(markers+14,"2b"),*vm.get(*vm.prop(978,"Joystick"))]
        trials.append([[keys,vm.axes,user,mode],before,held,row[1][refs],lens(),row[2],row[4],row[5],row[1],row[3],row[7],eye,*vm.get(*vm.prop(1024,"ATTACHED"))])
        if i in shots and renderer:
            views.append(ride_picture(vm,renderer,key,label,i))
        if i in (1,8) or i%40==0:print("Ride",label,i,before,held,row[1][refs][:6],lens(),flush=True)
    if mixer:return mixer.save(out,label)
    if views:
        with compressed_reference(out/("driver-ride-"+str(label)+".json.gz")) as f:
            json.dump(views,f,separators=(",",":"),allow_nan=False)
    name=str(label)+("-fixed" if fixed else "")
    with compressed_reference(out/("live-ride-"+name+".json.gz")) as f:
        json.dump([key,label,initial,zero[1][refs],trials,list(map(vm.name,vm.actors))],f,separators=(",",":"))


if __name__=="__main__":
    main=vrt.read("analysis/game/content/world/creator.vrt")
    out=Path("analysis/cad")
    from ball_checks import record as navigation
    navigation(main,out)
    record(main,out)
    fuses(main,out)
    for key,label in [('start',2340),('start',1088),('world/world_003',1090),('world/world_001',3630),('start',869)]:
        for audio in (False,True):
            tour(main,out,key,label,305 if label==869 else 205,audio=audio)
    tour(main,out,"start",869,305,fixed=True)
