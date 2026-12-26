// Physical PC scans in the supplied viewer keyboard table.
const scans={1:'Escape',15:'Tab',21:'y',28:'Enter',36:'j',44:'z',57:' ',60:'F2',61:'F3',62:'F4',63:'F5',64:'F6',65:'F7',66:'F8',72:'Numpad8',75:'Numpad4',77:'Numpad6',80:'Numpad2',103:'Home',104:'ArrowUp',105:'PageUp',107:'ArrowLeft',109:'ArrowRight',112:'ArrowDown',113:'PageDown',114:'Insert',115:'Delete'}
export function event(scan){
 const code=scans[scan&255]
 return {code,key:code,ctrlKey:!!(scan&512)}
}
