"""Apply the resolution-dependent Move calls made by the supplied VB5 forms."""
import json
import struct
from activex import instructions, value, variant


def picture_moves(analysis, operations, form):
    """PictureBox.Move takes Left as Single and the rest as optional Variants."""
    name=form+'.Form_Load'
    code=instructions(analysis/'assembly'/(name+'.asm'))
    index={row[0]:i for i,row in enumerate(code)}
    for entry in operations[name]:
        if entry['op']!='slot' or entry['type']!='PictureBox' or entry['slot']!=0x268:
            continue
        i=index[entry['pc']]
        recent=range(i-1,max(0,i-130),-1)
        blocks=[j for j in recent if code[j][1:]==('sub','esp','0x10')][:3]
        j=[j for j in recent if code[j][1]=='push'][1]
        first=value(code,j,code[j][2],max(0,i-130))
        if first is None:continue
        left=struct.unpack('<f',struct.pack('<I',first&0xffffffff))[0]
        if not left.is_integer():continue
        rest=[variant(code,b,i) for b in blocks]
        yield entry['name'].split('.')[-1],[int(left),*rest]


def layouts(project,analysis,operations,images):
    # Module 005acab0 reads Screen.TwipsPerPixelX/Y. Use the Windows
    # 96 dpi layout on the web and let CSS scale the entire display.
    twip=project.unpack('f',0x401dcc)[0]
    factor=project.unpack('d',0x401dd0)[0]
    assert twip==15 and factor==.7813
    panels=[key.split('.')[0] for key,rows in operations.items()
            if key.endswith('.Form_Load') and any(e.get('name')=='Module.sub_5ACAB0' for e in rows)]
    advanced=list(picture_moves(analysis,operations,'frmButsEd'))
    cards=list(picture_moves(analysis,operations,'frmPDAEditmain'))
    assert len(advanced)==6 and advanced[0][0]=='Playbuttons'
    assert len(cards)==8 and cards[0][1]==[161,66,97,68]
    data={}
    for width in (800,1024):
        scale=factor if width==800 else 1
        # Controls are positioned independently inside their containers.
        # Round each Move before adding the containing picture box offset.
        tables={}
        for panel in panels:
            entries={row['key']:row for row in project.forms[panel] if 'rect' in row}
            rects={key:[round(component/twip*scale) for component in entry['rect']]
                    for key,entry in entries.items()}
            # VB PictureBox.AutoSize differs from the implicit sizing
            # of Image.Picture. Account for those assigned in Form_Load
            # before applying the subsequent explicit Move overrides.
            for key,row in entries.items():
                if not row.get('autoSize'):continue
                if key.startswith('advanced_select'):
                    picture='BUT_1024_ADVSELECT_'+{1:'RECUP',2:'RECDN',3:'PYRUP',4:'PYRDN'}[int(key[-2])]
                else:
                    picture={
                       'EditButtons':f'BACKGROUND_BUT_{width}',
                       'but_quit':f'BUT_{width}_QUIT-1',
                       'But_Playquit':f'BUT_{width}_QUIT-1',
                       'but_playpda2':f'BUT_{width}_MINICAM',
                       'flightdeck':f'BACKGROUND_FLIGHTDECK_{width}',
                       'picboxDashboard':f'BACKGROUND_DASHBOARD_{width}',
                       'But_step(1)':f'BI_{width}_RIGHT-OFF',
                       'minifig_pathpane':f'BACKGROUND_PDA4_{width}',
                       'minifig_soundpane':f'BACKGROUND_PDA2_{width}',
                    }.get(key)
                if picture:rects[key][2:]=images[picture].size
            if panel=='frmButsEd':
                for key,rect in (advanced if width==800 else advanced[:1]):
                    rects[key]=[old if new is None else new for old,new in zip(rects[key],rect)]
            if panel=='frmPDAEditmain':
                rects['Warepane'][:2]=[0,0]
                # The hidden version Frame retains its design size in
                # twips. Its child Label controls take the normal scale.
                rects['legomedia']=[round(v/twip) for v in entries['legomedia']['rect']]
                rects['Scrollbackgrnd'][2:]=[47,246] if width==800 else [61,315]
                rects.update(cards[4:] if width==800 else cards[:4])
                rects['Blankimages'][:2]=rects['Warepicture(0)'][:2]
            if panel=='frmMinifig':
                for key in ['minifig_pathpane','minifig_soundpane']:
                    rects[key][:2]=[0,0]
            if panel=='frmWiz':
                side=100 if width==800 else 127
                rects['Wizard'][2:]=[side,side]
            if panel=='frmWalker' and width==800:
                # 005a0033..005a0633 subtracts the offsets after scaling.
                dx,dy,meter=project.unpack('2fd',0x401c00)
                for index in range(3):
                    position=rects[f'But_viewpoints({index})']
                    position[0]-=int(dx)
                    position[1]-=int(dy)
                # Shape/Line positions are truncated instead of rounded.
                for key in ('powerminus','powerplus'):
                    rects[key]=[int(n/twip*meter) for n in entries[key]['rect']]
            if panel=='frmViz':
                # The 3D control is sized independently from the VB images.
                rects['Viz']=[10,31,476,355] if width==800 else [12,40,610,455]
            boxes={}
            for key,row in entries.items():
                x,y,w,h=rects[key]
                parent=row['parent']
                while parent:
                    px,py=rects[parent][:2]
                    x+=px
                    y+=py
                    parent=entries[parent]['parent']
                boxes[key]=[x,y,w,h]
            tables[panel]=boxes
        data[width]=tables
    (analysis/'display-layouts.json').write_text(json.dumps(data,indent=2))
    print(len(panels),'game forms,',sum(map(len,data[800].values())),'control rectangles per resolution')
    return data
