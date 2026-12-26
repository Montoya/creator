"""Measure held Build keys using SCL 941 and the original selection in LEGOCAD."""
import json
from pathlib import Path

import vrt
from native_checks import base
from road_checks import fields
from scl_checks import markers,counters


def sample(main, world, key, turn):
    data=vrt.read("analysis/game/content/"+key+".lca")
    vm=world(main)
    vm.load_world(data,True)
    oid=next(vm.children(0))
    position=vm.lookup[oid][0]+38
    vm.set(position,"3i",2000320,0,2000400)
    vm.cad(0x3610,40,32,16,821,1123)
    bodies=vm.get(base+0x1bc58,"I")[0]
    if not bodies or not vm.get(bodies+4*oid,"I")[0]:vm.cad(0x3a80,oid,0)
    vm.cad(0x42c0,*(vm.get(*vm.prop(953,k))[0] for k in ("Minimum X","Minimum Z","Maximum X","Maximum Z")))
    vm.cad(0x3c30,oid,7)
    vm.cad(0x3d60)
    assert vm.return_value,(key,oid)
    oid=vm.return_value
    position=vm.lookup[oid][0]+38
    if turn:vm.cad(0x3b90,oid,turn)
    start=vm.get(position,"3i")
    vm.controls()
    vm.bind_intersection()
    vm.test_id=0
    for code,offset in [(1035,0x3d20),(1037,0xd5c0),(1045,0x3d90)]:
        vm.set(0x50e8b0+4*(code-1024),"I",base+offset)
    vm.func(1026,2,lambda *_:None)
    vm.func(1053,1,lambda *_:0)
    vm.set(markers+1,"b",0)
    vm.set(counters+4,"i",40)
    vm.set(*fields(vm,889)[0],oid)
    vm.set(*fields(vm,913)[21],0)
    vm.set(0x4fc5b0,"II",0,2000)
    vm.clock=2000
    vm.channel=0
    vm.sounds=[]
    program=vm.lookup[941][6]+4
    vm.set(0x54f890,"H",941)
    runs=[]
    for arrow in (5,1,2,3,4,6,7,8,9,10):
        for yaw in (0,-8192,16384):
            vm.set(vm.lookup[1024][3]+6,"h",yaw)
            frames=[]
            for tick in range(20):
                vm.clock+=40
                vm.set(markers+11,"b",arrow if tick<=10 else 0)
                vm.run(program)
                frames.append(vm.get(position,"3i"))
            runs.append([arrow,yaw,frames])
    return [key,turn,start,runs]


def record(main,out,world):
    keys=["bricks/00020403_l300100","bricks/01010103_l300500","bricks/13010418_doorlefttb",
          "action/040_ladder","action/010_mug","minifig/minifig_0","action/110_radar"]
    keys+=["scenery/"+p.stem for p in sorted(Path("analysis/game/content/scenery").glob("*.lca"))]
    cases=[]
    for key in keys:
        for turn in range(4):
            cases.append(sample(main,world,key,turn))
        print("Movement",key,len(cases),flush=True)
    (out/"command-reference.json").write_text(json.dumps(cases,separators=(",",":")))
