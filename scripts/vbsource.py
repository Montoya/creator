"""Recover the decisions and side effects in Creator.exe's VB5 procedures.

The output is address-linked pseudocode. Infer only values common to all
incoming paths. A variable is shown by its storage slot if the original
debug symbol is unavailable. Keep native addresses for unresolved operands.
"""
import re
import struct
import json
from dataclasses import dataclass
from collections import Counter,defaultdict,deque
from vbflow import normal,signature

# Inferred names. Configuration reads and literal paths at 005AE740
# identify the folders. 005B0550, 005B0A20 and the two frmWiz handlers
# share a sound handle and separate prompt and narration flags.
GLOBALS={
    0x5e0024:'Opening',0x5e0068:'RendererSetting',0x5e0072:'FormSaved',
    0x5e0074:'InstallPath',0x5e0078:'GameLanguage',0x5e007c:'CDDrive',
    0x5e0088:'DisplayWidth',0x5e008c:'WorldFolder',0x5e0090:'SceneryFolder',
    0x5e0094:'BrickFolder',0x5e0098:'ActionFolder',0x5e009c:'TransportFolder',
    0x5e00a0:'ColourFolder',0x5e00a4:'MinifigFolder',0x5e00a8:'AssemblyFolder',
    0x5e00ac:'MyWorldsFolder',0x5e00b0:'MyModelsFolder',0x5e00b8:'WizardPrompt',
    0x5e014c:'ToyBoxTopic',0x5e017c:'HelpMode',0x5e018c:'HelpTopic',
    0x5e0324:'WizardSound',0x5e0334:'SpeakingHelp',
    0x5e06e4:'FirstWare',0x5e06f4:'LastWarePage',0x5e0724:'ScrollStep',
    # The DemoShield command line uses the same two coordinates for
    # both installation paths. 005ADEA0 centres the forms separately.
    0x5e0048:'TutorialLeft',0x5e004c:'TutorialTop',0x5e0054:'BrowserCommand',
    0x5e01a0:'DesktopLeft',0x5e01b0:'DesktopTop',0x5e02a0:'WindowsDirectory',
    0x5e054c:'InstanceEvent',0x5e0550:'WindowsDirectoryBuffer',
    # frmViz.GetMovementValues and the Build, Play and Settings forms.
    0x5e006e:'ShowActionButton',0x5e0070:'FileControlsLocked',
    0x5e00bc:'NavigationSpeed',0x5e011c:'NavigationMode',
    0x5e0224:'SelectMode',0x5e0284:'LastToolbarHover',0x5e0288:'ErrorMode',
    0x5e02d0:'DetonatorSound',0x5e059c:'EditToolsDisabled',
    0x5e059e:'ModeSwitchWasEnabled',0x5e05a0:'PointerName',
    # 005C0AF0 reads the same slot for certain pairs of categories.
    # Keep the aliasing visible and leave single unproven uses unnamed.
    0x5e063c:'PendingImport',0x5e065c:'BrickColourStart',0x5e0670:'WareFilename',
    0x5e0680:'ActionBrickStart',0x5e0690:'ChassisStart',0x5e06a0:'WorldStart',
    0x5e06b0:'ModelKitStart',0x5e06c0:'MinifigStart',0x5e06d0:'MyWorldStart',
    0x5e06e0:'MyModelStart',0x5e0728:'RefreshShelf',0x5e072c:'ToyBoxPage',
    0x5e0730:'LastLegoTopic',0x5e0734:'LastSavedTopic',
    0x5e0774:'ScrollHandleHeight',0x5e0784:'ScrollTrackWidth',0x5e0794:'ScrollTrackHeight',
}
NEG={'Is':'IsNot','IsNot':'Is','=':'<>','<>':'=','>=':'<','<':'>=','>':'<=','<=':'>'}
CC={'e':'=','ne':'<>','ge':'>=','le':'<=','l':'<','g':'>','a':'>','b':'<','ae':'>=','be':'<='}
NUMBER=re.compile(r'-?(?:0x[0-9a-f]+|[0-9]+)$')
BASE=re.compile(r'\[(e..)(?: ([-+]) (0x[0-9a-f]+|[0-9]+))?\]$')
ABS=re.compile(r'\[(0x[0-9a-f]+)\]')
REG=re.compile(r'e?(?:[abcd][xhl]|[sd]i)$')
PROMOTE={s+w:'e'+s+'x' for s in 'abcd' for w in 'xhl'}
PROMOTE.update(si='esi',di='edi')


@dataclass(frozen=True)
class Ref:
    slot:object


@dataclass(frozen=True)
class UpperDouble:
    field:str


@dataclass(frozen=True)
class ArrayPointer:
    name:str
    width:int
    lower:int

    def item(self,offset=0):
        if isinstance(offset,int) and offset%self.width==0:
            index=self.lower+offset//self.width
        elif isinstance(offset,str) and (m:=re.fullmatch(r'\((.+) \* '+str(self.width)+r'\)',offset)):
            index=expr(m[1],'+',self.lower)
        elif offset is not None:
            index=expr(expr(offset,'\\',self.width),'+',self.lower)
        else:return
        return f'{self.name}({text(index)})'


@dataclass(frozen=True)
class JoinedVariant:
    value:object


@dataclass(frozen=True)
class Difference:
    a:object
    b:object


@dataclass(frozen=True)
class Relation:
    a:object
    op:str
    b:object

    def reverse(self):
        if self.op in ('And','Or'):
            return Relation(self.a.reverse(),'Or' if self.op=='And' else 'And',self.b.reverse())
        return Relation(self.a,NEG[self.op],self.b)


def text(v):
    if v is None:return '?'
    if isinstance(v,Ref):return text(v.slot)
    if isinstance(v,ArrayPointer):return v.item()
    if isinstance(v,Difference):return f'({text(v.a)} - {text(v.b)})'
    if isinstance(v,Relation):
        if v.op in ('And','Or'):return f'({text(v.a)}) {v.op} ({text(v.b)})'
        return f'{text(v.a)} {v.op} {text(v.b)}'
    if isinstance(v,int) and 0x80000000<=v<=0xffffffff:v-=0x100000000
    if isinstance(v,float):return f'{v:.8g}'
    return str(v)


def quote(value):
    return '"'+value.replace('"','""').replace('\r\n','" & vbCrLf & "').replace('\n','" & vbLf & "').replace('\r','" & vbCr & "')+'"'


def condition(a,op,b):
    if isinstance(a,Difference) and b==0:
        return condition(a.a,op,a.b)
    if isinstance(a,Relation) and b==0 and op in ('=','<>'):
        return a if op=='<>' else a.reverse()
    if isinstance(a,int) and not isinstance(b,int) and op in ('=','<>'):
        a,b=b,a
    return Relation(a,op,b)


def expr(a,op,b):
    if a is None or b is None:return
    if op=='+'and isinstance(b,ArrayPointer):a,b=b,a
    if op=='+'and isinstance(a,ArrayPointer):return Ref(a.item(b))
    if op=='+' and isinstance(a,Ref) and str(a.slot).endswith('.field_0') and isinstance(b,int):
        return Ref(with_offset(a.slot,b))
    if isinstance(a,int) and isinstance(b,int):
        if op=='+':return a+b
        if op=='-':return a-b
        if op=='*':return a*b
        if op=='And':return a&b
        if op=='Or':return a|b
        if op=='Xor':return a^b
    if b==0 and op in ('+','-','Or','Xor'):return a
    if isinstance(a,Relation) and isinstance(b,Relation) and op in ('And','Or'):
        return Relation(a,op,b)
    if len(text(a))+len(text(b))>=512:return
    if op=='-':return Difference(a,b)
    return f'({text(a)} {op} {text(b)})'


def local(n):
    return f't{-n:X}' if n<0 else f'arg_{n:X}'


def global_name(n):
    return GLOBALS.get(n,f'g_{n:06X}')


def first_pc(g,i):
    return g.code[i][0]


def double_tests(graph,project):
    """Locate the two integer comparisons VB uses for an exact Double."""
    # FSTP m64real stores both halves. For a value with zero low bits
    # VB checks the low DWORD with TEST before comparing the high one.
    # Preserve both branches, including the short circuit to cleanup.
    pairs={}
    slots=set()
    for i,(pc,op,dest,*args) in enumerate(graph.code):
        if op=='fstp' and dest.startswith('[ebp - ') and project.data[int(pc,16)-project.base]==0xdd:
            slots.add(-int(BASE.fullmatch(dest)[3],0))
        if op!='test' or args!=[dest] or i+3>=len(graph.code):continue
        branch,high,skip=graph.code[i+1:i+4]
        if branch[1]!='jne' or high[1]!='cmp' or skip[1]!='jne':continue
        if not high[2].startswith('[ebp - ') or not NUMBER.fullmatch(high[3]):continue
        low=-int(BASE.fullmatch(high[2])[3],0)-4
        if low in slots and len(graph.successors(i+2))==2:
            pairs[pc]=low,high[0]
    return pairs


def double_copies(graph,project):
    """Find two consecutive MOV pairs copying one x87 Double into an object."""
    copies={}
    for i,(pc,op,dest,*_) in enumerate(graph.code):
        if op!='fstp' or not dest.startswith('[ebp - ') or project.byte(int(pc,16))!=0xdd:continue
        seq=graph.code[i+1:i+5]
        if len(seq)!=4 or any(x[1]!='mov' for x in seq):continue
        lo,hi,write,upper=seq
        if lo[3]!=dest or (lo[2],hi[2])!=(write[3],upper[3]):continue
        if not REG.fullmatch(lo[2]) or not REG.fullmatch(hi[2]) or lo[2]==hi[2]:continue
        a,b,c,d=[BASE.fullmatch(x) for x in (dest,hi[3],write[2],upper[2])]
        if not all((a,b,c,d)) or b[1]!='ebp' or b[2]!='-' or c[1]!=d[1] or c[2]!='+' or d[2]!='+':continue
        if int(a[3],0)-int(b[3],0)!=4 or int(d[3],0)-int(c[3],0)!=4:continue
        copies[write[0]]=int(c[3],0),upper[0]
    return copies


def merge(before,after,joins=None,pc=None):
    merged={k:v for k,v in before.items() if after.get(k)==v}
    # At a real merge name the differing register or local only if the
    # two values are known. Keep a definition on each incoming edge.
    if joins is not None:
        for k in before.keys()&after.keys()-merged.keys():
            if isinstance(k,int) and k<0:slot=local(k)
            elif k in ('eax','ebx','ecx','edx','esi','edi'):slot=k
            elif isinstance(k,str)and k.startswith('var_')and k.endswith('+8')and Ref(k[:-2])in merged.get('@stack',()):slot=k[:-2]
            else:continue
            if isinstance(before[k],Ref) and isinstance(after[k],Ref):continue
            merged[k]=joins.setdefault(k,f'v_{pc}_{slot}')
    # Consumed stack VARIANTs cease to exist on this edge.
    for slot in list(merged):
        if isinstance(slot,str) and slot.startswith('var_')and Ref(slot.split('+')[0])not in merged.get('@stack',()):
            del merged[slot]
    return merged


@dataclass
class Result:
    lines:list
    test:object=None
    key:object=None


def names(procedures,graphs,controls):
    return {label:signature(label,g.code,controls) for label,g in graphs.items()}


def with_offset(key,n):
    if not n:return key
    if isinstance(key,int):return key+n
    if isinstance(key,str) and key.endswith('.field_0'):
        return key[:-1]+format(n,'X')
    if key is not None:return f'{key}+{n}'


class Procedure:
    def __init__(self,program,label):
        self.program=program
        self.label=label
        self.graph=g=program.graphs[label]
        self.doubles=double_tests(g,program.project)
        self.double_copies=double_copies(g,program.project)
        self.upper_words={}
        self.args=program.signatures[label]
        self.edges,self.guards,self.retained=normal(g)
        self.owner=label.split('.')[0]
        # Some module functions copy the return string from a local
        # into EAX immediately before the VB exception-frame epilogue.
        self.return_slot=None
        if self.owner=='Module':
            for i,(_,op,dest,*args) in enumerate(g.code):
                if op!='mov' or dest!='eax' or not args[0].startswith('[ebp - '):continue
                if [item[1]for item in g.code[i+1:i+8]]==['pop','pop','mov','pop','mov','pop','ret']:
                    self.return_slot=-int(BASE.fullmatch(args[0])[3],0)
        self.arrays={}
        self.static=None
        for block in program.project.storage.get(self.owner,[]):
            path='Me'
            if block['offset'] is not None:
                self.static=path=f"Me.field_{block['offset']:X}"
            for entry in block['entries']:
                if entry['kind']!='Array':continue
                ref=f"{path}.field_{entry['data']:X}"
                a=entry['array']
                self.arrays[ref]=ArrayPointer(ref,a['width'],a['lower'])
        self.rows={v['pc']:v for v in program.operations[label]}
        self.dispatch=defaultdict(list)
        for call in program.dispatch.get(label,[]):self.dispatch[call['pc']].append(call)
        self.argnames={}
        regs={}
        offset=8
        if self.owner!='Module':
            regs[8]='Me'
            offset+=4
        for name,kind in self.args:
            self.argnames[offset]=name
            regs[offset]=name if kind and not kind.startswith('ByRef') else Ref(name)
            offset+=4
        self.incoming=defaultdict(set)
        for start,targets in self.edges.items():
            for end in targets:self.incoming[end].add(start)
        self.joins={k:{}for k,src in self.incoming.items()if len(src)>1}
        self.paired_variants={}
        self.images=set()
        self.controltypes={}
        self.calls={}
        self.comparisons={}
        self.results={}
        self.member_sites={}
        self.walk(regs)

    def walk(self,entry):
        # Keep only facts on which all paths agree. Stack slots and the
        # status flags share the same join operation as the registers.
        inputs={0:entry}
        pending=deque([0])
        outputs={}
        visits=Counter()
        while pending:
            start=pending.popleft()
            visits[start]+=1
            assert visits[start]<150,(self.label,start)
            state=inputs[start].copy()
            walk=Block(self,state)
            end=self.graph.ends[start]
            for inst in self.graph.code[start:end]:walk.step(*inst)
            if self.retained.get(start)=='HRESULT':
                source=next(pc for pc,op,*_ in reversed(self.graph.code[:end]) if op=='call')
                walk.result.test=condition('HRESULT_'+source,'>=',0)
            elif self.retained.get(start)=='form':
                form=next(int(d,16) for _,op,d,*_ in self.graph.code[end:end+8] if op=='push' and d.startswith('0x') and int(d,16) in self.program.project.global_range)
                walk.result.test=condition(walk.name(form),'IsNot','Nothing')
            elif end-1 not in self.graph.handlers and (start in self.comparisons or len(self.edges[start])==2):
                walk.fold_boolean(start)
            self.results[start]=walk.result
            # A loop can invalidate an earlier register alias. Keep
            # only the final pass through each block, as for the code.
            self.member_sites[start]=walk.members
            outputs[start]=state
            for target in set(self.edges[start]):
                sources=[outputs[j] for j in sorted(self.incoming[target]) if j in outputs and target in self.edges[j]]
                updated=sources[0]
                for source in sources[1:]:
                    updated=merge(updated,source,self.joins.get(target),first_pc(self.graph,target))
                # Once a back edge has required a phi, keep that identity
                # even when a later visit makes both sources equal. Letting
                # the old and new temporary names alternate around a loop
                # prevents the state from reaching a fixed point.
                if target<=start and len(sources)>1:
                    for key,name in self.joins.get(target,{}).items():
                        if key in updated:updated[key]=name
                if len(sources)>1:
                    self.merge_values(target,sources,updated)
                if updated==inputs.get(target):continue
                inputs[target]=updated
                if target not in pending:pending.append(target)
        self.name_merges(outputs)

    def join_value(self,state,reg):
        if isinstance(reg,tuple):
            kind,location=reg
            if kind=='fp':return state['@float'][location]
            if kind=='long':
                tag,value=location
                raw=state.get(value)
                if state.get(tag)==3 and not isinstance(raw,Ref):return raw
                if state.get(tag)==0x4003 and isinstance(raw,Ref):return Block(self,state).deref(raw)
                return
            return Block(self,state).deref(location,True)
        return state.get(reg)

    def merge_values(self,target,sources,updated):
        # Conditional code can leave the same x87 stack depth with
        # different values. VB also passes a mixture of by-value and
        # by-reference VARIANTs through a single call after a branch.
        slots=self.joins[target]
        pc=first_pc(self.graph,target)
        def joined(key,suffix):
            choices=[self.join_value(s,key)for s in sources]
            if None in choices:return
            if len(set(choices))==1:return choices[0]
            return slots.setdefault(key,'v_'+pc+'_'+suffix)
        # For a late-bound call VB may either pass a VARIANT array
        # element itself or pass a temporary VT_VARIANT | VT_BYREF
        # containing its address. Keep the element across that join
        # only when every incoming pointer denotes the same subscript.
        for reg in ('eax','ebx','ecx','edx','esi','edi'):
            if reg in updated:continue
            elements=set()
            for s in sources:
                ref=s.get(reg)
                if isinstance(ref,Ref) and s.get(ref.slot)==0x400c:
                    ref=s.get(with_offset(ref.slot,8))
                if not isinstance(ref,Ref) or not re.fullmatch(r't[0-9A-F]+\(.+\)',str(ref.slot)):break
                elements.add(ref)
            else:
                if len(elements)==1:updated[reg]=elements.pop()
        depths={len(s.get('@float',())) for s in sources}
        if len(depths)==1 and '@float'not in updated and 0 not in depths:
            updated['@float']=tuple(joined(('fp',i),'fp'+str(i)) for i in range(depths.pop()))
        for ref in updated.get('@stack',()):
            if isinstance(ref,Ref)and str(ref.slot).startswith('var_') and ref.slot not in updated:
                value=joined(('variant',ref),ref.slot+'_value')
                if value is not None:updated[ref.slot]=JoinedVariant(value)
        # A handler can construct one VARIANT after a branch by
        # joining its type and payload in separate registers. Resolve
        # the pointed-to Long on the matching path only.
        if len(sources)>1:
            regs=[r for r in ('eax','ebx','ecx','edx','esi','edi') if r in slots and updated.get(r)==slots[r]]
            for tag in regs:
                if {s.get(tag) for s in sources}!={3,0x4003}:continue
                for value in regs:
                    if value==tag:continue
                    key=slots[tag],slots[value]
                    resolved=joined(('long',(tag,value)),value+'_long')
                    if resolved is not None:self.paired_variants[key]=resolved
                    else:self.paired_variants.pop(key,None)
        for reg,name in slots.items():
            if updated.get(reg)==name:
                kinds={self.controltypes.get(s.get(reg)) or self.program.formtypes.get(str(s.get(reg)).split('(')[0]) for s in sources}
                if None not in kinds and len(kinds)==1:self.controltypes[name]=kinds.pop()
                else:self.controltypes.pop(name,None)
            if updated.get(reg)==name and all('.ListImages('in str(s.get(reg)) and str(s.get(reg)).endswith(')')for s in sources):
                self.images.add(name)

    def name_merges(self,outputs):
        pending=[]
        names={}
        for end,slots in self.joins.items():
            if end not in outputs:continue
            for reg,name in slots.items():
                names[name]=[(i,self.join_value(outputs[i],reg)) for i in self.incoming[end] if i in outputs]
        def uses(line):
            pending.extend(re.findall(r'\bv_[0-9a-f]{8}_\w+',line))
        for result in self.results.values():
            uses(text(result.test))
            uses(text(result.key))
            for _,line in result.lines:uses(line)
        writes=defaultdict(list)
        while pending:
            name=pending.pop()
            for i,value in names.pop(name,[]):
                if value==name:continue
                frame=Block(self,outputs[i])
                rhs='AddressOf('+text(frame.name(value.slot))+')' if isinstance(value,Ref) else text(frame.literal(value))
                write=name+' = '+rhs
                writes[i].append(write)
                uses(write)
        for i,items in writes.items():
            pc=first_pc(self.graph,self.graph.ends[i]-1)
            for write in sorted(items):
                self.results[i].lines.append((pc,write))


# Excludes the COM receiver and the final out-parameter for ScaleX/Y.
SLOT_ARGUMENTS={'ScaleX':3,'ScaleY':3,'Move':4,'Show':2,'Hide':0,'Refresh':0,'SetFocus':0}


class Block:
    def __init__(self,proc,state):
        self.proc=proc
        self.program=proc.program
        self.state=state
        self.result=Result([])
        self.members=set()
        self.stack=list(state.get('@stack',()))
        self.pc=''

    def name(self,n):
        if isinstance(n,int):
            if n>=0x400000:return self.program.globals.get(n,global_name(n))
            return self.proc.argnames.get(n,local(n))
        return n

    def address(self,arg):
        if m:=ABS.match(arg):return int(m[1],16)
        if m:=re.fullmatch(r'\[(e..) \+ (e..)(?:\*([1248]))?\]',arg):
            base=self.state.get(m[1])
            index=self.state.get(m[2])
            if isinstance(base,ArrayPointer):return base.item(expr(index,'*',int(m[3]or '1')))
            if not m[3] and isinstance(index,ArrayPointer):return index.item(base)
            return
        if not (m:=BASE.fullmatch(arg)):return
        reg,sign,amount=m.groups()
        delta=(-1 if sign=='-'else 1)*int(amount or '0',0)
        if reg=='ebp':return delta
        src=self.state.get(reg)
        if isinstance(src,ArrayPointer):return src.item(delta)
        if isinstance(src,Ref):return with_offset(src.slot,delta)
        if isinstance(src,str)and re.fullmatch('t[0-9A-F]+',src)and 0<=delta<0x200:
            return 'Deref('+src+' + '+str(delta)+')'
        if src=='Me' and 0x30<=delta<=0x1000:
            self.members.add((self.pc,delta))
            return 'Me.field_'+format(delta,'X')
        if isinstance(src,str) and src.startswith('Me.field_')and 0<=delta<=0x1000:
            return src+'.field_'+format(delta,'X') if delta else 'Deref('+src+')'
        if isinstance(src,int) and src in self.program.project.global_range:return src+delta

    def read(self,arg):
        if NUMBER.fullmatch(arg):
            value=int(arg,0)
            return -1 if value==0xffffffff else value
        if arg=='esp':return self.state.get('esp')
        if REG.fullmatch(arg):return self.state.get(PROMOTE.get(arg,arg))
        slot=self.address(arg)
        if slot is None:return
        if slot in self.state:return self.state[slot]
        if slot in self.proc.arrays:return self.proc.arrays[slot]
        if isinstance(slot,int) and slot>=0x400000:
            return self.program.imports.get(hex(slot),self.name(slot))
        if isinstance(slot,str) and slot.startswith('var_'):return
        return self.name(slot)

    def literal(self,v):
        if isinstance(v,int) and hex(v) in self.program.literals:
            return quote(self.program.literals[hex(v)])
        return v

    def deref(self,v,variant=False):
        if isinstance(v,Ref):key=v.slot
        elif isinstance(v,int) and v in self.program.project.global_range:key=v
        else:return self.literal(v)
        kind=self.state.get(key)
        if variant and isinstance(kind,JoinedVariant):return kind.value
        if variant and isinstance(kind,int):
            data=self.state.get(with_offset(key,8))
            if kind&0x4000 and (isinstance(data,Ref) or isinstance(data,int) and data in self.program.project.global_range):return self.deref(data)
            if kind&0xff in (2,3,8,9,11,17) and data is not None:
                if kind&0xff==8:return self.literal(data)
                if (kind&0xff) in (2,11) and isinstance(data,int):return (data+32768)%65536-32768
                return data
            if kind&0xff in (4,5) and data is not None:
                if not isinstance(data,int):return data
                raw=struct.pack('<I',data&0xffffffff)
                if kind&0xff==4:return struct.unpack('<f',raw)[0]
                hi=self.state.get(with_offset(key,12))
                if isinstance(hi,int):return struct.unpack('<d',raw+struct.pack('<I',hi&0xffffffff))[0]
            if kind&0xff in (2,3,4,5,8,9,11,17) and data is None and kind>=0x8000:
                return self.name(with_offset(key,8))
            if kind&0xff==10 and data==0x80020004:return 'Missing'
        if isinstance(key,int) and key in self.program.project.global_range:return self.name(key)
        if isinstance(key,str) and key.startswith('var_'):
            # A computed VARIANT may already be a symbolic expression by
            # the time VB copies its four words onto the late-call stack.
            # VT_EMPTY has no payload. The words after the type can
            # still contain uninitialised data from the caller's frame.
            if kind==0:return 'Empty'
            if isinstance(kind,str) and re.fullmatch(r't[0-9A-F]+\(.+\)',kind):
                if all(self.state.get(with_offset(key,n))==with_offset(kind,n) for n in (4,8,12)):
                    return kind
            if isinstance(kind,str) and (kind.startswith('(') or re.fullmatch(r't[0-9A-F]+',kind)):return kind
            data=self.state.get(with_offset(key,8))
            if isinstance(kind,str)and kind.startswith('v_') and data is not None:
                if (kind,data) in self.proc.paired_variants:return self.proc.paired_variants[kind,data]
                return 'Variant('+kind+', '+text(data)+')'
            return
        return self.literal(kind)if kind is not None else self.name(key)

    def record(self,statement):
        self.result.lines.append((self.pc,statement))

    def put(self,key,value):
        if key is None:return
        if key in self.proc.argnames and self.state.get(key)==self.proc.argnames[key]:
            self.record(self.name(key)+' = '+text(self.literal(value)))
            return
        if isinstance(key,str)and re.fullmatch(r't[0-9A-F]+\(.+\)',key)and value is not None:
            self.record(key+' = '+text(self.literal(value)))
            return
        if self.program.globals.get(key)=='CompletionFlag' and value in (0,-1,65535):
            value=bool(value)
        if (isinstance(key,int) and key in self.program.project.global_range or
            isinstance(key,str) and (key.startswith('Me.field_')or key in self.proc.argnames.values())):
            # MOV leaves the flags intact. If the tested expression
            # has just been stored in its own field, the next branch
            # sees the new value, not a second increment or decrement.
            flags=self.state.get('@flags')
            if flags and flags[0]==value and self.name(key) in text(value):
                self.state['@flags']=(self.name(key),flags[1])
            self.record(self.name(key)+' = '+text(self.literal(value)))
            return
        if value is None:self.state.pop(key,None)
        else:self.state[key]=value

    def store(self,ref,value):
        if isinstance(ref,Ref):self.put(ref.slot,value)
        # The first array element is passed as the data pointer
        # itself. Later elements use LEA or ADD with the byte offset.
        elif isinstance(ref,ArrayPointer):self.put(ref.item(),value)
        elif isinstance(ref,int) and ref in self.program.project.global_range:self.put(ref,value)

    def arg(self,index):
        if index<len(self.stack):return self.stack[-1-index]

    def test(self,cc):
        if cc not in CC or '@flags'not in self.state:return
        a,b=self.state['@flags']
        return condition(a,CC[cc],b)

    def fold_boolean(self,start):
        # VB turns x87 flags into an integer using two short arms. Keep
        # the original comparison through the subsequent Free* calls.
        proc=self.proc
        g=proc.graph
        code=g.code
        j=g.ends[start]-1
        if not self.result.test or code[j][1]not in ('je','jne'):return
        taken,fall=g.successors(start)
        target=None
        a=code[fall]
        b=code[taken]
        if (code[j][1]=='je' and a[1]=='lea' and b[1]=='lea' and a[3]==b[3] and
            g.ends[taken]-taken==4 and code[taken+2][1]=='mov' and code[taken+2][3]=='0x400c'
            and g.successors(taken)==g.successors(fall)):
            # Forward either the existing ByRef variant or a wrapper
            # referencing the same value.
            ref=Ref(self.address(a[3]))
            target=a[2]
            val=ref
            join=g.successors(taken)
        elif a[1]=='mov' and a[3]=='1' and b[1:]==('xor',a[2],a[2]):
            if (g.ends[fall]!=fall+2 or g.ends[taken]!=taken+1 or
                g.successors(fall)!=g.successors(taken)):return
            target=a[2]
            val=self.result.test.reverse()
            join=g.successors(fall)
        elif code[j-1][1:3]==('test','ah') and code[j][1]=='jne' and a[1]=='mov' and g.ends[fall]==taken==fall+1:
            if self.read(a[2])!=1 or self.read(a[3])!=0:return
            target=self.address(a[2])
            val=self.result.test
            join=[taken]
        if target is None:return
        self.put(target,val)
        proc.edges[start]=join
        proc.incoming[join[0]].add(start)
        proc.comparisons[start]=self.name(target)

    def step(self,pc,op,dest,*tail):
        self.pc=pc
        s=self.state
        reg=PROMOTE.get(dest,dest)
        if op=='mov' and tail==('esp',) and dest.startswith('[ebp - '):
            # VB records the base of the evaluation stack in the frame
            # after saving the exception record and nonvolatile registers.
            self.stack.clear()
            for key in ('@stack','esp'):s.pop(key,None)
            return
        if op=='push':
            self.stack.append(self.read(dest))
            self.stack=self.stack[-48:]
            s['@stack']=tuple(self.stack)
            return
        if op=='call':
            if dest=='0x402370':
                # __vbaChkstk reserves the local frame, or a VARIANT
                # argument when the compiler asks for just 16 bytes.
                self.proc.calls[pc]=('__vbaChkstk',0)
                if s.get('eax')==16:self.step(pc,'sub','esp','0x10')
                return
            self.call(dest)
            s['@stack']=tuple(self.stack)
            s.pop('@flags',None)
            return
        if op=='jmp':
            if '*'in dest:self.result.key=self.read(dest[1:4])
            elif dest.endswith(' __vbaEnd'):self.record('End')
            return
        if op.startswith('j'):
            self.result.test=self.test(op[1:])
            return
        if op.startswith('ret'):return
        if dest=='esp':
            if op=='sub' and tail==('0x10',):
                value=Ref('var_'+str(len(self.stack)))
                for shift in range(0,16,4):
                    s.pop(with_offset(value.slot,shift),None)
                s['esp']=value
                self.stack.append(value)
                s['@stack']=tuple(self.stack)
            elif op=='sub' and tail==('8',):
                self.stack.append(None)
                s['@stack']=tuple(self.stack)
            elif op=='add' and NUMBER.fullmatch(tail[0]):
                size=int(tail[0],0)
                while size>0 and self.stack:
                    top=self.stack.pop()
                    size-=16 if isinstance(top,Ref)and str(top.slot).startswith('var_') else 4
                if size:self.stack.clear()
                s['@stack']=tuple(self.stack)
                s.pop('esp',None)
            else:
                self.stack.clear()
                for key in ['@stack','esp']:s.pop(key,None)
            return
        a=self.read(dest)
        b=self.read(tail[0]) if tail else None
        # Capstone prints the signed VB Integer -1 as 0xffff, even
        # for CMP AX followed by SETG. The normalized operands omit
        # memory widths. Check the 16-bit prefix on the original MOV
        # or CMP so that a 32-bit literal or mask remains unchanged.
        if op in ('mov','cmp') and tail==('0xffff',):
            project=self.program.project
            if project.data[int(pc,16)-project.base]==0x66:b=-1
        # activex.instructions separates the destination from the entire
        # source. With an immediate IMUL the two sources follow the comma.
        if op=="imul" and tail and ", " in tail[0]:
            first,second=tail[0].split(", ",1)
            a,b=self.read(first),self.read(second)
        if op=='test':
            if pc in self.proc.doubles:
                low,high=self.proc.doubles[pc]
                if a is not None and a==s.get(low) and a==s.get(('double',low)):
                    s['@flags']=('Low32OfDouble('+text(a)+')',0)
                    s['@high',high]=a
                    return
            if dest=='ah' and b==64 and '@fcompare'not in s:
                if isinstance(a,Ref):a='AddressOf('+text(a)+')'
                s['@flags']=(expr(a,'And',0x4000),0)
                return
            if dest=='ah'and '@fcompare'in s:
                x,y=s.pop('@fcompare')
                s['@flags']=(condition(x,{1:'<',64:'=',65:'<='}[b],y),0)
                return
            if dest==tail[0] or a==b:s['@flags']=(a,0)
            else:s['@flags']=(expr(a,'And',b),0)
            return
        if op=='cmp':
            if ('@high',pc) in s:
                a=s.pop(('@high',pc))
                b=struct.unpack('<d',struct.pack('<II',0,b&0xffffffff))[0]
            if isinstance(a,str) and a.startswith('Screen.TwipsPerPixel') and isinstance(b,int):
                b=struct.unpack('<f',struct.pack('<I',b))[0]
            s['@flags']=(a,b)
            return
        if op.startswith('f') and dest.startswith('[0x40'):
            # D8 / D9 address single precision. DC / DD use double.
            p=self.program.project
            opcode=p.data[int(pc,16)-p.base]
            if opcode in (0xd8,0xd9,0xdc,0xdd):
                a=struct.unpack_from('<d'if opcode>=0xdc else '<f',p.data,self.address(dest)-p.base)[0]
        if op in ('fld','fild'):
            floats=s.get('@float',())
            s['@float']=(*floats[-6:],a)
            return
        if op.startswith('f'):
            floats=s.get('@float',())
            value=floats[-1]if floats else None
            if op=='fabs':
                s['@float']=(*floats[:-1],'Abs('+text(value)+')')
            elif op in ('fst','fstp'):
                if dest=='[esp]' and self.stack:
                    self.stack[-1]=value
                    s['@stack']=tuple(self.stack)
                elif dest!='st(0)':
                    target=self.address(dest)
                    self.put(target,value)
                    p=self.program.project
                    if self.proc.doubles and op=='fstp' and p.data[int(pc,16)-p.base]==0xdd:
                        s['double',target]=value
                if op=='fstp':s['@float']=floats[:-1]
            elif op in ('fmul','fdiv','fsub','fadd','fsubr','fdivr'):
                kind={'fmul':'*','fdiv':'/','fsub':'-','fadd':'+','fsubr':'-','fdivr':'/'}[op]
                x,y=(a,value) if op.endswith('r') else (value,a)
                s['@float']=(*floats[:-1],expr(x,kind,y))
            elif op in ('fcomp','fcompp'):
                s['@fcompare']=(value,a)
                s['@float']=floats[:-1]
            elif op in ('fmulp','faddp','fsubp','fdivp')and len(floats)>=2:
                kind={'fmulp':'*','fdivp':'/','fsubp':'-','faddp':'+'}[op]
                s['@float']=(*floats[:-2],expr(floats[-2],kind,value))
            return
        if not REG.fullmatch(dest) and not dest.startswith('['):return
        target=reg if REG.fullmatch(dest) else self.address(dest)
        val=None
        if op in ('mov','movsx','movzx'):
            val=b
            # A Double is also pushed as two DWORDs on x86. Keep the
            # second instruction as evidence for the same storage slot.
            if pc in self.proc.double_copies:
                offset,high=self.proc.double_copies[pc]
                if target==f'Me.field_{offset:X}':
                    self.proc.upper_words[offset+4]=high
                    s[tail[0]]=target
            for offset,high in self.proc.upper_words.items():
                low=f'Me.field_{offset-4:X}'
                if pc==high and target==f'Me.field_{offset:X}':
                    s[tail[0]]=UpperDouble(low)
                    return
                if b==f'Me.field_{offset:X}':val=UpperDouble(low)
            # Instance offset 5Ch on frmWiz, F0h on frmButsEd, etc.
            # Accesses through this pointer belong to the static block.
            if self.proc.static and b==self.proc.static:
                val=Ref(self.proc.static+'.field_0')
            if op=='movsx' and isinstance(b,int) and 32768<=b<65536:val=b-65536
            if op=='mov' and b==0xffff and dest in ('ax','bx','cx','dx','si','di'):val=-1
        elif op=='lea':
            key=self.address(tail[0])
            if key is not None:val=Ref(key)
        elif op.startswith('set'):val=self.test(op[3:])
        elif op=='neg':
            s['@carry']=a
            if isinstance(a,Relation):val=a
            elif isinstance(a,int):val=-a
            elif a is not None:val='-'+text(a)
        elif op=='sbb'and dest==tail[0]:
            # NEG / SBB / INC / NEG is VB's equality test.
            if '@carry'in s:val=condition(s.pop('@carry'),'<>',0)
        elif op in ('inc','dec'):
            if op=='inc'and isinstance(a,Relation):val=a.reverse()
            elif op=='dec'and a is not None:val=expr(a,'-',1)
            else:val=expr(a,'+',1)
        elif op=='xor'and dest==tail[0] or op=='and'and b==0:val=0
        elif op=='or'and b==-1:val=-1
        elif op=='and'and b==0xfffffffe and a=='Me':val=a
        elif op=='and'and b in (65535,255)and not isinstance(a,int):val=a
        elif op=='add' and a=='Me' and isinstance(b,int)and 0x30<=b<=0x1000:
            self.members.add((self.pc,b))
            val=Ref('Me.field_'+format(b,'X'))
        elif op in ('or','and','xor','add','sub','imul'):
            val=expr(a,{'or':'Or','and':'And','xor':'Xor','add':'+','sub':'-','imul':'*'}[op],b)
        elif op=='shl' and isinstance(b,int) and 0<=b<=31:val=expr(a,'*',2**b)
        if op in ('or','and','xor','add','sub','neg','inc','dec','sbb','shl'):
            s['@flags']=(val,0)
            if op!='neg':s.pop('@carry',None)
        self.put(target,val)

    def args_for_control(self,row,call):
        count=self.arg(2)
        method=call['method'] if call else row.get('method')
        args=call['args'] if call else []
        label=row['name']+'.'+(method or f"DispID_{row['dispatch']:X}")
        # A LateIdSt call pushes the value as an inline VARIANTARG
        # where a LateIdCall[Load] would have pushed its argument count.
        if not call and isinstance(count,Ref) and str(count.slot).startswith("var_"):
            value=self.deref(count,True)
            kind=self.state.get(count.slot)
            if kind==11 and value in (-1,0):value=bool(value)
            return ("Set " if kind==9 else "")+label+" = "+text(value)
        if isinstance(count,int) and 0<=count<=12 and count==len(args):
            # The native caller has built one VARIANTARG per argument,
            # in source order. Keep the previous literal recovery in cases
            # with an incomplete or shared stack.
            args=[self.deref(self.arg(count+2-i),True)if v is None else
                  quote(v)if isinstance(v,str)else v for i,v in enumerate(args)]
        elif not call:
            if not isinstance(count,int)or not 0<=count<=12:args=['…']
            else:args=[self.deref(self.arg(count+2-i),True)for i in range(count)]
        else:args=[quote(v)if isinstance(v,str)else v for v in args]
        return label+'('+', '.join(map(text,args))+')'

    def single(self,index):
        """VB5 pushes a Single by value as one DWORD for typed COM calls."""
        raw=self.arg(index)
        if isinstance(raw,int):
            return struct.unpack('<f',struct.pack('<I',raw&0xffffffff))[0]
        return self.deref(raw,True)

    def comcall(self,name,method,arity):
        values=[self.deref(self.arg(i),True)for i in range(1,arity+1)]
        if method in ('ScaleX','ScaleY','Move'):
            values[0]=self.single(1)
        while values and values[-1]=='Missing':
            values.pop()
        label=name+'.'+method if name else method
        return label+'('+', '.join(map(text,values))+')'

    def event(self,row):
        name,op=row['name'],row['op']
        if op=='get':
            if 'dispatch'not in row:return name
            variants=self.proc.dispatch.get(self.pc)
            if variants and len(variants)>1:
                values=[vals[0]if len(set(vals))==1 else None for vals in zip(*(v['args']for v in variants))]
                msg=self.args_for_control(row,{**variants[0],'args':values})
                self.record(msg)
                return msg
            message=self.args_for_control(row,variants[0] if variants else None)
            self.record(message)
            return message
        if op=='write':
            # An indexed control, or its source image, can arrive through
            # a loop variable whose value is unknown to the linear scanner.
            for key,index in [('name',0),('source',1)]:
                pattern=row.get(key,'')
                actual=self.arg(index)
                if '(?)'in pattern and isinstance(actual,str)and (actual.startswith(pattern.split('(?)')[0]+'(')or actual.split('.')[0]in self.proc.images):
                    row={**row,key:actual}
            name=row['name']
        if op=='slot' and row.get('method') in SLOT_ARGUMENTS:
            method=row['method']
            if '(?)' in name and isinstance(self.arg(0),str) and self.arg(0).startswith(name.split('(?)')[0]+'('):
                name=self.arg(0)
            call=self.comcall(name,method,SLOT_ARGUMENTS[method])
            if method in ('ScaleX','ScaleY'):
                self.store(self.arg(4),call)
            self.record('Call '+call)
            return
        if op=='collection':
            call=self.comcall(name,row['method'],3 if row['method']=='Add' else 1)
            if row['method']=='Add':self.store(self.arg(4),call)
            self.record(call)
            return
        if op=='global' and name=='LoadPicture':
            call=self.comcall('',name,1)
            self.store(self.arg(2),call)
            self.record(call)
            return
        if op=='field':
            field=name+'.'+row['field']
            if row['function'].startswith('Get'):
                self.store(self.arg(1),field)
                self.record('Read '+field)
            else:self.record(field+' = '+text(self.deref(self.arg(1),True)))
            return
        if op=='read':
            if '(?)' in name and self.arg(0)in self.proc.images:name=self.arg(0)
            if '(?)'in name and isinstance(self.arg(0),str)and self.arg(0).startswith(name.split('(?)')[0]+'('):
                name=self.arg(0)
            field=name+'.'+row['field']
            self.store(self.arg(1),field)
            self.record('Read '+field)
            return
        if op=='write' and row.get('value') is None and 'source'not in row:
            v=self.literal(self.arg(1))
            if isinstance(v,Ref):v=self.deref(v,True)
            if row['field']=='Picture' and isinstance(v,int):v=None
            if row['field'] in ('Enabled','Visible','Stretch') and v in (0,-1):v=bool(v)
            self.record(name+'.'+row['field']+' = '+text(v))
            return
        if op=='item':
            if '(?)'in name and self.arg(1)is not None:
                name=name.replace('(?)','('+text(self.deref(self.arg(1),True))+')')
            self.store(self.arg(2),name)
            return
        if op=='call' and name in self.program.signatures:
            params=self.program.signatures[name]
            offset=int(not name.startswith('Module.'))
            vals=[self.deref(self.arg(i+offset),True)for i in range(len(params))]
            args=', '.join(map(text,vals))
            self.record('Call '+name+'('+args+')')
            return name+'('+args+')'
        if op=='global'and name in ('Load','Unload')and not row.get('argument'):
            self.record(name+' '+text(self.arg(1)))
            return
        if op=='global'and name in ('LoadResString','LoadResPicture'):
            call=name+'('+text(quote(row['argument'])if isinstance(row['argument'],str)else row['argument'])+')'
            self.record(call)
            self.store(self.arg(2 if name=='LoadResString' else 3),call)
            return
        line=self.program.operation(row)
        if line:self.record(line)

    def call(self,dest):
        s=self.state
        fn=self.read(dest)
        arg=self.arg
        def var(i):
            return self.deref(arg(i),True)
        def string(i):
            v=arg(i)
            if isinstance(v,int) and 0x400000<v<0x500000:
                p=self.program.project
                if p.dword(v-4)==0 and p.dword(v)==0:return '""'
            return self.literal(v)
        def typed(fn,i):
            v=var(i)
            return fn+'('+text(v)+')'
        def push_fp(v):
            s['@float']=(*s.get('@float',())[-6:],v)
        def pop_fp():
            floats=s.get('@float',())
            s['@float']=floats[:-1]
            if floats:return floats[-1]
        n=None
        value=None
        row=self.proc.rows.get(self.pc)
        if not row and isinstance(arg(0),str)and (m:=BASE.fullmatch(dest))and m[3]:
            offset=int(m[3],0)
            if arg(0)=='Me' and offset in (0x2dc,0x2e0):
                method='ScaleX' if offset==0x2dc else 'ScaleY'
                call=self.comcall('',method,3)
                self.store(arg(4),call)
                n=5
            elif arg(0)in self.proc.images and offset==0x34:
                row=dict(pc=self.pc,op='read',name=arg(0),field='Picture')
            elif arg(0)=='frmstartFOEXE' and offset==0x2b0:
                n=9
                self.record('Call frmstartFOEXE.Show()')
            elif arg(0)=='Opening'and offset in (0x1c,0x20,0x24):
                n=2
                label='Opening.'+self.program.opening.get(offset,'slot_'+format(offset,'X'))
                if offset==0x24:
                    self.store(arg(1),label)
                    self.record('Read '+label)
                elif offset==0x20:
                    n=1
                    self.record('Call '+label+'()')
                else:self.record('Call '+label+'('+text(var(1))+')')
            elif self.proc.label=='Module.sub_5ACAB0' and arg(0)=='Arg2' and offset==0x218:
                # Every caller passes its own form as the second argument.
                row=dict(name=arg(0),op='read',field=self.program.properties['Form'][(offset-0x48)//8],pc=self.pc)
            elif arg(0)=='VB.Global' and offset in (0x18,0x28):
                n=2
                self.store(arg(1),{0x18:'Screen',0x28:'Forms'}[offset])
            elif arg(0)=='VB.Global' and offset==0x34:
                n=4
                call=self.comcall('','LoadResPicture',2)
                self.record(call)
                self.store(arg(3),call)
            elif arg(0)=='Err' and offset==0x44:
                n=6
                self.record('Call '+self.comcall('Err','Raise',5))
            elif arg(0)=='VB.Global'and offset in (0xc,0x10):
                n=2
                self.record(('Load 'if offset==0xc else 'Unload ')+text(arg(1)))
            else:
                row=self.program.infer(arg(0),offset,arg(1),self.pc,self.proc.controltypes.get(arg(0)))
        if n is not None:pass
        elif fn in self.program.apis:
            owner,method,count=self.program.apis[fn]
            params=[]
            # The registry returns the handle, type and length through
            # pointers. Its ANSI buffer is copied back after the API
            # call. Values computed before the call are no longer
            # valid substitutes for those locations afterwards.
            outputs={'RegOpenKeyExA':[4],'RegQueryValueExA':[3,5]}.get(method,())
            if method=='RegQueryValueExA':
                length=arg(5)
                if isinstance(length,Ref) and length.slot in s:
                    self.record(self.name(length.slot)+' = '+text(s[length.slot]))
                buffer=arg(4)
                aliases=[k for k,v in s.items() if isinstance(k,int) and k<0 and v==buffer]
                if isinstance(buffer,str) and buffer.startswith('Ansi(') and len(aliases)==1:
                    slot=aliases[0]
                    self.record(self.name(slot)+' = '+buffer)
                    s[slot]=self.stack[-5]=self.name(slot)
            for j in range(count):
                v=arg(j)
                if isinstance(v,Ref):params.append('AddressOf('+self.name(v.slot)+')')
                else:params.append(text(string(j)))
                if j in outputs and isinstance(v,Ref):s.pop(v.slot,None)
            call=owner+'.'+method+'('+', '.join(params)+')'
            n=count
            if method=='GlobalMemoryStatus':self.record(call)
            else:
                value='result_'+self.pc
                self.record(value+' = '+call)
        elif fn=='__vbaNew2':
            n=2
            if self.program.project.is_intro and arg(0)==0x4019bc:
                self.store(arg(1),'frmstartFOEXE')
                self.record('Initialize frmstartFOEXE')
            else:self.record('Initialize '+text(var(0)))
        elif fn=='__vbaHresultCheckObj':
            n=4
            self.record('CheckHRESULT '+text(arg(1)))
        elif fn in ('__vbaSetSystemError','__vbaExitProc'):
            n=0
        elif fn=='__vbaOnError':
            n=1
            # A positive handler is rendered together with the exception
            # edge decoded from the native frame in Graph.read.
            if arg(0)==-1:self.record('On Error Resume Next')
            elif arg(0)==0:self.record('On Error GoTo 0')
        elif fn=='rtcErrObj':
            n=0
            value='Err'
        elif fn=='rtcRandomize':
            n=1
            self.record('Randomize'+('' if var(0)=='Missing' else ' '+text(var(0))))
        elif fn=='rtcSpaceVar':
            n=2
            value=arg(0)
            self.store(value,typed('Space',1))
        elif fn=='__vbaLenBstr':
            n=1
            value='Len('+text(string(0))+')'
        elif fn in ('__vbaLsetFixstr','__vbaLsetFixstrFree'):
            n=3
            self.record('LSet '+text(arg(1))+' = '+text(string(2)))
        elif fn=='__vbaAryConstruct':
            # VB5 embeds a fixed SAFEARRAY descriptor in the image. The
            # backing buffer pointer is at descriptor offset 12.
            n=2
            slot,src=arg(0),arg(1)
            if isinstance(slot,Ref) and isinstance(src,int):
                p=self.program.project
                spec=p.fixed_array(src)
                if spec:
                    width,lower,count=spec['width'],spec['lower'],spec['count']
                    data=with_offset(slot.slot,12)
                    array=ArrayPointer(self.name(data),width,lower)
                    self.put(data,array)
                    kind=spec['kind']
                    self.record(f'Dim {array.name}({lower} To {lower+count-1}) As {kind}')
        elif fn=='__vbaAryDestruct':n=2
        elif fn=='__vbaFileOpen':
            n=4
            mode={1:'Input',2:'Output'}.get(arg(0),'Binary')
            self.record(f'Open {text(string(3))} For {mode} As #{text(arg(2))}')
        elif fn=='__vbaFileClose':
            n=1
            self.record('Close #'+text(arg(0)))
        elif fn in ('__vbaLineInputVar','__vbaLineInputStr'):
            n=2
            target=arg(0)
            name=self.name(target.slot) if isinstance(target,Ref) else text(target)
            self.record('Line Input #'+text(arg(1))+', '+name)
            if isinstance(target,Ref)and isinstance(target.slot,int):self.store(target,name)
        elif fn=='__vbaPrintFile':
            # Creator uses a single string descriptor, then cleans
            # this variable-length argument list at the call site.
            n=0
            self.record('Print #'+text(arg(1))+', '+text(string(2)))
        elif fn=='__vbaNew':
            n=1
            if arg(0)==0x411c78 and self.program.opening:value='New JUGGLER'
            else:value='New Class_'+format(arg(0),'X')if isinstance(arg(0),int) else 'New ?'
        elif fn=='rtcDoEvents':
            n=0
            self.record('DoEvents')
        elif isinstance(fn,str)and fn.startswith('__vbaLateMem'):
            load=fn.endswith('CallLd')
            store=fn.endswith('St')
            index=int(load)
            receiver=arg(index)
            ptr=arg(index+1)
            field=row.get('field')if row else self.program.member(ptr)
            if row and row['name']!='?':receiver=row['name']
            target=text(receiver)+'.'+(field or '?')
            if store:self.record(target+' = '+text(var(2)))
            elif load:
                count=arg(3)
                if isinstance(count,int) and 0<count<=12:
                    args=', '.join(text(var(count+3-j)) for j in range(count))
                    target+='('+args+')'
                value=arg(0)
                self.store(value,target)
                self.record('Read '+target)
            else:
                count=arg(2)
                args=', '.join(text(var(count+2-j))for j in range(count)) if isinstance(count,int) and 0<=count<=12 else '…'
                self.record('Call '+target+'('+args+')')
            # A property assignment consumes its inline VARIANT. The
            # variable-arity calls leave cleanup to the caller.
            n=3 if store else 0
        elif row:
            value=self.event(row)
            op=row['op']
            if op=='call' and row['name']in self.program.signatures:
                n=len(self.program.signatures[row['name']])+int(not row['name'].startswith('Module.'))
            elif op=='global':n={'LoadResString':3,'LoadResPicture':4,'LoadPicture':3,'Load':2,'Unload':2}.get(row['name'])
            elif op=='slot'and row.get('method')in SLOT_ARGUMENTS:
                method=row['method']
                n=1+SLOT_ARGUMENTS[method]+int(method in ('ScaleX','ScaleY'))
            elif op=='collection':n=5 if row['method']=='Add'else 2
            else:n={'read':2,'item':3,'write':2,'get':1,'field':2}.get(op)
        elif fn in ('__vbaObjSet','__vbaObjSetAddref','__vbaVarSetObj'):
            value=arg(1)
            self.store(arg(0),value)
            if fn=='__vbaVarSetObj':value=arg(0)
            n=2
        elif fn=='__vbaLateIdSt':
            # Standard OLE Font.Size has DispID 2 and a Currency value.
            if arg(1)==2 and str(arg(0)).endswith('.Font'):
                self.record(arg(0)+'.Size = '+text(var(2)))
            n=3
        elif fn=='__vbaLateIdCall':
            n=0
        elif fn=='__vbaCheckTypeVar':
            iid='IID_'+format(arg(1),'X') if isinstance(arg(1),int) else '?'
            value=condition(var(0),'Is',iid)
            n=2
        elif fn=='__vbaLateIdCallLd':
            n=0
            v=arg(1)
            if arg(2)==0 and arg(3)==1:v=f'{text(v)}({text(var(4))})'
            elif arg(2)==2 and str(v).endswith('.Font'):v+='.Size'
            self.store(arg(0),v)
            value=arg(0)
        elif fn in ('__vbaCastObjVar','__vbaObjVar','__vbaCastObj'):
            value=var(0)
            if fn=='__vbaCastObj'and value==0:value='Nothing'
            if fn=='__vbaObjVar' and value==0 and isinstance(arg(0),Ref):
                # An Empty variant has type word zero. Preserve the
                # referenced object slot in a late-bound expression.
                value=self.name(arg(0).slot)
            n=1 if fn=='__vbaObjVar' else 2
        elif fn in ('__vbaStrToAnsi','__vbaStrToUnicode'):
            n=2
            value=('Ansi' if fn.endswith('Ansi')else 'Unicode')+'('+text(string(1))+')'
            self.store(arg(0),value)
        elif fn in ('__vbaStrCopy','__vbaStrMove'):
            value=self.literal(s.get('edx'))
            self.store(s.get('ecx'),value)
            if self.proc.return_slot is not None and s.get('ecx')==Ref(self.proc.return_slot):
                self.record('Result = '+text(value))
            n=0
        elif fn in ('__vbaVarMove','__vbaVarCopy','__vbaVarDup'):
            item=self.deref(s.get('edx'),True)
            self.store(s.get('ecx'),item)
            value=s.get('ecx')
            if fn=='__vbaVarMove' and isinstance(value,Ref) and isinstance(value.slot,int) and value.slot<0 and isinstance(item,int):
                self.record(self.name(value.slot)+' = '+text(item))
            n=0
        elif fn in ('__vbaFreeObj','__vbaFreeVar','__vbaFreeStr'):
            ref=s.get('ecx')
            if isinstance(ref,Ref) and isinstance(ref.slot,int)and ref.slot<0:self.store(ref,None)
            n=0
        elif fn in ('__vbaFreeStrList','__vbaFreeVarList','__vbaFreeObjList'):
            n=0
            count=arg(0)
            if isinstance(count,int) and 0<count<=32:
                for i in range(1,count+1):
                    v=arg(i)
                    if isinstance(v,Ref) and isinstance(v.slot,int) and v.slot<0:self.store(v,None)
        elif fn in ('__vbaI2Var','__vbaI4Var','__vbaBoolVar','__vbaBoolVarNull',
                    '__vbaStrVarCopy','__vbaStrVarMove','__vbaStrErrVarCopy',
                    '__vbaI2ErrVar'):
            value=var(0)
            n=1
        elif fn=='__vbaStrVarVal':
            n=2
            value=var(1)
            self.store(arg(0),value)
        elif fn=='__vbaVarVargNofree':
            value=s.get('ecx')
            self.store(value,self.deref(s.get('edx'),True))
            n=0
        elif fn=='rtcRandomNext':
            push_fp('Rnd()' if var(0)=='Missing'else typed('Rnd',0))
            n=1
        elif fn=='__vbaCyVar':
            # Currency is returned through EDX:EAX. The low argument
            # identifies the pair throughout Creator's consecutive pushes.
            value=var(0)
            n=1
        elif fn=='__vbaCyMulI2':
            value=expr(var(1),'*',var(0))
            n=3
        elif fn=='__vbaR8Cy':
            push_fp(var(0))
            n=2
        elif fn=='__vbaR8IntI2':
            value='Int('+text(pop_fp())+')'
            n=0
        elif fn=='__vbaI4Str':
            value=typed('CLng',0)
            n=1
        elif fn=='__vbaR8Sgn':
            value="Sgn("+text(arg(0))+")"
            n=1
        elif fn in ('__vbaI4Sgn','__vbaI4Abs'):
            value=fn[-3:]+"("+text(s.get("ecx"))+")"
            n=0
        elif fn in ('__vbaI2I4','__vbaUI1I2'):
            value=s.get('ecx')
            n=0
        elif fn=='__vbaStrR8':
            value='CStr('+text(arg(0))+')'
            n=1
        elif fn in ('__vbaStrI2','__vbaStrI4','__vbaStrUI1','__vbaI2Str'):
            value=string(0)
            n=1
        elif fn in ('__vbaR4Var','__vbaR8Var','rtcR8ValFromBstr'):
            push_fp(var(0) if fn!='rtcR8ValFromBstr' else 'Val('+text(string(0))+')')
            n=1
        elif fn in ('rtcAtn','rtcSqr','rtcSin','rtcCos'):
            push_fp(fn[3:]+'('+text(arg(0))+')')
            n=2 if arg(1)==UpperDouble(arg(0)) else 1
        elif fn in ('__vbaFpI2','__vbaFpI4'):
            value=pop_fp()
            if value is not None and not isinstance(value,int):
                value=("CInt" if fn.endswith("2") else "CLng")+"("+text(value)+")"
            n=0
        elif fn in ('__vbaFpR8','__vbaFpR4','__vbaFpCDblR4','__vbaFpCDblR8','__vbaFPInt'):
            if fn=='__vbaFPInt':push_fp('Int('+text(pop_fp())+')')
            n=0
        elif fn=='__vbaStrCat':
            value=expr(string(1),'&',string(0))
            n=2
        elif fn=='__vbaStrCmp':
            value=Difference(string(1),string(0))
            n=2
        elif isinstance(fn,str) and fn.startswith(('__vbaVarTst','__vbaVarCmp')):
            op={'Eq':'=','Ne':'<>','Lt':'<','Gt':'>','Le':'<=','Ge':'>='}[fn[-2:]]
            n=2
            if 'VarCmp' in fn:
                self.store(arg(0),condition(var(2),op,var(1)))
                value=arg(0)
                n=3
            else:
                left,right=var(1),var(0)
                if left==0 and isinstance(arg(1),Ref) and s.get(arg(1).slot)==0:left='Empty'
                value=condition(left,op,right)
        elif fn in ('__vbaVarAdd','__vbaVarSub','__vbaVarDiv','__vbaVarMul','__vbaVarAnd','__vbaVarOr','__vbaVarPow','__vbaVarCat'):
            op={'Add':'+','Sub':'-','Div':'/','Mul':'*','And':'And','Or':'Or','Pow':'^','Cat':'&'}[fn[8:]]
            self.store(arg(0),expr(var(2),op,var(1)))
            value=arg(0)
            n=3
        elif fn in ('__vbaVarAbs','__vbaVarInt','__vbaLenVar'):
            op={'__vbaVarAbs':'Abs','__vbaVarInt':'Int','__vbaLenVar':'Len'}[fn]
            self.store(arg(0),typed(op,1))
            value=arg(0)
            n=2
        elif fn in ('__vbaVarForInit','__vbaVarForNext'):
            ref=arg(0)
            name=self.name(ref.slot) if isinstance(ref,Ref) else text(ref)
            if fn.endswith('Init'):
                n=6
                self.record(f'For {name} = {text(var(3))} To {text(var(4))} Step {text(var(5))}')
            else:
                n=3
                self.record('Next '+name)
            value='InRange('+name+')'
            self.store(ref,name)
        elif fn=='rtcMidCharVar':
            value=arg(0)
            self.store(value,f'Mid({text(var(1))}, {text(var(2))}, {text(var(3))})')
            n=4
        elif fn=='rtcLeftCharBstr':
            value=f'Left$({text(string(0))}, {text(var(1))})'
            n=2
        elif fn in ('rtcLeftCharVar','rtcRightCharVar'):
            value=arg(0)
            side='Left' if 'Left'in fn else 'Right'
            self.store(value,f'{side}({text(var(1))}, {text(string(2))})')
            n=3
        elif fn in ('rtcGetSetting','rtcSaveSetting'):
            n=4
            args=[string(i)for i in range(n)]
            if fn=='rtcGetSetting':args[3]=var(3)
            value=fn[3:]+'('+', '.join(map(text,args))+')'
            self.record(value)
        elif fn in ('rtcKillFiles','rtcShell','__vbaEnd'):
            n={'rtcKillFiles':1,'rtcShell':2,'__vbaEnd':0}[fn]
            if n:self.record(('Kill' if n==1 else 'Shell')+'('+', '.join(text(var(i))for i in range(n))+')')
            else:self.record('End')
        elif dest.endswith((' + 4]',' + 8]')):n=1
        label=str(fn or dest)
        if row:label='.'.join(filter(None,(row['name'],row.get('method',row.get('field')))))
        elif fn in self.program.apis:label='.'.join(self.program.apis[fn][:2])
        self.proc.calls[self.pc]=(label,n)
        if n is None:self.stack.clear()
        elif n:del self.stack[-n:]
        for key in ('ecx','edx','eax','@carry'):s.pop(key,None)
        if value is not None:s['eax']=value


class Program:
    def __init__(self,project,graphs,controls,operations,dispatch,imports,literals,operation,builtins):
        self.project=project
        self.graphs=graphs
        self.variables={0x4b9024:'CompletionFlag'} if project.is_intro else GLOBALS.copy()
        sounds=graphs.get('frmButsounds.CreateSounds')
        if sounds:
            # Relate each handle to its actual WAV in CreateSounds. Only
            # this routine initialises the group of interface sounds.
            pending=None
            for pc,op,dest,*tail in sounds.code:
                if op=='push' and dest in literals:
                    name=literals[dest].split('\\')[-1]
                    if re.fullmatch(r'I\d+\.wav',name,re.I):pending=name[:-4]
                if pending and op=='mov' and dest=='ecx' and re.fullmatch(r'0x5e[0-9a-f]{4}',tail[0]):
                    self.variables[int(tail[0],16)]='Sound_'+pending
                    pending=None
        self.globals={**self.variables,**project.globals,project.runtime_global:'VB.Global'}
        self.opening={}
        if not project.is_intro and '_JUGGLER' in controls:
            interface=controls['_JUGGLER']
            # The class descriptor at 00411C78 references the CLSID then
            # the IID of the server's _JUGGLER interface at offset eight.
            ptr=project.dword(0x411c80)-project.base
            assert project.data[ptr:ptr+16].hex()==interface['iid']
            self.opening={r['slot']:r['name']for r in interface['members']}
        self.signatures=names(operations,graphs,controls)
        self.operations=operations
        self.dispatch=dispatch
        self.imports=imports
        self.literals=literals.copy()
        # Empty strings have no printable bytes for the BSTR scanner.
        # Require the zero length and terminator, and an actual use as
        # the EDX source of __vbaStrCopy before treating an address as "".
        for g in graphs.values():
            for i,(_,op,dest,*_) in enumerate(g.code):
                if op!='call' or '__vbaStrCopy' not in dest or i<2:continue
                load=g.code[i-2]
                if load[1:3]!=('mov','edx') or not load[3].startswith('0x'):continue
                addr=int(load[3],16)
                if project.base+4<=addr<project.base+len(project.data)-4:
                    if project.dword(addr-4)==project.dword(addr)==0:self.literals[load[3]]=''
        self.operation=operation
        self.properties,self.builtin_methods=builtins
        self.formtypes={'Screen':'Screen'}
        for form,components in project.forms.items():
            self.formtypes[form]='Form'
            for component in components:
                name=form+'.'+component['name']
                self.formtypes[name]=component['type']
        self.apis={}
        # VB5 Declare stubs start with a cached call target. The preceding
        # descriptor contains pointers to the library and export names.
        counts={'CreateEventA':4,'OpenEventA':3,'CloseHandle':1,'GetDC':1,'GetDeviceCaps':2,'ReleaseDC':2,
                'GetDriveTypeA':1,'GetWindowsDirectoryA':2,'RegOpenKeyExA':5,'RegQueryValueExA':6,
                'WinHelpA':4,'GlobalMemoryStatus':1,'SendMessageA':4}
        for g in graphs.values():
            for _,op,dest,*_ in g.code:
                if op!='call'or not dest.startswith('0x4'):continue
                n=int(dest,16)
                if n in self.apis or project.byte(n)!=0xa1:continue
                method=project.string(project.dword(n-12))
                self.apis[n]=(project.string(project.dword(n-16)),method,counts[method])
        self.members=defaultdict(set)
        self.disp={}
        for rows in operations.values():
            for row in rows:
                if row['op']=='get':
                    self.members[(row['name'].split('.')[0],row['slot'])].add(row['name'])
                    if 'dispatch'in row:self.disp[row['name'],row['dispatch']]=row.get('method')

    def member(self,ptr):
        if isinstance(ptr,int) and self.project.base<=ptr<self.project.base+len(self.project.data)-140:
            at=ptr-self.project.base
            field=self.project.data[at:at+140].decode('utf-16le','replace').split(chr(0))[0]
            if re.fullmatch(r'[a-zA-Z_]\w*',field):return field

    def infer(self,obj,offset,disp,pc,owner=None):
        if obj.endswith('.ListImages()')and offset==0x24:
            return dict(name=obj[:-2]+'(?)',op='item',slot=offset,pc=pc)
        if '.ListImages('in obj and obj.endswith(')')and offset==0x34:
            return dict(name=obj,op='read',field='Picture',slot=offset,pc=pc)
        # A loop index can resolve only after symbolic execution. Apply
        # the runtime's property pairs to the resulting control instance.
        if owner is None:owner=self.formtypes.get(obj.split('(')[0])
        fields=self.properties.get(owner,[])
        if 0x48<=offset<0x48+8*len(fields):
            field=fields[(offset-0x48)//8]
            return dict(name=obj,op='write' if offset&4 else 'read',field=field,slot=offset,pc=pc)
        if (method:=self.builtin_methods.get(owner,{}).get(offset))in SLOT_ARGUMENTS:
            return dict(name=obj,op='slot',method=method,slot=offset,pc=pc)
        names=self.members.get((obj,offset))
        if not names and owner=='Form':
            names={obj+'.'+control['name']for control in self.project.forms[obj] if int(control['slot'],16)==offset}
        if not names or len(names)!=1:return
        name=next(iter(names))
        row=dict(name=name,op='get',slot=offset,pc=pc)
        if (method:=self.disp.get((name,disp))):
            row.update(dispatch=disp,method=method)
        return row

    def read(self,label):
        return Procedure(self,label)


@dataclass
class Sequence:
    # The block's statements run before its optional arms. The last arm
    # of a switch is the unsigned guard's default. share a printed body
    # for repeated cases, but preserve every table entry for validation.
    block:int
    arms:list


@dataclass
class Jump:
    target:object


class Regions:
    """Structure only regions whose join is a postdominator.

    Shared tails and loop back edges stay explicit. Compare the resulting
    tree against the edge list before allowing it to be written out.
    """
    def __init__(self,proc):
        self.proc=proc
        g=proc.graph
        self.switches={}
        self.handlers=set()
        self.edges={}
        self.test={}
        self.lines={}
        self.sites={}
        tables={i for i in proc.results if g.ends[i]-1 in g.tables}
        for i,result in proc.results.items():
            if i in tables:continue
            succ=proc.edges[i]
            self.sites[i]=g.code[g.ends[i]-1][0]
            self.lines[i]=list(result.lines)
            if len(succ)==2 and succ[1] in tables:
                default,t=succ
                assert g.code[g.ends[i]-1][1]=='ja'
                key=proc.results[t].key
                assert result.test==Relation(key,'>',len(proc.edges[t])-1)
                assert not proc.results[t].lines
                offset=0
                if isinstance(key,Difference)and isinstance(key.b,int):
                    offset,key=key.b,key.a
                self.switches[i]=(key,offset)
                succ=proc.edges[t]+[default]
            elif g.ends[i]-1 in g.handlers:
                self.handlers.add(i)
            elif len(succ)==2:
                assert result.test
                self.test[i]=result.test
            self.edges[i]=succ
        assert len(self.switches)==len(tables)
        # Jump past code that has no visible effect on a normal path.
        # Keep conditional nodes even when both arms have the same effects.
        def resolve(i):
            seen=set()
            while i is not None and i not in seen and len(self.edges[i])<2 and not self.lines[i]:
                seen.add(i)
                i=self.edges[i][0]if self.edges[i]else None
            return i
        self.start=resolve(0)
        kept={i:[resolve(t)for t in targets] or [None]
              for i,targets in self.edges.items()if resolve(i)==i}
        self.edges=kept
        self.post=self.postdominators()
        self.emitted=set()
        self.labels=set()
        self.root=self.sequence(self.start,None)
        assert self.emitted==set(self.edges),proc.label
        self.verify()

    def postdominators(self):
        all_nodes=set(self.edges)|{None}
        post={n:all_nodes for n in self.edges}
        post[None]={None}
        while True:
            changed=False
            for i in sorted(self.edges,reverse=True):
                new=set.intersection(*(post[j] for j in self.edges[i]))|{i}
                if new!=post[i]:
                    post[i]=new
                    changed=True
            if not changed:return post

    def sequence(self,start,stop):
        i=start
        nodes=[]
        while i!=stop:
            if i is None or i in self.emitted:
                if i is not None:self.labels.add(i)
                nodes.append(Jump(i))
                break
            self.emitted.add(i)
            succ=self.edges[i]
            arms=[]
            nodes.append(Sequence(i,arms))
            if len(succ)==1:
                i=succ[0]
                continue
            choices=self.post[i]-{i}
            join=max(choices,key=lambda k:len(self.post[k])) if choices else stop
            if stop is not None and join!=stop and stop not in self.post[join]:join=stop
            if i in self.handlers:
                # The normal and handler arms both end with Exit Sub.
                assert join is None
                self.labels.add(succ[0])
                for n in (1,0):arms.append(([n],self.sequence(succ[n],join)))
                i=join
                continue
            if i in self.switches:
                grouped=defaultdict(list)
                for n,dest in enumerate(succ[:-1]):grouped[dest].append(n)
                for dest,indices in grouped.items():
                    arms.append((indices,self.sequence(dest,join)))
                arms.append(([len(succ)-1],self.sequence(succ[-1],join)))
            else:
                # The fallthrough is the usual positive VB condition.
                order=[0,1] if succ[1]==join else [1,0]
                for n in order:arms.append(([n],self.sequence(succ[n],join)))
            i=join
        return nodes

    def verify(self):
        """Rebuild every successor in the printed tree including implied fallthroughs."""
        built={}
        def back(nodes,tail):
            for part in reversed(nodes):
                if isinstance(part,Jump):
                    assert part.target is None or part.target in self.labels
                    tail=part.target
                    continue
                i=part.block
                if part.arms:
                    arm={}
                    for indices,body in part.arms:
                        start=back(body,tail)
                        for n in indices:
                            assert n not in arm
                            arm[n]=start
                    built[i]=[arm[j]for j in range(len(arm))]
                else:built[i]=[tail]
                tail=i
            return tail
        assert back(self.root,None)==self.start
        assert self.edges==built,self.proc.label

    def label(self,i):
        return 'L_'+first_pc(self.proc.graph,i)

    def render(self):
        def output(body,level):
            indent='  '*level
            for node in body:
                if isinstance(node,Jump):
                    yield indent+('Exit Sub'if node.target is None else 'GoTo '+self.label(node.target))
                    continue
                i=node.block
                if i in self.labels:yield self.label(i)+':'
                for pc,line in self.lines[i]:
                    yield f"{indent}{line}  ' @{pc}"
                if not node.arms:continue
                pc=self.sites[i]
                if i in self.handlers:
                    yield f"{indent}On Error GoTo {self.label(self.edges[i][0])}  ' @{pc}"
                    yield from output(node.arms[0][1],level)
                    yield indent+'Exit Sub'
                    yield from output(node.arms[1][1],level)
                elif i in self.switches:
                    key,offset=self.switches[i]
                    yield f"{indent}Select Case {text(key)}  ' @{pc}"
                    for indices,arm in node.arms:
                        cases='Else' if indices==[len(self.edges[i])-1] else ', '.join(str(j+offset)for j in indices)
                        yield f"{indent}  Case {cases}"
                        yield from output(arm,level+2)
                    yield indent+'End Select'
                else:
                    (first,yes),(_,no)=node.arms
                    test=self.test[i]
                    if first==[1]:test=test.reverse()
                    yield f"{indent}If {text(test)} Then  ' @{pc}"
                    yield from output(yes,level+1)
                    if no:
                        yield indent+'Else'
                        yield from output(no,level+1)
                    yield indent+'End If'
        yield from output(self.root,1)


def description(proc,regions):
    g=proc.graph
    nodes={}
    for start in sorted(g.reachable()):
        if start not in g.ends:continue
        end=g.ends[start]-1
        pc,op,dest,*_=g.code[end]
        key=first_pc(g,start)
        row=nodes[key]={'last':pc,'next':[first_pc(g,i)for i in g.successors(start)]}
        if op.startswith(('j','ret')):row['instruction']=' '.join([op,dest]).strip()
        if end in g.tables:row['table']=hex(g.tables[end])
        if end in g.handlers:row['errorHandlerSlot']=hex(g.handlers[end])
        if end in g.returns:row['returnAddressPushedAt']=g.returns[end]
        if start in proc.guards:row['guard']=proc.guards[start]
        if start in proc.comparisons:row['folded']=proc.comparisons[start]
        if start not in proc.results:continue
        result=proc.results[start]
        row['normal']=[first_pc(g,i)for i in proc.edges[start]]
        # Counts refer to the symbolic stack. A 16-byte inline VARIANT
        # or a double occupies one entry. Caller cleanup appears at ADD.
        calls={pc:proc.calls[pc] for pc,op,*_ in g.code[start:end+1] if op=='call'}
        if calls:row['calls']=calls
        if result.lines:row['statements']=result.lines
        if result.test is not None and start not in proc.guards:row['test']=text(result.test)
        if end in g.tables:row['key']=text(result.key)
    return dict(entry=first_pc(g,0),arguments=proc.args,blocks=nodes,
                structured={first_pc(g,i):[first_pc(g,t)if t is not None else None for t in succ]
                            for i,succ in sorted(regions.edges.items())})


def parameter(name,kind):
    if not kind:return name
    ref=kind.startswith('ByRef ')
    return ('ByRef ' if ref else 'ByVal ')+name+' As '+kind.removeprefix('ByRef ')


def export(out,project,graphs,controls,rows,dispatch,imports,literals,operation,annotations,timers,builtins):
    program=Program(project,graphs,controls,rows,dispatch,imports,literals,operation,builtins)
    folder=out/'decompiled'
    folder.mkdir(exist_ok=True)
    docs=defaultdict(list)
    index={}
    members=defaultdict(lambda:dict(accessors={},operands={}))
    for owner,blocks in project.storage.items():
        for block in blocks:
            if block['offset'] is not None:
                members[f"{owner}.field_{block['offset']:X}"]['static']=block
                continue
            for entry in block['entries']:
                pos=entry.get('data',entry['offset'])
                members[f'{owner}.field_{pos:X}']['layout']=entry
    for owner,methods in project.methods.items():
        for slot,method in methods.items():
            if isinstance(method,tuple):
                fn,offset=method
                members[f'{owner}.field_{offset:X}']['accessors'][str(slot)]=fn
    counts=Counter()
    for name,g in sorted(graphs.items(),key=lambda p:p[1].code[0][0]):
        proc=program.read(name)
        regions=Regions(proc)
        index[name]=description(proc,regions)
        owner,method=name.split('.')
        for pc,offset in sorted(set().union(*proc.member_sites.values())):
            upper=offset in proc.upper_words
            slot=offset-4 if upper else offset
            member=members[f'{owner}.field_{slot:X}']
            if upper:member.setdefault('upperWord',[]).append(pc)
            member['operands'][pc]=[name]
        for row in rows[name]:
            if row['op']!='field':continue
            ref=members[row['name']+'.'+row['field']]
            assert ref['accessors'][str(row['slot'])]==row['function']
            ref['operands'][row['pc']]=[name,row['slot']]
        args=', '.join(parameter(*pair)for pair in proc.args)
        lines=docs[owner]
        lines.append(f"\nSub {method}({args})  ' @{first_pc(g,0)}")
        if proc.doubles:
            lines.append("  ' Low32OfDouble checks the low 32 bits before comparing the high half of the same value.")
        if name=='frmWiz.wizardtimer_Timer':
            lines.append("  ' field_5C holds the frame index at offset 0 and three gesture counters at 20h, 30h and 40h.")
        if name in annotations:lines.append("  ' Inferred purpose — "+annotations[name])
        if owner=='frmButsEd' and method.startswith('tmr_') and method.endswith('_Timer'):
            data=timers[method[4:-6].upper()]
            lines.append(f"  ' {data['ms']} ms timer, frames "+', '.join(map(str,data['frames'])))
        body=list(regions.render())
        if body:lines.extend(body)
        else:lines.append("  ' No recovered effects. See "+("" if project.is_intro else "assembly/")+name+".asm")
        lines.append('End Sub')
        counts.update(procedures=1,blocks=len(proc.results),conditions=len(regions.test),
                      tables=len(regions.switches),cases=sum(len(regions.edges[i])-1 for i in regions.switches))
    for owner,lines in docs.items():
        header=[
            "' "+("Juggler.exe" if project.is_intro else "Creator.exe")+"  /  "+owner,
            "' Recovered VB5 pseudocode for normal execution. See ../"+("" if project.is_intro else "assembly/")+"<form>.<method>.asm.",
            "' @ addresses refer to the native image. The JSON graph includes error and initialization paths.",
            "' Names for storage and temporary values are inferred. g_ global, field_ member, t local,",
            "' v_ value shared by paths, IID_ interface. The offsets and instruction addresses use hexadecimal.",
            "' Read operations and calls reused in expressions describe one result. An empty arm has no recovered effects.",
            "' ? unresolved, … omitted arguments, {width} display width, {n} computed index or string.",
            "' This is a partial reconstruction of the native instructions, not compilable Visual Basic.",
        ]
        (folder/(owner+'.vb.txt')).write_text('\n'.join(header+lines)+'\n',encoding='utf-8')
    # Include observed global symbols that still have no reliable name.
    values=program.variables.copy()
    for lines in docs.values():
        for line in lines:
            for raw in re.findall(r'\bg_([0-9A-F]{6})\b',line):
                values[int(raw,16)]='g_'+raw
    labels={f'{addr:08x}':name for addr,name in sorted(values.items())}
    (folder/'globals.json').write_text(json.dumps(labels,indent=1)+'\n')
    (folder/'members.json').write_text(json.dumps(members,indent=1,sort_keys=True)+'\n')
    (folder/'control-flow.json').write_text(json.dumps(index,indent=1,allow_nan=False)+'\n')
    print('VB5 control flow',dict(counts))
    return counts
