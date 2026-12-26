"""Record Select and BuildIns on contact lists in the isolated CAD DLL.

Use node scripts/graph-check.mjs --export first. Item IDs start at 1,
the reserved zero item marks the absence of a parent. The graph uses
one CAD body per independently selectable unit. It does not test the
DLL's generation of contact lists or its type-6 child representation.
"""
from pathlib import Path
import json
import random
from native_checks import Reference, base, arena, table, stack

selection = arena + 0x9000
order = arena + 0xa000
globals_addr = base+0x1bc78

class GraphReference(Reference):
 instruction_limit = 160000000
 def __init__(self):
  super().__init__()
  self.set(base+0x1a088,'I',base+0x1004)
  self.set(base+0x1a094,'I',base+0x1830)
  self.set(base+0x1a080,'I',base+0x2380)
  self.hooks[0x1370]=lambda:self.props.get(self.arg(0)&0xffff,0)
  self.hooks[0x1004]=self.allocate
  self.hooks[0x2380]=self.move
 def allocate(self):
  addr=self.pointer
  self.pointer += max(8,(self.arg(0)+3)&~3)
  assert self.pointer<stack-0x20000
  return addr
 def move(self):
  to,src,n=(self.arg(i) for i in range(3))
  assert n<1024
  if n:self.cpu.mem_write(to,bytes(self.cpu.mem_read(src,n)))
  return to
 def init(self,rows):
  self.n=n=len(rows)
  assert 0<n<=240
  self.props={}
  self.cpu.mem_write(table,bytes(0x1000))
  for i,(x,y,z,h,color,above,below) in enumerate(rows,1):
   body=arena+0x10000+i*0x600
   self.cpu.mem_write(body,bytes(0x600))
   self.set(table+4*i,'I',body)
   self.set(body,'H',i)
   self.set(body+6,'B',color)
   self.set(body+0x1c,'6i',x,y,z,80,h,80)
   self.set(body+0x5c,'ii',len(above),len(below))
   self.set(body+0x74,'II',body+0x200,body+0x400)
   if above:self.set(body+0x200,f'{len(above)}H',*above)
   if below:self.set(body+0x400,f'{len(below)}H',*below)
   prop=self.props[i]=body+0x100
   self.set(prop+6,'H',i)
   self.set(prop+0x1a,'6i',80,h,80,x,y,z)
   self.set(prop+0x3a,'I',2)
 def select(self,i,mode):
  self.pointer=arena+0x80000
  self.set(globals_addr,'5I',0,240,selection,0,0)
  self.execute(0x7900,i,mode)
  n=self.get(globals_addr,'I')[0]
  assert 0<n<=self.n
  return list(self.get(selection,f'{n}I'))
 def steps(self):
  self.pointer=arena+0x80000
  n=self.n
  self.set(globals_addr,'5I',n,240,selection,order,0)
  self.set(selection,f'{n}I',*range(1,n+1))
  for prop in self.props.values():
   self.set(prop-0x100+0x84,'I',0x60000000)
  count=self.execute(0x9610,0,order,n)
  assert count==n, (count,n)
  result=list(reversed(self.get(order,f'{n}I')))
  assert sorted(result)==list(range(1,n+1))
  return result

def synthetic(rng,index):
 rows=[]
 previous=[]
 for level in range(rng.randint(2,6)):
  current=[]
  for _ in range(rng.randint(1,5)):
   below=rng.sample(previous,rng.randint(1,len(previous))) if previous else []
   h=0 if index%2==0 and not level else rng.choice([32,96])
   y=max([sum(rows[i-1][1:4:2]) for i in below] or [0])
   x,z=(rng.randrange(5)*80 for _ in range(2))
   rows.append([x,y,z,h,rng.randrange(3),[],below])
   for i in below:rows[i-1][5].append(len(rows))
   current.append(len(rows))
  previous=current
 return rows

def main():
 path=Path('analysis/cad')
 library=json.loads((path/'graphs.json').read_text())
 rng=random.Random(9822)
 for i in range(200):library['synthetic/'+str(i)]=synthetic(rng,i)
 ref=GraphReference()
 result={}
 for name,rows in library.items():
  try:
   ref.init(rows)
   checks=[]
   for i in sorted(rng.sample(range(1,len(rows)+1),min(5,len(rows)))):
    for mode in range(7):
     checks.append([i,mode,ref.select(i,mode)])
   steps=ref.steps()
   result[name]=dict(rows=rows,order=steps,checks=checks)
  except Exception:
   from unicorn.x86_const import UC_X86_REG_EIP
   print('Failure at',hex(ref.cpu.reg_read(UC_X86_REG_EIP)),name,len(rows))
   raise
 (path/'graph-reference.json').write_text(json.dumps(result,separators=(',',':')))
 print('Checked',len(result),'graphs')
if __name__=='__main__':main()
