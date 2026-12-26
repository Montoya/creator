"""Measure the Play picker at screen pixels around real model silhouettes."""
from pathlib import Path
import json,random,struct
from model_checks import Model,head,surface
from native_checks import stack

def cases():
 rng=random.Random(0x1000ca10)
 r=Model()
 for key in ['bricks/00020403_l300100','action/001_aerial','action/010_mug','action/110_radar','action/040_ladder','action/500_010101_flatlamp','transport/18020202_wheel2type3','minifig/minifig_16','models/6324-trike and minifig','bricks/16020417_chain','action/400_020203_l254000_3']:
  size=r.load(key)
  for k,(yaw,pitch) in enumerate([(0,0),(7500,5300),(-18255,6420)]):
   w,h=117,91
   eye=[2000000,512,2000000]
   angles=[0,yaw,0,pitch,0,0]
   r.positions=False
   view=r.camera(w,h,eye,angles,True)
   d=max(280,round(max(size)*[2,1.55,2.2][k]))
   pos=[v+round(d*view[4*j+2])-size[j]//2 for j,v in enumerate(eye)]
   args=[w,h,eye,angles,pos]
   display,_,_=r.frame(*args)
   raw=r.cpu.mem_read(surface,w*h*4)
   values=list(n[0]&0xffffff for n in struct.iter_unpack('<I',raw))
   visible=[i for i,v in enumerate(values) if v!=0x1a415d]
   edges=[i for i in visible if w<=i<w*(h-1)and any(values[i]!=values[i+j]for j in (-w,w,-1,1))]
   points=set()
   for group,n in [(visible,38),(edges,60)]:
    for i in rng.sample(group,min(n,len(group))):
     x,y=i%w,i//w
     points.add((x,y))
     if group is edges:points.add((x+rng.randint(-2,2),y+rng.randint(-2,2)))
   for j in range(16):points.add((rng.randint(0,w-1),rng.randint(0,h-1)))
   listing=r.get(head+18,'I')[0]
   # The original horizontal edge path can consume scratch space before
   # writing it. Start a new click sequence on a clean stack, retaining
   # its previous values across all the clicks on the same display list.
   r.cpu.mem_write(stack-4096,bytes(4096))
   samples=[]
   for x,y in sorted(points):
    r.set(head+0x500,'IhhH',listing,x,y,65535)
    p=r.execute(0x7200,head+0x500)
    oid,face=r.get(p,'HH')
    samples.append([x,y,oid,face])
   yield [key,args,samples]

def record(folder):
 rows=list(cases())
 folder.mkdir(parents=True,exist_ok=True)
 (folder/'play-hits.json').write_text(json.dumps(rows,separators=(',',':'),allow_nan=False))
 print(len(rows),'Play cameras,',sum(len(r[2])for r in rows),'screen picks',flush=True)
if __name__=='__main__':record(Path('analysis/cad'))
