"""Run the navigation controls from VB5 through SS3DLEGO.EXE."""
from scl_checks import Interpreter,markers,cfg,timer
from navigation_checks import Console
from unicorn.x86_const import UC_X86_REG_EIP
import vrt,struct,json


def configure(vm):
    vm.world()
    vm.load(1024)
    vm.func(149,1,lambda v:vm.set(0x4b4120,'B',v))
    vm.func(1025,1,lambda obj:0)
    vm.set(0x50d020,'H',0)
    vm.set(0x50d010,'H',0)
    vm.set(0x59dd80,'I',vm.lookup[0][17]+6)
    cfg_data=vrt.section(vm.main,"CFG")
    vm.profiles=[]
    p=256
    while p+4<=len(cfg_data):
        tag,n=struct.unpack_from("<HH",cfg_data,p)
        if tag==65535:break
        if tag==15:vm.profiles.append(cfg+p+4)
        p+=n
    vm.set(0x54f890,'h',1024)
    vm.set(0x4b4120,'B',39)
    vm.set(vm.fields[4][1],'h',-1)
    vm.set(0x58bb34,'3h',4551,0,0)
    vm.set(vm.lookup[1024][3]+4,'3h',0,0,0)
    vm.set(vm.lookup[1023][0]+38,'3i',2005950,4750,2005150)
    vm.set(0x58bb22,'3i',50,50,50)


def move(vm,values):
    message=timer+0x6000
    vm.set(0x50d08c,'I',vm.profiles[vm.get(0x4b4120,'B')[0]])
    vm.set(0x50d074,'3H',0,0,0)
    vm.set(message,'III6h',6,0,message+12,*values)
    vm.call(0x4898c0,0,message)
    vm.call(0x47f470,0)
    for oid in (1023,1024):vm.call(0x41ed10,vm.lookup[oid][0],1)


def pose(vm):
    return [*vm.get(vm.lookup[1023][0]+38,'3i'),*vm.get(0x58bb22,'3i'),*vm.get(0x58bb34,'3h'),vm.get(vm.lookup[1024][3]+6,'h')[0],vm.get(0x4b4120,'B')[0]]


def record(main,out):
    from fixtures import compressed_reference
    import random
    rng=random.Random(0x47f470)
    panel=Console()
    result=[]
    for width in (800,1024):
        centre=39 if width==800 else 50
        for attached in (False,True):
            vm=Interpreter(main)
            configure(vm)
            if attached:
                vm.set(markers+1,'b',1)
                vm.set(*vm.prop(1024,'ATTACHED'),2)
                vm.set(*vm.prop(1024,'TYPE'),1)
                head=vm.obj(2,[2005000,460,2014090],[92,54,30],[1799,-3136,0],[46,27,15])
                vm.set(head+16,'I',0)
            vm.run()
            initial=pose(vm)
            trace=[]
            for mode in (1,2,3):
                button=2 if mode==2 else 1
                down,motion,up=(0x5d77b0,0x5d7960,0x5d7eb0) if mode==3 else (0x5d5860,0x5d65e0,0x5d6120)
                panel.reset(width)
                panel.mouse(down,button,centre,34)
                for setting in range(101):
                    panel.speed(setting)
                    if setting%13==0:
                        x,y=rng.choice(((0,-75),(0,75),(-75,-75),(75,75),(0,0)))
                    else:
                        x,y=rng.randint(-67,67),rng.randint(-67,67)
                    panel.mouse(motion,button,centre+x,34+y)
                    raw=panel.values()
                    for repeat in range(3):
                        kind=[1,0,2,0,1,2][len(trace)//19%6] if attached else 0
                        if attached:vm.set(*vm.prop(1024,'TYPE'),kind)
                        vm.clock+=40
                        move(vm,raw)
                        before=pose(vm)
                        vm.set(0x54f890,'h',1024)
                        vm.run()
                        trace.append([[mode,setting,x,y],raw,kind,before,pose(vm)])
                panel.mouse(up,button,centre+x,34+y)
            result.append([width,attached,initial,trace])
            print("Navigation",width,attached,len(trace),trace[0],trace[-1],flush=True)
    with compressed_reference(out/"navigation-live.json.gz")as f:
        json.dump(result,f,separators=(",",":"))
