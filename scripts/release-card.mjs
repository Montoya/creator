// Import the original Windows test pair through the normal file picker.
// My Toy Box orders the cards by the date in the filename. Reproduce
// the order in the recording without fixing the release build's clock.
import assert from 'node:assert/strict'
import {readFile} from 'node:fs/promises'
import {unzipSync} from 'three/addons/libs/fflate.module.js'

export async function openReleaseCard({page,click},path,{first=false,menu=true}={}){
 const archive=unzipSync(await readFile(path))
 const stem=first?'w19980101000000':'w20991231235959'
 const files=Object.entries(archive).map(([name,bytes])=>({
  name:stem+name.slice(-4),mimeType:'application/octet-stream',buffer:Buffer.from(bytes)
 }))
 assert.equal(files.length,2)
 await page.keyboard.press('?')
 const picker=page.waitForEvent('filechooser')
 await click('Add to My Toy Box')
 await (await picker).setFiles(files)
 await click('World 1')
 await page.waitForSelector('#world[data-mode=holding]')
 await page.mouse.move(595,135)
 await page.waitForFunction(()=>document.querySelector('#world').dataset.mode!=='holding')
 await page.mouse.click(594,135,{delay:95})
 if(menu)await click('Main menu')
 await page.mouse.move(11,75)
}
