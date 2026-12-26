"""Export button actions and the clock readings at SS3D's zoom and
pan instructions. The camera state and screen stay in the guest files.
"""
import argparse
import collections
import json
from pathlib import Path
from desktop_times import locate

def panel_clocks(name):
    """Read just clock arguments for SCL 936's Target and Home loops."""
    root=Path('analysis/windows/frames')/('lamp-'+name)
    setup=json.loads((root/'ready.json').read_bytes())
    data=json.loads((root/'timing.json').read_bytes())
    def when(t):
        return t*1000+next((shift for s,shift in reversed(setup['sync']) if s<=t),setup['shift'])
    assert data['frames'][-1][0]>=when(256)
    pos,group=locate(data['spacing'])
    anchor=next(row[5] for row in data['viewer'] if when(116)<=row[0]<when(120) and row[5])
    base=pos[anchor]-1699
    codes={pc:loc-base for pc,loc in pos.items() if group[pc]==group[anchor]}
    source=json.loads(Path('analysis/scl/instructions.json').read_bytes())['programs']
    body=next(v['code'] for k,v in source.items() if k.startswith('044_'))
    clock={k for k,op,_ in body if op==157 and 1699<=k<=1768}
    assert {1699,1716,1732,1768}<=clock.intersection(codes.values())
    calls=collections.defaultdict(list)
    for tick,_,raw,pc in data['reads']:
        calls[tick].append((codes.get(pc),raw))
    latest={tick:last for _,_,last,tick,*_ in data['viewer']}
    timing={}
    for i in range(7):
        for t in (109+23*i,116+23*i):
            # At 1024 the clock was located during the first pick.
            # Leave that pick on the regular clock if the recorder
            # could not see its initial call. Still verify both poses.
            if t==109 and data['viewer'][0][0]>=when(109) and not data['viewer'][0][5]:continue
            steps=[]
            # A frame may start before a press but reach the clock
            # instruction after it. Use the guest time of the call.
            ticks=dict.fromkeys(r[3] for r in data['viewer'] if when(t-.2)<=r[0]<when(t+4))
            for tick in ticks:
                seq=calls[tick]
                events=[]
                for j,(k,_) in enumerate(seq):
                    if k in clock:
                        events.append((k,seq[j+1][1] if j+1<len(seq) else latest[tick]))
                if not events:continue
                if not steps:
                    assert events[0][0]==1699,(t,events)
                    start=events[0][1]
                steps.append([v-start for _,v in events])
                if events[-1][0]==1716:break
            assert steps and len(steps[-1])==1 and steps[-1][0]>=1000,(name,t,steps)
            timing[t]=steps
    return timing

def inputs(name):
    root=Path("analysis/windows")
    plan=json.loads((root/(name+".json")).read_bytes())
    d=json.loads((root/"frames"/name/"timing.json").read_bytes())
    actions=[a for a in plan['actions'] if a[0]>=100]
    w=plan['width']
    def centre(x,y):
        return [round(x*w/800),round(y*w/800)]
    # Find the call at 01699 from Home, and verify the rest of the
    # loop against the spacing recovered independently from the VRT.
    calls=collections.defaultdict(list)
    for tick,_,raw,pc in d['reads']:
        calls[tick].append((pc,raw))
    pos,group=locate(d['spacing'])
    def changed(t):
        return [r for r in d['viewer'] if t*1000<=r[0]<(t+5)*1000]
    first=next(a[0] for a in actions if a[1]=='click' and a[2:4]==centre(734,421))
    anchor=next(r[5] for r in changed(first) if r[5])
    code=next(v['code'] for k,v in json.loads(Path('analysis/scl/instructions.json').read_bytes())['programs'].items() if k.startswith('044_'))
    base=pos[anchor]-1699
    offsets={p:pos[p]-base for p in pos if group[p]==group[anchor]}
    positions={k for k,op,_ in code if op==157}
    assert {1699,1716,1732,1768}<=positions.intersection(offsets.values())
    seen={tick:last for _,_,last,tick,*_ in d['viewer']}
    timing={}
    for t,op,*args in actions:
        if op not in ('click','down'):continue
        if op=='click' and args[:2] in (centre(658,446),centre(423,439)):continue
        zoom=op=='down' or args[:2]==centre(734,421)
        # SS3D samples vrtime before the store. The following opcode
        # sees the new time, even on two reads of the same millisecond.
        steps=[]
        for tick in dict.fromkeys(r[3] for r in changed(t)):
            series=calls[tick]
            data=[]
            for i,(pc,_) in enumerate(series):
                k=offsets.get(pc)
                if k in positions:
                    raw=series[i+1][1] if i+1<len(series) else seen[tick]
                    data.append([k,raw])
            if not data:continue
            if not steps:
                assert data[0][0]==(1699 if zoom else 2203),(name,t,data)
                start=data[0][1]
            steps.append([r-start for _,r in data])
            # A short move/zoom reads a 50 ms head start, then enters
            # its 500 ms repeat delay. Only the first pass moves it.
            if not zoom or data[-1][0]==1716:break
        assert steps and (not zoom or steps[-1][0]>=1000),(name,t,steps)
        timing[str(t)]=steps
    return {'actions':actions,'timing':timing}

def shots(name):
    if name=='targetbuttons':
        for i,label in enumerate(['examine','zoom','move','clockwise']):
            t=102+26*i
            yield label,range(t+10,t+15)
            yield label+'-home',range(t+20,t+25)
        for i,label in enumerate(['hold-left','hold-right']):
            t=206+28*i
            yield label,range(t+7,t+12)
            yield label+'-released',range(t+14,t+18)
            yield label+'-home',range(t+22,t+26)
    else:
        for i,label in enumerate(['first-exit','never-inside','sky','second-pick','left-edge','right-edge']):
            t=51+11*i
            yield label,range(t+5,t+7)
            yield label+'-home',range(t+9,t+11)

def compare(name,frames):
    # Keep every capture in the stable interval for each action,
    # regardless of which 100 ms phase the Windows form displayed.
    from desktop_pixels import sample
    import zlib
    width=1024 if name.endswith('1024') else 800
    folder=Path(frames)/name
    poses=json.loads((folder/'eyes.json').read_bytes())
    hits={}
    for key,indices in shots(name):
        choices={}
        for suffix in ('','-flash'):
            variant=key+suffix
            if variant in poses:
                rgb=sample(folder/(variant+'.png'),width,variant)
                assert rgb not in choices,(name,key,'identical lamp phases')
                choices[rgb]=variant
        assert key in poses
        for n in indices:
            src=Path('analysis/windows/frames')/name/f'{n:03}.png'
            image=sample(src,width,key)
            assert image in choices,(folder,key,src)
            hits[n]=(choices[image],f'{zlib.crc32(image):08x}')
    return hits

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('runs',nargs='*',default=['targetbuttons','targetedge800','targetedge1024'])
    p.add_argument('--write',action='store_true')
    p.add_argument('--frames',type=Path,help='also compare all settled Windows frames')
    p.add_argument('--panel',choices=['targetsettle800','targetsettle1024'])
    args=p.parse_args()
    if args.panel:
        print(json.dumps(panel_clocks(args.panel)))
        return
    for name in args.runs:
        path=Path(__file__).with_name('desktop-times')/(name+'.json')
        data=inputs(name)
        if args.write:path.write_text(json.dumps(data,separators=(',',':'))+'\n')
        assert data==json.loads(path.read_bytes()),name
        count=sum(len(r) for steps in data['timing'].values() for r in steps)
        print(name,len(data['actions']),'pointer actions and',count,'clock readings')
        if args.frames:
            hits=compare(name,args.frames)
            print(name,len(hits),'complete screens in both phases of the Target light')

if __name__=='__main__':main()
