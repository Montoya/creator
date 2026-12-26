"""Record the projected, flat stud pattern from LEGO CAD 1000F5D0."""
from pathlib import Path
import json
import random
from scene_checks import arena, base, surface
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EIP
from shadow_checks import Shadow, cad, delta, console, api, scratch


class Ground(Shadow):
    def __init__(self):
        super().__init__()
        self.set(cad + 0x1b6d8, "I", 80)
        self.set(cad + 0x1b6e0, "f", 80)
        self.set(cad + 0x3b9e4, "I", 1)
        self.set(api + 0x390, "I", scratch + 0x80)
        self.set(scratch + 0x80, "B", 41)
        # No parent in these tests, so the console already contains the
        # absolute position. All matrix and clipping work stays in the DLL.
        self.hooks[delta + 0xe850] = self.absolute
        self.cpu.hook_add(UC_HOOK_CODE, self.callback, begin=cad + 0xe850, end=cad + 0xe850)

    def absolute(self):
        for i,v in enumerate(self.eye):
            self.set(self.arg(i), "i", v)
        return 0

    def ground(self):
        if self.arg(0)==8:
            p=self.arg(1)
            ink,n=self.get(p+3,"BH")
            assert ink in (41,42) and self.arg(2)==n*20+6
            self.rings.append([ink,[list(self.get(p+6+20*i,"hh"))for i in range(n)]])
        return 0

    def capture(self,w,h,eye,angles):
        self.positions=False
        self.eye=eye
        self.set(console+0x36,'3i',*eye)
        self.camera(w,h,eye,angles,True)
        self.rings=[]
        try:
            self.execute(delta+0xf5d0)
        except Exception:
            print("CAD instruction",hex(self.cpu.reg_read(UC_X86_REG_EIP)),flush=True)
            raise
        return self.rings

    def paint(self,renderer,w,h,eye,angles,window):
        # The horizon has been drawn into GRMIX's buffer. ProjectFloor
        # then submits type 8 objects (20 bytes per vertex) with the
        # ordinary solid-face convention. The 2D horizon API would grow
        # inclusive edges by a pixel and close the gaps between studs.
        self.saved_window=window
        header=arena+0xc0000
        renderer.set(base+0x2955c,'I',0)
        for ink,ring in self.capture(w,h,eye,angles):
            colour=renderer.get(base+0x57180+4*ink,"I")[0]
            renderer.set(header,"HBBH",0,0,ink,len(ring))
            for j,(x,y) in enumerate(ring):
                renderer.set(header+6+j*20,"hh3fI",x,y,0,0,0,colour)
            renderer.execute(0xd460,len(ring),header+6,header)
        return bytes(renderer.cpu.mem_read(surface,w*h*renderer.stride))


def examples():
    rng=random.Random(0x1000f5d0)
    for w,h in [(475,354),(608,453),(98,68),(224,164),(640,480)]:
        yield w,h,[2006019,4226,2004955],[0,0,0,4551,0,0]
        for y in [28,80,140,391,704,1427,2381,3104,3701,4018,4273,5125,8031,10000]:
            x,z=[rng.randrange(1990000,2015000) for _ in range(2)]
            pitch,yaw,roll=rng.randrange(200,16384),rng.randrange(-32768,32768),rng.randrange(-3000,3000)
            yield w,h,[x,y,z],[0,yaw,0,pitch,0,roll]


def record(out):
    renderer=Ground()
    rows=[[*args,renderer.capture(*args)]for args in examples()]
    (out/"floor.json").write_text(json.dumps(rows,separators=(",",":")))
    print(len(rows),"CAD floor views,",sum(len(r[-1])for r in rows),"polygons")


if __name__ == "__main__":
    record(Path("analysis/cad"))
