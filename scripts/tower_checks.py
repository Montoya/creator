"""Trace camera selection with an animated mount in the original viewer.

Keep SCL 1024 and 1125 active alongside the whole tower scene, starting
in the free view. Only the two desk buttons and the console clock are
provided by the test. Use the same interpreter host as the driving tests.
"""
from pathlib import Path
import json
import vrt
from world_checks import Town, programmes
from scl_checks import markers


def record():
    key="world/world_005"
    vm=Town(vrt.read("analysis/game/content/world/creator.vrt"))
    vm.prepare(key,dict(programmes())[key])
    vm.pending=[]
    ids={old:new for new,old in vm.remap.items()}
    eye=ids.get(2700,2700)
    vm.allowed[1024]="viewpoint"
    vm.allowed[1125]="cameraList"
    camera=vm.lookup[1024]
    pos=vm.lookup[1023][0]+38
    vm.set(vm.buffer(1),"3i3h",50,50,50,4551,0,0)
    vm.set(pos,"3i",2005969,4176,2004906)
    vm.set(camera[3]+4,"3h",0,0,0)
    def read(index):
        return list(vm.get(vm.buffer(index),"3i3h"))
    def prop(oid,name):
        return vm.get(*vm.prop(oid,name))[0]
    sequence=[]
    for i in range(272):
        if i in (14,218):
            vm.set(*vm.prop(1125,"DISPLAY VIEWPOINTS"),1)
            vm.set(*vm.prop(1024,"TYPE"),1)
        if i==35:vm.set(markers+3,"b",2)
        if i==245:vm.set(markers+3,"b",1)
        if i in (97,154,196):
            vm.set(*vm.prop(1024,"TYPE"),{97:0,154:2,196:1}[i])
        vm.step(i)
        active=prop(1125,"DISPLAY VIEWPOINTS")
        attached=prop(1024,"ATTACHED")
        frame=[active,vm.name(attached) if attached>0 else attached,prop(1024,"TYPE"),
               vm.lens(eye),read(3),
               [*vm.get(pos,"3i"),*read(1),vm.get(camera[3]+6,"h")[0],vm.get(0x4b4120,"B")[0]]]
        if active==2:
            frame.append(read(2))
            if not sequence or sequence[-1][0]!=2:
                print("Standard preview",i,read(2),flush=True)
        sequence.append(frame)
    return sequence


if __name__=="__main__":
    data=record()
    previews=sum(frame[0]==2 for frame in data)
    mounted=sum(frame[1]>0 for frame in data)
    assert (len(data),previews,mounted)==(272,44,185)
    print(len(data),"camera steps,",previews,"paired monitors,",mounted,"attached views",flush=True)
    Path("analysis/cad/tower-camera.json").write_text(json.dumps(data,separators=(",",":"))+"\n")
