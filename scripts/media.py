"""Convert the user's disc video to lossless RGB and PCM audio and retain local sound clips."""
from pathlib import Path
import json,os,shutil,films

def build():
 import trainer,cab,lettering
 cab.font()
 cab.agreement()
 trainer.build()
 lettering.build()
 game=Path('analysis/game')
 tutor=game/'tutorial'
 out=Path('public/art/trainer')
 out.mkdir(exist_ok=True,parents=True)
 ffmpeg=os.environ.get('FFMPEG') or shutil.which("ffmpeg")
 files=[]
 videos=sorted(tutor.glob('*.avi'))+[game/'ident.avi',game/'content/av/lego.avi']
 checks=Path('analysis/films.json')
 reference=json.loads(checks.read_text()) if checks.exists() else {}
 for file in videos:
  target=out/(file.stem+'.film')
  if not target.exists() or target.name not in reference or target.stat().st_mtime<max(file.stat().st_mtime,Path(films.__file__).stat().st_mtime):
   if not ffmpeg:continue
   reference[target.name]=films.convert(ffmpeg,file,target)
  files.append(target.name)
 checks.write_text(json.dumps({name:reference[name] for name in files},separators=(',',':'))) 
 for file in sorted(tutor.glob('*.wav'))+sorted((game/'content/av').glob('*.wav')):
  shutil.copy(file,out/file.name)
  files.append(file.name)
 shutil.copy('analysis/disc/manual/manual.pdf',out/'manual.pdf')
 (out/'files.json').write_text(json.dumps(files))
 print(f'Copied {len(files)} media files and the original manual.')
 if not ffmpeg:print("Set FFMPEG to an ffmpeg executable for the optional tutorial videos.")

if __name__=='__main__':build()
