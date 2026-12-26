"""Recover clock inputs to the opening world, car or runway from an optional
--desktop recording. Requires analysis/scl/instructions.json from the CD.
The exported data contains no object positions, angles or pixel colours.
"""
import argparse
import collections
import json
from pathlib import Path

def locate(spacing):
    """Recover distances within each block of script instructions."""
    edges=collections.defaultdict(list)
    for i,links in enumerate(spacing,1):
        for j,dx in links:
            edges[i].append((j,-dx))
            edges[j].append((i,dx))
    pos,group={},{}
    for i in range(1,len(spacing)+1):
        if i in pos:continue
        pos[i]=0
        todo=[i]
        while todo:
            k=todo.pop()
            group[k]=i
            for j,dd in edges[k]:
                if j in pos:
                    assert pos[j]==pos[k]+dd
                else:
                    pos[j]=pos[k]+dd
                    todo.append(j)
    return pos,group

def read_clocks(source,meta=None):
    d=json.loads(Path(source).read_text())
    seed=next(row[2] for row in d['checks'] if row[0]=='dice')
    starts=collections.defaultdict(list)
    for t,r,old,pc in d['reads']:starts[t].append((r,old,pc))
    vrbase=d['viewer'][0][2]-d['viewer'][0][1]
    last={t:raw for _,_,raw,t,*_ in d['viewer']}
    changed={a for *_,a,b in d['viewer'] if a}
    frame=d['frames']
    first=next(i for i,r in enumerate(frame) if r[1]==d['draws'][0][2])
    pos,group=locate(d['spacing'])
    address={(group[pc],x):pc for pc,x in pos.items()}
    def site(anchor,delta):
        return address.get((group[anchor],pos[anchor]+delta))
    # Program numbers come from the decompiler output. VM pc has
    # advanced once by the time the clock provider is called.
    programs=json.loads(Path('analysis/scl/instructions.json').read_text())['programs']
    prog={k[:3]:v['code'] for k,v in programs.items() if k[:3].isdigit()}
    roles={}
    def bind(name,key,anchors,pc):
        code=prog[key]
        for j,anchor in enumerate(anchors):
            for index,(byte,op,_) in enumerate(code):
                if op not in (157,1054):continue
                label=site(anchor,byte-code[pc-1][0])
                if not label:continue
                assert label not in roles
                roles[label]=f'{name}-{j}-{index+1}' if op==157 else 'blast'
    target=Path(source).parent.name.startswith('bullseye')
    if target or Path(source).parent.name in ('salvolo','salvohi','crosslo'):
        # No actors or lamps use the random stream before the first
        # launch. Find Play from 1026 reading 258 and 670 in one tick.
        active=collections.Counter(a for *_,a,b in d['viewer'] if a)
        if target:
            palette,=[a for a in active if site(a,-412) in active]
        else:
            (palette,_),(master,_)=active.most_common(2)
        onset=site(palette,-412)
        first=next(i for i,r in enumerate(frame) if {onset,palette}<={pc for _,_,pc in starts[r[1]]})
        if target:
            # 913 links the platform at the end of the world. Its
            # two hinge owners first call 1144 in the next traversal.
            setup=[pc for _,_,pc in starts[frame[first][1]]]
            # The renderer may log extra calls between the master
            # clock and palette startup at the larger display size.
            master=next(a for a in reversed(setup[:setup.index(onset)]) if a in changed)
            first+=1
            initial=collections.Counter(pc for _,_,pc in starts[frame[first][1]])
            repeat=prog['030'][290][0]-prog['030'][264][0]
            hinge,=[pc for pc,count in initial.items() if count==2
                    and initial[site(pc,repeat)]==1 and site(pc,repeat) in changed]
            bind('hinge','030',[hinge],265)
        if meta is not None:meta['startFrame']=first
        # Each catapult has a separate program address for the two
        # timer sites in its return spring. Object 975 supplies copies
        # of 042. Each one has four timers and its own Explode call.
        sites=dict.fromkeys(pc for row in frame[first:] for _,_,pc in starts[row[1]])
        def ranges(key,start,indices):
            code=prog[key]
            shifts=[code[i-1][0]-code[start-1][0] for i in indices]
            return [pc for pc in sites if all(site(pc,n) in sites for n in shifts)]
        shots=ranges('042',46,[91,116,128,424])
        # The projectile's timer at 128 can have an unrelated read
        # at the same spacing. Resolve the full flight program first.
        bind('projectile','042',shots,46)
        reads=d['reads']
        pairs=collections.Counter((a[-1],b[-1]) for a,b in zip(reads,reads[1:]) if a[0]==b[0])
        calls=collections.Counter(pc for t,_,_,pc in reads)
        # Opcode 82 at byte 828 of 042 is also 27 bytes before a
        # timed call. Its partner at 855 is the known explosion above.
        springs=[pc for pc in ranges('100',403,[424]) if pc not in roles and site(pc,27) not in roles
                 and pairs[pc,site(pc,27)]==calls[pc]
                 and (pc in changed or site(pc,27) in changed)]
        assert len(shots)==len(springs)==(1 if target else 2),(shots,springs)
        bind('catapult','100',springs,403)
        roles[palette]='time-0-278'
        roles[master]='update'
        requested={a for _,_,_,t,_,a,b in d['viewer'] if frame[first][1]<=t and a in sites}
        assert requested-{onset}<=set(roles),requested-{onset}-set(roles)
        return seed,clock_rows(d,frame,starts,roles,palette,first,last,vrbase,salvo=True)
    # On the single-car street the first observed random index can
    # follow the first ignition pass. Require the whole six-opcode
    # signature in that preceding frame before including it.
    # Aerials use separate vehicle programs. Their first six timer
    # reads identify the same ignition stage as the seated driver's.
    actor,program,ignition={
        'legacyroles':('drive1','235',[819,905,946,1367,2058,2070]),
        'radioroad':('radioDrive','089',[813,899,940,1361,2052,2064]),
        'radioflight':('radioFly','090',[810,896,937,1349,1381,1393])
    }.get(Path(source).parent.name,('drive','060',[819,905,991,1418,2109,2121]))
    imported=Path(source).parent.name=='neighbour1reload'
    if imported:
        # This visit saves an imported world before Play. Find both
        # chassis ignition sequences, excluding the earlier Build draw.
        def trucks(t):
            calls={pc for _,_,pc in starts[t]}
            code=prog["122"]
            return sum(all(site(pc,code[i-1][0]-code[844][0]) in calls
                           for i in [1111,1150,1318,1930,1942]) for pc in calls)==2
        first=next(i for i,r in enumerate(frame) if r[1] in {d["draws"][0][2],d["draws"][1][2]} and trucks(r[1]))
        assert frame[first][-1]==2
        if meta is not None:meta['buildDraws']=frame[first][-1]-1
    drive_code=prog[program]
    prior={pc for _,_,pc in starts[frame[first-1][1]]}
    if any(all(site(pc,drive_code[i-1][0]-drive_code[ignition[0]-1][0]) in prior for i in ignition) for pc in prior):
        first-=1
    initial=[pc for _,_,pc in starts[frame[first][1]]]
    stable=set(initial)
    for row in frame[first+1:first+5]:
        stable.intersection_update(pc for _,_,pc in starts[row[1]])
    def candidates(key,indices,begin=0,end=None):
        code=prog[key]
        base=code[indices[0]-1][0]
        assert all(code[i-1][1]==157 for i in indices)
        for j in range(begin,end or len(initial)):
            x=initial[j]
            at=j+1
            for n in indices[1:]:
                other=site(x,code[n-1][0]-base)
                try:at=initial.index(other,at,min(end or len(initial),at+85))+1
                except ValueError:break
            else:yield x
    legacy=Path(source).parent.name=='legacyroles'
    if legacy or Path(source).parent.name.startswith('neighbour'):
        from desktop_samples import sample_sites
        index='roles' if legacy else int(Path(source).parent.name[9])
        palette=sample_sites(index,initial,prior,stable,changed,roles,site,candidates,bind,imported)
        if meta is not None:meta['startFrame']=first
        missing={pc for _,_,_,t,_,pc,_ in d['viewer'] if t>=frame[first][1] and pc and pc not in roles}
        assert not missing,missing
        return seed,clock_rows(d,frame,starts,roles,palette,first,last,vrbase)
    # Repeated calls disambiguate the individual instances of an
    # otherwise identical script, even when the tick counter stood still.
    drives=list(candidates(program,ignition))
    planes=list(candidates('061',[809,895,936,1348,1380,1392]))
    if actor=='radioFly':
        # The pilot program uses the same six spacings, 13 bytes
        # later. It must resolve to the very same aircraft.
        assert planes==drives
        planes=[]
    if actor!='drive':
        assert len(drives)==1 and not planes
    street=len(drives)==1 and not planes
    cabin=len(drives)==1 and bool(planes)
    town=len(drives)==3
    if not street:plane,=planes
    if cabin:
        walker,=[x for x in candidates('059',[396,685,697]) if x not in stable and x in changed]
    pre={pc for _,_,pc in starts[frame[first-1][1]]}
    if pre:
        palette,=[x for x in initial if x in stable and site(x,-412) in pre]
    else:
        # The guest can first identify the clock during the initial
        # Play pass. Require the opening world's three ignitions and
        # the full sequence preceding 1026. The distances between
        # these SCL sites are independent of relocation. The third
        # is the Explode(0,0) update inside 913.
        assert len(drives)==3
        palette,=[x for i,x in enumerate(initial) if i>=4 and x in stable
                  and initial[i-4:i-1]==[site(x,n) for n in (-43333,-42982,-35385)]]
    if street:
        lamps=[]
    elif town:
        lamps=[x for x in candidates('063',[199,221,254]) if initial.count(x)==1 and (initial.index(x)<initial.index(drives[0]) or initial.index(x)>initial.index(drives[2]))]
        assert (len(lamps),len(drives))==(9,3)
        start=initial.index(lamps[5])+1
        end=initial.index(palette)
        dish,=candidates('073',[16,28,40],start,end)
        beams=[x for x in candidates('070',[80,121],initial.index(dish),end)
               if site(x,55) in stable]
        assert len(beams)==2
        aerial,=[x for x in candidates('067',[21,32],initial.index(site(beams[1],55))+1,end)
                if site(x,13) in stable and x not in stable]
        # The third ignition can also contain reads 47 and 68 bytes
        # apart, the same offsets as the rotor startup. Search after
        # the last clock read in that confirmed ignition sequence.
        last_clock=site(drives[2],drive_code[ignition[-1]-1][0]-drive_code[ignition[0]-1][0])
        start=initial.index(last_clock,initial.index(drives[2]))+1
        finish=initial.index(lamps[6])
        rotor,=candidates('066',[47,69,86],start,finish)
        # The four hinges read their setup clock only on startup. A
        # repeating clock in the driving loop can have the same spacing.
        hinge,={x for x in candidates('030',[265,383],start,finish)
                if initial.count(x)==4 and x not in stable}
    else:
        # Both saved worlds with a helicopter put its two hinges
        # ahead of the three side lamps and the flight script.
        lamps=[x for x in candidates('063',[199,221,254]) if initial.count(x)==1]
        assert len(lamps)==3
        end=initial.index(lamps[0])
        rotor,=candidates('066',[47,69,86],0,end)
        hinge,={x for x in candidates('030',[265,383],0,end)
                if initial.count(x)==4 and x not in stable}
    bind('lamp','063',lamps,199)
    if cabin:bind('walk','059',[walker],396)
    bind(actor,program,drives,ignition[0])
    if not street:
        bind('fly','061',[plane],809)
        bind('066','066',[rotor],47)
        bind('hinge','030',[hinge],265)
    if town:
        bind('073','073',[dish],16)
        bind('070','070',[beams[0]],80)
        bind('071','071',[beams[1]],80)
        bind('067','067',[aerial],21)
        # 913 calls Explode(0,0) at byte 8190 just before 1026 updates
        # the palette. Two copies of 2377 are mounted on moving vehicles.
        before=initial[initial.index(site(aerial,13))+1:initial.index(palette)]
        if pre:
            master=[x for x in before if x in pre and x in stable][-1]
        else:
            master=site(palette,-35385)
            assert master in before and master in stable
        roles[master]='update'
    bind('time','022',[palette],278)
    if drives and actor!='radioFly':
        charges=[x for x in initial if x in stable and x in changed and x not in roles]
        assert len(charges)==len(drives),charges
        bind('detonate','087',charges,243)
    # 1125 samples the clock only while the monitor panel is open.
    # Use the distances to the following setcons, setvp and camera
    # instructions. When the guest relocates scripts, these stay fixed.
    for pc in changed-set(roles):
        if all(site(pc,d) for d in (-83,328,336,447,992)):
            bind('cameraList','034',[pc],715)
        # 888:01007 and 01065 time the return to neutral steering.
        if site(pc,58) in changed:
            bind('cursor','055',[pc],714)
        # During a Home press, SCL 936 reads the clock to start its
        # zoom at byte 1702 and again in the three easing expressions.
        if pc not in roles and site(pc,17) in changed and site(pc,33) and site(pc,69):
            bind('navigation','044',[pc],859)
    return seed,clock_rows(d,frame,starts,roles,palette,first,last,vrbase,street=street)

def clock_rows(d,frame,starts,roles,palette,first,last,vrbase,street=False,salvo=False):
    # The monotonic timer is called just *before* storing the new
    # reading. The next opcode sees this reading, even if it is equal
    # to the previous one. At frame end use the last observed change.
    # A recording can finish between monitor passes. We need the
    # next script's entry, which still holds the last rendered eye.
    last_script=max(i for i,r in enumerate(frame) if r[1] in starts)
    stop=last_script if d.get("eyes") else len(frame)-1
    rows=[]
    for i,r in enumerate(frame[first:stop],first):
        t=r[1]
        calls=starts[t]
        # Each of the five secondary monitors causes a render-only
        # pass. Only passes with scripts advance the game.
        if not calls:continue
        if not any(pc==palette for _,_,pc in calls):break
        series=[]
        for j,(rng,old,pc) in enumerate(calls):
            if pc not in roles:continue
            now=calls[j+1][1] if j+1<len(calls) else last[t]
            series.append([roles[pc],now-vrbase,rng])
        if not any(k=='update'for k,_,_ in series):
            # With an empty flight list LEGOCAD skips the timer
            # entirely (100023CD). No launch can use this placeholder.
            series.append(['update',None,None])
        end=frame[i+1][-1]
        if salvo and end<0:
            # The interpreter still has its startup index until the
            # first projectile draws its three angular velocities.
            assert r[1]<d['draws'][0][2]
            end=1
        if end<0:
            # The index was recognised during the next frame, before
            # the first recorded draw in that pass. The palette has
            # not consumed a random number. Keep that observation as
            # the end check and baseline for the next deltas.
            assert i==first and street and frame[i+1][1]==d["draws"][0][2]
            end=d["draws"][0][1]
        rows.append([r[11],end,series])
    return rows

def pack(seed,rows,pictures):
    # Per frame store a dictionary key for the call order, the time
    # at its first call, and subsequent changes in milliseconds. Keep
    # the generator index as an assertion, never as a seed after startup.
    names={}
    sequences={}
    frames=[]
    previous=1
    for dt,end,events in rows:
        keys=[]
        readings=[]
        current=None
        for i,(name,ms,state) in enumerate(events):
            if ms is None:continue
            k=names.setdefault(name,len(names))
            cursor=-1 if state<0 else (state-previous)%55
            if ms!=current:
                if current is None:readings.append(ms)
                else:readings.extend((len(keys),ms-current))
                current=ms
            keys.append(k*56+cursor+1)
        sid=sequences.setdefault(tuple(keys),len(sequences))
        frames.append([dt,end,sid,*readings])
        previous=end
    return dict(seed=seed,pictures=pictures,names=list(names),orders=list(sequences),frames=frames)

def unpack(test):
    rows=[]
    previous=1
    for dt,end,sid,ms,*changes in test['frames']:
        events=[]
        changes=dict(zip(changes[::2],changes[1::2]))
        for i,key in enumerate(test['orders'][sid]):
            ms+=changes.get(i,0)
            name=test['names'][key//56]
            offset=key%56-1
            events.append([name,ms,-1 if offset<0 else (previous+offset)%55])
        rows.append([dt,end,events])
        previous=end
    return test['seed'],rows

def save(folder,pictures,audio_delay=None,steps=None):
    meta={}
    seed,rows=read_clocks(Path('analysis/windows/frames')/folder/'timing.json',meta)
    if steps is not None:
        assert 0<steps<=len(rows)
        print(f"Using the first {steps} of {len(rows)} recorded steps")
        rows=rows[:steps]
    data=pack(seed,rows,pictures)
    plain=[[dt,end,[event for event in events if event[1] is not None]]for dt,end,events in rows]
    assert unpack(data)==(seed,plain)
    root=Path('scripts/desktop-times')
    root.mkdir(exist_ok=True)
    # One frame per line for quick inspection and useful diffs.
    def js(obj):return json.dumps(obj,separators=(',',':'))
    path=root/(folder+'.json')
    with path.open('w') as f:
        f.write('{\n')
        for k in ['seed','pictures','names']:
            f.write(' "'+k+'":'+js(data[k])+',\n')
        for key,val in meta.items():f.write(' "'+key+'":'+js(val)+',\n')
        if audio_delay is not None:
            f.write(' "audioDelay":'+js(audio_delay)+',\n')
        if steps is not None:
            f.write(' "captureSteps":'+js(steps)+',\n')
        for k in ['orders','frames']:
            f.write(' "'+k+'":[\n  '+',\n  '.join(map(js,data[k]))+'\n ]')
            if k=='orders':f.write(',\n')
        f.write('\n}\n')
    print(path,len(rows),'steps,',len(pictures),'views,',path.stat().st_size,'bytes')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('run')
    parser.add_argument('--audio-delay',type=int,choices=range(31),metavar='MS',
                        help='Estimated audio device delay for the whole recording, between 0 and 30 ms')
    parser.add_argument('--steps',type=int,help='Keep the first N completed steps in a recording interrupted by a guest stall')
    parser.add_argument('--pictures',help='JSON rows of [step, screenshot] with optional gauge sample step and cockpit timer count')
    args=parser.parse_args()
    assert args.run.isalnum()
    saved=Path('scripts/desktop-times')/(args.run+'.json')
    prior=json.loads(saved.read_text()) if saved.exists() else {}
    pictures=json.loads(args.pictures) if args.pictures else prior.get('pictures',[])
    delay=args.audio_delay if args.audio_delay is not None else prior.get('audioDelay')
    steps=args.steps if args.steps is not None else prior.get('captureSteps')
    save(args.run,pictures,delay,steps)
