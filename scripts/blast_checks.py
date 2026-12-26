"""Trace LEGOCAD's Explode against complete Play hierarchies, with the
viewer's own transforms and a deterministic MSVCRT stream.
"""
import json
import vrt
from native_checks import base
from unicorn import UC_HOOK_CODE
from scl_checks import timer
from unicorn.x86_const import UC_X86_REG_ECX,UC_X86_REG_EAX,UC_X86_REG_EIP

def bind(vm):
    # The standard WLD view stores inside? and vcontrol side by side.
    # 10001C36 excludes the current control object from Select.
    w=vrt.section(vm.main,'WLD')
    assert w[332:336]==bytes.fromhex('00 04 ff 03')
    vm.cpu.mem_write(timer+102,w[332:336])
    vm.clock=2000
    vm.blast_sounds=[]
    vm.draws=[]
    vm.cad_seed=1
    def rand():
        vm.cad_seed=(vm.cad_seed*214013+0x269ec3)&0xffffffff
        n=vm.cad_seed>>16&32767
        vm.draws.append(n)
        return n
    def sound():
        vm.blast_sounds.append([vm.arg(i) for i in range(4)])
        return 0
    vm.set(base+0x1a090,'I',base+0x1080)
    vm.intercept(base+0x1080,rand)
    vm.intercept(base+0x2380,lambda:vm.clock)
    if hasattr(vm,'bind_flight_sound'):
        vm.bind_flight_sound()
    else:
        # The isolated physics trials leave the loop and pitch callbacks
        # idle. flight_checks.py also runs them, including the three draws
        # from MSVCRT.rand after each update with active fragments.
        vm.intercept(base+0x1740,sound)
        vm.intercept(base+0x1830,lambda:0)
    vm.cad(0x16d0,1126,-1)

def fragments(vm):
    ptr,count=vm.get(base+0x1bbe4,'II')
    data=[]
    for i in range(count):
        oid,wrap,start,*flight=vm.get(ptr+32*i,'HH7i')
        attrs=vm.lookup[wrap]
        spin=vm.get(attrs[5]+4,'3h')if 5 in attrs else [0,0,0]
        size=vm.get(attrs[0]+26,'3i')
        p=vm.get(attrs[0]+38,'3i')
        data.append([vm.name(oid),wrap!=oid,start,flight[:3],flight[3:],size,p,spin])
    return data

def active(vm):
    ptr,count=vm.get(base+0x1bbe4,'II')
    return [vm.get(ptr+32*i+2,'H')[0]for i in range(count)]

def spin(vm):
    # The viewer advances attribute 3 by the signed rates in attribute
    # 5 once before each scene traversal. Execute its three additions.
    for oid in active(vm):
        rot=vm.lookup[oid].get(3)
        rate=vm.lookup[oid].get(5)
        if not rot or not rate:continue
        vm.set(0x4ec088,'II',rot,rate)
        vm.cpu.reg_write(UC_X86_REG_ECX,rate)
        vm.cpu.reg_write(UC_X86_REG_EAX,rot)
        vm.cpu.emu_start(0x41f222,0x41f250,count=16)
        assert vm.cpu.reg_read(UC_X86_REG_EIP)==0x41f250

def render(vm,renderer,focus,index,step,frames,only=None):
    only=only or active(vm)
    renderer.load_data(*vm.export_scene(set(only)))
    ids=[vm.name(i)for i in vm.children(0)if i in only]
    assert len(ids)==len(only),(len(ids),len(only))
    angles=[0,(step*533+4500+32768)%65536-32768,0,3650,0,0]
    renderer.positions=False
    w,h=224,167
    view=renderer.camera(w,h,focus,angles,True)
    distance=470 if len(ids)==1 else 1350 if len(ids)<10 else 3100
    eye=[v-round(distance*view[4*j+2])for j,v in enumerate(focus)]
    args=[w,h,eye,angles,[0,0,0]]
    frames.append([index,step,ids,args,*renderer.frame(*args)])

def record(main,out,world):
    from model_checks import Model
    renderer=Model()
    runs=[]
    frames=[]
    cases=[('start',i,1100)for i in [2377,2380,2383]]
    cases.extend(('world/world_001',i,1100)for i in (1511,3394,3583,2473,2506,2621,2730,3124,3127,3130,3133,3216,3293,3296,3299,3302,3305,3308,3385,3388,3391))
    cases.extend([('start',2377,0),('start',2380,0),('start',2383,6000),('world/world_001',3394,6000),('start',2380,22000)])
    for key,source,radius in cases:
        vm=world(main)
        if key!='start':
            vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
        vm.cad(0x3610,40,32,16,821,1123)
        vm.cad(0x3720,1)
        bind(vm)
        actual=next((new for new,old in vm.remap.items()if old==source),source)
        selections=[]
        def selection(cpu,addr,size,user):
            n=vm.get(base+0x1bc78,'I')[0]
            p=vm.get(base+0x1bc80,'I')[0]
            selected=[vm.name(o)for o in vm.get(p,str(n*2)+'H')[::2]]
            selections.append([hex(addr-base),selected])
        for offset in (0x1a70,0x1b47,0x1bdd,0x1c3b):
            vm.cpu.hook_add(UC_HOOK_CODE,selection,begin=base+offset,end=base+offset)
        vm.cad(0x16d0,actual,radius)
        trace=fragments(vm)
        print('Blast',key,source,len(trace),len(vm.draws),radius,flush=True)
        flights=[]
        if source in (2377,2380,1511,3394) and radius!=0:
            for i in range(1,321):
                vm.clock=2000+40*i
                if i<=75:spin(vm)
                vm.cad(0x16d0,0,0)
                if i in (1,4,9,17,25,49,75) and active(vm):
                    focus=vm.lens(active(vm)[min(i%4,len(active(vm))-1)])[0]
                    render(vm,renderer,focus,len(runs),i,frames)
                if i%8==1 or i<8:flights.append([i,fragments(vm)])
                if not vm.get(base+0x1bbe8,'I')[0]:
                    flights.append([i,[]])
                    break
            assert not flights[-1][1]
        runs.append([key,source,radius,trace,vm.blast_sounds,selections,flights])
    (out/'driver-blasts.json').write_text(json.dumps(frames,separators=(',',':')))
    (out/'blast-reference.json').write_text(json.dumps(runs,separators=(',',':')))
