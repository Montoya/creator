"""Pass original viewpoint script output through the viewer and GRMIX."""
import json
from pathlib import Path
from horizon_checks import console,state,base
from driver_sky import DriverHorizon,indices,use_indices
from projection_checks import fragment,UC_X86_REG_EBX
from scene_checks import Scene
from model_checks import packed

def record(out):
 src=json.loads((out/'lens-reference.json').read_text())
 r=DriverHorizon()
 renderer=Scene()
 use_indices(renderer)
 # The VRT console at offset 5A has no axes suppressed. Object 1024
 # owns the yaw. Its parent translates the 100 unit viewpoint cube.
 obj=state+0x6100
 rot=state+0x6200
 r.set(0x50d010,'H',0)
 r.set(0x50d01c,'H',0)
 r.set(0x53e2c0,'H',0)
 r.set(0x59dd80,'I',state+0x6400)
 r.set(state+0x6402,'H',1024)
 r.set(0x58bd40+2048,'h',3)
 r.set(0x563b40+4096,'I',state+0x6000)
 r.set(state+0x6000,'4I',obj,0,0,rot)
 r.set(obj+6,'H',1024)
 r.set(rot+18,'3i',50,50,50)
 results=[]
 for initial,size,trace in src:
  for kind,chain,pose in trace:
   w,h=[(476,355),(610,455),(117,115)][len(results)%3]
   r.set(state+0x3200,'2H',w,h)
   r.execute(0x40a650-base,console)
   r.set(console+0x5a,'B',0)
   r.cpu.mem_write(0x58bae0,bytes(r.cpu.mem_read(console,0x67)))
   r.set(obj+38,'3i',*pose[:3])
   r.set(rot+6,'h',pose[9])
   r.set(0x58bb22,'3i',*pose[3:6])
   r.set(0x58bb34,'3h',*pose[6:9])
   fragment(r,0x40f343,0x40f4a5,(UC_X86_REG_EBX,0))
   angles=r.get(0x58bb2e,'6h')
   eye=r.get(0x58bb16,'3i')
   matrix=renderer.camera(w,h,eye,angles)
   r.cpu.mem_write(0x4ebf20+56,bytes(88))
   spans=r.draw(w,h,*pose[6:9])
   edges=[list(r.get(0x4ebf20+8*j,'4h'))for j in range(7,18)]
   image=indices(renderer,w,h,spans)
   assert len(image)==w*h
   results.append([w,h,eye,angles,matrix,edges,packed(image)])
 # Tangents at the four viewport corners and adjacent orientations.
 r.set(0x50d010,'H',1)
 corners=[]
 for pitch,roll in [(-7040,7816),(-6760,21081),(-7040,-25002),(-6752,-11358)]:
  for delta in (-8,0,8):
   spans=r.draw(117,115,pitch+delta,0,roll)
   corners.append([[pitch+delta,0,roll],packed(indices(renderer,117,115,spans))])
 (out/'lens-corners.json').write_text(json.dumps(corners,separators=(',',':')))
 (out/'lens-display.json').write_text(json.dumps(results,separators=(',',':')))
 print(len(results),'mounted viewer and driver transforms',flush=True)
if __name__=='__main__':record(Path('analysis/cad'))
