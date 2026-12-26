"""Drive clock inputs for repeated clicks on the parked street car.

Only time, the initial seed and the input actions are played back. Low
detail object handles are comparisons, never used to direct the click.
"""
from collections import defaultdict
import json
from pathlib import Path
from desktop_times import locate,pack


def read_sessions(name):
    folder=Path('analysis/windows/frames')/name
    recording=json.loads((folder/'timing.json').read_text())
    timeline=json.loads((folder.parent.parent/(name+'.json')).read_text())
    frames=recording['frames']
    calls=defaultdict(list)
    for stamp,rng,old,pc in recording['reads']:
        calls[stamp].append((rng,old,pc))
    vrbase=recording['viewer'][0][2]-recording['viewer'][0][1]
    last={stamp:raw for _,_,raw,stamp,*_ in recording['viewer']}
    changed={a for *_,a,b in recording['viewer'] if a}
    seed=recording["seed"][0][1]
    pos,group=locate(recording['spacing'])
    sites={(group[pc],x):pc for pc,x in pos.items()}

    def site(anchor,delta):
        return sites.get((group[anchor],pos[anchor]+delta))

    programs=json.loads(Path("analysis/scl/instructions.json").read_text())["programs"]
    code=next(v['code'] for k,v in programs.items() if k.startswith('060_'))
    base=code[818][0]
    # Find the start of the automatic delay in Minifigure_Drive.
    start,=[p for p in pos if all(site(p,code[i-1][0]-base) for i in (819,905,991,1418,2109,2121))]
    roles={site(start,byte-base):f'drive-0-{j+1}' for j,(byte,op,_) in enumerate(code) if op==157}
    roles.pop(None,None)
    starts=[i for i,f in enumerate(frames) if any(pc==start for _,_,pc in calls[f[1]])]
    stable=set.intersection(*({pc for _,_,pc in calls[f[1]]} for f in frames[starts[0]:starts[0]+3]))
    first=calls[frames[starts[0]][1]]
    # The only other Play scripts that read the timer on this street
    # are 1026 before the car and the Destructor Brick after it.
    others=[pc for _,_,pc in first if pc in stable and pc in changed and pc not in roles]
    palette,charge=others
    roles[palette]='time-0-278'
    roles[charge]='detonate-0-243'
    picks={stamp for _,stamp,part in recording['picks'] if part}
    sessions=[]
    for i in starts:
        rows=[]
        end=i
        while end+1<len(frames):
            f=frames[end]
            stamp=f[1]
            active=calls[stamp]
            if not any(p in roles and roles[p].startswith('drive')for _,_,p in active):break
            events=[]
            for k,(rng,old,pc) in enumerate(active):
                if pc not in roles:continue
                clock=active[k+1][1] if k+1<len(active) else last[stamp]
                events.append([roles[pc],clock-vrbase,rng])
            rows.append([f[11],frames[end+1][-1],events])
            end+=1
        held=[j-i for j in range(i,end) if frames[j][1] in picks]
        press=None
        if held:
            assert held==list(range(min(held),max(held)+1)),held
            t=frames[i+held[0]][0]/1000
            _,_,x,y=max(a for a in timeline['actions'] if a[1]=='jump' and a[0]<t+.18)
            press=[min(held),max(held)+1,x,y]
        session=pack(None if sessions else seed,rows,[])
        session["press"]=press
        sessions.append((session,i,end))
    return recording,sessions


def export(name,measure=False,images=None):
    assert name.startswith("ignition") and name[8:].isdigit()
    path=Path(__file__).with_name("desktop-times")/(name+".json")
    if not images and not measure:
        images=[r['pictures'] for r in json.loads(path.read_text())]
    d,sessions=read_sessions(name)
    frames=d["frames"]
    values=[]
    for n,(rec,i,end) in enumerate(sessions):
        centre=round(frames[i][0]/1000)
        rec["interval"]=[centre-1,centre+10]
        if measure:
            # An estimate only, before measuring which simulation tick
            # produced the visible screen. A paused guest can span seconds.
            count=14 if name=="ignition1" else 11
            rec["pictures"]=[[image,min(range(1,end-i),key=lambda j:abs(image*1000+60-frames[i+j][0]))]
                             for image in range(centre+1,centre+1+count)
                             if image*1000<frames[end][0]-200 and end-i>30]
        else:
            rec["pictures"]=images[n]
            assert all(0<=tick<len(rec['frames']) for _,tick in images[n])
        values.append(rec)
    if measure:path=Path("analysis")/(name+"-test.json")
    else:assert len(images)==len(sessions)
    path.write_text("[\n"+",\n".join(json.dumps(value,separators=(',',':')) for value in values)+"\n]\n")
    print(path,len(values),'runs,',sum(len(r['frames']) for r in values),'updates,',
          sum(len(r['pictures']) for r in values),'pictures')


if __name__=="__main__":
    import argparse
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('name')
    parser.add_argument('--measure',action='store_true')
    parser.add_argument('--pictures',type=json.loads)
    args=parser.parse_args()
    export(args.name,args.measure,args.pictures)
