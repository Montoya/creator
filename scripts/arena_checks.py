"""Exercise the original LEGOCAD against the world edges and the floor."""
import gc
import json
from pathlib import Path
import vrt
from fixtures import compressed_reference
from native_checks import base

def sample(main,world,key):
    vm=world(main)
    vm.load_world(vrt.read("analysis/game/content/"+key+".lca"),True)
    oid=next(vm.children(0))
    home=(2006400,0,2011200)
    vm.set(vm.lookup[oid][0]+38,"3i",*home)
    vm.cad(0x3610,40,32,16,821,1123)
    bodies=vm.get(base+0x1bc58,"I")[0]
    if not bodies or not vm.get(bodies+4*oid,"I")[0]:vm.cad(0x3a80,oid,0)
    edges=tuple(vm.get(*vm.prop(953,k))[0] for k in ("Minimum X","Minimum Z","Maximum X","Maximum Z"))
    vm.cad(0x42c0,*edges)
    vm.cad(0x3c30,oid,7)
    vm.cad(0x3d60)
    oid=vm.return_value
    assert oid,(key,oid)
    head=vm.lookup[oid][0]
    rows=[]
    for turn in range(4):
        if turn:vm.cad(0x3b90,oid,1)
        size=vm.get(head+26,"3i")
        pos=vm.get(head+38,"3i")
        def check(point):
            vm.set(head+38,"3i",*point)
            vm.cad(0x13840,oid)
            return vm.return_value
        cases=[]
        for side,(axis,edge)in enumerate(zip([0,2,0,2,1],(*edges,0))):
            offsets=(-1,0,1,-32,-96) if side==4 else (-80,-40,-8,-3,-1,0,1,3,8,40,80)
            for shift in offsets:
                point=list(home)
                point[axis]=edge+shift
                if side in (2,3):point[axis]-=size[axis]
                result=check(point)
                cases.append([side,shift,point,result])
        rows.append([size,cases])
        vm.set(head+38,"3i",*pos)
    return key,rows

def record(main,out,world):
    directory=Path("analysis/game/content")
    keys=[p.relative_to(directory).with_suffix("").as_posix() for p in sorted(directory.glob("*/*.lca"))
          if p.parent.name not in ("world","myworlds")]
    with compressed_reference(out/"arena.json.gz") as stream:
        for i,key in enumerate(keys):
            print("Arena",i,key,flush=True)
            stream.write(json.dumps(sample(main,world,key),separators=(",",":"))+"\n")
            if i%5==0:gc.collect();stream.flush()

if __name__=="__main__":
    from play_checks import Master
    import manipulate_checks,drag_checks,pin_checks
    main=vrt.read("analysis/game/content/world/creator.vrt")
    out=Path("analysis/cad")
    record(main,out,Master)
    manipulate_checks.record(main,out/"build-range",Master)
    drag_checks.record(main,out/"build-range")
    pin_checks.record(main,out/"build-range")
