"""Check the actual Windows Target light against its two bitmaps."""
import argparse
import base64
import json
from pathlib import Path
from statistics import median
import zlib
import numpy as np
from PIL import Image

labels=['zoom in','right','left','zoom out','up','down','Examine','Home','outside',
        'zoom without entering','pan without entering','hold left','scenery','hold right']

def folder(run):
    return Path("analysis/windows/frames")/("lamp-"+run)

def offset(run):
    ready=folder(run)/"ready.json"
    return json.loads(ready.read_bytes())["shift"] if ready.exists() else 0

def measure(run):
    path=folder(run)/"target.json"
    data=json.loads(path.read_bytes())
    width=data["width"]
    table={}
    overlays={}
    controls=json.loads(Path('public/art/timers.json').read_bytes())['controls'][str(width)]['frmViz']
    x,y,w,h=controls['Pic_Centre']
    assert (x+(273 if width==800 else 350),y,w,h)==tuple(data['rect'])
    mask=np.uint8([248,252,248] if data['depth']==16 else [255,255,255])
    def pixels(key):
        with Image.open(f"public/art/BUT_{width}_{key}.png") as img:
            return np.asarray(img.convert('RGB'))&mask
    for light in ("ON","OFF"):
        raw=pixels('TARGET-'+light)
        assert raw.shape==(h,w,3)
        table[zlib.crc32(raw)]=light
        # During a VB repaint the upper and left pan buttons can
        # briefly cover the old Target picture. Derive the intersecting
        # pixels from the original bitmap extents and form coordinates.
        for name,key in (('Pan(0)','MOVEUP'),('Pan(2)','MOVELEFT')):
            a,b,dx,dy=controls[name]
            image=pixels(key+'-OFF')
            assert image.shape==(dy,dx,3)
            x0,x1=max(x,a),min(x+w,a+dx)
            y0,y1=max(y,b),min(y+h,b+dy)
            assert x0<x1 and y0<y1
            raw[y0-y:y1-y,x0-x:x1-x]=image[y0-b:y1-b,x0-a:x1-a]
        overlays[zlib.crc32(raw)]=(light,raw)
    rows=[]
    frames=data["frames"]
    crops={f['frame']:f for f in data.get('transients',[])}
    for i,(t,crc) in enumerate(frames):
        if crc not in table:
            if not rows:continue
            assert crc in overlays and i+1<len(frames),(run,t,crc)
            light,expected=overlays[crc]
            end,next_crc=frames[i+1]
            assert light==rows[-1][1] and 0<end-t<=40 and next_crc in table and table[next_crc]!=light,(run,t,crc,end,next_crc)
            method='fingerprint'
            if i in crops:
                rgba=base64.b64decode(crops[i]['rgba'],validate=True)
                observed=np.frombuffer(rgba,np.uint8).reshape(h,w,4)[:,:,:3]&mask
                assert np.array_equal(observed,expected),(run,t)
                method='RGB bytes'
            print(run,'intermediate pan repaint at',t,'ms,',method,'matched, duration',end-t,'ms')
            continue
        rows.append((t,table[crc]))
    assert rows and rows[0][1]=='ON'
    return rows

def check(name):
    rows=measure(name)
    shift=offset(name)
    transitions=0
    gaps=[]
    for i,label in enumerate(labels):
        extra=12000 if name=='targetpress1024s' and i==13 else 0
        start=(101+i*16)*1000+shift+extra
        seq=[(t-start,v)for t,v in rows if start<=t<start+16000]
        lit=i<6 or i>=9
        before=[t for t,_ in seq if 1000<t<3400]
        after=[t for t,_ in seq if 5400<t<7800]
        assert len(before)>=12 and ((len(after)>=12) if lit else (not after)),(name,label,seq[:1],seq[-1:])
        assert seq[-1][1]=='ON'
        assert (seq[-1][0]<5300 if not lit else 7700<seq[-1][0]<9050 if i>=11 else 9900<seq[-1][0]<12100),(name,label,seq[-1])
        assert all(a!=b for (_,a),(_,b) in zip(seq,seq[1:]))
        transitions+=len(seq)
        for segment in (before,after):
            gaps.extend(b-a for a,b in zip(segment,segment[1:]))
    nominal=json.loads(Path('public/art/timers.json').read_bytes())['TARGET']['ms']
    assert abs(median(gaps)-nominal)<12
    print(name,transitions,'verified transitions,',len(gaps),'timed intervals, median',median(gaps),'ms, VB',nominal,'ms')
    return transitions

def steady(name):
    rows=measure(name)[1:]
    shift=offset(name)
    assert len(rows)>=1800 and 100000<rows[0][0]-shift<101500
    assert all(a!=b for (_,a),(_,b) in zip(rows,rows[1:]))
    assert rows[-1][1]=='ON' and 331400<rows[-1][0]-shift<332900
    gaps=[b-a for (a,_),(b,_) in zip(rows,rows[1:])]
    nominal=json.loads(Path('public/art/timers.json').read_bytes())['TARGET']['ms']
    assert abs(median(gaps)-nominal)<12
    print(name,len(rows),'verified changes during a stationary test, median',median(gaps),'ms')
    return len(rows)


def settled(name):
    rows=measure(name)
    setup=json.loads((folder(name)/'ready.json').read_bytes())
    def when(t):
        return t*1000+next((s for tt,s in reversed(setup['sync']) if tt<=t),setup['shift'])
    assert len(setup['sync'])==42
    total=0
    for i in range(7):
        t=100+i*23
        seq=[(a,v)for a,v in rows if when(t)<=a<when(t+23)]
        assert len(seq)>=30 and seq[-1][1]=='ON',(name,i,seq[-1:])
        assert -300<seq[-1][0]-when(t+5)<650,(name,i,seq[-1])
        assert all(a!=b for (_,a),(_,b) in zip(seq,seq[1:]))
        total+=len(seq)
    assert total==len(rows)-1
    print(name,total,'verified transitions in 7 trips with a preview and final camera check')
    return total


def outside(name):
    rows=measure(name)
    shift=offset(name)
    for i in range(7):
        start=(100+i*25)*1000+shift
        seq=[(t-start,v)for t,v in rows if start<=t<start+25000]
        assert len(seq)>=30 and 4800<seq[-1][0]<5600 and seq[-1][1]=='ON',(name,i,seq[-2:])
        assert all(a!=b for (_,a),(_,b) in zip(seq,seq[1:]))
    print(name,len(rows)-1,'verified transitions in 7 trips outside the viewer')
    return len(rows)-1

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('runs',nargs='*',default=[
        'targetpress800r','targetpress1024s','targetoutsideb','targetsettle800',
        'targetsettle1024','targetsteady800','targetsteady1024'])
    tests=[('targetsteady',steady),('targetsettle',settled),('targetoutside',outside)]
    total=0
    for name in parser.parse_args().runs:
        test=next((test for prefix,test in tests if name.startswith(prefix)),check)
        total+=test(name)
    print(total,'Target transitions passed')
