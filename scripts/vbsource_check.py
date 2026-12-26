"""Verify the reconstructed VB branches directly against the supplied PE image.

This test deliberately avoids the assembly parser and control-flow builder.
It decodes instructions and reads table entries again from the executable.
"""
from collections import Counter
from pathlib import Path
import json
import re
import struct

import capstone
import pefile


def read_json(path):
    return json.loads(path.read_text())


def reachable(entry,nodes,mode):
    pending=[entry]
    seen=set()
    while pending:
        i=pending.pop()
        if i not in seen:
            seen.add(i)
            pending.extend(nodes[i][mode])
    return seen


def check_members(folder,image,base,mem,data,docs,intro,count):
    """Validate locations against PE offsets and VB metadata, separately from the lifter."""
    members=read_json(folder/'members.json')
    decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    decoder.detail=True
    u16=lambda pc:struct.unpack_from('<H',mem,pc-base)[0]
    u32=lambda pc:struct.unpack_from('<I',mem,pc-base)[0]
    table=u32(u32(base+mem.index(b'VB5!')+48)+4)
    objects={}
    for i in range(u16(table+42)):
        address=u32(table+48)+48*i
        name=u32(address+24)-base
        objects[mem[name:mem.index(b'\0',name)].decode('cp1252')]=address
    image.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_IMPORT']])
    imports={e.address:e.ordinal for library in image.DIRECTORY_ENTRY_IMPORT
             if library.dll.lower()==b'msvbvm50.dll' for e in library.imports}
    memory={'GetMem2':300,'PutMem2':306,'GetMemStr':303,'PutMemStr':309,
            'GetMemVar':304,'PutMemVar':310,'SetMemVar':312}
    def record(entry,desc,location):
        pc=entry['record']
        assert desc+12<=pc<desc+u16(desc)
        assert u16(pc)==entry['offset'] and u16(pc+2)==entry['code']
        assert {1:'String',2:'Variant',5:'Array'}[entry['code']]==entry['kind']
        if entry['code']==5:
            array=entry['array']
            assert array['descriptor']==pc+16
            assert entry['data']==location==u16(pc)+12
            assert struct.unpack_from('<HHIIIII',mem,pc+16-base)==(
                1,array['flags'],array['width'],0,0,array['count'],array['lower'])
            assert array['kind']=={(0x12,2):'Integer',(0x112,4):'String',(0x812,16):'Variant'}[
                array['flags'],array['width']]
            count['fixed arrays']+=1
        else:
            assert location==u16(pc)
        count['typed records']+=1
    seen=set()
    for key,row in members.items():
        owner,hexoff=key.split('.field_')
        offset=int(hexoff,16)
        obj=objects[owner]
        desc=u32(obj+8)
        assert 0<offset<u16(desc+2)
        if 'layout' in row:
            record(row['layout'],desc,offset)
        if 'static' in row:
            static=row['static']
            desc=static['descriptor']
            assert desc==u32(obj+12) and u16(obj+36)==static['offset']==offset
            assert u16(desc+2)==static['size'] and u16(desc+6)==len(static['entries'])
            for entry in static['entries']:
                record(entry,desc,entry.get('data',entry['offset']))
            count['static blocks']+=1
        for slot,method in row['accessors'].items():
            info=u32(obj)
            j=int(slot)//4-u16(info+98)-7
            assert 0<=j<u16(info+96)
            pc=u32(u32(info+104)+4*j)
            # add [esp+4], field offset / mov ecx, thunk / jmp ecx
            assert mem[pc-base:pc-base+15]==(b'\x81\x44\x24\x04'+struct.pack('<I',offset)
                +b'\xb9'+struct.pack('<I',u32(pc+9))+b'\xff\xe1')
            thunk=u32(pc+9)
            assert u16(thunk)==0x25ff and imports[u32(thunk+2)]==memory[method]
            count['field accessors']+=1
        for pc,(proc,*slot) in row['operands'].items():
            assert pc not in seen
            seen.add(pc)
            assert any(a<=pc<=b['last'] for a,b in data[proc]['blocks'].items())
            address=int(pc,16)
            ins=next(decoder.disasm(mem[address-base:address-base+15],address,1))
            if slot:
                assert str(slot[0])in row['accessors']
                assert ins.mnemonic=='call' and ins.operands[0].mem.disp==slot[0]
                count['field calls']+=1
            else:
                assert proc.split('.')[0]==owner
                high=pc in row.get('upperWord',())
                if high:
                    assert ins.mnemonic=='mov' and key=='frmWalker.field_D0'
                    count['upper halves']+=1
                if ins.mnemonic=='add':
                    assert ins.operands[1].type==capstone.CS_OP_IMM and ins.operands[1].imm==offset
                else:
                    assert any(o.type==capstone.CS_OP_MEM and o.mem.disp==offset+4*high and o.mem.base
                               for o in ins.operands),(key,pc)
                count['direct field uses']+=1
    for owner,body in docs.items():
        for name,off in re.findall(r'\b(Me|frm\w+)\.field_([0-9A-F]+)\b',body):
            key=(owner if name=='Me' else name)+'.field_'+off
            assert members[key]['operands'],key
    count['fields']=len(members)
    assert (len(members),len(seen))==((2,6) if intro else (79,513))
    if not intro:
        assert count['upper halves']==7
        assert count['field accessors']==41 and count['field calls']==95
        assert count['fixed arrays']==6 and count['static blocks']==4
        assert count['typed records']==51


def check(out,intro=False):
    folder=out/'decompiled'
    docs={file.name[:-7]:file.read_text()for file in folder.glob('*.vb.txt')}
    data=read_json(folder/'control-flow.json')
    entries=read_json(out/'procedures.json')
    assert data.keys()==entries.keys() and len(data)==(11 if intro else 277)
    dispatch={} if intro else read_json(out/'dispatch.json')
    assert set(docs)=={label.split('.')[0]for label in data}
    image=pefile.PE(str(out.parent/'game/juggler.exe' if intro else out/'game/creator.exe'),fast_load=True)
    base=image.OPTIONAL_HEADER.ImageBase
    mem=image.get_memory_mapped_image()
    decode=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    count=Counter()
    check_members(folder,image,base,mem,data,docs,intro,count)
    def instruction(pc):
        i=int(pc,16)-base
        return next(decode.disasm_lite(mem[i:i+15],base+i,1))
    def target(addr):
        return format(addr,'08x')

    if not intro:
        # Decode the recorded jump and the caller's interface offset
        # independently. Do not rely on names from the disassembly.
        bindings=read_json(folder/'form-bindings.json')
        u32=lambda pc:struct.unpack_from('<I',mem,pc-base)[0]
        for name,form in bindings.items():
            assert u32(form['descriptor'])==form['info']
            controls=form['controls']
            for method,m in form['methods'].items():
                assert u32(m['methodPointer'])==m['jump']==m['stub']+8
                assert u32(m['stub']+4)==m['adjustment']
                if 'control'in m:
                    source=controls[m['control']]
                    assert u32(source['descriptor']+24)==source['table']
                    assert 0<=m['eventIndex']<source['count']
                    assert source['table']+24+4*m['eventIndex']==m['eventPointer']
                    assert u32(m['eventPointer'])==m['stub']
                    count['control events']+=1
                else:
                    assert m['adjustment']==65535
                    count['form helpers']+=1
                _,_,op,args=instruction(target(m['jump']))
                assert op=='jmp' and int(args,16)==m['destination']==int(entries[name+'.'+method],16)
                for call in m['callers']:
                    pc=target(call['address'])
                    _,_,op,args=instruction(pc)
                    assert op=='call' and args.endswith(f" + {m['slot']:#x}]")
                    assert any(a<=pc<=b['last'] for a,b in data[call['owner']]['blocks'].items())
                    count['form calls']+=1
        assert (count['control events'],count['form helpers'],count['form calls'])==(210,29,133)

    for label,proc in data.items():
        owner,method=label.split('.')
        entry=proc['entry']
        assert int(entry,16)==int(entries[label],16)
        nodes=proc['blocks']
        assert set(nodes)==reachable(entry,nodes,'next')
        assert {pc for pc,v in nodes.items()if 'normal'in v}==reachable(entry,nodes,'normal')
        body=docs[owner].split('\nSub '+method+'(',1)[1].split('\nEnd Sub',1)[0]
        assert '@'+entry in body.splitlines()[0]
        labels=re.findall(r'^L_([0-9a-f]{8}):$',body,re.M)
        assert len(labels)==len(set(labels))
        assert set(labels)==set(re.findall(r'GoTo L_([0-9a-f]{8})',body))
        assert set(labels)<=nodes.keys()
        assigned=set(re.findall(r'^\s*(v_[0-9a-f]{8}_\w+) = ',body,re.M))
        assert assigned==set(re.findall(r'\bv_[0-9a-f]{8}_\w+',body)),label
        assert body.count('End If')==len(re.findall(r'^\s*If ',body,re.M))
        assert body.count('End Select')==body.count('Select Case ')
        for call in dispatch.get(label,[]):
            assert any('@'+call['pc'] in line and 'frmViz.Viz.'+call['method']+'(' in line
                       for line in body.splitlines()),(label,call)
            count['engine commands']+=1
        exits=0
        for pc,row in nodes.items():
            count['blocks']+=1
            end=row['last']
            address,size,ins,operand=instruction(end)
            after=target(address+size)
            next_pc=row['next']
            if 'normal' in row:
                calls=row.get('calls',{})
                lo=int(pc,16)
                instructions=decode.disasm_lite(mem[lo-base:address+size-base],lo)
                assert [target(a)for a,_,op,_ in instructions if op=='call']==list(calls),(label,pc)
                for site,(name,n) in calls.items():
                    assert name and n is not None and n>=0,(label,site,name,n)
                count['calls']+=len(calls)
            if 'errorHandlerSlot' in row:
                off=int(row['errorHandlerSlot'],0)-base
                assert ins=='call' and operand=='dword ptr [0x5ea354]'
                assert struct.unpack_from('<III',mem,off-8)==(1,1,int(next_pc[0],16))
                assert next_pc[1]==after
                assert "On Error GoTo L_"+next_pc[0]+"  ' @"+end in body
                count['error handlers']+=1
            elif 'returnAddressPushedAt'in row:
                for before in row['returnAddressPushedAt']:
                    _,_,op,to=instruction(before)
                    assert op=='push' and [target(int(to,16))]==next_pc
                    count['cleanup returns']+=1
            elif 'table'in row:
                assert ins=='jmp' and '*4' in operand and row['table']in operand
                start=int(row['table'],16)-base
                n=len(next_pc)
                assert list(map(target,struct.unpack_from('<'+str(n)+'I',mem,start)))==next_pc
                assert '?'not in row['key']
                count['jump tables']+=1
                count['cases']+=n
            elif ins.startswith('j'):
                if ins=='jmp':
                    assert not next_pc or next_pc==[target(int(operand,16))]
                else:
                    assert next_pc==[target(int(operand,16)),after],(label,pc,row)
                    if 'guard'in row:
                        assert len(row['normal'])==1 and row['normal'][0]in next_pc
                        count['guards']+=1
                    elif 'normal'in row and 'folded'not in row:
                        assert row['normal']==next_pc
                        assert 'test'in row and '?'not in row['test'],(label,row)
                        assert '@'+end in body
                        count['branches']+=1
            elif ins=='ret':
                assert not next_pc
            elif next_pc:
                assert next_pc==[after]
            if 'normal'in row and not row['normal']:
                if ins=='jmp':
                    assert operand==('dword ptr [0x4ba100]' if intro else 'dword ptr [0x5ea2ec]') and "End  ' @"+end in body
                else:
                    assert ins=='ret',(label,pc)
                    pop=int(operand or '0',0)//4
                    assert pop==len(proc['arguments'])+int(owner!='Module')
                exits+=1
            for site,line in row.get('statements',[]):
                assert int(pc,16)<=int(site,16)<=int(end,16)
                assert line+"  ' @"+site in body,(label,site,line)
                count['statements']+=1
        assert exits==1,label
        count['procedures']+=1

    assert not any(re.search(r'(?<![\w.])0\.[A-Za-z]',doc) for doc in docs.values())
    if intro:
        assert count['cleanup returns']==6 and count['calls']==125
        form=docs['frmstartFOEXE']
        assert 'Movie.Filename = (GetSetting("LEGOCreator", "Configuration", "Path", "notFound") + "\\ident.avi")' in form
        assert 'If Mode = 525 Then' in form and 'Movie.Filename = ""' in form
        assert 'Call Module.sub_4B8370()' in form and 'CompletionFlag = True' in docs['Module']
        assert 'Result = CompletionFlag' in docs['JUGGLER']
        assert 'Screen.Width / 2' in form and 'Screen.Height / 2' in form
        assert all('ScaleX('+str(x)+', 3, 1)' in form for x in (320,240,640,480,400,800))
        assert 'ImgJuggler.Move(683, 0, 117, 162)' in form
        print('JUGGLER',dict(count))
        return
    for site,operands in [('005ba3ba','ax, 0xffff'),('005a40f2','ax, 0xffff')]:
        assert instruction(site)[2:]==('cmp',operands)
    assert instruction('005ba3be')[2:]==('setg','cl')
    assert instruction('005adf21')[2:]==('mov','word ptr [0x5e0088], 0xffff')
    assert 'DisplayWidth = -1' in docs['Module']
    assert 'If (Arg1 <= LastWarePage) And (Arg1 > -1) Then' in docs['Module']
    assert 'GetBoolProperty("SCL Viewpoint", "USER-CONTROL") <> -1' in docs['frmWalker']
    assert 'Inferred purpose — Request a WinHelp topic' in docs['Module']
    assert 'WizardSound = frmSound.Audio.CreateSound' in docs['Module']
    assert 'frmSound.Audio.IsPlaying(WizardSound)' in docs['frmWiz']
    assert 't20.ListImages(3).Picture' in docs['Module']
    assert 't20.Interval = 500' in docs['frmViz']
    assert count['cleanup returns']==250
    assert 'Opening = New JUGGLER' in docs['Module'] and 'Call Opening.ShowForm(1)' in docs['Module']
    assert 'Opening.Iscompleted' in docs['frmTimer']
    assert count['jump tables']==11 and count['cases']==56
    assert count['branches']==851
    assert count['engine commands']==202 and count['calls']==20639
    assert count['error handlers']==1
    assert 'Kernel32.CloseHandle(InstanceEvent)' in docs['Module']
    labels=read_json(folder/'globals.json')
    assert len(set(labels.values()))==len(labels)==100
    assert labels['005e01b0']=='DesktopTop' and labels['005e0224']=='SelectMode'
    assert "SelectMode = Index" in docs['frmButsEd']
    assert 'LastToolbarHover = ""' in docs['frmButsEd']
    assert instruction('005669e0')[3]=='edx, 0x40e250'
    assert mem[0x40e24c-base:0x40e252-base]==bytes(6)
    text='\n'.join(docs.values())
    sounds=0
    for address,variable in labels.items():
        assert re.search(r'\b'+re.escape(variable)+r'\b',text)
        if variable.startswith('Sound_'):
            sounds+=1
            file=variable[len('Sound_'):]+'.wav'
            assert any(variable+' = frmButsounds.Butsnder.CreateSound(' in line and file in line
                       for line in docs['frmButsounds'].splitlines())
    assert sounds==34
    assert 'Call Module.sub_5B0530()'in docs['frmExit']
    assert 'Call Err.Raise(1, "GetRegString", "RegQueryValueEx failed!")' in docs['Module']
    assert 'RegQueryValueExA(t2C, Ansi(Arg3), 0, AddressOf(t104), t5C, AddressOf(t18))' in docs['Module']
    assert "Result = Left(Unicode(t5C), (t18 - 1))  ' @005ac54b" in docs['Module']
    assert instruction('005ac6f1')[3]=='eax, dword ptr [ebp - 0x54]'
    assert instruction('005aca89')[3]=='eax, dword ptr [ebp - 0x18]'
    assert "Result = v_005aca3d_t1C  ' @005aca43" in docs['Module']
    # A shared property setter receives either a Long or its address.
    assert instruction('005857f6')[3]=='edi, 3'
    assert instruction('005862f8')[3]=='esi, [ebp - 0x1c]'
    assert instruction('005862fb')[3]=='edi, 0x4003'
    assert 'v_00586297_t1C = (frmViz.Viz.GetLongProperty(frmViz.field_A8, "LEFT HAND TOOL") + 1)' in docs['frmMinifig']
    assert 'v_00586300_esi_long = v_00586297_t1C' in docs['frmMinifig']
    assert 'arg2 = 1  \' @005d03f1' in docs['frmViz']
    assert 'If Me.field_C8 = 0 Then' in docs['frmViz'] and 'If Me.field_C8 = 17 Then' in docs['frmViz']
    assert 'If Me.field_40 = 6 Then' in docs['frmWiz']
    strength=docs['frmdestructa'].split('Sub Blast_radius_slider_Cursormoved(',1)[1].split('End Sub',1)[0]
    assert list(map(int,re.findall(r't24 = (\d+) ',strength)))==[1,2,5,10,20,35,50,70,90,200]
    assert not re.search(r"^ *If .+?Then  ' @\w+\n *End If",text,re.M)
    assert 'frmExit.Picture = LoadResPicture("ALERTBOX",' in docs['frmExit']
    assert 'On Error Resume Next'in docs['frmExit'] and 'On Error Resume Next'in docs['frmTutlauncher']
    assert 'Dim t20(0 To 11) As Variant' in docs['frmButsEd'] and 't20(1) = 1' in docs['frmButsEd']
    assert 'frmButsEd.Copy_list.ListImages(t20(CLng(Val(frmButsEd.tmr_copy.Tag)))).Picture' in docs['frmButsEd']
    assert 'Dim t24(0 To 23) As String'in docs['frmTutorialhandler']
    assert 'Print #1, "Data=0"'in docs['frmTutorialhandler']
    assert docs['frmMinifig'].count('Line Input #1, t24 ')==10
    # The compiler passes the address of a SAFEARRAY element to
    # Left / Right, not the 4008h tag of a ByRef string.
    for field,temp in [('40','00585cd5'),('58','0058593a')]:
        for part in ['Left','Right']:
            assert f'{part}(Me.field_{field}(v_{temp}_t1C), 2)' in docs['frmMinifig']
    assert 'Dim t20(0 To 6) As Integer' in docs['frmButsEd']
    for collection,table in [('Rotate_list','Me.field_F0.field_C'),('webpiclist','Me.field_F0.field_24'),
                             ('Redo_list','t20')]:
        assert f'{collection}.ListImages({table}(CLng(Val(' in docs['frmButsEd']
    assert 'Me.field_44.field_0 = (Me.field_44.field_0 + 1)' in docs['frmTutorialhandler']
    for i,delta in enumerate([0.2,0.5,0.1,0.2],1):
        assert f'Me.field_64({i}) = (Me.field_64({i}) + {delta})' in docs['frmWalker']
    assert 'For t24 = 2 To 3 Step 1' in docs['frmWalker']
    assert 'Cos(Me.field_64(t24))' in docs['frmWalker']
    assert instruction('005a7144')[2:]==('fstp','qword ptr [esi + 0xd0]')
    assert instruction('005a71a8')[2:]==('fstp','qword ptr [ebp - 0x80]')
    assert instruction('005a71b7')[2:]==('mov','dword ptr [esi + 0xd4], ecx')
    assert 'Me.field_D4' not in docs['frmWalker']
    assert docs['frmWalker'].count('Cos(Me.field_D0)')==4
    assert docs['frmWalker'].count('Sin(Me.field_D0)')==4
    assert 'v_00584589_ebx.Picture = frmMinifig.list_images.ListImages(1).Picture' in docs['frmMinifig']
    assert 'frmExit.lblReason.Font.Size = CInt(((frmExit.lblReason.Font.Size * Screen.TwipsPerPixelX) / 15))'in docs['frmExit']
    assert 'frmHinge.lbl_start.Font.Size = CInt(((frmHinge.lbl_start.Font.Size * 12) / Screen.TwipsPerPixelX))'in docs['frmHinge']
    assert 'frmViz.Viz.SetMarker(15, 1)'in docs['frmTutlauncher']
    assert 'GetSetting("LEGOCreator", "Configuration", "Wizgreeting", "1")' in docs['frmWiz']
    assert 'Call Module.sub_5B0550("10010")'in docs['frmButsEd']
    assert 'Forms(t24).MousePointer = 11' in docs['frmButsEd']
    assert 'ScaleX((frmButsEd.But_clock.Width / 2), 3, 1)'in docs['frmButsEd']
    # IMUL AX, AX, n and the VB5 x87 sign helper both contribute.
    delta="((frmHinge.speedslider.Value() * 2) - 100)"
    assert f"Me.field_84 = ((10250 - Abs((100 * {delta}))) * Sgn({delta}))" in docs["frmHinge"]
    assert "Int(((frmViz.speedslider.Value() * 4) / 100))" in docs["frmViz"]
    # COM Single has a different stack layout from the inline VARIANTs.
    assert 'frmHinge.startslider.Value = CInt((Me.field_88 * 100))' in docs['frmHinge']
    assert 'Call frmHinge.ScaleY(459, 3, 1)' in docs['frmHinge']
    assert 'Call frmButsEd.advanced_select(3).Move(120, 0, 17, 16)'in docs['frmButsEd']
    assert 'Call frmError.Show(1)' in docs['Module']
    # EBX is zeroed before filling the first Show argument's type tag.
    # The second argument is the omitted owner (DISP_E_PARAMNOTFOUND).
    assert instruction('00566a5d')[2:]==('xor','ebx, ebx')
    assert instruction('00566a71')[3]=='dword ptr [ebp - 0x44], ebx'
    assert instruction('00566f1c')[3]=='eax, dword ptr [ebp - 0x44]'
    assert instruction('00566ee3')[3]=='eax, 0x80020004'
    assert "Call frmError.Show(Empty)  ' @00566f34" in docs['frmButsEd']
    # The navigation timer copies either the original array element
    # or a by-reference wrapper around it to the same late-bound call.
    assert instruction('005d3bc9')[2:]==('jne','0x5d3c2e')
    assert instruction('005d3c1e')[3]=='dword ptr [ebp - 0xb0], 0x400c'
    assert instruction('005d3c18')[3]=='dword ptr [ebp - 0xa8], eax'
    assert "t30.Picture = t40.ListImages(t4C(CLng(Val(t20.Tag)))).Picture  ' @005d3c9a" in docs['frmViz']
    assert all('(?)' not in body for body in docs.values())
    assert 'ListImages.Add(8, Missing, LoadResPicture("BUT_{width}_OK_OFF"))' in docs['frmdestructa']
    assert 'frmViz.consolelist.ListImages.Remove(3)'in docs['frmViz']
    assert 'frmDetonators.expl_clock(Index).Tag = "100"'in docs['frmDetonators']
    assert 'v_0056d621_t1C = frmButsEd.Select_list.ListImages(8)'in docs['frmButsEd']
    assert 'frmButsEd.But_select.Picture = v_0056d621_t1C.Picture'in docs['frmButsEd']
    assert 'tmr_bin.Tag = CStr((Val(frmButsEd.tmr_bin.Tag) - -1))'in docs['frmButsEd']
    assert 'frmButsounds.Butsnder.PlayMs(Arg1, -1, -1)'in docs['frmButsounds']
    assert 'RegOpenKeyExA(Arg1, Ansi(Arg2), 0, 1, AddressOf(t2C))'in docs['Module']
    assert 'Me.field_36 = Int(((Rnd() * 20) - -1))'in docs['frmWiz']
    wiz=docs['frmWiz'].split('Sub wizardtimer_Timer()',1)[1].split('End Sub',1)[0]
    assert wiz.count('Low32OfDouble(Val(frmWiz.Wizard.Tag)) = 0')==2
    for number in (1,2):
        assert f'If Val(frmWiz.Wizard.Tag) = {number} Then' in wiz
    for address,expected in ((0x5a9d54,1),(0x5aa7c1,2)):
        # CMP dword ptr [ebp-148h], <high half of the Double>
        at=address-base
        assert mem[at:at+6]==b'\x81\xbd\xb8\xfe\xff\xff'
        assert struct.unpack('<d',b'\0'*4+mem[at+6:at+10])[0]==expected
    for slot,frames in [('t30',range(1,15)),('t60',[15,16]),('t48',[17,18,19,20,19,18,17]),
                        ('t90',[21,22,23,24,23,22,21]),('t78',[25,26,27,28,27,26,25])]:
        pairs=re.findall(r'\b'+slot+r'\((\d+)\) = (\d+) ',wiz)
        assert [(int(i),int(n))for i,n in pairs]==list(enumerate(frames))
    for offset in ('20','30','40'):
        counter='Me.field_5C.field_'+offset
        assert counter+' = -1' in wiz and counter+' = ('+counter+' + 1)' in wiz
    # The x87 top and each argument in a VARIANT list survive both
    # resolution paths and are read once by their shared successor.
    for height,offset in [(600,43),(768,55)]:
        assert f'v_005ae316_fp0 = (CInt((Screen.Height / Screen.TwipsPerPixelY)) - {height})'in docs['Module']
        assert f'v_005d7e26_fp0 = ({offset} - frmViz.ClipPitch.ClipY())'in docs['frmViz']
    assert 'DesktopTop = CLng((v_005ae316_fp0 / 2))'in docs['Module']
    for index in range(4):
        name=f'v_005addac_var_{index}_value'
        assert docs['Module'].count(name+' = ')==2
        assert docs['Module'].count(name)==3
    pan=docs['frmViz'].split('\nSub Pan_MouseDown(')[1].split('\nEnd Sub')[0]
    for index,value in enumerate((4,5,6,7)):
        arm=pan.split('Case '+str(index)+'\n')[1].split('Case ')[0]
        assert f'SetMarker(6, {value})'in arm or f' = {value}  'in arm
    paths={
      'frmButsEd.But_quit_Click':('0056ca7a','0056ca80','0056cd40'),
      'frmButsEd.But_Playquit_Click':('0055a0ce','0055a0d4','0055a348'),
      'frmViz.Viz_MouseEnter':('005ccc35','005ccc3b','005ccd7f')}
    for label,(pc,yes,no) in paths.items():
        node=next(n for n in data[label]['blocks'].values()if n['last']==pc)
        assert node['test']=='(frmViz.Viz.GetMarker(13) <> 1) And (FormSaved <> 0)'
        assert node['normal']==[no,yes]
        assert "If (frmViz.Viz.GetMarker(13) = 1) Or (FormSaved = 0) Then  ' @"+pc in docs[label.split('.')[0]]
    print("VB5",dict(count))


if __name__=='__main__':
    check(Path('analysis'))
    if Path('analysis/game/juggler.exe').is_file():check(Path('analysis/juggler'),True)
