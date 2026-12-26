// Each distribution reads the same imported files. A normal web build
// uses ordinary URLs. The Finder HTML build supplies a file reader.
export function readAsset(url,options){
 return fetch(url,options)
}
export function imageURL(path){
 return path
}
