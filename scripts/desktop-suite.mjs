// Run each web scenario in a fresh browser profile and reuse the
// local Windows captures. No guest or installation files are written.
import {spawnSync} from 'node:child_process'
import {existsSync} from 'node:fs'
import {placements,usesDiscEye} from './desktop-build.mjs'
import {displayCount,usesStoredEye,afterStoredEye} from './catalogue-capture.mjs'

// Each of the nine routes visits the original 800 and 1024 layouts.
const mapRoutes=new Set([
 '--desktop-web','--desktop-figure','--desktop-action','--desktop-charges',
 '--desktop-load-stack --desktop-instructions','--desktop-load-stack --desktop-advanced',
 '--desktop-dash --cabin','--desktop-dash --pilot','--desktop-dash --walker'
])
function recordsControls(test){
 const route=test.replace(/ --large --depth16( --stored-eye)?$/,'')
 return mapRoutes.has(route)
}

const macRoutes=new Map([
 ['--desktop-load-truck --desktop-multiple','800-multiple'],
 ['--desktop-load-stack --desktop-climb','800-climb'],
 ['--desktop-load-stack --desktop-stacklock','800-stacklock'],
 ['--desktop-load-stack --desktop-instruction-keys --large --depth16','1024-instruction-keys']
])

const tests=[
 '--desktop-keys --desktop-shelf --desktop-detail',
 '--desktop-keys --desktop-shelf --large --depth16 --desktop-detail',
 '--desktop-cards --large --depth16',
 '--desktop-catalogue',
 '--desktop-catalogue --large --depth16 --stored-eye',
 '--desktop-catalogue --shelf-pick --stored-eye',
 '--desktop-catalogue --return-shelf',
 '--desktop-catalogue --return-shelf --large --depth16',
 '--desktop-catalogue --hand-move --stored-eye',
 '--desktop-catalogue --hand-click',
 '--desktop-catalogue --hand-out',
 '--desktop-catalogue --hand-left',
 '--desktop-catalogue --hand-below',
 '--desktop-catalogue --hand-focus',
 '--desktop-catalogue --hand-pass',
 '--desktop-catalogue --hand-world',
 '--desktop-catalogue --hand-tools',
 '--desktop-catalogue --hand-keys --stored-eye',
 '--desktop-catalogue --own-scroll --stored-eye',
 '--desktop-catalogue --large --depth16 --own-scroll --stored-eye',
 '--desktop-catalogue --large --depth16 --own-delete --stored-eye',
 '--desktop-vehicle --previews',
 '--desktop-vehicle --previews --large --depth16',
 '--desktop-web',
 '--desktop-web --depth16',
 '--desktop-web --large',
 '--desktop-web --large --depth16',
 '--desktop-web --depth15',
 '--desktop-web --large --depth15',
 '--desktop-combined',
 '--desktop-prompt --noweb',
 '--desktop-prompt --noweb --large --depth16',
 '--desktop-prompt --import-live',
 '--desktop-prompt --import-paint',
 '--desktop-prompt --import-swap',
 '--desktop-prompt --background --noweb',
 '--desktop-prompt --large --depth16 --background --noweb --stored-eye',
 '--desktop-prompt --background --stored-eye',
 '--desktop-prompt --large --depth16 --background --stored-eye',
 '--desktop-prompt',
 '--desktop-prompt --stored-eye',
 '--desktop-prompt --large --depth16',
 '--desktop-prompt --saved',
 '--desktop-prompt --saved --large --depth16',
 '--desktop-prompt --lessons',
 '--desktop-prompt --lessons --large --depth16',
 '--desktop-shortcuts',
 '--desktop-load-truck',
 '--desktop-load-stack',
 '--desktop-load-truck --desktop-multiple',
 '--desktop-load-stack --desktop-instructions',
 '--desktop-load-stack --desktop-instructions --large --depth16',
 '--desktop-load-stack --desktop-instruction-keys --stored-eye',
 '--desktop-load-stack --desktop-drag',
 '--desktop-load-stack --desktop-climb',
 '--desktop-load-stack --desktop-key-timing',
 '--desktop-load-stack --desktop-overlap --stored-eye',
 '--desktop-load-stack --desktop-modifiers',
 '--desktop-load-stack --desktop-buttons',
 '--desktop-load-stack --desktop-stackshift',
 '--desktop-load-stack --desktop-stacklock',
 '--desktop-analog --stored-eye',
 '--desktop-analog --large --depth16',
 '--desktop-analog --edge-camera',
 '--mouse-camera',
 '--mouse-camera --large --depth16',
 '--desktop-lesson=roadclass',
 '--desktop-lesson=linkclass --large --depth16',
 '--desktop-lesson=dressclass',
 '--desktop-lesson=chooseclass',
 '--desktop-lesson=moveclass --large --depth16',
 '--desktop-lesson=firstbuild',
 '--desktop-clocks=steerroad',
 '--desktop-clocks=radioroad',
 '--desktop-clocks=radioflight --large --depth16 --stored-eye',
 '--desktop-clocks=steeringclock',
 '--desktop-prompt --extra-buttons',
 '--desktop-load-stack --desktop-target-keys',
 '--desktop-navigation --repeat-target',
 '--desktop-load-stack --desktop-right-edits',
 '--desktop-catalogue --middle-menu --large --depth16',
 '--desktop-catalogue --right-menu',
 '--desktop-load-stack --desktop-advanced --large --depth16 --stored-eye',
 '--desktop-load-stack --desktop-advanced',
 '--desktop-catalogue --version --large --depth16',
 '--desktop-catalogue --version --stored-eye',
 '--desktop-load-stack --desktop-key-change --stored-eye',
 '--desktop-load-stack --desktop-instruction-keys --large --depth16',
 '--desktop-load-stack --desktop-key-paint',
 '--desktop-load-stack --desktop-key-motion --stored-eye',
 '--desktop-load-stack --copy-priority',
 '--desktop-load-stack --copy-priority --large --depth16 --stored-eye',
 '--desktop-tower',
 '--desktop-tower --large --depth16',
 '--desktop-camera --stored-eye',
 '--desktop-camera --large --depth16',
 '--desktop-lens --stored-eye',
 '--desktop-lens --large --depth16 --stored-eye',
 '--desktop-ball --stored-eye',
 '--desktop-ball --large --depth16 --stored-eye',
 '--desktop-wand',
 '--desktop-wand --large --depth16',
 '--desktop-props',
 '--desktop-props --large --depth16',
 '--desktop-joints',
 '--desktop-joints --large --depth16',
 '--desktop-lamps',
 '--desktop-lamps --large --depth16',
 '--desktop-sweep',
 '--desktop-sweep --large --depth16',
 '--desktop-sweep --chords',
 '--desktop-sweep --chords --large --depth16 --stored-eye',
 '--desktop-sweep --turn',
 '--desktop-sweep --turn --large --depth16',
 '--desktop-sweep --drawer-tap --stored-eye',
 '--desktop-sweep --drawer-tap --large --depth16',
 '--desktop-sweep --palms',
 '--desktop-sweep --palms --large --depth16 --stored-eye',
 '--desktop-powered --stored-eye',
 '--desktop-powered --large --depth16',
 '--desktop-springs',
 '--desktop-springs --large --depth16',
 '--desktop-clocks=salvolo',
 '--desktop-clocks=salvohi --large --depth16',
 '--desktop-clocks=crosslo',
 '--desktop-swaps',
 '--desktop-swaps --large --depth16',
 '--desktop-bullseye',
 '--desktop-bullseye --large --depth16 --stored-eye',
 '--desktop-clocks=bullseye',
 '--desktop-clocks=bullseyehi --large --depth16',
 '--desktop-clocks=bullseyetrack --large --depth16',
 '--desktop-clocks=bullseyeflight --large --depth16',
 '--desktop-clocks=bullseyelanding --large --depth16',
 '--desktop-clocks=bullseyepool --large --depth16',
 '--desktop-ride --fixed',
 '--desktop-ride --target',
 '--desktop-wheel',
 '--desktop-wheel --large --depth16',
 '--desktop-ignition=ignition1',
 '--desktop-ignition=ignition3',
 '--desktop-ignition=ignition4 --large --depth16',
 '--desktop-street',
 '--desktop-street --large --depth16 --stored-eye',
 '--desktop-runway',
 '--desktop-runway --large --depth16',
 '--desktop-walkway --stored-eye',
 '--desktop-walkway --large --depth16 --stored-eye',
 '--desktop-dash',
 '--desktop-dash --large --depth16',
 '--desktop-dash --cabin',
 '--desktop-dash --cabin --large --depth16 --stored-eye',
 '--desktop-dash --pilot',
 '--desktop-dash --pilot --large --depth16 --stored-eye',
 '--desktop-dash --walker',
 '--desktop-dash --walker --large --depth16 --stored-eye',
 '--desktop-control-edges',
 '--desktop-control-edges --large --depth16',
 '--desktop-target-buttons',
 '--desktop-target-edge',
 '--desktop-target-edge --large --depth16',
 '--desktop-exam-keys',
 '--desktop-exam-keys --large --depth16',
 '--desktop-navigation',
 '--desktop-navigation --desktop-target',
 '--desktop-navigation --desktop-target --orbit-phase',
 '--desktop-navigation --large --depth16',
 '--desktop-navigation --large --depth16 --step-batch=5',
 '--desktop-navigation --large --depth16 --desktop-target --stored-eye',
 '--desktop-cabinets',
 '--desktop-cabinets --early-camera',
 '--desktop-cabinets --local-card',
 '--desktop-painted',
 '--desktop-painted --local-card',
 '--spring-angles --stored-eye',
 ...Array.from({length:displayCount},(_,i)=>'--desktop-display='+i+
    (usesStoredEye(i)?' --stored-eye':'')+(i===15?' --save-again':'')),
 ...Array.from({length:displayCount},(_,i)=>'--desktop-displayplay='+i+
    (afterStoredEye(i)?' --stored-eye':'')),
 '--desktop-clocks=legacyroles',
 '--desktop-clocks=neighbour1',
 '--desktop-clocks=neighbour1order',
 '--desktop-clocks=neighbour1sort',
 '--desktop-clocks=neighbour1before',
 '--desktop-clocks=neighbour1early --stored-eye',
 '--desktop-clocks=neighbour1return',
 '--desktop-clocks=neighbour1reload --stored-eye',
 '--desktop-clocks=neighbour2',
 '--desktop-clocks=neighbour3',
 '--desktop-clocks=neighbour4 --stored-eye',
 '--desktop-clocks=neighbour5',
 '--desktop-clocks=neighbour6',
 '--desktop-clocks=clocksites',
 '--desktop-clocks=clockdash1024 --stored-eye --large --depth16',
 '--desktop-clocks=cabintrack1024 --large --depth16',
 '--desktop-clocks=cabintrack800 --stored-eye',
 '--desktop-clocks=cabinmix1024 --stored-eye --large --depth16',
 '--desktop-clocks=cabinmix800 --stored-eye',
 '--desktop-clocks=cabinclock800 --stored-eye',
 '--desktop-clocks=rockclock1024 --large --depth16',
 '--desktop-clocks=focusclock32 --stored-eye',
 '--desktop-clocks=rockclock800 --stored-eye',
 '--desktop-clocks=clockfocus800 --depth16',
 '--desktop-clocks=focusclock1024 --stored-eye --large',
 '--desktop-clocks=clockfocus16 --stored-eye --large --depth16',
 '--desktop-clocks=clockcars',
 '--desktop-clocks=clockwide --large --depth16',
 '--desktop-clocks=clockstreet --depth16',
 '--desktop-clocks=clocktown --large',
 '--desktop-clocks=clockglass',
 '--desktop-clocks=clockride --stored-eye',
 '--desktop-clocks=clockmirrors --stored-eye --large --depth16',
 '--desktop-clocks=clockempty',
 '--desktop-clocks=clockdash --stored-eye',
 '--desktop-clocks=clockview --stored-eye',
 '--desktop-clocks=sortchopper',
 '--desktop-clocks=clockpilot --stored-eye',
 '--desktop-clocks=clockflight --stored-eye',
 '--desktop-clocks=clockrotor',
 '--desktop-clocks=clockheli',
 '--desktop-clocks=lampglass --large --depth16',
 '--desktop-rocker',
 '--desktop-rocker --large --depth16',
 '--desktop-return',
 '--desktop-repeat',
 '--desktop-settings --depth16',
 '--desktop-settings --large',
 '--desktop-load-stack --desktop-static-play',
 '--desktop-load-stack --desktop-pin',
 '--desktop-load-stack --desktop-pin --desktop-studs',
 '--desktop-place --place-run=puttwo',
 ...placements.flatMap(test=>[800,1024].map(width=>
  '--desktop-place --place-run='+test+(width===1024?' --large --depth16':'')+(usesDiscEye(test,width)?' --stored-eye':''))),
 ...Array.from({length:10},(_,i)=>'--desktop-stock='+i),
 '--desktop-stock=9 --stored-eye',
 '--desktop-charges --single --direct --stored-eye',
 '--desktop-charges',
 '--desktop-charges --large --depth16',
 '--desktop-charges --single',
 '--desktop-charges --single --unlit',
 '--desktop-monitor-hit --monitor-return',
 '--desktop-monitor-hit --stored-eye',
 '--desktop-monitor-hit --large --depth16 --stored-eye',
 '--desktop-fuse --stored-eye',
 '--desktop-fuse --large --depth16',
 '--desktop-figure',
 '--desktop-figure --large --depth16',
 '--desktop-figure --desktop-paths',
 '--desktop-figure --desktop-sounds',
 '--desktop-figure --desktop-sounds --large --depth16',
 '--desktop-figure --desktop-new',
 '--desktop-figure --desktop-figure-saves',
 '--desktop-action --inspect-only',
 '--desktop-action',
 '--desktop-action --large --depth16 --stored-eye',
]

function run(command,argv,env=process.env){
 console.log(command,...argv)
 const result=spawnSync(command,argv,{stdio:'inherit',env})
 if(result.error)throw result.error
 if(result.status!==0)throw Error('Comparison failed '+argv.join(' '))
}

export function desktopSuite(args){
 const browser=args.filter(a=>a==='--webkit'||a==='--firefox'||a.startsWith('--executable='))
 const engine=browser.includes('--webkit')?'webkit':browser.includes('--firefox')?'firefox':''
 const frames='analysis/frames'+(engine?'/'+engine:'')
 const python=process.env.PYTHON||(existsSync('.venv/bin/python3')?'.venv/bin/python3':'python3')
 const guest=args.includes('--guest')?['--guest','analysis/windows/frames']:[]
 const mac=args.includes('--mac-edits')
 if(mac&&args.includes('--collect-controls'))throw Error('Choose either Mac controls or control map inputs')
 if(!args.includes('--verify-only')){
  for(const file of ['w.zip','m.zip','native-start.bmp','native-model-world.lca','native-combined.lca']){
   if(!existsSync('analysis/windows/saves/'+file))throw Error('Missing '+file+'. See scripts/desktop-tests.md for the Windows reference files.')
  }
  for(const folder of ['charges','single-charge','action-800','camera-800','cabin-800','wheel-800','street-800','radiocar-800','radioair-800','runway-800','walkway-800','props-800','joints-800','lamps-800','sweep-800','palms-800','powered-800','springs-800','roles-800','cabinets-800','painted-800']){
   if(!existsSync('analysis/frames/'+folder+'/scene.zip'))throw Error('Missing '+folder+' test world. See scripts/desktop-tests.md for the preparation commands.')
  }
  for(let i=0;i<displayCount;i++){
   const file='analysis/frames/display-800/display'+i+'.zip'
   if(!existsSync(file))throw Error('Missing '+file+'. See scripts/desktop-tests.md for the mixed catalogue inputs.')
  }
  // A long run may be resumed at the interrupted browser session.
  // The final comparison still checks every image and transferred save.
  const resume=args.find(a=>a.startsWith('--resume='))
  const start=resume?tests.indexOf(resume.slice(9)):0
  if(start<0)throw Error('No desktop scenario matches '+resume.slice(9))
  const selected=tests.filter(recordsControls)
  if(selected.length!==mapRoutes.size*2)throw Error('Missing control map routes')
  for(const test of tests.slice(start)){
   if(mac&&!macRoutes.has(test))continue
   const map=recordsControls(test)?['--map-controls']:[]
   if(args.includes('--collect-controls')&&!map.length)continue
   const eyes=guest.length&&/^--desktop-(?:target-buttons|target-edge|exam-keys|analog|clocks=(salvohi|salvolo|bullseye(?:hi|track|flight|pool|landing)?|steerroad|radioroad|radioflight|steeringclock|clockempty|clockmirrors|sortchopper|clockflight|clockpilot|clockrotor|clockheli|lampglass|clockfocus\d+|focusclock\d+|rockclock\d+|clockdash1024|cabin(?:clock|mix|track)\d+))\b/.test(test)?['--check-eyes']:[]
   const fragments=guest.length&&/^--desktop-clocks=(crosslo|legacyroles|neighbour1(?:order|sort|before|early|return|reload))\b/.test(test)?['--check-fragments']:[]
   const picks=guest.length&&(test.startsWith('--desktop-sweep')||test.startsWith('--desktop-ignition='))?['--check-picks']:[]
   const orbits=guest.length&&test.endsWith('--desktop-target-keys')?['--check-orbits']:[]
   run(process.execPath,['scripts/smoke.mjs',...browser,...test.split(' '),...eyes,...fragments,...picks,...map,...orbits,...mac?['--mac-edits']:[]])
  }
 }
 if(args.includes('--collect-controls'))return
 if(mac){
  run(python,['scripts/desktop_pixels.py','--frames',frames+'/mac',...guest,
    ...Array.from(macRoutes.values()).flatMap(profile=>['--only',profile])])
  return
 }
 run(python,['scripts/desktop_pixels.py','--frames',frames,'--extra',...guest])
 run(python,['scripts/desktop_pixels.py','--frames',frames+'/cabinet-local','--only','800-cabinets',...guest])
 run(python,['scripts/desktop_pixels.py','--frames',frames+'/painted-local','--only','800-painted',...guest])
 if(args.includes('--guest'))run(python,['scripts/desktop_shortcuts.py'])
 if(args.includes('--guest'))run(python,['scripts/desktop_targets.py','--frames',frames])
 if(args.includes('--guest'))run(python,['scripts/desktop_rgb555.py','--frames',frames,...guest])
 if(args.includes('--guest'))run(process.execPath,['scripts/desktop-transfer.mjs','--complete','--vehicles','--combined','--reopened','--multiple','--after-play','--figures','--charges','--placement','--arena','--roadcopy','--carry','--pairs','--copy-history','--stock','--stored-eye','--actions','--own-scroll','--hand','--bullseye','--swaps','--traffic','--cabinets','--painted','--local-card','--spring-angles','--displays','--display-returns'],
  {...process.env,CREATOR_SNAP_DIR:frames})
}
