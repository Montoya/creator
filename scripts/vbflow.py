"""Control flow in Creator.exe's VB5 native procedures.

Tables live after RET in the text section. The compiler can emit additional
shared error exits after these tables. Decode the code on both sides and
keep each case's destination, including cases with a shared destination.
"""
from dataclasses import dataclass
from collections import deque
import re
import struct

_switch = re.compile(r'(?:dword ptr )?\[(e..)\*4 \+ (0x[0-9a-f]+)\]$')


def dispatch(expression, prior):
    pattern = _switch.fullmatch(expression)
    if not pattern:
        return
    reg, table = pattern.groups()
    # JA uses the last comparison, before local initialization stores.
    assert prior[-1][0]=='ja'
    for op, operands in reversed(prior[:-1]):
        if op=='mov':
            continue
        assert op=='cmp' and operands.startswith(reg+', '),(op, operands)
        count=int(operands.split(', ')[1],0)+1
        assert 0<count<=256
        return int(table,16),count
    raise ValueError('Missing jump table limit')


def listing(decoder, data, start):
    code=list(decoder.disasm_lite(data,start))
    spans=[]
    for i,(pc,size,op,dest) in enumerate(code):
        if op!='jmp' or '*' not in dest:
            continue
        if branch:=dispatch(dest,[(o,arg)for _,_,o,arg in code[max(0,i-30):i]]):
            table,count=branch
            assert pc<table and table+count*4<=start+len(data)
            spans.append((table,table+count*4))
    if spans:
        code=[]
        at=start
        for begin,end in sorted(spans)+[(start+len(data),start+len(data))]:
            assert begin>=at
            code.extend(decoder.disasm_lite(data[at-start:begin-start],at))
            at=end
        addresses={a for a,_,_,_ in code}
        for begin,end in spans:
            for address in range(begin,end,4):
                target=struct.unpack_from('<I',data,address-start)[0]
                assert target in addresses,hex(target)
    return code


@dataclass
class Graph:
    code:list
    ends:dict
    exits:dict
    tables:dict
    returns:dict
    handlers:dict

    @classmethod
    def read(cls,code,dword):
        index={int(pc,16):i for i,(pc,*_) in enumerate(code)}
        exits={}
        tables={}
        handlers={}
        leaders={0,len(code)}
        for i,(pc,op,dest,*_) in enumerate(code):
            if op=='call' and dest.endswith(' __vbaOnError') and code[i-1][1:]==('push','1'):
                # The positive value selects a handler in the VB5
                # exception descriptor. A runtime transfer can enter it
                # without any x86 conditional jump pointing to the code.
                frame=next(int(src,16)for _,ins,addr,*args in code[:24]
                           if ins=='mov' and addr.startswith('[ebp - ')
                           for src in args if src.startswith('0x40'))
                table=dword(frame+16)
                assert dword(table)==dword(table+4)==1
                handler=index[dword(table+8)]
                handlers[i]=table+8
                leaders.update([i+1,handler])
                exits[i]=[handler,i+1]
                continue
            if not op.startswith(('j','ret')):
                continue
            branches=[]
            if op.startswith('j') and dest.startswith('0x'):
                branches=[int(dest,16)]
            elif op=='jmp' and '*' in dest:
                table,n=dispatch(dest,[(o,', '.join(args))for _,o,*args in code[max(0,i-30):i]])
                branches=[dword(table+k*4)for k in range(n)]
                tables[i]=table
            outs=[index[b]for b in branches if b in index]
            if op!='jmp' and op.startswith('j'):
                assert len(outs)==1,pc
                outs.append(i+1)
            if i in tables:assert len(outs)==len(branches)
            leaders.add(i+1)
            leaders.update(outs)
            exits[i]=outs
        # A form exits with PUSH resume / JMP cleanup. Its cleanup
        # either returns directly or tail calls a VB runtime destructor.
        # The resume block releases Me and executes RET <args>.
        returns={}
        ends=dict(zip(sorted(leaders),sorted(leaders)[1:]))
        for j,out in exits.items():
            # When the only cleanup is FreeObj, VB can omit the jump
            # to a shared cleanup block. The import returns to the
            # address pushed before LEA ECX, [ebp - local].
            if (j>=2 and not out and code[j][1]=='jmp' and
                code[j][2].endswith(' __vbaFreeObj') and
                code[j-1][1:3]==('lea','ecx') and code[j-2][1]=='push'):
                pc,_,dest,*_=code[j-2]
                resume=index[int(dest,16)]
                assert code[j+1][1]=='ret' and resume==j+2
                returns[j]=[pc]
                leaders.add(resume)
                exits[j]=[resume]
                continue
            if not j or code[j][1]!='jmp' or len(out)!=1:continue
            pc,op,arg,*_=code[j-1]
            if op!='push' or not arg.startswith('0x'):continue
            resume=index.get(int(arg,16))
            if resume is None:continue
            last=ends[out[0]]-1
            assert (not exits[last] or exits[last]==[resume]) and (code[last][1]=='ret' and resume==last+1 or
                    code[last][1]=='jmp'and code[last+1][1]=='ret' and resume==last+2),(pc,code[j],code[last],exits[last],code[resume])
            returns.setdefault(last,[]).append(pc)
            leaders.add(resume)
            exits[last]=[resume]
        leaders=sorted(leaders)
        return cls(code,dict(zip(leaders,leaders[1:])),exits,tables,returns,handlers)

    def successors(self,start):
        end=self.ends[start]
        return self.exits.get(end-1,[end]if end<len(self.code)else [])

    def reachable(self):
        todo=deque([0])
        seen=set()
        while todo:
            at=todo.popleft()
            if at in seen or at==len(self.code):continue
            seen.add(at)
            todo.extend(self.successors(at))
        return sorted(seen)


# Ignore VB5's boilerplate branches only on the normal path. The raw
# instruction graph still includes every error and initialization edge.
def guard(graph,i):
    code=graph.code
    op=code[i][1]
    if op=='jo' or op=='jb' and code[i-1][1] in ('add','inc','sub','dec','neg','imul'):
        return 'overflow',1
    if op=='jb' and '__vbaGenerateBoundsError' in code[i+1][2]:
        return 'bounds',0
    if (op=='jne' and code[i-1][1:]==('test','al','0xd') and
        code[graph.exits[i][0]][1:] in (('jmp','0x40237c'),('jmp','0x40109c'))):
        return 'floating point',1
    if op=='jne' and code[i+1][1]=='fdiv':
        return 'divide',1
    if op not in ('jge','jne'):return
    args=[]
    at=i+1
    for _ in range(11):
        if at>=len(code):return
        pc,ins,dest,*_=code[at]
        if ins=='jmp' and len(graph.exits[at])==1:
            at=graph.exits[at][0]
            continue
        at+=1
        if ins=='push':args.append(dest)
        elif ins=='call':
            if op=='jge' and ('__vbaHresultCheckObj' in dest or
               len(args)==4 and args[1].startswith(('0x40','0x41'))):
                return 'HRESULT',0
            if op=='jne' and ('__vbaNew2' in dest or
               len(args)==2 and args[0].startswith('0x5e') and args[1].startswith(('0x40','0x41'))):
                return 'form',0
            return
        elif ins not in ('mov','lea'):return


def shared_continuation(graph,targets):
    """Discard a guard only if both paths meet before their next effect.

    The VB compiler sometimes duplicates the following actions all the
    way through another guard. Keep that second copy in the listing.
    """
    def before_call(start,skip):
        seen=set()
        while start not in seen:
            seen.add(start)
            for _,op,*_ in graph.code[start:graph.ends[start]]:
                if op=='call':
                    if not skip:return seen
                    skip-=1
            succ=graph.successors(start)
            if len(succ)!=1:break
            start=succ[0]
        return seen
    return before_call(targets[0],0) & before_call(targets[1],1)


def normal(graph):
    todo=[0]
    edges={}
    guards={}
    retained={}
    while todo:
        start=todo.pop()
        if start in edges:continue
        dest=graph.successors(start)
        last=graph.ends[start]-1
        if len(dest)==2 and last not in graph.tables and last not in graph.handlers:
            if result:=guard(graph,last):
                kind,k=result
                if kind in ('form','HRESULT') and not shared_continuation(graph,dest):
                    retained[start]=kind
                else:
                    guards[start]=kind
                    dest=[dest[k]]
        edges[start]=dest
        todo.extend(dest)
    return edges,guards,retained


def signature(label,code,controls):
    # The callee pops Me on form procedures. Controls in an array have
    # one additional parameter ahead of the standard VB mouse arguments.
    owner,method=label.split('.')
    sizes=[int(dest,0)for _,op,dest,*_ in code if op=='ret' and dest]
    assert len(sizes)<=1
    n=(sizes[0]if sizes else 0)//4 - int(owner!='Module')
    assert n>=0
    if label.startswith('frmstartFOEXE.Movie_'):
        for row in controls['_DMCIWndXEvents']['members']:
            if 'Movie_'+row['name']==method:
                assert n==len(row['params'])
                return [(p['name'],p['type'])for p in row['params']]
    if owner=='JUGGLER' and method!='Class_Terminate':
        entry=method.split('_')[0]
        kind={'Iscompleted_Get':2,'Iscompleted_Let':4}.get(method,1)
        row=next(x for x in controls['_JUGGLER']['members'] if x['name']==entry and x['invoke']==kind)
        assert n==len(row['params'])
        return [(p['name'] or ('Result' if kind==2 else 'Value'),p['type'])for p in row['params']]
    if label.startswith('frmViz.Viz_'):
        for row in controls['ISuperscapeLego3DControlEvents']['members']:
            if 'Viz_'+row['name']!=method:continue
            assert len(row['params'])==n
            return [(p['name'],p['type'])for p in row['params']]
    if method.lower().endswith(('_mousedown','_mouseup','_mousemove')) and n in (4,5):
        params=[('Button','Integer'),('Shift','Integer'),('X','Single'),('Y','Single')]
        if n==5:params.insert(0,('Index','Integer'))
        return [(k,'ByRef '+v)for k,v in params]
    if n==1 and method.lower().endswith('_click'):
        return [('Index','ByRef Integer')]
    return [(f'Arg{i+1}',None) for i in range(n)]
