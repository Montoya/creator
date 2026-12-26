"""Drive another button while 936 is suspended inside a camera command."""
import json,math
from pathlib import Path
import vrt
from scl_checks import Interpreter,markers,timer

def begin(vm,first,pitch=4551,yaw=8192):
 focus=[2006019,0,2014019]
 distance=5837
 a,b=pitch*math.pi/32768,yaw*math.pi/32768
 at=[round(x+v*distance)-50 for x,v in zip(focus,[-math.sin(b)*math.cos(a),math.sin(a),-math.cos(b)*math.cos(a)])]
 pos=vm.lookup[1023][0]+38
 angle=vm.lookup[1024][3]+6
 vm.set(pos,'3i',*at)
 vm.set(angle,'h',yaw)
 vm.set(0x58bb34,'h',pitch)
 vm.target=[0,2000369,0,2016700]
 vm.load(936)
 for n,val in enumerate(focus,3):vm.set(vm.fields[n][1],'i',val)
 for n,val in enumerate(at,22):vm.set(vm.fields[n][1],'i',val)
 vm.set(vm.fields[12][1],'i',distance)
 vm.set(vm.fields[25][1]+2,'3i',*focus)
 for n in (26,28,39,41):
  vm.set(vm.fields[n][1],'f',(pitch if n==26 else yaw%65536)*360/65536)
 vm.set(markers+6,'b',first)
 return focus,distance,pitch,yaw,pos,angle

def frame(vm,pos,angle,down):
 vm.events.clear()
 vm.clock+=40
 vm.set(timer+204,'h',int(down))
 pc=vm.run()
 state=[*vm.get(pos,'3i'),vm.get(0x58bb34,'h')[0],vm.get(angle,'h')[0]]
 state.extend(vm.get(vm.fields[n][1],'i')[0] for n in [3,4,5,12])
 return [pc,vm.get(markers+6,'b')[0],*state,vm.events.copy()]

def capture(vm,first,held,change,second,length,pitch=4551,yaw=8192):
 focus,distance,pitch,yaw,pos,angle=begin(vm,first,pitch,yaw)
 frames=[]
 for i in range(150):
  if i==change:vm.set(markers+6,'b',second)
  f=frame(vm,pos,angle,i<held if i<change else i<change+length)
  frames.append(f)
  if not f[0]:break
 assert not f[0] and len(frames)>change,(first,held,change,second,length,len(frames))
 return [[first,held,change,second,length,focus,distance,pitch,yaw,vm.target[1:]],frames]

def hovered(vm,visits,second,held):
 focus,distance,pitch,yaw,pos,angle=begin(vm,1)
 samples=[]
 for inside,hit in visits:
  vm.set(*vm.prop(885,'Mouse'),inside)
  vm.target=hit
  pc,marker,*state=frame(vm,pos,angle,False)
  assert not pc and marker==11
  samples.append([*state[5:9],*vm.get(vm.fields[25][1]+2,'3i')])
 vm.set(markers+6,'b',second)
 frames=[]
 for i in range(150):
  f=frame(vm,pos,angle,i<held)
  frames.append(f)
  if not f[0]:break
 assert not f[0]
 return [[second,held,focus,distance,pitch,yaw,visits],samples,frames]

def record_hover(vm,out):
 outside=[0,[0,2005777,0,2009876]]
 body=[1,[1,2007487,543,2009304]]
 ground=[1,[0,2004871,0,2007580]]
 wall=[1,[0,2001174,5432,2050134]]
 paths=[[],[body],[ground],[wall],[body,ground],[ground,wall],[body,wall,body]]
 cases=[]
 for visits in paths:
  for code in range(2,11):
   for held in ([0] if code==10 else [1,19]):
    cases.append(hovered(vm,[outside,*visits,outside],code,held))
 (out/'camera-hover.json').write_text(json.dumps(cases,separators=(',',':')))
 print(len(cases),'Target previews,',sum(len(s)for _,s,_ in cases),'samples and',
       sum(len(t)for _,_,t in cases),'subsequent camera steps')

def late_examine(vm,first,second,lead):
 # A short press near the final viewer update. The two VB timer
 # ticks are 50 ms apart. With 72 ms to go, one precedes the end
 # and the other follows it. With 20 ms to go both follow it.
 focus,distance,pitch,yaw,pos,angle=begin(vm,first)
 vm.set(*vm.prop(885,'Mouse'),1)
 frames=[]
 while len(frames)<40:
  down=not frames and (first<8 or first==11)
  last=(1 if first<8 else 13 if first<10 else 25)
  if len(frames)==last and lead>50:vm.set(markers+6,'b',second)
  f=frame(vm,pos,angle,down)
  frames.append(f)
  if not f[0]:break
 assert len(frames)==last+1 and not f[0],(first,lead,len(frames))
 split=len(frames)
 vm.set(markers+6,'b',second)
 for i in range(20):
  f=frame(vm,pos,angle,False)
  frames.append(f)
  if not f[0]:break
 assert not f[0]
 return [[first,second,last*40-lead,split,focus,distance,pitch,yaw,vm.target[1:]],frames]

def record_late(vm,out):
 cases=[late_examine(vm,first,second,lead)
        for first in range(2,12)
        for second in (8,9)
        for lead in ([20] if first<8 else [20,72])]
 (out/'camera-late.json').write_text(json.dumps(cases,separators=(',',':')))
 print(len(cases),'late Examine clicks,',sum(len(t)for _,t in cases),'original interpreter steps')

def record(out):
 vm=Interpreter(vrt.read('analysis/game/content/world/creator.vrt'))
 vm.world()
 cases=[]
 for first in range(2,12):
  # Zoom and Pan wait for a held button. Switch before the delay, or
  # between two repeating steps. Examine, Home and Target keep running
  # after release, including the pause for the last mouse button.
  timing=([(4,4),(19,19)] if first<8 else
          [(1,4),(1,12),(18,18)] if first<10 else [(1,5),(1,20),(29,29)])
  for held,change in timing:
   for second in range(1,11):
    # Target and Home are clicks. Zoom/Pan and Examine write before
    # release. Cases here use the actual marker write as time zero.
    for length in ([0] if second in (1,10) else [2,23]):
     cases.append(capture(vm,first,held,change,second,length))
 (out/'camera-overlap.json').write_text(json.dumps(cases,separators=(',',':')))
 print(len(cases),'in-flight camera commands,',sum(len(t) for _,t in cases),'steps and',
       sum(len(s[-1]) for _,t in cases for s in t),'events')
 record_hover(vm,out)
 record_late(vm,out)

if __name__=='__main__':record(Path('analysis/cad'))
