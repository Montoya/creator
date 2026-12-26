"""Test mixed keyboard and controller input using the CD's LEGOCAD.Joystick.

Only joyGetPosEx and the usual SS3D argument bridge receive synthetic
inputs. The DLL reads the structure, translates buttons and writes the
SCL variables. No physical controller or Windows service is used.
"""
from pathlib import Path
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_ESP
from native_checks import base,stack


class Controller:
 def __init__(self,vm):
  self.vm=vm
  self.pointers=[]
  self.calls=0
  # Replace the test interpreter's simple pad callback with the DLL.
  vm.set(0x50e8b0+20*4,'I',base+0x2850)
  vm.intercept(base+0x13d0,self.reference)
  address=vm.stop+3
  vm.set(base+0x1a0d8,'I',address)
  vm.hooks[address]=self.position
  vm.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=address,end=address)

 def reference(self):
  vm=self.vm
  assert vm.arg(0)==0x43
  value=vm.hooks[base+0x1240]()
  self.pointers.append(value)
  return value

 def callback(self,cpu,addr,size,data):
  self.vm.callback(cpu,addr,size,data)
  # The WinMM callee releases both arguments.
  cpu.reg_write(UC_X86_REG_ESP,cpu.reg_read(UC_X86_REG_ESP)+8)

 def position(self):
  vm=self.vm
  out=vm.arg(1)
  assert vm.arg(0)==0 and stack-65536<out<stack
  assert vm.get(out,'II')==(52,255)
  b,z,y,x=self.pointers
  assert b==x+8 and y==x+4 and 0x700000<=x<0x900000
  self.pointers.clear()
  self.values=x
  self.calls+=1
  if self.reading is None:return 167  # JOYERR_UNPLUGGED
  x,y,mask=self.reading
  number=(mask&-mask).bit_length()
  vm.set(out+8,'11I',x,y,0,0,0,0,mask,number,65535,0,0)
  return 0

 def state(self):
  vm=self.vm
  joy=vm.get(self.values,'3i') if self.calls else (0,0,0)
  return [self.calls,vm.get(*vm.prop(978,'Joystick'))[0],*joy]


def inputs(i):
 # Sweep both dead zone boundaries, single and combined buttons, and
 # release during the change between the joystick and the arrow keys.
 edge=(0,65535,27999,28000,28001,34999,35000,35001,26000,37000,32768)
 if i<=48:
  return ([36] if i==16 else [104] if i==39 else []),[edge[i%11],edge[(i//2+3)%11],0]
 if i<=144:
  button,phase=divmod(i-49,6)
  scans=([107] if phase==0 else [109] if phase==5 else [])
  return scans,[32768,32768,1<<button if 1<=phase<=2 else 0]
 if i<=208:
  m,phase=divmod(i-145,4)
  mask=(3,5,6,9,10,12,15,17,24,32,49,66,128,132,133,65535)[m]
  return [104] if phase==0 else [],[edge[m%11],32768,mask if phase in (1,2) else 0]
 if i<=256:
  n=(i-209)%16
  keys={2:[109],4:[57],8:[36],10:[112],13:[36,104]}.get(n,[])
  return keys,None if n in (1,2,3,4,7,8,9,10,11) else [53000,16384,int(n==0)]
 keys={0:[36],2:[36,109],4:[57,107],6:[104,112],8:[107,109],10:[57,36],12:[112,109],14:[36]}.get(i%16,[])
 return keys,[edge[(i+3)%11],edge[(i+7)%11],int(i%13==0)]


if __name__=='__main__':
 from keyboard_checks import drive
 drive(Path('analysis/cad'),pad=True)
