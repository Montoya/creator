"""Sample DemoShield's transition geometry from the imported player.

Map formula routines only. The fake scene supplies a rectangle and a
timestamp, while local GDI callbacks collect clip rectangles and pixels.
No Windows code gets access to the host display, files, or devices.
"""
from pathlib import Path
from collections import Counter
import struct
import json
import pefile
from unicorn import Uc,UC_ARCH_X86,UC_MODE_32,UC_HOOK_CODE,UC_PROT_READ,UC_PROT_WRITE,UC_PROT_EXEC
from unicorn.x86_const import UC_X86_REG_FPCW,UC_X86_REG_EAX,UC_X86_REG_EIP,UC_X86_REG_ESP
from trainer import trainer,out

arena=0x2000000
gates=arena+0x1000
state=arena+0x3000
node=arena+0x3100
desc=arena+0x3200
scene=arena+0x3300
stop=arena+0x4000
stack=arena+0x1f000
imports={'SetRect':5,'CopyRect':2,'CreateRectRgn':4,'CreateRectRgnIndirect':1,'CombineRgn':4,'DeleteObject':1,'SelectObject':2,'DeleteDC':1,'CreateCompatibleDC':1,'CreateCompatibleBitmap':3,'LoadBitmapA':2,'PatBlt':6,'BitBlt':9,'GetPixel':3,'SetPixel':4}

imports.update({'CreatePen':3,'SaveDC':1,'RestoreDC':2,'SetBkMode':2,'SetBkColor':2,'CreateSolidBrush':1,'Polygon':3,'Polyline':3})

def pattern(pe):
    for group in pe.DIRECTORY_ENTRY_RESOURCE.entries:
        if group.id!=2:continue
        for item in group.directory.entries:
            if str(item.name)!='PAT':continue
            r=item.directory.entries[0].data.struct
            src=pe.get_data(r.OffsetToData,r.Size)
            assert struct.unpack_from('<IIIHH',src,0)==(40,72,8,1,1)
            assert src[40:48]==bytes.fromhex('00000000ffffff00')
            return [[src[48+12*(7-y)+n] for y in range(8)]for n in range(9)]
    raise ValueError('Missing PAT tile')

class Transition:
    def __init__(self):
        pe=pefile.PE(str(trainer/'demo32.exe'))
        self.tiles=pattern(pe)
        base=pe.OPTIONAL_HEADER.ImageBase
        self.cpu=c=Uc(UC_ARCH_X86,UC_MODE_32)
        c.mem_map(base,(pe.OPTIONAL_HEADER.SizeOfImage+4095)&~4095,UC_PROT_READ|UC_PROT_WRITE)
        c.mem_write(base,bytes(pe.get_memory_mapped_image()))
        section=next(x for x in pe.sections if x.Name.startswith(b'.text'))
        c.mem_protect(base+section.VirtualAddress,(section.Misc_VirtualSize+4095)&~4095,UC_PROT_READ|UC_PROT_EXEC)
        c.mem_map(arena,0x20000)
        self.callbacks={}
        for lib in pe.DIRECTORY_ENTRY_IMPORT:
            for sym in lib.imports:
                name=sym.name.decode() if sym.name else ''
                if name in imports:
                    gate=gates+4*len(self.callbacks)
                    self.callbacks[gate]=name
                    self.put(sym.address,gate)
        c.hook_add(UC_HOOK_CODE,self.hook,begin=gates,end=gates+4095)
        for a in [0x405340,0x40a050,0x40a080,0x40a150,0x403900,0x436050,0x43dc5d,0x43e396,0x43e8b0,0x408850,0x4082d0]:
            c.hook_add(UC_HOOK_CODE,self.hook,begin=a,end=a)

    def put(self,p,*args):
        self.cpu.mem_write(p,struct.pack('<'+'I'*len(args),*(n&0xffffffff for n in args)))
    def get(self,p,k=1):
        return struct.unpack('<'+'I'*k,self.cpu.mem_read(p,k*4))
    def rect(self,p):
        return list(struct.unpack('<4i',self.cpu.mem_read(p,16)))
    def hook(self,c,pc,size,user):
        sp=c.reg_read(UC_X86_REG_ESP)
        ret,*args=self.get(sp,11)
        result=1
        if pc in (0x43dc5d,0x43e396,0x43e8b0):
            if pc!=0x43e396:self.rects.append(self.rect(sp+(0x1c if pc==0x43dc5d else 0x14)))
            c.reg_write(UC_X86_REG_EIP,stop)
            c.emu_stop()
            return
        if pc==0x405340:
            n=3
            assert args[0]==scene
            result={9:state,11:1,12:self.t,16:0}[args[1]]
        elif pc==0x40a050:
            n=4
            assert args[:4]==[node,24,0,1]
        elif pc==0x40a080:
            n=4
            assert args[:3]==[node,101,0]
            self.put(args[3],*self.bounds)
        elif pc==0x40a150:
            n=2
            assert args[0]==node
            self.put(args[1],*self.bounds)
        elif pc==0x408850:
            n=4
            obj,index,buffer,pointer=args[:4]
            if index==10:
                c.mem_write(buffer,struct.pack('<4h',*self.line))
                self.put(pointer,8)
            else:self.put(pointer,{8:1,11:255,12:16777215,13:1,14:self.tip}[index])
        elif pc==0x4082d0:
            n=3
            self.put(args[2],0,0,480,353)
        elif pc==0x403900:n=2
        elif pc==0x436050:n=1
        else:
            name=self.callbacks[pc]
            n=imports[name]
            if name=='CreatePen':self.pens.append(args[:3])
            elif name=='CreateSolidBrush':self.brush=args[0]
            elif name in ('Polyline','Polygon'):
                pts=struct.unpack('<'+'i'*args[2]*2,c.mem_read(args[1],args[2]*8))
                self.lines.append(list(pts))
            elif name=='SetRect':self.put(args[0],*args[1:5])
            elif name=='CopyRect':self.put(args[0],*self.rect(args[1]))
            elif name=='CreateRectRgnIndirect':self.rects.append(self.rect(args[0]))
            elif name=='CreateRectRgn':assert not any(args[:4])
            elif name=='CombineRgn':assert args[3]==2
            elif name=='PatBlt':
                assert args[1:5]==[0,0,8,8]
                self.bits=[{0xff0062:255,0x42:0}[args[5]]]*8
            elif name=='BitBlt':
                assert args[1:5]==[0,0,8,8] and args[7:9]==[0,0xcc0020]
                self.bits=self.tiles[args[6]//8].copy()
            elif name in ('GetPixel','SetPixel'):
                x,y=args[1:3]
                assert 0<=x<8 and 0<=y<8
                mask=128>>x
                if name=='GetPixel':result=0xffffff if self.bits[y]&mask else 0
                elif args[3]:self.bits[y]|=mask
                else:self.bits[y]&=255^mask
        c.reg_write(UC_X86_REG_ESP,sp+4*(n+1))
        c.reg_write(UC_X86_REG_EIP,ret)
        c.reg_write(UC_X86_REG_EAX,result)

    def run(self,pc,*args):
        self.put(stack,stop,*args)
        self.cpu.reg_write(UC_X86_REG_ESP,stack)
        self.cpu.emu_start(pc,stop,count=150000)
        assert self.cpu.reg_read(UC_X86_REG_EIP)==stop
    def sample(self,code,box,t,duration,enter=True):
        x,y,w,h=box
        self.bounds=[x,y,x+w,y+h]
        self.rects=[]
        self.t=t
        self.put(state,480,353,0,0,0,0,0,3 if enter else 4,0,duration)
        self.put(desc,code<<16)
        self.run(0x43e490 if code<110 else 0x43d570,desc,scene,node)
        return self.rects

    def arrow(self,line,tip):
        self.pens=[]
        self.lines=[]
        self.brush=None
        self.line,self.tip=line,tip
        self.put(node,0,desc,0,0,scene)
        self.put(scene,0,0,0,0,0,0)
        self.cpu.reg_write(UC_X86_REG_FPCW,0x27f)
        self.run(0x420690,node,1)
        assert self.pens==[[0,2,255],[0,1,255]] and self.brush==16777215,(self.pens,self.brush)
        assert self.lines[0]==line and len(self.lines[1])==8,(self.lines,line)
        return self.lines[1]

    def tile(self,code,step,seed,enter):
        self.bits=None
        self.put(desc,code<<16,seed)
        self.run(0x43c1a0,1,desc,int(enter),step,172-code)
        assert self.bits
        return self.bits

def record(folder):
    ref=Transition()
    rows=[]
    for code in (100,101,*range(110,120)):
        for enter in (True,False):
            for box in [[31,19,137,59],[0,0,18,21],[-10,38,439,102],[55,75,120,60]]:
                for t in [0,1,157,250,499,500,767,999,1000]:
                    rects=ref.sample(code,box,t,1000,enter)
                    rows.append([code,box,t,1000,enter,rects])
    # Include the original scene rectangles and non-integral spacings.
    unique=set()
    for objects in json.loads((out/'scenes.json').read_text())['scenes'].values():
        for item in objects:
            for phase in ('16','18'):
                for code,*_ in item.get('events',{}).get(phase,[]):
                    if not (100<=code<120):continue
                    duration=(item.get('enter',0)-item.get('start',0) if phase=='16'else item.get('finish',0))
                    if duration>0:unique.add((code,tuple(item['box']),duration,phase=='16'))
    for code,box,duration,enter in sorted(unique):
        for t in [duration//13,duration*3//8,duration-1]:
            rows.append([code,box,t,duration,enter,ref.sample(code,box,t,duration,enter)])
    masks=[]
    for code in (172,173):
        for enter in (True,False):
            for seed in ([0,1,527083,0xabcd570f]if code==173 else [0]):
                for step in range(1,(65 if code==173 else 9)):
                    masks.append([code,step,seed,enter,ref.tile(code,step,seed,enter)])
    heads=[]
    for nodes in json.loads((out/'scenes.json').read_text())['scenes'].values():
        for item in nodes:
            if item['kind']==0:
                line,tip=item['line'],item['tip']
                heads.append([line,tip,ref.arrow(line,tip)])
    for x in [0,-1,1,4,-4,-9,9,-13,13,50,-50,120,-120]:
        for y in [-48,-12,-4,-1,0,1,4,12,48]:
            if not x and not y:continue
            for tip in (613,617):
                line=[150,150,150+x,150+y]
                heads.append([line,tip,ref.arrow(line,tip)])
    print('DemoShield arrows',len(heads),flush=True)
    (folder/'transitions.json').write_text(json.dumps(dict(rectangles=rows,masks=masks,heads=heads),separators=(',',':')))
    print('DemoShield',len(rows),'transition frames and',len(masks),'pattern tiles',flush=True)

if __name__=='__main__':record(Path('analysis/cad'))
