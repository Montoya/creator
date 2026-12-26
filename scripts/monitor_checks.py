"""Cross-check the viewport roster against the native SCL 1125 program."""

from scl_checks import Interpreter,markers

class Roster(Interpreter):
 # The whole scene scan is much quicker with the interpreter's time
 # budget than with an instruction hook on every step.
 script_limit=0
 def __init__(self,main):
  super().__init__(main)
  self.world()
  self.intercept(0x485440,lambda:0) # Windows message pump during long scans
  self.load(1125)
  self.set(0x54f890,'H',1125)
  self.call(0x4460a0,128)
  self.clock=3000
  self.set(markers+1,'b',1)
  self.console=self.view=1
  self.func(640,0,lambda:self.console)
  self.func(641,1,lambda i:setattr(self,'console',i))
  self.func(644,0,lambda:237)
  self.func(167,1,lambda i:None)
  self.func(175,1,lambda i:None)
  # SCL 1024 only updates the saved free camera when this is VP 1.
  # Query the same index 1125 sets when pointing at a monitor.
  self.func(176,0,lambda:self.view)
  self.func(177,1,lambda i:setattr(self,'view',i))
  # Console switches select separate sets of writable fields. Keep the
  # original interpreter's conversions for integers and angular units.
  self.func(160,1,lambda i:0xa72000+4*i,99)
  for i,off in enumerate([0,4,8,12,14,16]):
   self.func(186+i,0,lambda off=off:self.buffer(self.view)+off,99 if i<3 else 98)
 def buffer(self,i):
  assert 1<=i<=8,i
  return 0xa73000+32*i
 def previews(self):
  self.selected=[]
  self.set(*self.prop(1125,'DISPLAY VIEWPOINTS'),1)
  results=[]
  for i in range(3):
   self.clock+=40
   self.run()
  assert self.get(*self.prop(1125,'DISPLAY VIEWPOINTS'))[0]==2
  count=sum(self.get(*self.prop(1125,k))[0]for k in ('CAMERAS','MINIFIGURES'))
  for start in range(max(1,count-4)):
   if start:
    self.clock+=600
    self.set(markers+16,'b',1)
    self.run()
   assert self.get(*self.prop(1125,'STARTING VIEWPOINT'))[0]==start
   results.append([self.get(self.buffer(3+j),'3i3h')for j in range(min(count,5))])
   for j in range(min(count,5)):
    # Click every actual monitor. Preserve the script's actual attachment
    # and return events, then return to page mode for the next click.
    self.clock+=40
    self.set(markers+3,'b',j+2)
    self.events.clear()
    self.run()
    attached=self.get(*self.prop(1024,'ATTACHED'))[0]
    self.selected.append([self.name(attached),*[ [i,self.name(v) if i==5 else v] for i,v in self.events if i in (4,5)]])
    self.set(*self.prop(1125,'DISPLAY VIEWPOINTS'),2)
    self.set(*self.prop(1024,'ATTACHED'),0)
  return results
