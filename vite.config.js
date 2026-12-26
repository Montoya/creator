import {cp,lstat} from 'node:fs/promises'
import {basename,join} from 'node:path'
import {defineConfig} from 'vite'

export default defineConfig({
  // Creator only navigates to index.html. In a fresh source export,
  // missing files should return 404 instead of a copy of the game.
  appType:'mpa',
  build:{
    copyPublicDir:false,
    rollupOptions:{
      output:{
        manualChunks(id){
          if(id.endsWith('/three/build/three.core.js'))return 'three-core'
          if(id.endsWith('/three/build/three.module.js'))return 'three-webgl'
        }
      }
    }
  },
  plugins:[{
    name:'creator-game-files',
    apply:'build',
    async writeBundle({dir}){
      await cp('public/og-image.png',join(dir,'og-image.png'))
      // Only publish the browser resources produced by the importer.
      // A Finder metadata file may also exist in the public directory.
      await cp('public/art',join(dir,'art'),{
        recursive:true,
        filter:async file=>{
          if(basename(file).startsWith('.'))return false
          const info=await lstat(file)
          return info.isDirectory()||info.isFile()&&/\.(bin|film|json|pdf|png|ttf|wav)$/.test(file)
        }
      })
    },
  }],
  server: {
    host: '127.0.0.1',
    fs: {
      // Only the files compiled to public/art are part of the web game.
      deny: ['.env', '.env.*', '*.{crt,pem}', '**/.git/**', '**/.venv/**',
        '**/analysis/**', '**/LEGO_Creator_NoCD/**', '**/*.{iso,ISO,exe,EXE,cab,CAB}'],
    },
    watch: {ignored: ['**/analysis/**','**/.venv/**','**/public/art/**']},
  },
})
