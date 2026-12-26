"""Record Mouse3D and projected surface arithmetic in isolation.

The inputs are synthetic screen rectangles, camera poses and construction
boxes. The probe routines only see ordinary numbers and the mapped
x86 test arena. No display subsystem or Windows host is required.
"""
import json
import random
from pathlib import Path
from native_checks import Reference,base,arena,item,rotation
from unicorn import UC_PROT_READ,UC_PROT_EXEC,UC_PROT_WRITE
from engine import root
import pefile
import vrt
from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_ESI,UC_X86_REG_EIP

state=arena+0x20000
console=state+0x1000
output=state+0x2000
variables=[output,output+4,output+8]
walls=(1987850,2024150,1995850,2032150)

class PointerReference(Reference):
 def __init__(self):
  super().__init__()
  self.set(base+0x3d1f0,'I',state)
  self.set(state+0x194,'I',console)
  self.set(item+0x10,'I',state+0x3000)
  self.props={0:item}
  # The callbacks at CAD 11B0 and 11E0 are part of the viewer. Map the
  # original PE at its preferred address and bind those two maths calls.
  viewer=pefile.PE(str(root/'ss3dlego.exe'))
  address=viewer.OPTIONAL_HEADER.ImageBase
  section=next(s for s in viewer.sections if s.Name.startswith(b'.text'))
  self.cpu.mem_map(address,(viewer.OPTIONAL_HEADER.SizeOfImage+4095)&~4095,UC_PROT_READ|UC_PROT_WRITE)
  self.cpu.mem_write(address,bytes(viewer.get_memory_mapped_image()))
  self.cpu.mem_protect(address+section.VirtualAddress,(section.Misc_VirtualSize+4095)&~4095,UC_PROT_READ|UC_PROT_EXEC)
  self.set(state+0x18,'I',0x4187c0)
  self.set(state+0x20,'I',0x4189f0)
  self.set(base+0x1b978,'4i',*walls)
  self.set(0x50d034,'h',0)
  self.set(0x542ec0,'I',state+0x3200)
  self.set(0x59dbd0,'B',0)
  self.set(0x542f70,'B',4)
  self.set(console+0x5b,'H',0x23)
  self.set(console+0x65,'H',0)
  self.set(console+0x34,'H',8192)

 def evaluate(self,width,height,eye,angles,screen,start,size,position,turn=None):
  self.set(state+0x3200,'2H',width,height)
  self.execute(0x40a650-base,console)
  scale=self.get(console,'4H')+self.get(console+0x30,'3H')
  self.set(console+0x4e,'6h',*angles)
  self.set(base+0x1bcb8,'3i',*eye)
  self.set(item+0x1a,'6i',*size,*position)
  self.execute(0xc370,*screen,output)
  ray=self.get(output,'3f')
  if turn is None:return ray
  self.execute(0xc300,output)
  direction=self.get(output,'3f')
  results=[]
  for off,extra in [(0xc6a0,[0]),(0xc7e0,[]),(0xc8f0,[1,output+16]),(0xd1b0,[1,output+16])]:
   self.set(output,'3i',*start)
   face=self.execute(off,*screen,*variables,*extra)&65535
   results.append([face,self.get(output,'3i') if face else None])
  self.set(item+0x10,'I',0)
  face=self.execute(0xc8f0,*screen,*variables,0,output+16)&65535
  results.append([face,self.get(output,'3i') if face else None])
  self.set(item+0x10,'I',state+0x3000)
  self.props[3]=rotation
  self.set(rotation+4,'3h',*turn)
  self.set(rotation+0x12,'3i',*(v//2 for v in size))
  face=self.execute(0xc8f0,*screen,*variables,1,output+16)&65535
  results.append([face,self.get(output,'3i') if face else None])
  del self.props[3]
  return [ray,direction,*results,scale]

def surfaces(ref):
 # Pickable faces must agree with the viewer about which side the eye
 # is on. Use both directed-edge orientations, including reversed rings.
 rng=random.Random(0x4199e0)
 points=state+0x7000
 edges=points+512
 face=edges+512
 ref.set(0x4b41b8,'I',points)
 ref.set(0x59bcbc,'I',0)
 for i in range(2048):
  triangle=[[rng.randint(-12000,12000) for _ in range(3)]for j in range(3)]
  if i%16==0:
   triangle=[[0,0,1],[1000,2000,1],[400,100,1]]
   if i%32:triangle.reverse()
  for j,(x,y,z)in enumerate(triangle):
   ref.set(points+16*j,'4h',x,y,z,z)
   pair=(j,(j+1)%3)
   ref.set(edges+4*j,'2H',*(pair[::-1] if i&(1<<j) else pair))
  ref.set(face,'5H',3,1,*(j+(32768 if i&(1<<j)else 0) for j in range(3)))
  result=ref.execute(0x4199e0-base,face,edges)
  assert result in (0,-1)
  # Exercise the viewer's edge interpolation used for projected vertices
  # up to the start of the common depth-scale calculation.
  shift=rng.randint(1,8)
  ratio=(rng.randrange(1<<shift)<<8)|shift
  ref.set(edges,'3H',0,1,ratio)
  ref.cpu.reg_write(UC_X86_REG_EAX,edges)
  ref.cpu.reg_write(UC_X86_REG_ESI,output)
  ref.cpu.emu_start(0x413d9c,0x414084,count=200)
  assert ref.cpu.reg_read(UC_X86_REG_EIP)==0x414084
  point=ref.get(output,'2h')+ref.get(output+6,'h')
  assert point==vrt.edge_point(triangle[0],triangle[1],ratio)
  yield [triangle,not result]

def records(ref):
 rng=random.Random(199805)
 for width,height in [(476,355),(610,455),(465,252),(597,325),(477,354),(607,452)]:
  for i in range(625):
   screen=[rng.randrange(width),rng.randrange(height)]
   angles=[rng.randint(-12000,12000),rng.randint(-32768,32767),0,0,0,0]
   if i%3==0:angles[0],angles[3]=0,angles[0]
   if i%7==0:angles=[rng.randint(-32768,32767) for _ in angles]
   if i%19==0:angles=[0]*6
   if i%9==0:screen=[width//2,height//2]
   eye=[2000000+rng.randint(-20000,20000),rng.randint(80,12600),2000000+rng.randint(-20000,20000)]
   start=[n+rng.randint(-14000,14000) for n in eye]
   start[1]=32*rng.randint(0,55)
   size=[rng.choice((80,160,240,320,800,960)),rng.choice((32,64,96,288)),rng.choice((80,160,320,800,960))]
   # Aim two thirds through the box. Include misses and rays through
   # boundaries. Cover all six faces independently of screen quadrant.
   ray=ref.evaluate(width,height,eye,angles,screen,start,size,start)
   dist=rng.randrange(1800,12000)
   position=[round(n+d*dist-s*rng.uniform(.05,1.3 if i%3==0 else .95)) for n,d,s in zip(eye,ray,size)]
   turn=[0,rng.randrange(-2,2)*16384,0] if i%3 else [rng.randint(-32768,32767)for _ in range(3)]
   args=[width,height,eye,angles,screen,start,size,position,turn]
   yield [args,ref.evaluate(*args)]

if __name__=='__main__':
 import command_checks
 command_checks.record(Path('analysis/cad'))
 import mouse_checks
 mouse_checks.record(Path('analysis/cad'))
 import slider_checks
 slider_checks.record(Path('analysis/cad'))
 import joint_checks
 joint_checks.manual(Path('analysis/cad'))
 import keyboard_checks
 keyboard_checks.record(Path('analysis/cad'))
 keyboard_checks.drive(Path('analysis/cad'))
 keyboard_checks.drive(Path('analysis/cad'),pad=True)
 import confirm_checks
 confirm_checks.record(Path('analysis/cad'))
 import thumbnail_checks
 thumbnail_checks.record(Path('analysis/cad'))
 import daylight_checks
 daylight_checks.record(Path('analysis/cad'))
 import detonator_checks
 detonator_checks.record(Path('analysis/cad'))
 import save_checks
 save_checks.record(Path('analysis/cad'))
 import help_checks
 help_checks.record(Path('analysis/cad'))
 import navigation_checks
 navigation_checks.record(Path('analysis/cad'))
 import camera_overlap
 camera_overlap.record(Path('analysis/cad'))
 import trainer_checks
 trainer_checks.record(Path('analysis/cad'))
 import clock_checks
 clock_checks.record(Path('analysis/cad'))
 import instrument_checks
 instrument_checks.record(Path('analysis/cad'))
 import wardrobe_checks
 wardrobe_checks.record(Path('analysis/cad'))
 import toolbar_checks
 toolbar_checks.record(Path('analysis/cad'))
 import property_checks
 property_checks.record(Path('analysis/cad'))
 import wizard_checks
 wizard_checks.record(Path('analysis/cad'))
 import audio_checks
 audio_checks.record(Path('analysis/cad'))
 import scl_checks
 scl_checks.record(Path('analysis/cad'))
 import path_checks
 path_checks.record(Path('analysis/cad'))
 import terrain_checks
 terrain_checks.record(Path('analysis/cad'))
 import road_checks
 road_checks.record(Path('analysis/cad'))
 import rider_checks
 rider_checks.record(Path('analysis/cad'))
 import shadow_checks
 shadow_checks.record(Path('analysis/cad'))
 import hit_checks
 hit_checks.record(Path('analysis/cad'))
 cases=list(records(PointerReference()))
 path=Path('analysis/cad/pointer-reference.json')
 path.write_text(json.dumps(cases,separators=(',',':'),allow_nan=False))
 print(len(cases),'native pointer projections, horizontal, vertical, box and far probes')
 faces=list(surfaces(PointerReference()))
 (path.parent/'surface-reference.json').write_text(json.dumps(faces,separators=(',',':')))
 print(len(faces),'projected faces and vertex interpolations')
 import order_checks
 order_checks.record(path.parent)
 import projection_checks
 shapes=list(projection_checks.records(PointerReference()))
 (path.parent/'projection-reference.json').write_text(json.dumps(shapes,separators=(',',':')))
 print(len(shapes),'projected object frames and',sum(len(case[1][-1])for case in shapes),'vertices')
