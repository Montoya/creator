"""Measure command timing in the supplied SS3D controller and its callees."""
import json
import random
from pathlib import Path

import vrt
from mouse_checks import Controller
from scl_checks import counters,markers
from road_checks import fields,read


def record(folder):
    main=vrt.read('analysis/game/content/world/creator.vrt')
    data=vrt.read(folder/'placement/2.lca')
    # A bounded time source and isolated CAD results leave each brick in
    # place while the original scripts accept or reject each new marker.
    keys=[1,2,8,9,21,22]
    rng=random.Random(0x913)
    paths=[]
    for key in keys:
        paths.append([(key,40)]*40)
        paths.append([(key,40),(key,349),(key,1),(key,1),(key,348),(key,1),(key,1),(key,1)])
    for pair in [(8,9),(9,8),(21,22),(22,21),(1,2),(2,1)]:
        paths.append([(v,40)for _ in range(19)for v in pair])
        paths.append([(v,dt)for v,dt in zip(pair*4,(40,120,230,1,349,1,350,1))])
    paths.append([(rng.choice(keys),rng.choice([0,5,40,120,280,349,350,351,700,701]))for _ in range(300)])
    output=[]
    for path in paths:
        vm=Controller(main)
        vm.setup(data)
        vm.set(counters+4,'i',350)
        vm.set(0x4fc5b0,'II',1000,2000)
        vm.set(0x4b4130,'h',256)
        vm.func(1262,2,lambda *_:None)
        vm.func(1036,0,lambda:0,1)
        vm.func(1053,1,lambda n:0)
        vm.func(1031,2,lambda *_:1)
        vm.func(1032,2,lambda _,col:0 if col<0 else col)
        vm.func(1037,4,lambda *_:0)
        vm.func(1025,1,lambda *_:0)
        vm.func(1035,1,lambda *_:0)
        vm.buttons=vm.modifier=vm.x=vm.y=0
        select=fields(vm,889)[0]
        timers=[fields(vm,k)[i]for k,i in [(911,6),(918,7),(913,34),(1038,7)]]
        events=[]
        for command,dt in path:
            vm.clock+=dt
            vm.set(*select,4097 if command in (1,2)else 0)
            vm.set(markers,'b',command)
            vm.set(0x54f890,'H',913)
            before=read(vm,timers)
            vm.sounds=[]
            assert not vm.run(vm.program)
            after=read(vm,timers)
            events.append([command,dt,int(before!=after),after])
        output.append(events)
    (folder/'commands.json').write_text(json.dumps(output,separators=(',',':')))
    print('Master Controller',len(paths),'command sequences',sum(map(len,paths)),'inputs',flush=True)


if __name__=='__main__':
    record(Path('analysis/cad'))
