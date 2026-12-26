"""Compare CAD's original selection wrappers against the full GRMIX pipeline.

The isolated viewer projects and orders the opening world. The embedded
CAD routines then splice their lines into that list before GRMIX draws it.
No display calls, executable entry points or Windows files are needed.
"""
import json
from pathlib import Path
from unicorn import UC_HOOK_CODE
from unicorn.x86_const import UC_X86_REG_EAX, UC_X86_REG_EIP
import vrt
from floor_checks import Ground
from shadow_checks import cad, delta, scratch, api, display, head, console
from model_checks import depth, base, world


class Selection(Ground):
    def __init__(self):
        super().__init__()
        self.hooks[delta+0x1260] = self.translate
        self.cpu.hook_add(UC_HOOK_CODE, self.callback, begin=cad+0x1260, end=cad+0x1260)
        self.set(cad+0x1bcd8,'III',scratch+0x10000,0,4096)

    def translate(self):
        oid=self.arg(3)&65535
        for i,n in enumerate(self.boxes[oid][:3]):
            p=self.arg(i)
            self.set(p,'i',self.get(p,'i')[0]+n)
        return 1

    def boxes_for(self,wld):
        nodes=vrt.objects(wld)
        parents=vrt.parent_offsets(nodes)
        self.boxes={}
        for p,(node,*_) in nodes.items():
            if node["flags"][0]&7 not in (2,6):
                continue
            # For these tests the ancestors are translated assemblies.
            pos=list(node['pos'])
            q=parents.get(p)
            while q:
                parent=nodes[q][0]
                if any(parent.get('rot',())):
                    break
                pos=[a+b for a,b in zip(pos,parent['pos'])]
                q=parents.get(q)
            else:
                self.boxes[node['id']]=[*pos,*node['size']]

    def overlay(self,p):
        if not self.selected:
            return p
        self.cpu.reg_write(UC_X86_REG_EAX,api)
        self.fragment(delta+0x17a58,delta+0x17b06)
        self.set(cad+0x1bcdc,'I',0)
        self.set(cad+0x3c9b0,'3f',0,0,0)
        for oid in self.selected:
            self.execute(delta+0x10fe0,self.objects[oid][0])
        self.set(cad+0x3c9cc,'I',0)
        self.execute(delta+0xe520)
        self.set(cad+0x3c9bc,'I',self.execute(delta+0xe490))
        self.set(scratch+4,'I',display+0x400000)
        self.execute(delta+0xfc50,p,0)
        return self.get(head+18,'I')[0]

    def order(self,p):
        # Return the original object's ID with both passes and endpoint
        # words. The CAD wrapper itself does not own a world record.
        entries=[]
        while p:
            item,nxt,_,child,flags=self.get(p+6,'4IH')
            if p>=display+0x400000:
                record=self.get(child+6,'I')[0]
                oid=self.get(record+6,'H')[0]
                start=p+self.get(p+2,'H')[0]
                kind,length,count=self.get(start,'3H')
                assert kind==8 and length==6+46*count
                lines=[]
                for j in range(count):
                    at=start+6+46*j
                    lines.append([self.get(at+2,'B')[0],*self.get(at+6,'hhf'),*self.get(at+26,'hhf')])
                entries.append([oid,flags,lines])
            if child:
                entries.extend(self.order(child))
            p=nxt
        return entries

    def selected_frame(self,w,h,eye,angles,ids):
        self.eye=eye
        self.selected=ids
        try:
            records,rgb,z=self.frame(w,h,eye,angles,[0,0,0])
        except Exception:
            print('Stopped at',hex(self.cpu.reg_read(UC_X86_REG_EIP)),flush=True)
            raise
        return [w,h,eye,angles,[self.boxes[i] for i in ids],records,rgb,z]


def record(folder):
    game=Selection()
    game.load("start")
    game.boxes_for(vrt.section(game.main,'WLD'))
    rows=[]
    truck=[1228,1246,1253,1265,1268,1275,1278,1281,1284,1287,1302,1305,2262,2266,2270,2280,2285,2287,2289,2291,2295]
    for w,h in [(475,354),(608,453)]:
        for eye,angles in [
            ([2006019,4226,2004956],[0,0,0,4551,0,0]),
            ([2006600,1040,2007420],[0,4810,0,3560,0,0]),
            ([2009175,1518,2011520],[0,-25540,0,4920,0,0]),
        ]:
            for group in [[],[1246],truck]:
                row=game.selected_frame(w,h,eye,angles,group)
                rows.append(row)
                print(w,h,eye,len(group),'wrappers',len(row[5]),flush=True)
                if len(group)==1 and eye[0]==2006019:
                    assert row[5], 'The spotlighted part was not found'
    (folder/'driver-outlines.json').write_text(json.dumps(rows,separators=(',',':')))


if __name__=='__main__':
    record(Path('analysis/cad'))
