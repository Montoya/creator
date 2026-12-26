"""Probe the disc's VB5 slider OCX, including the real x87 conversions.

Only the timer, PictureClip, COM reference counts and events are simulated.
No ActiveX registration or GUI session is needed.
"""
from pathlib import Path
import json
import pefile
import re
from unicorn import UC_PROT_READ, UC_PROT_WRITE, UC_PROT_EXEC
from unicorn.x86_const import UC_X86_REG_EAX, UC_X86_REG_ESP, UC_X86_REG_EIP

from instrument_checks import NumericForm
from toolbar_checks import root, arena, vtable, gates, signed, stack
import vb5


class Slider(NumericForm):
    def __init__(self):
        super().__init__()
        path=root.parent/"legocontrols.ocx"
        image=pefile.PE(str(path))
        base=image.OPTIONAL_HEADER.ImageBase
        size=(image.OPTIONAL_HEADER.SizeOfImage+4095)&~4095
        data=image.get_memory_mapped_image()
        self.cpu.mem_map(base,size,UC_PROT_READ|UC_PROT_WRITE)
        self.cpu.mem_write(base,bytes(data))
        code=next(s for s in image.sections if s.Name.startswith(b".text"))
        self.cpu.mem_protect(base+code.VirtualAddress,(code.Misc_VirtualSize+4095)&~4095,
                             UC_PROT_READ|UC_PROT_EXEC)
        # Use the same numeric helpers as Creator.exe.
        runtime=pefile.PE(str(root.parent/"msvbvm50.dll"))
        convert=next(s for s in runtime.DIRECTORY_ENTRY_EXPORT.symbols if s.name==b"__vbaFpI2")
        for i,(slot,name) in enumerate(vb5.imports(image,path.parent).items()):
            target=gates+0x1800+4*i
            self.imports[target]=name
            if name=="__vbaFpI2":
                target=runtime.OPTIONAL_HEADER.ImageBase+convert.address
            self.set(int(slot,16),"I",target)
        self.controls=json.loads(Path("analysis/sliders.json").read_bytes())
        self.slider=self.obj("OCX","slider")
        self.enabled=False
        self.clip=None
        self.redraws=0
        self.moves=0
        self.ptr=arena+0x7100
        self.set(self.ptr,"4I",1,0,0,0)
        self.mouse=[self.slider,*range(self.ptr,self.ptr+16,4)]
        self.intervals=[int.from_bytes(m[1],"little") for m in
                        re.finditer(rb"Timer1\0\x0b\x03(.{4})",data,re.S)]

    def vb(self,fn):
        arg=self.arg
        if fn=="__vbaChkstk":
            size=self.cpu.reg_read(UC_X86_REG_EAX)
            assert size in (16,84)
            return size,-size//4
        if fn=="__vbaOnError":return 0,1
        if fn=="__vbaLateIdSt":
            assert arg(1)==4 and signed(arg(2))==2
            self.clip=signed(arg(4))
            return 0,6
        if fn=="__vbaLateIdCallLd":
            assert arg(2)==14 and not arg(3)
            self.set(arg(0),"4I",9,0,self.obj("Picture","clip"),0)
            return arg(0),0
        if fn=="__vbaRaiseEvent":
            assert arg(0)==self.slider
            self.events.append(arg(1))
            self.moves+=1
            return 0,0
        return super().vb(fn)

    def com(self,slot):
        arg=self.arg
        kind,name=self.objects[arg(0)]
        if kind=="OCX" and slot in (0x3d0,0x3ac,0x3a8):
            return self.obj("Control",slot),1
        if kind=="Control" and name==0x3ac and slot==0x64:
            self.redraws+=1
            return 0,2
        if kind=="Control" and name==0x3a8 and slot==0x5c:
            self.enabled=bool(arg(1))
            return 0,2
        return super().com(slot)

    def test(self,blue,large):
        row=self.controls[("Blue" if blue else "Yellow")+"PercentSlider"]
        fn={k:int(v,16)for k,v in row["methods"].items()}
        paint=fn["unknown_10" if blue else "unknown_12"]
        self.set(vtable+(0x7dc if blue else 0x7d4),"I",paint)
        self.set(self.slider+0x50,"hh",int(large),-1)
        def status():
            x=self.get(self.slider+0x3c,"f")[0]
            self.invoke(fn["Value_13" if blue else "Value_9"],self.slider,self.ptr+16)
            return [x,self.get(self.ptr+16,"h")[0],self.clip]
        def update(percent):
            self.invoke(fn["Value_14" if blue else "Value_10"],self.slider,percent&65535)
            return status()
        tests={"value":[update(n) for n in range(101)],"pixels":[],"repeat":[]}
        for x in range(-25,181):
            self.set(self.ptr+8,"f",x)
            self.invoke(fn["picSlider_MouseMove"],*self.mouse)
            tests["pixels"].append([x,*status()])
        for start in [0,1,10,17,25,33,50,67,75,99,100]:
            for side in ["left","right"]:
                update(start)
                stem="imgScroll"+side
                self.invoke(fn[stem+"_MouseDown"],*self.mouse)
                assert self.enabled
                sequence=[status()]
                for _ in range(129):
                    self.invoke(fn["Timer1_Timer"],self.slider)
                    sequence.append(status())
                self.invoke(fn[stem+"_MouseUp"],*self.mouse)
                assert not self.enabled
                tests["repeat"].append([start,side,sequence])
        return tests



class HingeForm(NumericForm):
    """Execute Creator.exe's handlers and collect arguments sent to the viewer."""
    def __init__(self):
        super().__init__()
        self.form=self.obj("Form","frmHinge")
        self.set(self.form+0x92,"h",-1)
        self.set(0x5e017c,"4I",2,0,0,0)
        self.values={}

    def vb(self,fn):
        arg=self.arg
        if fn=="__vbaLateIdCallLd" and arg(2) in (28,30):
            name=self.text(arg(6))
            self.set(arg(0),"4I",3 if arg(2)==28 else 4,0,0,0)
            self.set(arg(0)+8,"i" if arg(2)==28 else "f",self.props[name])
            return arg(0),0
        if fn=="__vbaLateIdCallLd" and arg(2)==0x68030000:
            key=self.objects[arg(1)][1].split(".")[1].lower()
            self.set(arg(0),"4I",2,0,self.values[key],0)
            return arg(0),0
        if fn=="__vbaLateIdSt" and arg(1)==0x68030000:
            key=self.objects[arg(0)][1].split(".")[1].lower()
            kind=arg(2)&0xffff
            value=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+20,{2:"h",3:"i",4:"f",5:"d"}[kind])[0]
            if 0<=round(value)<=100:self.values[key]=round(value)
            self.events.append([key,value])
            return 0,6
        if fn=="__vbaLateIdCall" and self.objects[arg(0)][1]=="frmViz.Viz":
            assert arg(2)==3 and arg(1) in (29,31)
            field=self.text(arg(9))
            val=self.get(self.cpu.reg_read(UC_X86_REG_ESP)+24,"i" if arg(1)==29 else "f")[0]
            self.events.append([field,val])
            return 0,0
        return super().vb(fn)

    def com(self,slot):
        arg=self.arg
        if self.objects[arg(0)][1]=="frmViz" and slot==0x754:
            self.set(arg(1),"4I",8,0,self.bstr("Hinge"),0)
            return 0,2
        return super().com(slot)

    def initial(self,period,phase):
        self.props={"Mode":2,"PhysRMin":-80,"PhysRRange":170,"AutoRMin":-29,
                    "AutoRRange":102,"Period":period,"Phase":phase}
        self.events=[]
        self.values={}
        self.string=arena+0x8000
        self.set(0,"I",0)
        self.set(stack,"2I",self.stop,self.form)
        self.cpu.reg_write(UC_X86_REG_ESP,stack)
        # Stop only after all properties have been sent to the sliders.
        # The following instructions show the form and configure buttons.
        self.cpu.emu_start(0x57b8e0,0x57c6e3,count=30000)
        assert self.cpu.reg_read(UC_X86_REG_EIP)==0x57c6e3
        return [period,phase,self.values,self.events]

    def values_at(self,n):
        self.values.update(speedslider=n,startslider=n)
        self.invoke(0x57ac20,self.form)
        period=dict(self.events)["Period"]
        self.invoke(0x57b0e0,self.form)
        return [period,dict(self.events)["Phase"]]

    def angles(self,base,span,lo,hi,right):
        self.values.update(minangslider=lo,maxangslider=hi)
        self.set(self.form+0x54,"4i",3,0,base,0)
        self.set(self.form+0x64,"4i",3,0,span,0)
        self.invoke(0x57a610 if right else 0x579fe0,self.form)
        data=dict(self.events)
        return [self.values["minangslider"],self.values["maxangslider"],
                data.get("AutoRMin"),data["AutoRRange"]]


def form_tests(folder):
    vm=HingeForm()
    speed=[vm.values_at(n)for n in range(101)]
    angles=[]
    for base,span in [(-90,180),(0,360),(0,90),(-80,170),(0,180),(0,270),(0,120),(-180,180),(-90,90)]:
        for v in range(101):
            for lo,hi,right in [(v,100,False),(v,100-v,False),(100-v,v,True),(0,v,True)]:
                angles.append([base,span,lo,hi,right,vm.angles(base,span,lo,hi,right)])
    initial=[vm.initial(p,t) for p,t in speed+[(0,.32),(4000,0),(2000,.5),(10000,.7),(-4000,.15),(1234,.33)]]
    print(len(speed),"periods and phases,",len(angles),"hinge slider changes",flush=True)
    (folder/"hinge-form.json").write_text(json.dumps(dict(speed=speed,angles=angles,initial=initial),separators=(",",":")))


def record(folder):
    form_tests(folder)
    vm=Slider()
    assert vm.intervals==[1,1]
    results=[[blue,large,vm.test(blue,large)] for blue in [True,False]for large in [False,True]]
    print("Original VB5 sliders",vm.moves,"events and",vm.redraws,"clip writes",flush=True)
    (folder/"sliders.json").write_text(json.dumps(results,separators=(",",":")))


if __name__=="__main__":record(Path("analysis/cad"))
