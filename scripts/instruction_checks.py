"""Hold the two Steps buttons across the original waitf and marker cleanup."""
import json
import vrt
from mouse_checks import Controller
from scl_checks import counters,markers


def record(main,out):
    data=vrt.read(out/"placement/2.lca")
    traces=[]
    for total in (1,2,5,12):
        for key in (17,18):
            for count in (1,8,9,10,36,115):
                vm=Controller(main)
                vm.setup(data)
                start=1 if key==17 else total
                for i,value in ((25,3),(26,start),(27,total)):
                    vm.set(*vm.locals[i],value)
                vm.set(markers,"bb",key,3)
                vm.set(counters+4,"i",350)
                vm.set(0x54f890,"H",913)
                vm.x=vm.y=vm.modifier=0
                stages=[]
                sounds=[]
                vm.func(1043,1,lambda stage:stages.append(stage) or 0)
                vm.func(368,4,lambda *sound:sounds.append(sound) or 1)
                frames=[]
                for tick in range(count+10):
                    vm.buttons=int(tick<count)
                    vm.clock+=40
                    pc=vm.run(vm.program)
                    frames.append([pc,vm.get(markers,"b")[0],vm.get(*vm.locals[26])[0],
                                   stages[:],sounds[:],vm.events[:]])
                    stages.clear()
                    sounds.clear()
                    vm.events.clear()
                traces.append([key,start,total,count,frames])
    (out/"instruction-clock.json").write_text(json.dumps(traces,separators=(",",":")))
    print("Instruction holds",len(traces),sum(len(t[-1]) for t in traces),"frames",flush=True)
