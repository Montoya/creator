"""Read executed Build commands from a local Windows clock recording."""
from collections import Counter, defaultdict
import json
from pathlib import Path
from desktop_times import locate

def movement_site(reads,address,group,pos,tables):
    # Script 941 samples the clock after each MoveBy (1312), then
    # polls a second site (1318) on every viewer tick. Its first
    # delay is 250 ms. The last test and the next MoveBy execute
    # in the same frame. Only use recordings with a held direction.
    start,wait=tables["046"]
    times=defaultdict(list)
    for tick,_,_,pc in reads:
        times[pc].append(tick)
    found=[]
    for pc,moved in times.items():
        if len(moved)<2:continue
        test=address.get((group[pc],pos[pc]+wait-start))
        polls=times.get(test,[])
        if len(polls)<=len(moved) or polls[-1]<=moved[-1]:continue
        if not moved[0]<polls[0]<moved[1] or moved[1]-moved[0]<=250:continue
        if moved[1] not in polls:continue
        found.append(pc)
    assert len(found)==1,found
    return found[0]

def edit_trace(name):
    log=json.loads(Path(f"analysis/windows/frames/{name}/timing.json").read_text())
    pos,group=locate(log["spacing"])
    programs=json.loads(Path("analysis/scl/instructions.json").read_text())["programs"]
    tables={k[:3]:[pc for pc,op,*_ in p["code"] if op==157] for k,p in programs.items()}
    calls={pc for *_,pc,_ in log["viewer"] if pc}
    # Each command tests vrtime() against its previous deadline and
    # reads vrtime() again only when it sets a new deadline. Identify
    # both sites by the byte spacing in that particular SCL program.
    address={(group[i],p):i for i,p in pos.items()}
    actions={}
    if name in {"stepskeys","keymotion","keypaint","stepslift2","stepslift3","keychange"}:
        actions[movement_site(log["reads"],address,group,pos,tables)]="M"
    for code,key,i in (("C","005",0),("R","003",0),("H","031",0),
                       ("A","004",0),("D","004",2)):
        a,b=tables[key][i:i+2]
        # Copy and Delete run in the same Master Controller program.
        # Both sites can execute within one millisecond, especially
        # Copy's 1613 and 1699. Locate them relative to each other.
        starts=calls
        if key=="004":
            other=tables[key][2-i]
            starts=[x for x in calls if address.get((group[x],pos[x]+other-a)) in calls]
        pairs=[(x,y) for x in starts if (y:=address.get((group[x],pos[x]+b-a)))
               and (key=="004" or y in calls)]
        if key=="004" and not pairs:
            pairs=[(x,y) for x in calls for y in calls
                   if group[x]==group[y] and pos[y]-pos[x]==b-a]
        if not pairs:continue
        assert len(pairs)==1,(key,pairs)
        test,executed=pairs[0]
        actions[executed]=code
    # Consecutive clock reads can return the same millisecond. Use
    # the instruction observations to include those calls as well.
    return [(tick,actions[pc]) for tick,_,_,pc in log["reads"] if pc in actions]

# A and D are AddBrick (Copy) and Delete. H is one history
# operation. Undo and Redo share the same instructions in SCL 1038.
expected={
    "keyover": "D"+"C"*9+"RRCRRRRR"+"CCRRRRRCCC"+"R"*7+"H"*5,
    "keymodifier": "D"+"RC"*4+"H"*23,
    "keypriority2": "DAHADDHHHHH",
    "keypriority4": "DAHADHHHHH",
    "stepskeys": "M"*6+"H",  # F4 after returning to Build
    "keymotion": "DMMR"+"M"*6+"H"*20,
    "keypaint": "DCCMCMCC"+"H"*12+"MCMMMMHHH",
    "stepslift2": "M"*10+"H"*7,
    "stepslift3": "M"*10+"H"*7,
    "keychange": "DMMHHHMHHH"+"MMMHHHH"*2,
}

if __name__=="__main__":
    import sys
    for name in sys.argv[1:] or expected:
        trace=edit_trace(name)
        sequence="".join(op for _,op in trace)
        print(name,sequence,dict(Counter(sequence)))
        if name in expected:assert sequence==expected[name]
