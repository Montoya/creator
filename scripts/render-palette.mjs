import * as T from 'three'
export function renderPalette(banks){
  // These strips exercise the optional direct WebGL material. It
  // quantizes the source contribution before blending into RGBA8.
  // display-check.mjs separately checks the actual GRMIX frame buffer
  // at each native depth, including its packed destination arithmetic.
  const depth=new URL(location.href).searchParams.get('depth')
  function component(value,channel){
   if(depth==='8')return Math.floor(value/51)*51
   if(depth==='15')return (value&248)|(value>>5)
   if(depth==='16'){
    return channel===1?Math.floor((value>>2)*255/63):Math.floor((value>>3)*255/31)
   }
   return value
  }
  const {renderer,material,uniforms}=creator.view
  const target=new T.WebGLRenderTarget(256,256)
  const old=renderer.getRenderTarget()
  const scene=new T.Scene(),camera=new T.OrthographicCamera(-1,1,1,-1,.01,4)
  const geo=new T.PlaneGeometry(2,2)
  geo.clearGroups()
  geo.addGroup(0,6,0)
  geo.addGroup(0,6,1)
  geo.addGroup(0,6,2)
  const layers=material.map(m=>{
   const mat=m.clone()
   mat.uniforms=material[0].uniforms
   mat.vertexShader=[
    'varying vec4 faceColor;',
    'varying vec4 rect;',
    'varying vec2 coord;',
    'varying vec3 surface;',
    'void main(){',
    ' faceColor=vec4((uv.x*256.-.5)/255.,0.,0.,1.);',
    ' rect=vec4(0.); coord=uv; surface=position;',
    ' gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);',
    '}'
   ].join('\n')
   return mat
  })
  const first=new T.Mesh(geo,layers),second=new T.Mesh(geo,layers)
  first.position.z=-2
  second.position.z=-1
  const gray=new T.ShaderMaterial({
   vertexShader:'void main(){gl_Position=vec4(position.xy,0.,1.);}',
   fragmentShader:'void main(){gl_FragColor=vec4(vec3(floor(gl_FragCoord.y)/255.),1.);}',
   depthWrite:false,depthTest:false
  })
  const paper=new T.Mesh(geo,gray)
  paper.renderOrder=-1
  scene.add(first,second,paper)
  const out=[{errors:0,max:0,total:0,fails:[]},{errors:0,max:0,total:0,fails:[]}]
  const rgba=new Uint8Array(256*256*4)
  const was=uniforms.paletteIndex.value,shadow=uniforms.shadowBounds.value.clone()
  try{
   uniforms.shadowBounds.value.z=0
   renderer.setRenderTarget(target)
   for(const [k,row]of banks.entries())for(const count of [1,2]){
    uniforms.paletteIndex.value=k
    second.visible=count===2
    renderer.render(scene,camera)
    renderer.readRenderTargetPixels(target,0,0,256,256,rgba)
    const pass=out[count-1]
    for(let y=0;y<256;y++)for(let i=0;i<256;i++){
     const colour=row[i],alpha=colour>>>24
     let diff=0
     for(let j=0;j<3;j++){
      const value=colour>>>(8*j)&255
      let dest=y
      if(alpha!==255)for(let t=0;t<count;t++){
       const source=Math.trunc(value*Math.fround(1-alpha*Math.fround(1/255)))
       dest=component(source,j)+(dest*alpha>>8)
      }
      const sample=rgba[(y*256+i)*4+j]
      diff=Math.max(diff,Math.abs(sample-dest))
      if(sample!==dest&&pass.fails.length<3)pass.fails.push({k,i,j,y,sample,dest})
     }
     pass.max=Math.max(pass.max,diff)
     if(diff)pass.errors++
     pass.total++
    }
   }
  }finally{
   renderer.setRenderTarget(old)
   target.dispose()
   uniforms.paletteIndex.value=was
   uniforms.shadowBounds.value.copy(shadow)
   gray.dispose()
   geo.dispose()
   for(const mat of layers)mat.dispose()
  }
  return out
}
