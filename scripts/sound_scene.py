"""Keep the disc's SCL sound commands and DirectSound driver live
while the scene is in motion. The game clock advances the PCM cursors.
"""
from sound_device import Device
from native_checks import base
from fixtures import compressed_reference
import json

class SoundScene:
    def __init__(self,vm):
        self.vm=vm
        self.driver=Device(vm.main)
        self.driver.set(0x10007218,"2B",96,32)
        self.voices={}
        self.events=[]
        self.frames=[]
        self.calls={k:vm.get(0x4b1138+4*k,'I')[0]for k in (368,369,371,372,754)}

    def bind(self):
        vm=self.vm
        for k,fn in self.calls.items():
            vm.set(0x4b1138+4*k,'I',fn)
        device=0xa7e000
        self.result=device+0x100
        vm.set(0x51bfc6,"B",1)
        vm.set(0x59dc00,"B",0)
        vm.set(0x59d7e0,"I",device)
        vm.set(device+12,"I",0x401010)
        vm.set(device+24,"I",0x401020)
        vm.intercept(0x401010,self.note)
        vm.intercept(0x401020,self.edit)
        vm.hooks[base+0x1740]=self.cad

    def cad(self):
        # LEGOCAD uses the four arguments of the SCL command for each
        # of the three notes of ApplyBlast.
        values=[self.vm.arg(i) for i in range(4)]
        self.vm.blast_sounds.append(values)
        sample,pitch,level,channel=values
        return self.message(bytes([5,0xc0|channel,sample,0x90|channel,pitch,level]))

    def answer(self,value):
        self.vm.set(self.result,"i",value)
        return self.result

    def source(self):
        return self.vm.name(self.vm.get(0x54f890,"H")[0])

    def note(self):
        vm=self.vm
        src=vm.arg(0)
        size=vm.get(src,"B")[0]
        data=bytes(vm.cpu.mem_read(src,size+1))
        return self.answer(self.message(data))

    def message(self,data):
        dev=self.driver
        dev.now=self.vm.clock
        size=data[0]
        prior=dev.count
        handle=dev.send(data)
        if size in (5,8):
            if dev.count>prior:
                self.voices[handle]=dev.count
                channel=data[-3]&15
                sample=dev.get(0x10007220+channel,"B")[0]
                pan=dev.get(0x10007210+channel,"B")[0]
                self.events.append([self.source(),0,dev.count,sample,channel,data[-2]&127,data[-1]&127,pan])
            elif handle in self.voices:
                self.events.append([self.source(),6,self.voices[handle]])
        return handle

    def edit(self):
        vm=self.vm
        dev=self.driver
        dev.now=vm.clock
        p=vm.arg(0)
        handle,op,value=vm.get(p,"iHi")
        result=dev.send(vm.cpu.mem_read(p,10),True)
        if result==-1:return 0
        voice=self.voices[handle]
        if op==0x8000:self.events.append([self.source(),5,voice,result])
        else:self.events.append([self.source(),op,voice,value])
        return self.answer(result)

    def frame(self):
        self.driver.update(self.vm.clock)
        self.frames.append(self.events)
        self.events=[]

    def save(self,out,label):
        with compressed_reference(out/("audio-ride-"+str(label)+".json.gz"))as f:
            json.dump(self.frames,f,separators=(",",":"))
        print("Sound commands",sum(map(len,self.frames)),len(self.voices),flush=True)
