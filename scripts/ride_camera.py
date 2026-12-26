"""Capture a moving lens from the game's original nested script calls.

Run 1024 explicitly at the start of the frame and leave the subsequent
face -> Viewpoint callback entirely to the SS3D interpreter.
"""
import json
import vrt


def mount(vm):
    vm.mounted=True
    cam=vm.lookup[1024]
    pos=vm.lookup[1023][0]+38
    script=cam[6]+4
    assert vm.get(script,'B')[0]==15
    local=script+4+vm.get(script+4+3*4+1,'H')[0]
    vm.set(local,'h',-1)
    vm.set(cam[3]+4,'3h',0,0,0)
    vm.set(pos,'3i',2005950,4750,2005150)
    vm.set(vm.buffer(1),'3i3h',50,50,50,4551,0,0)
    vm.set(*vm.prop(1024,'ATTACHED'),vm.head)
    def lens():
        return [*vm.get(pos,'3i'),*vm.get(vm.buffer(1),'3i3h'),vm.get(cam[3]+6,'h')[0],vm.get(0x4b4120,'B')[0]]
    return script,lens


def record(main,out,world):
    routes=[]
    for key,driver,kind in [('start',2340,'drive'),('start',1088,'fly'),('world/world_003',1090,'walk'),('start',2266,'drive'),('start',869,'drive')]:
        vm=world(main)
        if key!='start':
            vm.load_world(vrt.read('analysis/game/content/'+key+'.lca'))
        vm.cad(0x3610,40,32,16,821,1123)
        vm.cad(0x3720,1)
        if key=='start':
            vm.turn(1168,vm.get(*vm.prop(1168,'LastRot'))[0])
        else:
            colours={oid:(c>>3)-2 for oid,parent,c,*_ in vm.records()}
            vm.func(1032,2,lambda oid,request:colours.get(vm.name(oid),-1))
            vm.run()
        actual=next((new for new,old in vm.remap.items()if old==driver),driver)
        vm.begin_motion(actual,walk=kind=='walk',pilot=kind=='fly')
        vm.tick(0,False,False,0,0,0,0,False)
        script,lens=mount(vm)
        samples=[]
        for i in range(201):
            mode=1 if i<31 or 90<=i<136 else 0 if i<58 or 136<=i<164 else 2
            user=i>0 and i not in range(89,106)
            vm.clock=2000+40*i
            vm.set(*vm.prop(1024,'TYPE'),mode)
            vm.set(*vm.prop(1024,'USER-CONTROL'),int(user))
            vm.set(0x54f890,'H',1024)
            vm.run(script)
            before=lens()
            drive=94 if 0<i<76 or 118<i<159 else -72 if 161<i<183 else 0
            turn=20 if 14<i<61 else -15 if 125<i<170 else 0
            pitch=(18 if i<46 else -10 if i<78 else 0)if kind=='fly' else 0
            cmd=[40*i,user,False,drive,turn,i in (77,160,185),pitch,False]
            vm.hits.clear()
            if i:
                vm.tick(*cmd)
            body=vm.lookup[vm.root]
            pose=[*vm.get(body[0]+38,'3i'),*vm.get(body[3]+4,'3h')]
            samples.append([mode,cmd,before,pose,vm.lens(vm.head),lens()])
        print('Mounted camera',key,driver,kind,len(samples),sum(s[2]!=s[-1] for s in samples),'resampled frames',flush=True)
        routes.append([key,driver,samples])
        (out/'ride-camera.json').write_text(json.dumps(routes,separators=(',',':')))
