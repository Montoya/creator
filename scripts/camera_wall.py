"""Run Navigation Control and Viewpoint in the viewer's actual order.

Use the CD interpreter, a saved door and brick, and LEGOCAD's Intersct.
The input is a starting eye followed by (button, hold duration) pairs.
The world and scripts remain loaded through all commands in a sequence.
"""
from pathlib import Path
import json
import math

import vrt
from play_checks import Master
from scl_checks import markers, timer, program


def field(vm, code, index):
    return code + 4 + vm.get(code + 5 + 3*index, 'H')[0]


def trial(main, model, eye, angles, distance, actions, play):
    vm = Master(main)
    vm.load_world(model)
    vm.cad(0x3610, 40, 32, 16, 821, 1123)
    if play:
        vm.cad(0x3720, 1)
    # Mouse3D uses the isolated script area for its output arguments.
    vm.load(936)
    vm.hit = False
    vm.channel = 0
    vm.set(0x4fc5b0, 'II', 0, 2000)
    vm.controls()
    vm.bind_intersection()
    vm.set(*vm.prop(1024, 'COLLIDING'), int(play))
    vm.set(markers + 1, 'b', int(play))
    vm.set(vm.buffer(1), '3i3h', 50, 50, 50, angles[0], 0, 0)
    vm.set(0x58bb22, '3i', 50, 50, 50)
    vm.set(0x58bb34, 'h', angles[0])
    pos = vm.lookup[1023][0] + 38
    yaw = vm.lookup[1024][3] + 6
    pitch = vm.buffer(1) + 12
    nav = program
    view = vm.lookup[1024][6] + 4
    at = [v-50 for v in eye]
    a,b = (val*math.pi/32768 for val in angles)
    focus = [round(v+distance*d) for v,d in zip(eye, (
        math.sin(b)*math.cos(a), -math.sin(a), math.cos(b)*math.cos(a)))]
    vm.set(pos, '3i', *at)
    vm.set(yaw, 'h', angles[1])
    for i,v in enumerate(at, 22):
        vm.set(field(vm,nav,i), 'i', v)
    for i,v in enumerate(focus, 3):
        vm.set(field(vm,nav,i), 'i', v)
    vm.set(field(vm,nav,25)+2, '3i', *focus)
    vm.set(field(vm,nav,12), 'i', distance)
    for n in (26,28,39,41):
        vm.set(field(vm,nav,n), 'f', (angles[0] if n==26 else angles[1]%65536)*360/65536)
    vm.set(field(vm,view,6)+2, '3i', *at)
    vm.set(field(vm,view,18)+2, '2f', *(v*360/65536 for v in angles))
    vm.target = [0, 2006080, 0, 2012100]
    frames = []
    for button,held in actions:
        vm.set(markers+6, 'b', button)
        for tick in range(180):
            vm.hits.clear()
            vm.clock += 40
            vm.set(timer+204, 'h', int(tick < held))
            vm.set(0x54f890, 'h', 936)
            wait = vm.run(nav)
            request = list(vm.get(pos, '3i'))
            vm.set(0x54f890, 'h', 1024)
            assert not vm.run(view)
            assert not vm.hits or len(vm.hits)==1 and vm.hits[0][0]==1023
            actual = [*vm.get(pos,'3i'), vm.get(pitch,'h')[0], vm.get(yaw,'h')[0]]
            frames.append([bool(wait), *actual, vm.hits[0][1] if vm.hits else None,
                           request if request!=actual[:3] else None])
            if not wait:
                break
        assert not wait, (button, held)
        # An idle pass lets 936 observe a position rejected by 1024 on
        # the last tick. Do this before the next button writes marker 6.
        vm.set(timer+204, 'h', 0)
        vm.clock += 40
        vm.set(0x54f890, 'h', 936)
        assert not vm.run(nav)
        vm.set(0x54f890, 'h', 1024)
        assert not vm.run(view)
    return [[eye, angles, distance, actions, play, vm.target[1:]], frames]


def record(out):
    main = vrt.read('analysis/game/content/world/creator.vrt')
    model = vrt.read(out/'obstructions/1.lca')
    paths = [
        ([2006080,105,2011540], [0,0], 1500, [[3,65],[2,57]]),
        ([2006080,105,2011540], [0,0], 1500, [[3,32],[7,22],[6,41],[3,25]]),
        ([2005980,190,2012080], [0,0], 960, [[7,62],[6,89]]),
        ([2006650,100,2012070], [0,-16384], 1500, [[3,66],[2,60]]),
        ([2006030,200,2012540], [0,-32768], 1200, [[3,64],[4,16],[5,20]]),
        ([2006010,64,2011500], [0,0], 640, [[8,42],[9,42],[8,8]]),
        ([2006080,40,2011720], [0,0], 520, [[8,16],[10,1],[11,1]]),
        ([2006080,105,2011540], [0,0], 1500, [[3,46],[10,1],[11,1]]),
    ]
    rows = [trial(main,model,*path,play) for play in (False,True) for path in paths]
    (out/'camera-wall.json').write_text(json.dumps(rows,separators=(',',':')))
    print('Camera paths',len(rows),'steps',sum(len(a) for _,a in rows),'positions reset',
          sum(frame[-1] is not None for _,a in rows for frame in a))


if __name__=='__main__':
    record(Path('analysis/cad'))
