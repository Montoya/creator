"""Test the two opening cars exploding in successive frames. Execute the
supplied LEGOCAD routines with an isolated model and simulated timer.
These small starting poses exercise a turning car alongside flying parts.
"""
import json
from pathlib import Path
from play_checks import Master
from native_checks import base
from unicorn import UC_HOOK_CODE
import blast_checks as blast
import vrt

def run(main,angle,dx,ms):
    vm=Master(main)
    vm.cad(0x3610,40,32,16,821,1123)
    vm.cad(0x3720,1)
    blast.bind(vm)
    def place(driver,pos,yaw,pivot):
        parent=vm.get(vm.lookup[driver][0]+16,'I')[0]
        car=vm.lookup[vm.get(parent+6,'H')[0]]
        vm.set(car[0]+38,'3i',*pos)
        vm.set(car[3]+4,'3h',0,yaw,0)
        vm.set(car[3]+18,'3i',*pivot)
    place(869,(2005727,16,2018940),0,(240,504,275))
    place(2340,(2005287+dx,16,2019569),angle,(240,504,525))
    lists=[]
    def selection(cpu,addr,size,user):
        n=vm.get(base+0x1bc78,'I')[0]
        p=vm.get(base+0x1bc80,'I')[0]
        lists.append([hex(addr-base),list(vm.get(p,str(n*2)+'H')[::2])])
    for offset in (0x1a70,0x1b47,0x1bdd,0x1c3b):
        vm.cpu.hook_add(UC_HOOK_CODE,selection,begin=base+offset,end=base+offset)
    snapshots=[]
    def explode(source):
        lists.clear()
        center=vm.lens(source)[0]
        vm.cad(0x16d0,source,1100)
        shots=blast.fragments(vm)
        snapshots.append([center,lists.copy(),shots])
    explode(2380)
    vm.clock+=ms
    blast.spin(vm)
    vm.cad(0x16d0,0,0)
    vm.clock+=51
    explode(2383)
    print(angle,dx,ms,[(center,[f[0] for f in shots])for center,_,shots in snapshots],flush=True)
    return [angle,dx,ms,snapshots]

def record_drive(main,folder):
    """Run the two crashes again from startup. Use the same timer
    calls as the recording and let SS3D determine all motion."""
    import re
    from world_checks import Town,programmes
    from desktop_times import unpack
    from unicorn.x86_const import UC_X86_REG_ESP
    assert re.fullmatch(r'[a-z0-9_-]+',folder)
    dest=Path('analysis/cad')/(folder+'-drive.json')
    seed,frames=unpack(json.loads((Path('scripts/desktop-times')/(folder+'.json')).read_text()))
    vm=Town(main)
    vm.prepare('start',dict(programmes())['start'])
    vm.pending.clear()
    vm.set(0x58bb16,'3i',2006019,4226,2004956)
    vm.call(0x4460a0,seed)
    vm.set(0x4fc5b0,'II',1000,1000)
    actors=list(map(vm.name,vm.actors))
    results=[]
    def sample():
        nonlocal n
        me=vm.get(0x54f890,'H')[0]
        ptr=vm.lookup.get(me,{}).get(6,0)
        ip=vm.get(0x59d970,'I')[0]-ptr-4
        reads.append([me,ip if 0<=ip<20000 else None])
        n+=1
        if n>len(calls):return calls[-1][1]
        return calls[n-1][1]
    vm.hooks[0x4a3400]=sample
    def cad_time():
        # UpdateBlast omits the call with no active bodies. A launch
        # uses its own clock after all the new wrappers are prepared.
        if vm.get(vm.cpu.reg_read(UC_X86_REG_ESP),'I')[0]==base+0x23d8:
            return master or calls[0][1]
        return sample()
    vm.hooks[base+0x2380]=cad_time
    for i,(dt,expected,all_calls) in enumerate(frames):
        n=0
        master=next((val for key,val,_ in all_calls if key=='update'),None)
        calls=[row for row in all_calls if row[0]!='update' and not row[0].startswith('time-')]
        reads=[]
        vm.set(0x59d9a8,'I',dt)
        step=vm.step(i)
        actual=vm.get(0x504504,'H')[0]
        results.append([step[1],step[2],step[7],actual])
        if i==0 or i%100==0 or step[8] or n!=len(calls) or actual!=expected:
            print(folder,i,dt,n,len(calls),actual,expected,len(step[7]),flush=True)
        if n!=len(calls) or actual!=expected:
            print('calls',reads[:80],flush=True)
            print('expected',calls[:80],flush=True)
            raise ValueError(f'{folder} diverged at step {i}. Keeping previous reference.')
    dest.write_text(json.dumps([actors,results],separators=(',',':')))

if __name__=='__main__':
    main=vrt.read('analysis/game/content/world/creator.vrt')
    import sys
    if sys.argv[1:2]==['--drive']:
        for folder in sys.argv[2:]:record_drive(main,folder)
        sys.exit()
    cases=[(-9112,0,112),(0,0,112),(-9112,-800,112),(-9112,0,40),(-16384,-80,96),(-8192,120,200)]
    results=[run(main,*case)for case in cases]
    Path('analysis/cad/overlap-blasts.json').write_text(json.dumps(results,separators=(',',':')))
