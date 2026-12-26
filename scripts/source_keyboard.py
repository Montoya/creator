"""Index the input tables and short scripts in CREATOR.VRT's CFG section."""
from collections import defaultdict
import gzip
import json
from struct import pack

import scl
import vrt

# PC scan codes as transformed by VIS.DEV. An E0 prefix adds 32.
KEYS={
    1:'Escape',15:'Tab',21:'Y',28:'Enter',36:'J',44:'Z',57:'Space',
    **{n+58:'F'+str(n) for n in range(2,9)},
    72:'Numpad 8',75:'Numpad 4',77:'Numpad 6',80:'Numpad 2',
    103:'Home',104:'Up',105:'Page Up',107:'Left',109:'Right',
    112:'Down',113:'Page Down',114:'Insert',115:'Delete',
}

# These captions describe what consumes each command. The viewer
# writes it even when no program in the current mode will read it.
# The four diagonal names use the straight-ahead Home view.
ACTIONS={
    0x4063:('Cancel placement','—',[913],'editor drag'),
    0x4001:('Rotate','—',[913,911],'commands editor'),
    0x4002:('Cycle colour','—',[913,918],'commands editor'),
    0x4008:('Copy','—',[913],'editor'),
    0x4009:('Trash','—',[913],'editor'),
    0x4015:('Undo','—',[913],'editor history'),
    0x4016:('Redo','—',[913],'editor history'),
    0x460a:('Home view','Home view',[936,1024],'navigation camera'),
    0x4901:('—','Brake',[978],'vehicle'),
    0x4b05:('Forward and right','—',[941],'commands'),
    0x4b06:('Back and left','—',[941],'commands'),
    0x4b07:('Back and right','—',[941],'commands'),
    0x4b08:('Forward and left','—',[941],'commands'),
    0x4b09:('Raise one plate','—',[941],'commands'),
    0x4b0a:('Lower one plate','—',[941],'commands'),
    0x8002:('Step forward','Forward / pitch',[941,888,978],'commands vehicle'),
    0x8003:('Step back','Reverse / pitch',[941,888,978],'commands vehicle'),
    0x8004:('Step left','Steer left',[941,888,978],'commands vehicle'),
    0x8005:('Step right','Steer right',[941,888,978],'commands vehicle'),
    0x8024:('—','Enable joystick',[978],'vehicle'),
}

PROGRAMS={
    0:'Repeat shape commands',1:'Request a colour change',
    2:'Forward',3:'Back',4:'Left',5:'Right',
    6:'Set #987 variable 0 to 1',7:'Set #987 variable 0 to 2',
    8:'Toggle viewpoint collisions',9:'Decrease xvroff',10:'Increase xvroff',
    11:'Decrease stud display speed',12:'Increase stud display speed',
    13:'Display viewpoints',14:'Previous starting viewpoint',15:'Next starting viewpoint',
    16:'Cycle viewpoint type',17:'Toggle viewpoint control',
    18:'Move arena by 100',19:'Move arena by 500',20:'Move arena by −100',21:'Move arena by −500',
    22:'Advance headgear',26:'Set the Save flag',
    33:'Set marker 6 from marker 7',34:'Reverse the marker 6 directions',
    35:'Cycle marker 7',36:'Enable joystick',
    42:'Increase AutoRMin',43:'Increase AutoRRange',44:'Decrease AutoRMin',45:'Decrease AutoRRange',
}


def key_name(scan):
    return ('Ctrl + ' if scan&512 else '')+KEYS[scan&255]


def details(scan,command):
    rows=[]
    if command==0x4063:
        rows+=['Escape cancels a placement or a Ctrl drag.',
               'Release the button to end a horizontal or vertical drag.',
               'Escape leaves a pending Target pick active.']
    if command==0x4901:
        rows+=['Space brakes a driver or walker under user control.',
               'The pilot keeps moving in flight.']
    if 0x8002<=command<=0x8005:
        rows+=['The program reads the game mode from marker 1.',
               'In Play, the arrow switches from joystick to keyboard.']
    if command&0xff00==0x4b00 or 0x8002<=command<=0x8005:
        rows+=['Step Movement reads marker 11 during Build and Steps.',
               'Horizontal motion follows the camera in 45 degree steps.']
    if scan==60:
        rows+=['The extended Enter key on the numeric keypad shares F2.',
               'VIS.DEV turns its scan 28 into 60 by adding 32.']
    if scan in (533,556,36):
        rows+=['The PC key follows its physical US keyboard position.']
    if scan&512:
        rows+=['Ctrl takes priority over Shift for this binding.',
               'On macOS the port also accepts Command.']
    return rows


def index_keyboard(db,root,listing):
    main=vrt.read(root/'game/content/world/creator.vrt')
    tables,snippets=scl.keyboard_tables(main)
    raw=json.loads((root/'scl/instructions.json').read_bytes())
    index=json.loads((root/'scl/index.json').read_bytes())
    with gzip.open('public/art/library.bin') as f:
        runtime=json.load(f)['scl']
    ops={int(k):scl.Op(**v) for k,v in raw['ops'].items()}
    objects=index['objects']['start']
    bindings={scan:(where,action&0xffff) for where,scan,action in tables[0] if action&0xffff}
    assert {str(scan):cmd for scan,(_,cmd) in bindings.items()}==runtime['keys']
    assert set(ACTIONS)=={c for _,c in bindings.values()} and set(snippets)==set(PROGRAMS)
    db.group('keys','Keyboard','PC shortcuts in the world viewer')
    db.group('cfg','Configuration scripts','Short SCL programs stored in the CFG section of CREATOR.VRT')
    incoming=defaultdict(list)
    for scan,(_,cmd) in bindings.items():
        if cmd&0x8000:incoming[cmd&255].append(scan)
    used={'key'+str(n) for n in incoming}
    assert used=={key for key in runtime['programs'] if key.startswith('key')}
    fields={int(i):raw['programs'][n]['fields'] for i,n in objects.items()}
    count=lines=jumps=linked=refs=0
    handlers=set()
    for number,(offset,blob) in sorted(snippets.items()):
        program,body=scl.lift(blob,ops,{},0,{})
        title=PROGRAMS[number]
        rows,touched,codes,pcs,labels,branches,bound=listing(db,title,program,body,raw['ops'],{})
        targets={i:'scl/'+objects[str(i)] for i in touched if str(i) in objects}
        count+=len(pcs)
        lines+=len(labels)
        jumps+=branches
        linked+=bound
        handlers.update(codes)
        refs+=sum(code==239 and arg in targets for _,code,arg in program['code'])
        alias='key'+str(number)
        assigned=incoming.get(number)
        if assigned:
            actual=scl.compile_program(program,ops,fields,set(runtime['floatProperties']))
            assert actual==runtime['programs'][alias],alias
            description='The viewer runs this program for '+' and '.join(map(key_name,assigned))+'. The web interpreter runs the same instructions as '+alias+'.'
        else:
            description='This program has no key assigned in the world viewer.'
        tabs=[('Pseudocode',body),('Instructions','\n'.join(rows)),('Bytes',blob.hex(' '))]
        uid=db.add('cfg',str(number),title,'CFG '+str(number),description,
                   f'CREATOR.VRT · CFG + 0x{offset:04X} · tag 9 · {len(blob)} bytes',tabs,
                   (alias if assigned else 'unbound')+' '+body)
        item=db.items[uid]
        item['offsets']=[pcs[0],*(b-a for a,b in zip(pcs,pcs[1:]))]
        db.pages['cfg'][uid]['objects']=targets
        for dest in targets.values():db.link(uid,dest,'Object references','Configuration scripts')
        for code in sorted(codes):
            if code in db.operations:db.link(uid,db.operations[code],'Interpreter','Configuration scripts')
        if assigned:
            for file in ('input','scl'):db.link(uid,'port/'+file,'Related port code','Key programs')
    db.counts.update(cfgPrograms=len(snippets),cfgActive=len(incoming),cfgInstructions=count,
                     cfgStatements=lines,cfgBranches=jumps,cfgObjects=refs,cfgMethods=len(handlers),cfgLinked=linked)

    # The same command can have several scans, e.g. Home and F2.
    # Use the original 16-bit table index as the stable entry ID.
    scans=defaultdict(list)
    summary=['Scan   PC key             Build                  Play']
    summary.append('─'*69)
    table=[]
    for i,content in enumerate(tables):
        table.append(f'Table {i+1} · {len(content)} records')
        if content:table.append('CFG       Scan     Action')
        for pos,scan,command in content:
            table.append(f'0x{pos:04x}    0x{scan:04x}   0x{command:08x}')
        table.append('')
    for scan,(_,cmd) in bindings.items():
        build,play,*_=ACTIONS[cmd]
        scans[cmd].append(scan)
        summary.append(f'{scan:04x}   {key_name(scan):<19}{build:<23}{play}')
    summary+=['','The scan column uses hexadecimal values.',
              'The dash means no game action in that mode.',
              'Directions use the Home view. In flight, Up and Down change pitch.',
              'On a Mac, Command also works for Ctrl. Backspace works for Delete.']
    src='CREATOR.VRT · CFG · tag 18'
    view=db.add('keys','viewer','Keyboard shortcuts','Viewer',
        'Select a key to follow its command through the game. The world viewer assigns 35 keys to 20 commands. Five commands run configuration scripts.',
        src,[('Shortcuts','\n'.join(summary)),('All three tables','\n'.join(table))],'keys controls')
    native=[db.by_name.get((module,name)) for module,name in [
        ('vis.dev','KeyboardHook'),('ss3dlego.exe','SampleViewerInput'),('ss3dlego.exe','InputDispatch')]]
    for target in native:
        if target:db.link(view,target,'Keyboard processing','Keyboard')
    db.link(view,'port/input','Related port code','Keyboard')
    for scan,(where,cmd) in bindings.items():
        build,play,owners,files=ACTIONS[cmd]
        name=key_name(scan)
        fields=[f'Build     {build}',f'Play      {play}','','PC key    '+name,
                f'Scan      {scan&255}'+(' + 512 for Ctrl' if scan&512 else ''),
                f'Command   0x{cmd:04x}']
        if cmd&0x8000:
            fields.append(f'Run       CFG program {cmd&255}')
        else:
            fields.append(f'Write     marker({cmd>>8&63}) = {cmd&255}')
        if notes:=details(scan,cmd):fields+=['',*notes]
        intent=build if build!='—' else play
        bytes_=pack('<HI',scan,0x46000000|cmd)
        assert vrt.section(main,'CFG')[where:where+6]==bytes_
        label=f'{scan:04x}'
        search=f'{name.replace(" ","")} {cmd:04x} {build} {play}'
        if scan&255 in (104,107,109,112):search+=' Arrow'+KEYS[scan&255]
        if scan==60:search+=' NumpadEnter numeric keypad'
        if scan==28:search+=' Return'
        if scan==115:search+=' Backspace'
        uid=db.add('keys',label,name+' · '+intent,label,
            'Press '+name+' in the 3D viewer. The scan comes from the PC keyboard message.',
            src+f' · +0x{where:04X} · {bytes_.hex(" ")}',
            [('Command','\n'.join(fields))],search)
        db.link(view,uid,'Shortcuts','Keyboard')
        if cmd&0x8000:db.link(uid,'cfg/'+str(cmd&255),'Configuration script','Viewer bindings')
        for other in scans[cmd]:
            if other!=scan:db.link(uid,f'keys/{other:04x}','Same command')
        for number in owners:db.link(uid,'scl/'+objects[str(number)],'Game scripts','Keyboard')
        for file in ['input','main',*files.split()]:
            db.link(uid,'port/'+file,'Related port code','Keyboard')
        for target in native:
            if target:db.link(uid,target,'Keyboard processing')
    db.counts.update(keyTables=len(tables),keyRows=len(tables[0]),keyBindings=len(bindings),keyCommands=len(scans))
