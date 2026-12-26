"""Link VB5 object data to the handlers and instructions that use it.

The descriptions below are interpretations of the recovered operations.
The field offset is the stable key. A missing description is deliberate.
"""
from collections import defaultdict
import json
import re

PURPOSES={
    'ClsMemorySnapshot':{
        '34':'Memory status buffer', '3C':'Total memory', '40':'Free memory',
        '48':'Total virtual memory', '4C':'Available virtual memory'},
    'frmButsEd':{
        '34':'Initial flag in Form_Load', '38':'Day and night selection',
        '3C':'Image list index during form loading', '3E':'Choose button press',
        'F0':'Rotate and WWW animation frames'},
    'frmHinge':{
        '34':'Hinge mode', '44':'Automatic minimum angle', '54':'Physical minimum angle',
        '64':'Physical range of rotation', '74':'Automatic range of rotation',
        '84':'Signed hinge period', '88':'Starting position',
        '90':'Mode change during setup', '92':'Slider focus and sound'},
    'frmMinifig':{
        '40':'Leg and hip colour pairs', '58':'Torso texture and arm colour pairs',
        '7C':'Headgear limit', '8C':'Face limit', '9C':'Tool limit for either hand',
        'AC':'Leg and hip row count', 'BC':'Torso row count', 'CC':'Backpack limit',
        'CE':'Figure type', 'D0':'Path slider focus and sound',
        'D2':'Figure pane press', '11C':'Face index'},
    'frmPDAEditmain':{'34':'Tutorial playback flag'},
    'frmTutlauncher':{'34':'Tutorial search result'},
    'frmTutorialhandler':{'44':'Tutorial timer count'},
    'frmViz':{
        '34':'Undo status', '44':'Redo status', '54':'My Models and My Worlds shelf flag',
        '64':'Examine button press', '84':'Navigation drag active', '94':'Pitch drag active',
        'A4':'Detail slider focus and sound', 'A8':'Selected object handle',
        'B8':'Selected object type', 'C8':'Examine animation frame',
        'CC':'Horizontal drag origin', 'DC':'Vertical drag origin', 'EC':'Horizontal displacement',
        'FC':'Vertical displacement', '100':'Navigation mode', '114':'Navigation ball layout value',
        '124':'Horizontal clip origin', '134':'Vertical clip origin', '144':'Pitch drag position',
        '148':'Yaw output', '158':'X movement', '168':'Y movement', '178':'Z movement',
        '188':'Pitch input'},
    'frmWalker':{
        '34':'Followed subject type', '38':'Aircraft pitch', '48':'Roll and horizon image',
        '64':'Pilot dial angles', '80':'Aircraft height', '90':'Altitude scale',
        'B0':'Speed and speedometer angle', 'C0':'Speed scale and maximum speed',
        'D0':'Compass bearing'},
    'frmWiz':{'34':'Build or Play half of the switch', '36':'Wizard gesture choice',
              '3E':'First Wizard click', '40':'Wizard voice index',
              '5C':'Wizard portrait frame and gesture counters'},
    'frmdestructa':{'34':'Blast radius slider focus and sound', '36':'Initial slider value'},
    'frmstartFOEXE':{'3C':'Opening movie transition', '3E':'Juggler picture index'},
}

# Related web files follow the observed use of a value. They may use
# different data structures, including functions with no persistent state.
RELATED={
    'frmButsEd':'panel', 'frmHinge':'designer', 'frmMinifig':'designer',
    'frmWalker':'instruments', 'frmWiz':'wizard', 'frmstartFOEXE':'player',
    'frmTutorialhandler':'trainer', 'frmdestructa':'designer',
}


def label(entry):
    if 'array' not in entry:return entry['kind']
    array=entry['array']
    lo=array['lower']
    return f"{array['kind']}({lo} To {lo+array['count']-1})"


def describe(name,row,offset):
    """Describe the exact layout separately from any inferred use."""
    lines=[name, f"Instance offset    +{offset:04X}h"]
    def entry_lines(entry,inside):
        title='Static block' if inside else 'Instance'
        output=[f"{entry['record']:08x}  {title} +{entry['offset']:02X}h  {label(entry)}"]
        if 'array' in entry:
            data=entry['array']
            output.extend([f"{data['descriptor']:08x}  SAFEARRAY flags {data['flags']:#06x}",
              f"          {data['count']} elements of {data['width']} bytes",
              f"          {title} +{entry['data']:02X}h  Data pointer"])
        return output
    kind='Offset'
    if 'layout' in row:
        entry=row['layout']
        lines+=['','VB5 instance layout','']+entry_lines(entry,False)
        kind=label(entry)
    elif 'static' in row:
        desc=row['static']
        kind='Static block'
        lines+=['',f"{desc['descriptor']:08x}  VB5 layout of the static block",
                f"          {desc['size']} bytes addressed through this pointer"]
        for entry in desc['entries']:lines+=['']+entry_lines(entry,True)
        if not desc['entries']:lines.append('No typed records for the contents.')
    elif row.get('upperWord'):
        kind='Double'
        lines+=['','Double inferred from x87 loads and stores',
                f"The instructions below use the upper 32 bits at +{offset+4:02X}h.",'']
        lines+=row['upperWord']
    else:
        lines+=['','No VB5 initialization record for this offset.']
    if row['accessors']:
        lines+=['','Interface slots','']
        for slot,fn in sorted(row['accessors'].items(),key=lambda v:int(v[0])):
            lines.append(f"+{int(slot):04X}h    {fn}")
    return kind,'\n'.join(lines)


def groups(db,records):
    return '\n\n'.join("' "+db.items[key]['title']+'\n'+'\n'.join(rows)
                           for key,rows in sorted(records.items()))


def index_members(db,root):
    group='members'
    db.group(group,'VB fields','Form and class data, fixed arrays and static storage')
    data=json.loads((root/'decompiled/members.json').read_bytes())
    intro=root/'juggler/decompiled/members.json'
    if intro.is_file():data.update(json.loads(intro.read_bytes()))
    uses=defaultdict(lambda:defaultdict(list))
    operands=defaultdict(lambda:defaultdict(list))
    addresses={}
    for name,row in data.items():
        for pc,(proc,*slot) in row['operands'].items():
            key='vb/'+proc,pc
            assert key not in addresses
            addresses[key]=name
    for uid,page in db.pages['vb'].items():
        owner=uid.split('/',1)[1].split('.')[0]
        (_,code),(_,assembly)=page['tabs'][:2]
        for line in code.splitlines():
            if "  ' @" not in line:continue
            raw=re.sub(r'"(?:""|[^"])*"','',line.split("  '")[0])
            # Local fields use Me. Nested offsets refer to a static
            # block and stay grouped with its owning pointer.
            names={(owner if obj=='Me' else obj)+'.field_'+off
                   for obj,off in re.findall(r'\b(Me|frm\w+|Cls\w+)\.field_([0-9A-F]+)\b',raw)}
            for name in names:
                assert name in data,name
                uses[name][uid].append(line.strip())
        for line in assembly.splitlines():
            pc=line[:8]
            name=addresses.pop((uid,pc),None)
            if name:operands[name][uid].append(line.rstrip())
    assert not addresses,addresses
    form_lines=defaultdict(list)
    counts=defaultdict(int)
    def sort_key(name):
        owner,off=name.split('.field_')
        return owner.lower(),int(off,16)
    for name in sorted(data,key=sort_key):
        row=data[name]
        obj,off=name.split('.field_')
        offset=int(off,16)
        desc=PURPOSES.get(obj,{}).get(off)
        kind,storage=describe(name,row,offset)
        code,raw=uses[name],operands[name]
        nlines=sum(map(len,code.values()))
        nrefs=sum(map(len,raw.values()))
        assert nrefs==len(row['operands'])
        counts['fieldStatements']+=nlines
        counts['fieldOperands']+=nrefs
        counts['fieldAccessors']+=len(row['accessors'])
        counts['fieldArrays']+=int('array' in row.get('layout',{}))
        counts['fieldArrays']+=sum('array' in entry for entry in row.get('static',{}).get('entries',[]))
        counts['fieldUses']+=int(nrefs>0)
        tabs=[]
        if code:tabs.append(('Statements',groups(db,code)))
        if raw:tabs.append(('Assembly',groups(db,raw)))
        tabs.append(('Storage',storage))
        detail=f"Inferred use — {desc}. " if desc else 'No use identified in the recovered procedures. '
        detail+='Offsets are hexadecimal. A statement may reuse an earlier read.'
        module='juggler.exe' if obj=='frmstartFOEXE' else 'creator.exe'
        source=f'{module} · {kind} · {nlines} statements · {nrefs} instructions'
        key=db.add(group,name,name,'+'+off+'h',detail,source,tabs,
                   ' '.join([desc or '',kind,'Me.field_'+off,*row['accessors'].values()]))
        for uid in sorted(set(code)|set(raw)):
            db.link(key,uid,'Procedures','Object fields')
        if 'forms/'+obj in db.items:
            db.link(key,'forms/'+obj,'Windows form','Object fields')
            form_lines[obj].append(f"{name:<33}{kind:<21}{nrefs:5}    {desc or 'No observed use'}")
        related=RELATED.get(obj)
        if obj=='frmViz' and offset>=0xcc:related='proportional'
        if related and desc:db.link(key,'port/'+related,'Related web code','Object fields')
    for obj,rows in form_lines.items():
        head=f"{'Field':<33}{'Storage':<21} Uses    Inferred purpose"
        db.pages['forms']['forms/'+obj]['tabs'].append(('Fields','\n'.join([head,'',*rows])))
    db.counts.update(counts,fields=len(data))
