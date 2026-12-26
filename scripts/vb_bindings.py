"""Follow Creator's control events and form-method calls into the VB5 code."""
import json
from pathlib import Path


def trace(project,forms,operations):
    """Check each entry against its owner, interface slot and native destination."""
    ptr=project.dword
    word=project.word
    base=project.base
    project_info=ptr(base+project.data.index(b'VB5!')+48)
    table=ptr(project_info+4)
    descriptors=[ptr(table+48)+48*i for i in range(word(table+42))]
    registry={project.string(ptr(p+24)):p for p in descriptors}
    result={}
    by_name={}
    for name,f in forms.items():
        desc=registry[name]
        info=ptr(desc)
        methods=ptr(info+104)
        first=word(info+98)+7
        slots={ptr(methods+i*4):i for i in range(word(info+96))}
        entries={dst:jump for jump,i in slots.items()
                 if isinstance(dst:=project.methods[name].get((first+i)*4),int)}
        source_names=ptr(desc+32)
        # The event table points at an eight-byte adjustment followed by
        # a jump. The method table points straight to that jump.
        controls={}
        handlers={}
        for i in range(ptr(info+88)):
            control=ptr(info+92)+40*i
            child=project.string(ptr(control+32))
            event_table=ptr(control+24)
            records=[r for r in project.forms[name] if r['name'].lower()==child.lower()]
            assert records or child=='Form',(name,child)
            controls[child]=dict(descriptor=control,table=event_table,
                count=word(control+2),kind=records[0]['type'] if records else 'Form',
                design=[r['key'] for r in records])
            if not event_table:continue
            for index in range(word(control+2)):
                position=event_table+24+4*index
                start=ptr(position)
                if not start:continue
                assert start+8 not in handlers
                handlers[start+8]=dict(control=child,eventIndex=index,eventPointer=position)
        functions={}
        assert len(entries)==len(f['methods'])
        # VB stores names in code-stub order. The interface order can
        # differ. A missing name has a zero or non-image value.
        order={jump:i for i,jump in enumerate(sorted(entries.values()))}
        for method,address in f['methods'].items():
            key=name+'.'+method
            pc=int(address,16)
            jump=entries[pc]
            stub=jump-8
            offset=stub-base
            assert project.data[offset:offset+4]==bytes.fromhex('816c2404')
            assert project.byte(jump)==233 and (jump+5+ptr(jump+1))&0xffffffff==pc
            slot=(first+slots[jump])*4
            binding=handlers.pop(jump,{})
            raw=ptr(source_names+4*order[jump])
            stored=base<=raw<base+len(project.data)
            assert stored!=method.startswith('unknown_')
            if stored:assert project.string(raw)==method
            if binding:
                assert {k:binding[k] for k in ('control','eventIndex')}==f['bindings'][method]
            else:
                assert ptr(stub+4)==65535 and f['bindings'][method].get('private')
            record=dict(**binding,slot=slot,stub=stub,adjustment=ptr(stub+4),
                        jump=jump,destination=pc,namePointer=raw,storedName=stored,
                        methodPointer=methods+slots[jump]*4,callers=[])
            functions[method]=by_name[key]=record
        assert not handlers
        result[name]=dict(descriptor=desc,info=info,methods=functions,controls=controls)
    for source,lines in operations.items():
        for op in lines:
            if op['op']!='call' or op['name'] not in by_name:continue
            dest=by_name[op['name']]
            assert op['slot']==dest['slot'],(source,op)
            dest['callers'].append(dict(owner=source,address=int(op['pc'],16)))
    return result


def export(project,forms,root):
    mappings=trace(project,forms,json.loads((root/'operations.json').read_bytes()))
    file=root/'decompiled'/'form-bindings.json'
    file.write_text(json.dumps(mappings,indent=1)+'\n')
    methods=[m for f in mappings.values() for m in f['methods'].values()]
    print(len(mappings),'VB forms,',sum('control' in m for m in methods),'events,',
          sum(len(m['callers']) for m in methods),'calls to form methods')
    return mappings


def rebuild(root):
    import forms
    import pefile
    pe=pefile.PE(str(root/'game'/'creator.exe'))
    return export(forms.Project(pe),json.loads((root/'forms.json').read_bytes()),root)


if __name__=='__main__':
    rebuild(Path('analysis'))
