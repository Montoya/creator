"""Recover the image lists populated by Form_Load in the disc executable."""
from collections import defaultdict
import json,re

def link(operations,images,out,timers):
    # The game appends each sequence in numeric order. Source filenames
    # can start at zero. ComctlLib.ListImages always starts at one.
    templates=defaultdict(list)
    loads=[]
    for label,rows in operations.items():
        pending=None
        for row in rows:
            if row['name']=='LoadResPicture':
                pending=row['argument']
                assert pending
                loads.append(dict(procedure=label,pc=row['pc'],pattern=pending))
            if label.endswith('.Form_Load') and row['op']=='collection' and row['method']=='Add':
                templates[row['name']].append(pending)
                pending=None
    def resolve(template,width):
        if template==None:return [None] # runtime overlay
        expr=template.upper().replace('{WIDTH}',str(width))
        if '{N}' not in expr:return [expr] if expr in images else []
        matches=[]
        for image in images:
            m=re.fullmatch(expr.replace('{N}',r'(\d+)'),image)
            if m:matches.append((int(m[1]),image))
        return [file for _,file in sorted(matches)]
    for load in loads:
        name=load['pattern']
        if name.upper() in ('ZBRICK','WAND'):continue # group icon, group cursor
        assert any(resolve(name,w)for w in (800,1024)),load
    tables={width:{name:[p for template in items for p in resolve(template,width)]for name,items in templates.items()} for width in (800,1024)}
    assert len(templates)==28
    for name in templates:assert len(tables[800][name])==len(tables[1024][name]),name
    references=0
    for k,rows in operations.items():
        for row in rows:
            if 'source' not in row:continue
            m=re.fullmatch(r'(.+\.ListImages)\((\d+)\)\.Picture',row['source'])
            if not m or m[1] not in templates:continue
            idx=int(m[2])
            assert 1<=idx<=len(tables[800][m[1]]),row
            row['bitmap']=[tables[w][m[1]][idx-1]for w in (800,1024)]
            references+=1
            if k.startswith('frmButsEd.tmr_') and k.endswith('_Timer'):
                timer=timers[k.split('_')[1].upper()]
                a,b=row['bitmap']
                if a and (m:=re.fullmatch(r'BUT_800_(\w+)-(\d+)',a)):
                    assert b==a.replace('_800_','_1024_')
                    timer['rest']=int(m[2])
    assert timers['COPY']['rest']==timers['BIN']['rest']==5
    # The first 16 pictures animate the compass. SCL event 6 can
    # also select an entry from the rest of this same control array.
    name='frmViz.Examine_list.ListImages'
    compass=tables[800][name]
    assert len(compass)==32 and [s.replace('_800_', '_1024_') for s in compass]==tables[1024][name]
    timers['EXAMINE']['images']=compass
    (out/'image-lists.json').write_text(json.dumps(dict(tables=tables,loads=loads),indent=2))
    print(len(loads),'LoadResPicture sites,',len(templates),'image lists,',references,'constant picture assignments')
