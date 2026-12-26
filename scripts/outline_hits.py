"""Probe the GRMIX picker on pixels near native LEGOCAD outlines."""
import json
import random
from pathlib import Path
import vrt
from native_checks import stack
from outline_checks import Selection, head

TRUCK = [1228,1246,1253,1265,1268,1275,1278,1281,1284,1287,1302,1305,2262,2266,2270,2280,2285,2287,2289,2291,2295]


def collect(game, points):
    listing = game.get(head+18,'I')[0]
    game.cpu.mem_write(stack-4096,bytes(4096))
    samples = []
    for x,y in points:
        game.set(head+0x500,'IhhH',listing,x,y,65535)
        p = game.execute(0x7200,head+0x500)
        oid,face = game.get(p,'HH')
        samples.append([x,y,oid,face])
    return samples


def sample(game, lines, rng):
    points = set()
    for _,_,parts in lines:
        for flag,x1,y1,z1,x2,y2,z2 in parts:
            for t in (0,.25,.5,.75,1):
                x,y = round(x1+(x2-x1)*t),round(y1+(y2-y1)*t)
                points.add((x,y))
                points.add((x+rng.randrange(-2,3),y+rng.randrange(-2,3)))
    return collect(game,sorted(rng.sample(sorted(points),min(len(points),125))))


def placed(folder):
    game = Selection()
    angles = [0,0,0,4551,0,0]
    eye = [2006019,4226,2004956]
    rows = []
    for key,x,z,click in [
        ('bricks/00020203_l300300',65,118,(197,288)),
        ('bricks/00020203_l300300',56,129,(159,257)),
        ('minifig/minifig_0',68,114,(210,294)),
    ]:
        size = game.load(key)
        pos = [2000000+x*80,0,2000000+z*80]
        game.boxes = {1:[*pos,*size]}
        game.eye = eye
        args = [475,354,eye,angles,pos]
        game.selected = []
        game.frame(*args)
        cx,cy = click
        pts = [click]+[(cx+i,cy+j) for i in range(-9,10) for j in range(-8,9)]
        hits = collect(game,pts)
        rows.append([key,args,hits])
        print(key,pos,len(hits),'placement samples',flush=True)
    (folder/'driver-placed-hits.json').write_text(json.dumps(rows,separators=(',',':')))


def record(folder):
    rng = random.Random(0x1000fc50)
    game = Selection()
    game.load("start")
    game.boxes_for(vrt.section(game.main,'WLD'))
    rows = []
    for i,(w,h,eye,angles,boxes,records,*_) in enumerate(json.loads((folder/'driver-outlines.json').read_bytes())):
        if records:
            ids = [1246] if len(boxes)==1 else TRUCK
            projected = game.selected_frame(w,h,eye,angles,ids)
            assert projected[5]==records
            hits = sample(game,records,rng)
        else:
            hits = []
        rows.append(hits)
        print(i,len(hits),'points',sum(not h[2] for h in hits),'anonymous',flush=True)
    placed(folder)
    (folder/'driver-outline-hits.json').write_text(json.dumps(rows,separators=(',',':')))


if __name__=='__main__':
    record(Path('analysis/cad'))
