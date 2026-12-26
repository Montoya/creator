"""Record numerical fixtures for npm run test:native, using isolated x86.
Run npm run test:export before this script to prepare the input data.
"""
import argparse
from pathlib import Path
import runpy

if __name__=='__main__':
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--connections',action='store_true',help='Only contact surfaces, linking, selection and construction order')
 args=parser.parse_args()
 tests=['history','placement','undo','graph','target','steps','paint','select','drag','pin','assembly','contact','pair']
 if not args.connections:
  tests.extend(['native','engine','play','play_shadow','return','traffic','world','tower','pointer','horizon','highlight','outline','collision','arena','carry'])
 for name in tests:
  path=Path(__file__).with_name(name+'_checks.py')
  print(f'Recording {name} comparisons',flush=True)
  if name=='target':
   # Keep this command's --connections option out of the separate
   # Target recorder, which has its own --play command line.
   import vrt
   from target_checks import record,play_targets
   main=vrt.read('analysis/game/content/world/creator.vrt')
   record(main,Path('analysis/cad'))
   if not args.connections:play_targets(main,Path('analysis/cad'))
   continue
  runpy.run_path(str(path),run_name='__main__')
  if name=='outline':runpy.run_path(str(path.with_name('outline_hits.py')),run_name='__main__')

 if not args.connections:
  import overlap_blasts,vrt
  runpy.run_path(str(path.with_name('overlap_blasts.py')),run_name='__main__')
  main=vrt.read('analysis/game/content/world/creator.vrt')
  for name in ['clocksites','clockcars','clockwide','clockstreet']:
   overlap_blasts.record_drive(main,name)
  runpy.run_path(str(path.with_name('flight_checks.py')),run_name='__main__')
