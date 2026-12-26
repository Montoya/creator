"""Recover the game-specific SCL bindings in the VRT's embedded engine extension."""
from pathlib import Path
from collections import deque
import json,re,struct
import pefile,capstone
import vrt

root=Path('analysis/game/content/world')
folder=Path('analysis/cad')

def build():
 dll=vrt.section(vrt.read(root/'creator.vrt'),'DLL')
 pe=pefile.PE(data=dll)
 base=pe.OPTIONAL_HEADER.ImageBase
 mem=pe.get_memory_mapped_image()
 md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
 md.detail=True
 # The entry point registers one callback and one SCL descriptor per command.
 bindings={}
 for match in re.finditer(rb'\x68(....)\x68(....)\xe8(....)',mem,re.S):
  entry,desc=map(lambda v:struct.unpack('<I',v)[0],match.groups()[:2])
  call=base+match.end()+struct.unpack('<i',match.group(3))[0]
  if not base<=entry<base+len(mem)or not base<=desc<base+len(mem):continue
  name=vrt.text(mem[desc-base:desc-base+10])
  if name!='RColl'and not bindings:continue
  if name=='RColl':register=call
  if call!=register:continue
  if not name.isascii()or not name.isalnum():continue
  bindings[entry]=name
 assert len(bindings)==44
 # Restrict the disassembly to reachable gameplay branches and internal helpers.
 text=next(s for s in pe.sections if s.Name.startswith(b'.text'))
 begin=base+text.VirtualAddress
 end=begin+text.Misc_VirtualSize
 symbols={e.address:e.name.decode()for d in pe.DIRECTORY_ENTRY_IMPORT for e in d.imports if e.name}
 symbols.update(bindings)
 files={}
 folder.mkdir(exist_ok=True,parents=True)
 # These functions are installed on the viewer after command registration.
 callbacks={0x10017a50:'UpdateStuds',0x10003410:'DrawOverlays',0x10003450:'EndOverlay'}
 for entry in callbacks:
  assert struct.pack('<I',entry) in mem[0x29b0:0x3050]
 symbols.update(callbacks)
 pending=deque([*bindings,*callbacks])
 def immediate(ins):
  op=ins.operands[0]
  if op.type==capstone.x86.X86_OP_IMM:return op.imm
 while pending:
  addr=pending.popleft()
  if addr in files or not begin<=addr<end:continue
  name=symbols.get(addr,'sub_'+format(addr,'08x'))
  todo=[addr]
  block={}
  calls=set()
  unresolved=[]
  while todo:
   start=todo.pop()
   if start in block or not begin<=start<end:continue
   for ins in md.disasm(mem[start-base:end-base],start):
    if ins.address in block:break
    dst=None
    if ins.group(capstone.CS_GRP_CALL)or ins.group(capstone.CS_GRP_JUMP):dst=immediate(ins)
    block[ins.address]=ins.mnemonic+' '+ins.op_str+(' ; '+symbols[dst] if dst in symbols else '')
    if ins.group(capstone.CS_GRP_RET)or ins.mnemonic in ('int3','ud2'):break
    if ins.group(capstone.CS_GRP_CALL)and dst and begin<=dst<end:
     calls.add(dst);pending.append(dst)
    if ins.group(capstone.CS_GRP_JUMP):
     if dst is not None:todo.append(dst)
     elif ins.mnemonic=='jmp' and re.fullmatch(r'dword ptr \[eax\*4 \+ 0x[0-9a-f]+\]',ins.op_str):
      # The disc build bounds these four jump tables with cmp eax,N / ja
      # before the switch. Include the individual cases in the function.
      bound=list(block.values())[-3].split(' ; ')[0]
      assert bound.startswith('cmp eax, ')
      count=int(bound.split(', ')[1],0)+1
      table=ins.operands[0].mem.disp-base
      targets=struct.unpack_from('<'+str(count)+'I',mem,table)
      assert all(begin<=t<end for t in targets)
      todo.extend(targets)
      block[ins.address]+=' ; '+', '.join(f'{i}={t:08x}' for i,t in enumerate(targets))
     else:unresolved.append(hex(ins.address))
     if ins.mnemonic=='jmp':break
  lines=[f'{p:08x}  {block[p]}' for p in sorted(block)]
  (folder/(name+'.asm')).write_text('\n'.join(lines)+'\n')
  files[addr]=dict(name=name,instructions=len(block),calls=[symbols.get(x,'sub_'+format(x,'08x'))for x in sorted(calls)],indirect=unresolved)
 (folder/'bindings.json').write_text(json.dumps({v:hex(k) for k,v in bindings.items()},indent=2))
 (folder/'functions.json').write_text(json.dumps({hex(k):v for k,v in files.items()},indent=2))
 print(len(bindings),'SCL callbacks,',len(files),'functions,',sum(v['instructions']for v in files.values()),'instructions')
if __name__=='__main__':build()
