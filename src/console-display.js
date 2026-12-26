// Present the software display surface on the same WebGL canvas as the
// scaled view, guides, selection and monitor overlays. Pixels are RGBA8
// and a second texture holds the two bytes of the visible inverse depth.
import {PlaneGeometry,ShaderMaterial,DataTexture,Mesh,RGFormat,Scene} from 'three'
import {rgb565,highColour,indexed} from './display.js'
import {HardwareDisplay} from './hardware-display.js'
import {Projector} from './projector.js'
import {displayShader,palettePixels} from './geometry.js'

function atlasBytes(image){
 const c=document.createElement('canvas')
 c.width=image.width;c.height=image.height
 const ctx=c.getContext('2d')
 ctx.drawImage(image,0,0)
 const data=ctx.getImageData(0,0,c.width,c.height).data
 const indices=new Uint8Array(c.width*c.height)
 for(let i=0;i<indices.length;i++)indices[i]=data[4*i]
 return indices
}
export function displayColours(){
 const pixels=palettePixels(false)
 const palettes=[]
 for(let i=0;i<4;i++){
  const row=new Uint32Array(256)
  for(let k=0;k<256;k++){
   const p=(1024*i+k)*4
   row[k]=pixels[p]|pixels[p+1]<<8|pixels[p+2]<<16|(255-pixels[p+3])<<24
  }
  palettes.push(row)
 }
 return palettes
}

export class ConsoleDisplay{
 constructor(view,atlas){
  this.view=view
  this.atlas=atlas
  this.projector=new Projector(atlasBytes(atlas.image),displayColours(),rgb565?'rgb565':highColour?'rgb555':indexed?'indexed':null)
  const uniforms=this.uniforms={
   picture:{value:null},distanceMap:{value:null}
  }
  const material=new ShaderMaterial({
   uniforms,
   vertexShader:`
   varying vec2 sampleAt;
   void main(){
    sampleAt=vec2(uv.x,1.-uv.y);
    gl_Position=vec4(position.xy,0.,1.);
   }`,
   fragmentShader:`
   varying vec2 sampleAt;
   uniform sampler2D picture;
   uniform sampler2D distanceMap;
   ${displayShader}
   void main(){
    vec3 c=texture2D(picture,sampleAt).rgb;
    vec2 word=floor(texture2D(distanceMap,sampleAt).rg*255.+.5);
    float d=dot(word,vec2(1.,256.))/65535.;
    gl_FragDepth=1.-d;
    gl_FragColor=vec4(displayRGB(c),1.);
   }`
  })
  // The projector includes every visible object, guide and outline.
  // Present its two textures without traversing the world a second
  // time. Three still updates hidden descendants in a shared scene.
  this.screen=new Scene()
  const plane=new Mesh(new PlaneGeometry(2,2),material)
  plane.frustumCulled=false
  this.screen.add(plane)
 }

 // The saved view leaves one or two strips of the old console behind.
 // GRMIX can still write the final pixel of a line into those strips.
 // Change only the touched pixels and keep the rest of the old frame.
 paintRim(x,y,ink){
  const {renderer,canvas}=this.view
  if(x<0||y<0||x>=canvas.width||y>=canvas.height)return
  const gl=renderer.getContext()
  const colour=this.rimColour??=new Float32Array([0,0,0,1])
  for(let j=0;j<3;j++){
   let n=ink>>8*j&255
   if(rgb565)n=j===1?Math.floor((n>>2)*255/63):Math.floor((n>>3)*255/31)
   else if(highColour)n=(n&248)+(n>>5)
   colour[j]=n/255
  }
  renderer.setScissor(x,canvas.height-1-y,1,1)
  gl.clearBufferfv(gl.COLOR,0,colour)
 }
 draw(camera,channel,angles){
  const v=this.view
  const sky=v.floor.material.uniforms.sky.value.image.data
  if(v.hardware)this.device??=new HardwareDisplay(v,this.atlas)
  this.projector.surface.hardware=v.hardware?this.device.stream:null
  const info=camera.userData
  // GRMIX 10010CA0 builds its texture slope table from the client
  // area, including when SetWSize shrinks the console to a thumbnail.
  if(camera===v.camera)info.windowWidth=v.viewport.width
  const cropped=camera===v.camera&&!v.hardware&&
   (v.console.width<v.viewport.width||v.console.height<v.viewport.height)&&
   info.consoleWidth===v.console.width&&info.consoleHeight===v.console.height
  if(cropped){
   info.consoleX=info.consoleY=0
   info.edge=this.rim??=this.paintRim.bind(this)
  }
  let surface
  try{
   surface=this.projector.scene(v,camera,channel,angles,sky)
  }finally{
   if(cropped){
    info.edge=null
    v.renderer.setScissor(0,v.canvas.height-info.consoleHeight,info.consoleWidth,info.consoleHeight)
   }
  }
  if(v.hardware)return this.device.draw(camera,surface)
  const {picture,distanceMap}=this.uniforms
  const {w,h,pixels,overlay}=surface
  if(distanceMap.value?.image.data.buffer!==overlay.words.buffer){
   picture.value?.dispose()
   distanceMap.value?.dispose()
   picture.value=new DataTexture(new Uint8Array(pixels.buffer),w,h)
   distanceMap.value=new DataTexture(new Uint8Array(overlay.words.buffer),w,h,RGFormat)
  }else if(picture.value.image.data.buffer!==pixels.buffer){
   // Same size, another console. Keep the GPU texture allocation.
   picture.value.image.data=new Uint8Array(pixels.buffer)
  }
  picture.value.needsUpdate=distanceMap.value.needsUpdate=true
  v.renderer.render(this.screen,camera)
 }
}
