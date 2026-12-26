"""Run the disc's sound driver with simulated DirectSound buffers.

Only the device and Win32 services are replaced. SS3D generates messages,
DSOUND.DEV allocates handles, starts and retires voices, assigns routing,
processes edits and checks remaining PCM bytes.
"""
from engine_checks import Engine,arena,stack
from unicorn import UC_HOOK_CODE,UC_PROT_READ,UC_PROT_WRITE
from unicorn.x86_const import UC_X86_REG_EAX,UC_X86_REG_EIP,UC_X86_REG_ESP
import vrt,wave

class Device(Engine):
    packet=arena+1024
    def __init__(self,main):
        super().__init__("dsound.dev")
        self.now=0
        self.events=[]
        self.slots={}
        self.count=0
        self.heap=arena+0x40000
        self.proxy=0x10001008
        self.hooks[0x10005e30]=self.truncate
        self.cpu.hook_add(UC_HOOK_CODE,self.callback,begin=0x10005e30,end=0x10005e30)
        self.method(0x10006014,2,self.alloc)
        self.method(0x1000604c,4,lambda *args:1)
        self.method(0x10006050,2,lambda *args:1)
        self.set(0x10008660,"I",arena+0x1000)
        self.set(arena+0x1424,"I",arena+0x1500)
        self.set(0x10007ff8,"I",arena+0x1600)
        self.set(arena+0x1600,"I",arena+0x1700)
        self.method(arena+0x1714,3,self.duplicate)
        table=arena+0x1800
        self.method(table+0x08,1,lambda obj:0)
        self.method(table+0x10,3,self.cursor)
        self.method(table+0x24,2,self.status)
        self.method(table+0x30,4,self.start)
        self.method(table+0x3c,2,self.command(3))
        self.method(table+0x40,2,self.command(2))
        self.method(table+0x44,2,self.command(1))
        self.method(table+0x48,1,self.stop_voice)
        snd=vrt.section(main,"SND")
        samples=0x1000000
        self.cpu.mem_map(samples,(len(snd)+4095)&~4095,UC_PROT_READ|UC_PROT_WRITE)
        self.cpu.mem_write(samples,snd)
        self.set(0x100071f4,"I",samples)
        self.set(0x100070e8,"I",1)
        self.call(0x10001950,samples+256,0)
        for i in range(82):
            source=0x10007650+i*16
            assert self.get(source,"I")[0]==1
            self.set(source+12,"I",source)
            # SCL 1567 has already loaded the five supplied AV files.
            # Their headers supersede the placeholders in the VRT.
            if i<5:
                with wave.open("analysis/game/content/av/"+str(i+1)+".wav")as f:
                    assert f.getnchannels()==1 and f.getframerate()==22050
                    size=f.getnframes()*f.getsampwidth()
                    header=arena+0x2800+16*i
                    self.set(header,"HIH",f.getsampwidth()-1,size+12,52)
                    self.set(source+4,"2I",header,size)

    def call(self,address,*args):
        self.set(stack,'I'*(1+len(args)),self.stop,*(i&0xffffffff for i in args))
        self.cpu.reg_write(UC_X86_REG_ESP,stack)
        try:
            self.cpu.emu_start(address,self.stop,count=100000)
            assert self.cpu.reg_read(UC_X86_REG_EIP)==self.stop
        except Exception:
            print("Audio driver",hex(address),hex(self.cpu.reg_read(UC_X86_REG_EIP)),flush=True)
            raise
        return self.cpu.reg_read(UC_X86_REG_EAX)

    def method(self,ptr,n,fn):
        address=self.proxy
        self.proxy+=4
        def invoke(cpu,addr,size,ctx):
            esp=cpu.reg_read(UC_X86_REG_ESP)
            value=fn(*self.get(esp+4,str(n)+"I"))
            cpu.reg_write(UC_X86_REG_EAX,value or 0)
            cpu.reg_write(UC_X86_REG_ESP,esp+4*n+4)
            cpu.reg_write(UC_X86_REG_EIP,self.get(esp,'I')[0])
        self.cpu.hook_add(UC_HOOK_CODE,invoke,begin=address,end=address)
        self.set(ptr,"I",address)

    def alloc(self,flags,size):
        ptr=self.heap
        self.heap+=(size+15)&~15
        assert self.heap<stack-0x2000
        return ptr

    def duplicate(self,dev,source,out):
        i=(source-0x10007650)//16
        self.count+=1
        buf=arena+0x3000+self.count*8
        self.set(out,"I",buf)
        self.set(buf,"I",arena+0x1800)
        ptr,size=self.get(source+4,"2I")
        stride=self.get(ptr,"H")[0]+1
        self.slots[buf]=dict(index=self.count,stride=stride,frames=size//stride,playing=False,loop=False,position=0,hz=0,time=self.now)
        self.events.append([0,self.count,i+1])

    def advance(self,obj):
        slot=self.slots[obj]
        if slot["playing"]:
            pos=slot["position"]+(self.now-slot["time"])*slot["hz"]
            end=1000*slot["frames"]
            if pos>=end:
                if slot["loop"]:pos%=end
                else:
                    pos=end
                    slot["playing"]=False
            slot["position"]=pos
        slot["time"]=self.now
        return slot

    def cursor(self,obj,a,b):
        slot=self.advance(obj)
        pos=(slot["position"]//1000)*slot["stride"]
        for p in (a,b):
            if p:self.set(p,"I",pos)

    def status(self,obj,out):
        s=self.advance(obj)
        self.set(out,"I",(5 if s["loop"] else 1) if s["playing"] else 0)

    def command(self,kind):
        def edit(obj,value):
            slot=self.advance(obj)
            if kind==1:slot["hz"]=value
            self.events.append([kind,slot["index"],value if value<2**31 else value-2**32])
        return edit

    def start(self,obj,a,b,loop):
        slot=self.advance(obj)
        slot.update(playing=True,loop=bool(loop))
        self.events.append([4,slot["index"],loop])

    def stop_voice(self,obj):
        slot=self.advance(obj)
        slot["playing"]=False
        self.events.append([6,slot["index"]])

    def send(self,data,edit=False):
        self.cpu.mem_write(self.packet,bytes(data))
        p=self.call(0x10001430 if edit else 0x10001180,self.packet)
        return self.get(p,'i')[0] if p else -1

    def update(self,millis):
        self.now=millis
        self.call(0x10002e60)
