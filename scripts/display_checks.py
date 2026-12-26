"""Full viewport comparisons of the original horizon and multi-object driver.
Use the supplied worlds before scripts run or any editor overlays are added.
"""
from pathlib import Path
import json
from model_checks import Model,base
from driver_sky import DriverHorizon as HorizonReference,render

def background(r,ref,w,h,pitch,yaw,roll):
 ref.cpu.mem_write(0x4ebf20+56,bytes(88))
 return render(r,w,h,ref.draw(w,h,pitch,yaw,roll))

def cases(mode=None):
 r=Model()
 if mode:mode(r)
 if r.stride==1:
  (Path('analysis/cad')/'driver-indexed-tables.json').write_text(json.dumps([r.desktop,r.ramps]))
  print('GRMIX 8-bit desktop and 8 texture ramps',flush=True)
 sky=HorizonReference()
 keys=['start']+['world/world_%03d'%i for i in range(10)]
 for i,key in enumerate(keys):
  r.load(key)
  dimensions=((475,354),(608,453)) if getattr(r,'six_green',False) else ((476,355),(610,455))
  for k,(w,h) in enumerate(dimensions):
   # Include the default view, raised and turned perspectives, distant
   # detail levels, clipped contours, water and transparent windscreens.
   d,yaw,pitch=[(10000,0,4551),(9400,-2943,7317),(27400,14952,5309),(5400,7308,9410)][(i+k)%4]
   angles=[0,yaw,0,pitch,0,0]
   r.positions=False
   view=r.camera(w,h,[2000000,512,2000000],angles,True)
   focus=[2006019,0,2014019]
   eye=[v-round(d*view[4*j+2])for j,v in enumerate(focus)]
   backdrop=background(r,sky,w,h,pitch,yaw,0)
   order,pixels,depth=r.frame(w,h,eye,angles,[0,0,0],backdrop)
   yield [key,w,h,eye,[pitch,yaw,0],pixels,depth,order]
  print('viewports',key,flush=True)

def record(out,name='screens',mode=None):
 out.mkdir(parents=True,exist_ok=True)
 rows=list(cases(mode))
 (out/('driver-'+name+'.json')).write_text(json.dumps([row[:-1]for row in rows],separators=(',',':')))
 commands=name if mode else 'screen'
 (out/('driver-'+commands+'-order.json')).write_text(json.dumps([row[-1]for row in rows],separators=(',',':')))
 print(len(rows),'native viewports,',sum(r[1]*r[2]for r in rows),'pixels',flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
