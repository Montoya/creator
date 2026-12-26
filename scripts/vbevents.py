"""Recover form and control operations from native VB5 event handlers.

This is a static listing of effects, not runnable source. In particular
alternative paths are annotated at their native addresses. Control getters
use the instance's form table. Preserve unresolved values as unknown.
"""
from collections import Counter, defaultdict, deque
from dataclasses import dataclass
import re
import json
import struct
import pefile
import image_lists
import vb_roles
from vbflow import Graph
from activex import instructions, register

def builtin_types(path):
    """Property descriptors from the accompanying Microsoft VB5 runtime."""
    runtime=pefile.PE(str(path))
    base=runtime.OPTIONAL_HEADER.ImageBase
    data=runtime.get_memory_mapped_image()
    def read(a):
        return struct.unpack_from('<I',data,a-base)[0]
    def string(a):
        return data[a-base:a-base+64].split(b'\0')[0].decode('cp1252')
    # The built-in class descriptors are 64 bytes apart. Entry 17 is
    # Label, 18 Image, 23 PictureBox, 28 Timer. Check the signature.
    start=0xf10e1f8
    result={}
    methods={}
    for i in (0,1,5,10,13,14,16,17,18,20,23,27,28):
        a=start+i*64
        owner=string(read(a))
        fields=read(a+20)
        names=[]
        for j in range(128):
            p=read(fields+4*j)
            if not p:break
            names.append(string(read(p)))
        result[owner]=names
        table=read(a+28)
        slots={}
        methods[owner]=slots
        # Extended method descriptions follow the paired property slots.
        # Negative indices address VB's shared method-descriptor table.
        for j in range(64) if table else []:
            p=read(table+4*j)
            if not p:break
            if p==0xfffff000:continue
            if p>=0xfffffff3:p=read(0xf00b698+(~p&0xffffffff)*4)
            slots[0x48+8*len(names)+4*j]=string(read(p))
        # VB appends the common methods at class creation (0x0F010C25).
        # List controls get AddItem/RemoveItem/Clear/SetFocus/OLEDrag first.
        if owner in ('DirListBox','FileListBox'):
            slots[0x48+8*len(names)+20]=string(read(0xf00b668))
    assert result['Timer'][2:6]==['Enabled','Interval','Parent','Tag']
    assert result['Image'][2]=='Picture' and result['PictureBox'][3]=='Picture'
    assert methods['Form'][0x2dc]=='ScaleX' and methods['PictureBox'][0x268]=='Move'
    return result,methods

INTERFACES={
    'ComctlLib.ImageList':'IImageList',
    'LegoSlider.YellowPercentSlider':'_YellowPercentSlider',
    'LegoSlider.BluePercentSlider':'_BluePercentSlider',
    'PicClip.PictureClip':'IPicClip',
    'TEGODSLib.TegoDS':'_DTegoDS',
    'MCIWndX.MCIWnd':'_DMCIWndX',
    'SuperscapeLego3DControlLib.SuperscapeLego3DControl':'ISuperscapeLego3DControl'
}
EXTENDED={0x80010003:'Left',0x80010004:'Top',0x80010005:'Width',0x80010006:'Height',
          0x80010007:'Visible',0x80011000:'Refresh',0x80011002:'Move'}

@dataclass(frozen=True)
class Obj:
    owner:str
    name:str=''
    type:str='Form'
    def label(self):
        return self.owner+('.'+self.name if self.name else '')

@dataclass(frozen=True)
class Table:
    obj:Obj

@dataclass(frozen=True)
class Ref:
    target:str

_number=re.compile(r'-?(?:0x[0-9a-f]+|[0-9]+)$')
_var=re.compile(r'\[ebp ([-+]) (0x[0-9a-f]+|\d+)\]$')
_reg=re.compile(r'e(?:[abcd]x|di|si)$')
_global=re.compile(r'\[(0x[0-9a-f]+)\]')
_indirect=re.compile(r'\[(e..)\]$')
_slot=re.compile(r'\[(e..) \+ (0x[0-9a-f]+|\d+)\]$')

# Descriptions of unlabelled internal procedures, kept separate from symbols.
ANNOTATIONS={
 **{key:row[0] for key,row in vb_roles.MODULES.items()},
 'frmButsEd.unknown_40':'Choose the Select button picture',
 'frmMinifig.unknown_31':'Leave the minifigure panel',
 'frmPDAEditmain.unknown_13':'Display the ware scroll timer state',
 'frmPDAEditmain.unknown_24':'Open the tutorial launcher',
 'frmWalker.unknown_3':'Send marker 8 with value 1',
 'frmViz.unknown_13':'Update a timer tag and interval',
 'frmViz.unknown_14':'Restore the editor controls',
 'frmViz.unknown_23':'Update a tag and send marker 2',
 'frmViz.unknown_33':'Position and draw the console overlay',
 'frmViz.unknown_34':'Position and draw the second console overlay',
 'frmDetonators.unknown_6':'Play the detonator help sound',
}

class Lifter:
    def __init__(self,project,builtins,imports,procedures,literals,controls):
        self.project=project
        self.graphs={}
        self.addresses={int(v,16):k for k,v in procedures.items()}
        self.objects={k:Obj(owner) for k,owner in project.globals.items()}
        self.forms={owner:{int(row['slot'],16):Obj(owner,row['name'],row['type']) for row in rows} for owner,rows in project.forms.items()}
        self.arrays={(owner,row['name'])for owner,rows in project.forms.items()for row in rows if row['key']!=row['name']}
        self.properties,self.builtin_methods=builtins
        self.dispatch={t:{x['id']&0xffffffff:x['name'] for x in controls.get(interface,{}).get('members',[])}for t,interface in INTERFACES.items()}
        self.image_calls={t:{x['slot']:x['name']for x in controls[t]['members']}for t in ('IImages','IImage')}
        self.objects[project.runtime_global]=Obj('Global','','Global')
        self.imports=imports
        self.literals=literals

    def run(self,path,label):
        owner=label.split('.')[0]
        values={}
        if owner in self.forms:values['[ebp + 8]']=Obj(owner)
        code=instructions(path)
        graph=Graph.read(code,self.project.dword)
        self.graphs[label]=graph
        ends=graph.ends
        # Merge a fact only when all paths into a basic block agree. A
        # branch may reuse the register containing Me to hold a control.
        states={0:(values,[])}
        pending=deque([0])
        results={}
        while pending:
            start=pending.popleft()
            if start==len(code):continue
            ctx,stack=states[start]
            end=ends[start]
            next_ctx,next_stack,effects=self.block(code[start:end],ctx.copy(),stack.copy())
            results[start]=effects
            for dest in graph.successors(start):
                if dest in states:
                    prior,old_stack=states[dest]
                    merged={k:v for k,v in prior.items() if next_ctx.get(k)==v}
                    pushes=old_stack if old_stack==next_stack else []
                    if prior==merged and pushes==old_stack:continue
                else:
                    merged={k:v for k,v in next_ctx.items() if v is not None}
                    pushes=next_stack
                states[dest]=(merged,pushes)
                pending.append(dest)
        return [event for i in sorted(results) for event in results[i]]

    def block(self,code,values,pushed):
        effects=[]
        def arg(n):
            if n<len(pushed):return pushed[-1-n]
        def read(v):
            v=register(v)
            if _number.fullmatch(v):return int(v,0)
            if m:=_global.match(v):
                address=m[1]
                if address=='0x5e0088':return '{width}'
                return self.objects.get(int(address,16),self.imports.get(address))
            if m:=_indirect.fullmatch(v):
                target=values.get(m[1])
                if isinstance(target,Obj):return Table(target)
                if isinstance(target,Ref):return values.get(target.target)
                return
            return values.get(v)
        def variant(v):
            if not isinstance(v,Ref):return
            if m:=_var.match(v.target):
                n=int(m[2],0)
                if m[1]=='-' and n>=8:
                    kind=values.get(v.target)
                    data=values.get(f'[ebp - {hex(n-8)}]')
                    if kind in (2,3) and isinstance(data,int):return data
                    if kind==8:return self.literals.get(hex(data)) if isinstance(data,int) else data
                    if kind==9 and isinstance(data,Obj):return data
        def as_text(v):
            if isinstance(v,str):return v
            if isinstance(v,int):return self.literals.get(hex(v))
        def emit(kind,**fields):effects.append(dict(pc=pc,op=kind,**fields))
        for pc,op,dest,*tail in code:
            dst=register(dest)
            if op.startswith('ret'):break
            if op=='sub' and dest=='esp':
                pushed.clear()
                values.pop('variantData',None)
                values.pop('variantType',None)
            if op=='mov':
                if dest in ('al','ah','bl','bh','cl','ch','dl','dh'):
                    values.pop('e'+dest[0]+'x',None)
                m=re.fullmatch(r'\[(e..)( \+ 8)?\]',dest)
                if m and values.get(m[1])==Ref('esp'):
                    values['variantData' if m[2] else 'variantType']=read(tail[0])
            if op=='push':
                pushed.append(read(dest))
                continue
            if op=='call':
                fn=read(dest)
                value=None
                preserve=0
                if isinstance(fn,int) and fn in self.addresses:
                    emit('call',name=self.addresses[fn])
                elif fn in ('__vbaObjSet','__vbaObjSetAddref'):
                    value=arg(1)
                    if isinstance(arg(0),Ref):values[arg(0).target]=value
                elif fn=='__vbaLateIdCallLd':
                    receiver=arg(1)
                    if isinstance(receiver,Obj) and receiver.type=='ComctlLib.ImageList':
                        value=Obj(receiver.owner,receiver.name+'.ListImages','IImages')
                    if isinstance(arg(0),Ref):values[arg(0).target]=value
                elif fn=='__vbaCastObjVar':
                    value=arg(0)
                    if isinstance(value,Ref):value=values.get(value.target)
                    if not isinstance(value,Obj):value=None
                elif fn=='__vbaObjVar':
                    preserve=1
                    if isinstance(arg(0),Ref):value=values.get(arg(0).target)
                elif fn in ('__vbaLateMemCallLd','__vbaLateMemCall','__vbaLateMemSt'):
                    pos=1 if fn=='__vbaLateMemCallLd' else 0
                    ptr=arg(pos+1)
                    if isinstance(ptr,int) and self.project.base<=ptr<self.project.base+len(self.project.data)-140:
                        start=ptr-self.project.base
                        field=self.project.data[start:start+140].decode('utf-16le','replace').split('\0')[0]
                        if re.fullmatch('[A-Za-z_][A-Za-z0-9_]*',field):
                            obj=arg(pos)
                            emit('late',name=obj.label() if isinstance(obj,Obj) else '?',field=field,kindName=fn.removeprefix('__vbaLateMem'))
                elif fn in ('__vbaStrI2','__vbaStrI4','__vbaStrUI1'):
                    preserve=1
                    if isinstance(arg(0),int):value=str(arg(0))
                    elif arg(0)=='{width}':value=arg(0)
                    else:value='{n}'
                elif fn=='__vbaVarAdd':
                    preserve=3
                    value=arg(0)
                    if isinstance(value,Ref):values.pop(value.target,None)
                elif fn=='__vbaStrErrVarCopy':
                    preserve=1
                    value='{n}'
                elif fn=='__vbaStrCat':
                    preserve=2
                    a,b=as_text(arg(1)),as_text(arg(0))
                    if a is not None and b is not None and len(a)+len(b)<256:value=a+b
                elif fn in ('__vbaStrMove','__vbaStrCopy'):
                    v=values.get('edx')
                    value=self.literals.get(hex(v)) if isinstance(v,int) else v
                    preserve=-1
                    target=values.get('ecx')
                    if isinstance(target,Ref):values[target.target]=value
                elif m:=_slot.fullmatch(dest):
                    obj=values.get(m[1])
                    offset=int(m[2],0)
                    if isinstance(obj,Table) and obj.obj.type=='Global':
                        if isinstance(arg(1),Ref) and offset in (0x18,0x28):
                            who={0x28:'Forms',0x18:'Screen'}[offset]
                            values[arg(1).target]=Obj(who,'',who)
                        elif offset in (0xc,0x10):
                            who=arg(1)
                            emit('global',name='Load' if offset==0xc else 'Unload',argument=who.label() if isinstance(who,Obj) else None)
                        elif offset in (0x30,0x34,0x3c):
                            method={0x30:'LoadResString',0x34:'LoadResPicture',0x3c:'LoadPicture'}[offset]
                            v=values.get('variantData')
                            if offset==0x30:v=arg(1)
                            elif values.get('variantType')==8:v=as_text(v)
                            else:v=None
                            emit('global',name=method,argument=v if isinstance(v,(str,int)) else None)
                    elif isinstance(obj,Table) and offset>=0x1c:
                        obj=obj.obj
                        fields=self.properties.get(obj.type,[])
                        member=self.project.methods.get(obj.owner,{}).get(offset) if not obj.name else None
                        if obj.type in self.image_calls:
                            method=self.image_calls[obj.type].get(offset)
                            if method in ('Add','Remove','Clear'):
                                emit('collection',name=obj.label(),method=method)
                                if method=='Add' and isinstance(arg(4),Ref):
                                    values[arg(4).target]=Obj(obj.owner,obj.name+'(?)','IImage')
                            elif method in ('ControlDefault','Item') and isinstance(arg(2),Ref):
                                index=variant(arg(1))
                                if not isinstance(index,(str,int)):index=None
                                item=Obj(obj.owner,f'{obj.name}({quote(index)})','IImage')
                                values[arg(2).target]=item
                                emit('item',name=item.label(),slot=offset,index=index)
                            elif method=='Picture' and isinstance(arg(1),Ref):
                                pic=Obj(obj.owner,obj.name+'.Picture','IPicture')
                                values[arg(1).target]=pic
                                emit('read',name=obj.label(),type=obj.type,slot=offset,field=method,value=None)
                        elif offset==0x40 and (obj.owner,obj.name) in self.arrays:
                            index=arg(1) if isinstance(arg(1),int) else '?'
                            item=Obj(obj.owner,f'{obj.name}({index})',obj.type)
                            if isinstance(arg(2),Ref):values[arg(2).target]=item
                            emit('item',name=item.label(),slot=offset)
                        elif isinstance(member,int) and member in self.addresses:
                            emit('call',name=self.addresses[member],slot=offset)
                        elif isinstance(member,tuple):
                            fn,addr=member
                            emit('field',name=obj.label(),slot=offset,field=f'field_{addr:X}',function=fn)
                        elif obj.type=='Form' and offset in self.forms[obj.owner]:
                            value=self.forms[obj.owner][offset]
                            extra={}
                            if '.' in value.type and isinstance(arg(1),int):
                                dispid=arg(1)&0xffffffff
                                extra.update(dispatch=dispid,method=self.dispatch.get(value.type,{}).get(dispid,EXTENDED.get(dispid)))
                            emit('get',name=value.label(),type=value.type,slot=offset,**extra)
                        elif 0x48<=offset<0x48+len(fields)*8:
                            field=fields[(offset-0x48)//8]
                            writing=bool(offset&4)
                            v=arg(1)
                            if writing:
                                if not isinstance(v,(int,str)) or field=='Picture':v=None
                                if isinstance(v,int) and field in ('Top','Left','Width','Height','X1','X2','Y1','Y2'):
                                    v=struct.unpack('<f',struct.pack('<I',v&0xffffffff))[0]
                                    if not abs(v)<1e8:v=None
                                if field in ('Caption','Path','Tag','FileName','Pattern') and isinstance(v,int):v=self.literals.get(hex(v))
                            if field=='_':
                                emit('slot',name=obj.label(),type=obj.type,slot=offset)
                            else:
                                pic=arg(1)
                                source={'source':pic.label()} if field=='Picture' and isinstance(pic,Obj) and pic.type=='IPicture' else {}
                                emit('write' if writing else 'read',name=obj.label(),type=obj.type,slot=offset,field=field,value=v if writing else None,**source)
                            if not writing and isinstance(arg(1),Ref):values.pop(arg(1).target,None)
                        elif offset==0x44 and obj.type in ('Image','PictureBox'):
                            pic=values.get('variantData')
                            source={'source':pic.label()} if isinstance(pic,Obj) and pic.type=='IPicture' else {}
                            emit('write',name=obj.label(),type=obj.type,slot=offset,field='Picture',value=None,**source)
                        else:
                            method=self.builtin_methods.get(obj.type,{}).get(offset)
                            emit('slot',name=obj.label(),type=obj.type,slot=offset,method=method)
                values['eax']=value
                values.pop('ecx',None)
                values.pop('edx',None)
                if preserve>0:del pushed[-preserve:]
                elif not preserve:pushed.clear()
                continue
            if not (_var.fullmatch(dst) or _reg.fullmatch(dst)):continue
            if op in ('mov','movsx','movzx'):
                values[dst]=Ref('esp') if tail[0]=='esp' else read(tail[0])
            elif op=='lea':values[dst]=Ref(tail[0])
            elif op=='xor' and tail==[dest] or op=='and' and tail==['0']:values[dst]=0
            elif op=='or' and tail==['0xffffffff']:values[dst]=-1
            elif op=='and' and tail==['0xfffffffe'] and isinstance(values.get(dst),Obj):pass
            elif op not in ('cmp','test','push','bt'):values.pop(dst,None)
        return values,pushed,effects

def quote(value):
    if value is None:return '?'
    if isinstance(value,str):return '"'+value.replace('"','""')+'"'
    return str(value)

def operation(row):
    name=row['name']
    kind=row['op']
    if kind=='global':
        arg=row.get('argument')
        if name in ('Load','Unload'):return name+' '+(arg or '?')
        return name+'('+quote(arg)+')'
    if kind=='collection':return name+'.'+row['method']+'(…)'
    if kind=='late':
        target=name+'.'+row['field']
        return {'St':target+' = ?', 'CallLd':'Read '+target, 'Call':'Call '+target+'(…)'}[row['kindName']]
    if kind=='call':return 'Call '+name+'(…)'
    if kind=='slot':return 'Call '+name+'.'+(row.get('method') or 'slot_'+format(row['slot'],'X'))+'(…)'
    if kind=='field':return row['function']+' '+name+'.'+row['field']
    if kind=='get':
        if 'dispatch'in row:
            return name+'.'+(row.get('method') or 'DispID_'+format(row['dispatch'],'X'))+'(…)'
        return
    if kind=='item':return
    target=name+'.'+row['field']
    if kind=='read':return 'Read '+target
    if 'source'in row:
        note="  ' "+' / '.join(x or '?' for x in row['bitmap']) if 'bitmap'in row else ''
        return target+' = '+row['source']+note
    v=row['value']
    if row['field'] in ('Enabled','Visible','Stretch') and v in (0,-1):v=bool(v)
    return target+' = '+quote(v)

def listing(rows,strings,calls,sounds):
    # Emit each engine call only once, beside the associated control
    # getter. Variants through the same getter have separate jump labels.
    body=[]
    for pc,value in strings.items():body.append((pc,"' Literal "+quote(value)))
    for row in rows:
        pc=row['pc']
        variants=[x for x in calls if x['pc']==pc]
        if variants:
            for call in variants:
                params=', '.join(map(quote,call['args']))
                note="  ' Path via "+call['branch'] if 'branch' in call else ''
                body.append((pc,f"{row['name']}.{call['method']}({params}){note}"))
        elif line:=operation(row):
            if row['name']=='frmButsounds.Play' and len(sounds)==1:line+="  ' "+sounds[0]
            body.append((pc,line))
    for pc,line in sorted(body,key=lambda item:item[0]):yield '  '+pc+'  '+line

def export(project,game,out,procedures,imports,literals,refs,events,actions,timers,controls,images):
    lifter=Lifter(project,builtin_types(game/'msvbvm50.dll'),imports,procedures,literals,controls)
    rows={k:lifter.run(out/'assembly'/(k+'.asm'),k) for k in procedures}
    for k,calls in events.items():
        for r in calls:
            assert any(e['pc']==r['pc'] and e['name']=='frmViz.Viz' and e.get('dispatch')==r['id'] for e in rows[k]),(k,r)
    # The MouseMove handlers enter the same timer at Tag 1. Tag 0
    # performs the click operation and turns the LED on first.
    for key,operations in rows.items():
        if not key.startswith('frmButsEd.') or not key.endswith('_MouseMove'):continue
        for row in operations:
            if row['op']=='write' and row['type']=='Timer' and row['field']=='Tag' and row['value']=='1':
                assert any(e['name']==row['name'] and e.get('field')=='Enabled' and e.get('value')==-1 for e in operations)
                timers[row['name'].split('_')[-1].upper()]['hover']=True
    image_lists.link(rows,images,out,timers)
    (out/'operations.json').write_text(json.dumps(rows,indent=2,allow_nan=False))
    folder=out/'vb5'
    folder.mkdir(exist_ok=True)
    texts=defaultdict(list)
    for k,addr in sorted(procedures.items(),key=lambda item:int(item[1],16)):
        owner,method=k.split('.')
        lines=texts[owner]
        lines.append(f'\nSub {method}(…)  \' {addr}')
        if k in ANNOTATIONS:lines.append("  ' Inferred purpose — "+ANNOTATIONS[k])
        if owner=='frmButsEd' and method.startswith('tmr_') and method.endswith('_Timer'):
            data=timers[method[4:-6].upper()]
            lines.append(f"  ' {data['ms']} ms timer, frames "+', '.join(map(str,data['frames'])))
        start=len(lines)
        lines.extend(listing(rows[k],refs[k],events.get(k,[]),actions.get(k,[])))
        if len(lines)==start:lines.append("  ' See assembly/"+k+".asm")
        lines.append("End Sub")
    for name,lines in texts.items():
        (folder/(name+'.vb.txt')).write_text(
            "' Creator.exe  /  "+name+"\n"
            "' Static VB5 operation listing in native address order. Includes alternative paths.\n"
            "' ? is an unresolved value. … omits arguments. Slot and DispID numbers are hexadecimal.\n"
            "' {width} selects 800 or 1024. {n} denotes a computed string or index.\n"
            "' Control flow, arithmetic and cleanup are in the corresponding assembly files.\n"
            +'\n'.join(lines)+'\n',encoding='utf-8')
    owner='frmPDAEditmain'
    scroll=rows[owner+'.tmr_warescroll_Timer']
    delays=[r['value']for r in scroll if r['op']=='write'and r['field']=='Interval']
    times={o['name']:o['ms'] for o in project.forms[owner] if 'ms'in o}
    assert len(delays)==2 and 0<delays[0]<delays[1]
    timers['PDA']=dict(scroll=delays[::-1],flash=times['tmr_propertybutton'])
    import vbsource
    vbsource.export(out,project,lifter.graphs,controls,rows,events,imports,literals,operation,ANNOTATIONS,timers,(lifter.properties,lifter.builtin_methods))
    print('Native form operations:',Counter(e['op']for entries in rows.values()for e in entries))
    return rows
