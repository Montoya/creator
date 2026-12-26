# LEGO Creator for the web

> **Project status and disclaimer**
>
> **The ISO is not included.** The [web version](https://creator.homerow.club/) uses converted browser resources. To [rebuild those resources](#rebuild-from-the-cd-image), supply your own English LEGO Creator PC CD-ROM image. I do not provide the ISO, download links or guidance on where to find it.
>
> This project does **not** contain a portable, compilable C or C++ reconstruction of LEGO Creator. The decompiled `.c` files are C-like pseudocode recovered from the Windows binaries. Some types, function signatures and calls are still unresolved.
>
> I took the reverse engineering far enough to make the game playable in a web browser. I’m sharing this work in progress so others can use it as a reference, pick up where I left off or take the project in a different direction.
>
> The [decompiled listings](decompiled/) are included as a reference. [Follow a brick rotation from the toolbar to the engine](#building-a-portable-version) to see how you could start a native port.

## Play online

[Play enhanced Creator](https://creator.homerow.club/) · [Watch the opening films first](https://creator.homerow.club/?intro)

Both links use the enhanced Three.js renderer and require WebGL 2. The first takes you straight to the building screen. With the second, click if prompted to start the films or press Escape to skip them. Your builds stay in your browser on this site.

## Play on this Mac

The local default display follows the disc’s software renderer, including the original image size, palette, lighting and low-detail models. The browser runs game scripts locally and needs no emulator.

If you just cloned the repository, [build the game first](#rebuild-from-the-cd-image). The launchers and local links below assume the corresponding builds have been generated.

To play directly from a file, double-click [Play Creator.html](analysis/Creator%20Offline/Play%20Creator.html) in Finder. Keep the adjacent `art` folder with it. The [offline ZIP](analysis/Creator%20Offline.zip) contains both, the manual, a quick guide and the license notices. Extract the folder before playing. This edition needs only a desktop browser with WebGL 2. Use **? → Save to file** for a backup before moving the folder or changing browsers. Saves at a local web address can be separate from the ones belonging to an HTML file.

For the local web address, double-click **Play Creator.command** in Finder. Leave its Terminal window open while playing. Open [Creator on this Mac](http://127.0.0.1:5173/) if the browser hasn't opened automatically. Press Control-C in the server window to stop it. The launcher uses Python 3 and the local `dist/` build. It reuses the development server if Creator is already running on port 5173.

For a separate copy with this launcher, unzip [Creator Web](analysis/Creator%20Web.zip) and double-click the launcher inside. It needs Python 3.9 or later, a WebGL 2 browser and the contents of that folder. The game works offline. The copy and this project use the same browser saves when opened at the same address. Stop the previous server before switching copies. See [Start Here](scripts/start-here.txt) for the short guide.

On first launch, click to start the films or press Escape to skip them. The opening world comes from the disc. Subsequent visits restore your last build in that browser. Choose **? → Sound off** to play quietly. The game remembers that setting and silences playback in hidden tabs. The **?** menu also opens the manual, movies, sound slots, full screen, file commands, pictures, opening sequence and world reset. Click the Wizard and then a control for spoken help. Clicking another help-enabled control during a tip stops the voice. Click the control again to use it. Choose **Wizard Trainer** for interactive lessons.

The **WWW** button opens the current LEGO website in a separate tab. If the browser blocks it, click green **OK** to close the warning. The first warning also has a red **X** that starts the exit sequence. The game keeps running behind both the warning and the unsaved-world question. You can still use the Toy Box, move the camera or switch to Play. Escape continues to control the game and leaves these windows open.

| In Build | Control |
| --- | --- |
| Add a part | Open the upper Toy Box, pick a category and click a thumbnail. Move into the world, wait for the piece to appear, then click to place it |
| Browse parts | Use either arrow on the left to switch between the two sets of categories. On the right, hold an arrow to scroll or drag the slider. Scrolling hides the yellow outline and leaves the part ready to place |
| Move or lift | Left-drag horizontally or right-drag vertically. To lift after moving, press the right button too, then release the left button |
| Select several or climb | Ctrl-click to add or remove a selection. Ctrl-drag to lift onto another brick |
| Join two studs | Hold Shift and click both connection points, or hold Shift and drag between the two studs |
| Choose a group | Click Choose to switch between individual and group selection. Right-click or middle-click it for five more options. These stay open across picks and trips into Play |
| Move in steps | Arrows, Ctrl + arrows for diagonals, Page Up or Page Down for height |
| Turn or cycle colour | Return or F6, Tab or F7 |
| Copy | Insert or F8 places the duplicate immediately |
| Undo, redo or trash | Ctrl + Z or F3, Ctrl + Y or F4, Delete or F5 |
| Reset the viewpoint | Home, F2 or Enter on the numeric keypad |
| Cancel 3D placement | Escape cancels Ctrl-drag and placing a model. Ordinary horizontal and vertical drags end on mouse release |
| Move around | Drag the red ball with the left button to turn or travel forward and backward. Right-drag it to move sideways, rise or descend. Drag the lever beside it to look up or down |
| Steer with the mouse | Move slightly in the world with the middle button held, release it and move again. A small square marks the centre. Repeat to switch this mode off |
| Inspect a build | Use Target and click a model or the ground. Left- and right-click Examine to orbit in opposite directions. Use the magnifier to zoom and Steps to see building instructions for a selection |

With the [mouse camera](analysis/comparison.html#800-mouse-camera/anchor) active, move away from the square to turn or travel. The farther you move, the faster you go. Hold the left button to look around or the right button to [slide sideways and change height](analysis/comparison.html#1024-mouse-camera/rise-215). Both buttons together work like the left one. Return to the square to stop. A stationary middle click leaves the mode unchanged. The mouse keeps steering over the controls and through a switch between Build and Play. In Play, the camera can stop at a building while continuing to turn. Switching to another application releases the mouse. The red ball and tilt lever give you the same directions.

**On a Mac trackpad**, press **?**, choose **Trackpad shortcuts**, then **Enable shortcuts**. Hold Option while starting a drag in the 3D window to lift a brick. Option-drag the red ball to move sideways or change height. Option-click Examine to reverse the orbit. To use the middle-button camera, hold Shift and Option, drag a little in the 3D window, release and move again. Repeat to switch it off. These shortcuts start disabled. The browser remembers the setting locally. On a PC, use Alt for Option.

In Play, the camera can stop against a wall while you hold Zoom or a movement arrow. The game keeps calculating the requested position. Holding the button long enough can take you past the wall. Build lets you move the camera through bricks.

When you [change buttons during a drag](analysis/comparison.html#800-stackbuttons/pull-right), the move and the lift have separate Undo entries. The game checks Ctrl when you release the button. After a [Shift join](analysis/comparison.html#800-stacklock/join), release both buttons before making another connection.

Some of the original buttons also respond to right and middle clicks. [Choose](analysis/comparison.html#800-extra-buttons/right-away) opens the extra options as soon as you press, even if you release elsewhere. If those options are visible, you can still change them in [Steps](analysis/comparison.html#800-advanced/colour) and Settings. To see the [disc version](analysis/comparison.html#800-version/version), hold just Shift and right-click either category arrow in the upper Toy Box. Click the writing on the red panel to close it.

While [Target](analysis/comparison.html#800-target-keys/escape) is waiting for a point, Escape leaves it waiting. You can move the selection with the keyboard or undo and redo. While targeting, the game ignores the Turn, Colour, Copy and Trash shortcuts. Click the world to finish targeting or use Home to leave it. Wait for the Home move to finish before clicking Target again. The light can flash before the camera is ready. Clicking the background, Choose or the LEGO Toy Box can stop the flashing light while the camera still waits for a pick. Switching between Build and Play can also preserve that pick.

With Target active, leaving the 3D window and pressing a pan, zoom or Examine button can [move the centre of the view](analysis/comparison.html#800-targetedge/first-exit). The game takes one last reading as the pointer crosses the edge. If that point is sky or scenery, it keeps the previous centre. Holding either button on a target keeps the light flashing after the camera arrives. Releasing it ends the command.

Opening **Viewpoints** in Play cancels a pending Target pick. When you return to the standard view, clicking the ground has no effect on the camera. Examine still turns around the last point you previewed. Switching between Play and Build without opening Viewpoints lets you finish the pick.

In [Building Instructions](analysis/comparison.html#800-instruction-keys/move), click the arrows on the panel to change steps. **The keyboard arrows move the whole selection**, even when a step shows only part of it. [Page Up and Page Down](analysis/comparison.html#1024-instruction-keys/higher) lift or lower the whole group. Escape leaves the instructions open. Click the green OK button to return to Build.

The Toy Box remembers its shelf when you come back from Steps or Play. While browsing categories, shortcuts still act on the current selection. After you click a picture, move the pointer into the world to start placing it. A very early click can arrive before the brick appears. If it stays in your hand, move it and click again. Once the piece is visible you can turn it, recolour it, or press Escape to cancel. Moving outside the 3D view can carry it off screen. Move back inside before placing it.

When you [turn during a move](analysis/comparison.html#800-key-motion/turned), a single Undo reverses both the turn and the movement. A [colour change during a lift](analysis/comparison.html#800-key-paint/together) works the same way. Changes before or after the lift have their own history entries. If you [change direction](analysis/comparison.html#800-key-change/resume) while a brick is moving, hold the new arrow through the initial quarter-second delay. A shorter tap can be skipped.

The [keyboard map](analysis/decompiled/index.html#keys/viewer) shows all 35 bindings. The main Return key turns a piece. Enter on the numeric keypad has the same code as F2. In the Home view, Ctrl + Up moves a piece forward and right. Ctrl + Left moves it forward and left. Ctrl + Down and Ctrl + Right move it back and left or back and right.

The PC shortcuts use the physical Y, Z and J positions on a US keyboard. To stop repeating Undo or Redo, release the letter. Releasing Ctrl first can leave the command running until the next key event. With F6 and F7 both held, the colour keeps changing. Release F7 to resume turning.

On a Mac, Command also works for Ctrl. Use [Command-click](analysis/comparison.html#800-stacklock/add) to extend a selection and [Command-drag](analysis/comparison.html#800-climb/lift) to climb. This avoids the Mac Control-click menu. [Command + an arrow](analysis/comparison.html#1024-instruction-keys/diagonal) moves a selection diagonally. Command + Z and Command + Y follow your keyboard layout. Releasing Command stops those shortcuts even if macOS skips the letter’s release. Command + Shift + Z redoes an edit and Backspace works for Delete. Some system shortcuts take priority. Try Fn with a function key, Fn + left for Home, Fn + up or down for Page Up or Page Down, or use the game buttons.

Choose a figure or action part to edit its settings. Click the **Play** half of the switch above the world to run the simulation at 25 steps per second. Click the **Build** half to edit again. Clicking the active half leaves the mode unchanged.

| In Play | Control |
| --- | --- |
| See through a camera or follow a figure | Open **Viewpoints** and pick a live picture. Use the arrows on the left for more views |
| Switch several lights | Hold the left button, drag across the lamps and release. You can start on the ground and end away from the lamps |
| Lower a forklift | Drag the forks down with the left button. Move back up or let go to raise them |
| Fire a catapult | Drag the brick or its platform down to compress the spring, then release. A short pull just raises the platform again |
| Switch a beacon | Click the light on the helicopter, including in its live preview. A blade passing in front can catch the click |
| Change the camera | Choose **Follow**, **First person** or **Track**. The control setting stays the same |
| Start a parked car early | Click its driver. Clicking a wheel or the chassis leaves the driver on the usual timer |
| Control a vehicle without a figure | Attach the remote control aerial in Build, use its path settings to choose **Drive** or **Fly**, then select its picture in **Viewpoints** and choose **User control** |
| Drive or walk | Select **User control**, then use the arrow keys. Press Space to stop |
| Fly | In **User control**, use Up and Down to adjust pitch and Left and Right to turn. The aircraft script keeps its speed in flight, even with Space held |
| Use a controller | Press a button on a connected gamepad so the browser can see it, then press J |
| Let a figure move on its own | Choose **Automatic control** |
| Return to the usual view | In **Viewpoints**, pick the standard view or click the top left return button |
| Print several views | Open **Viewpoints**, then press **?** and select **Print viewpoints** |

**User control** starts with the joystick enabled. Without a controller the original viewer can read this as a pushed stick, so a vehicle may move or turn immediately. Press an arrow key to take keyboard control. On the ground, press Space to brake when driving or walking. The arrow keys also take over after disconnecting a gamepad.

While driving with the keyboard, press J to use the gamepad again. The game also checks for buttons 1, 2, 4 and 8 during a driver’s speed update. The lowest button number held wins. A quick press during the ignition delay can go unseen. These are the button positions reported by the browser, which can differ from the labels on your controller.

In this edition, the Wizard and Home button can affect steering. With keyboard control active, using the Wizard or holding a modifier such as Shift while pressing the Home button can send a right turn. These controls share a flag with the right arrow. The Home key and the button on the screen use separate commands.

Switching tabs or minimizing the browser automatically silences the game when the browser marks the page as hidden. Returning to the game keeps your sound setting. Choose **? → Sound off** to mute the game. Minifigures still pause to say hello. The Wizard still moves and displays help text. Finish the tip or click a help-enabled button to interrupt it. Use **? → Sound on** to hear any running engines again.

Going back to Build restores the original placements and your selection. The game keeps the groups it formed, the order of any pieces released in a crash and settings changed by the scripts. Two runs can differ because the original scripts use random start times and the landing order of fragments depends on the frame interval.

### Keep your work

The lower **My Toy Box** stores named worlds and models. Pick the world or model category and click Save. To save a model, first select the pieces in Build. To remove a save, click its picture and then the bin before moving into the 3D window. The list starts at the top after a save, a deletion or a change of category.

The current build and custom sounds are local to this browser profile and site address. Switching browser, hostname or port gives you a different storage area. Closing an older tab or moving its camera preserves the newer build. If you edit in both tabs, the last edit takes over the autosave. Use separate Toy Box saves for different builds. Clearing site data can erase saves.

- In Build use **? → Save to file** for a world, the current selection, or a JSON backup of the current build. A ZIP includes a Creator `.lca` file and matching preview. Use **Open file** to load these formats. A loaded model follows the pointer until placed.
- Saving in My Toy Box temporarily [disables the toolbar](analysis/comparison.html#1024-copybranch/writing-world). The original switches to the preview size and back, which can change the 3D window by a pixel. **Save to file** makes a copy and leaves the current view in place.
- Use **? → Add to My Toy Box** to keep a ZIP on the shelf. For an original Windows save, select its matching `.lca` and `.bmp` together. Use **? → Open file** for a single `.lca`.
- Windows opened, edited and resaved two browser worlds, including a recoloured truck and two brick stacks. It also placed a browser model. The web version reopened saves made by Windows. Keep a JSON backup for browser-specific data, especially before moving between computers.
- The original viewer assigns object numbers through 32,699. Some numbers are already in use when you load a world. A single brick can use several records, and the scenery, groups and moving parts count too. Keep a browser backup of large builds.
- Save a picture as PNG or as a Creator-style BMP. **My Sounds** accepts numbered PCM files `1.wav` through `5.wav`.

### Display options

The game picks its layout at startup from the available window size. Both original layouts scale to fit. Use Settings to adjust detail, navigation speed and graphics. These local links can also override startup options.

| Link | Effect |
| --- | --- |
| [800 × 600](http://127.0.0.1:5173/?resolution=800) or [1024 × 768](http://127.0.0.1:5173/?resolution=1024) | Force one of the two original sets of controls and bitmaps |
| [Opening films](http://127.0.0.1:5173/?intro) or [Skip films](http://127.0.0.1:5173/?skip) | Replay or bypass the first-run sequence |
| [Saved disc viewpoint](http://127.0.0.1:5173/?camera=disc) | Start at the eye stored in the original world. Its depth is one world unit behind the calculated Home view. Both starting points occur in Windows |
| [8-bit](http://127.0.0.1:5173/?depth=8), [15-bit](http://127.0.0.1:5173/?depth=15) or [16-bit](http://127.0.0.1:5173/?depth=16) | Test the indexed 3D renderer, RGB555 or RGB565. The default uses true colour |
| [Hardware](http://127.0.0.1:5173/?hardware) | Use the port of the original hardware display path |
| [Enhanced](http://127.0.0.1:5173/?enhanced) | Try the alternate Three.js renderer. This can look different from the disc |

## Rebuild from the CD image

Place your own disc image in the project root as `Creator.iso` before running the commands below. The standalone `LEGO_Creator_NoCD` folder was used only for an optional executable comparison. You can remove it without affecting the browser game or the build.

The disc image, executable files, imported assets, local analysis and playable builds are excluded from Git. Links into `analysis/` refer to local files. Keep the local source, offline and Mac archives private. The source archive includes game screenshots and sample saves.

Run these commands in the project root. Tested with Python 3.10, Node 22 and Chrome on macOS. Allow a few GB of free space for a full build and tests. Install FFmpeg for the 20 tutorial films and two opening films. The importer uses FFmpeg to decode the original frames and audio. It stores lossless frame deltas and PCM locally. It also packs 82 short sound effects in `effects.bin`, so the first explosion or engine sound can play without a separate request for each WAV.

```sh
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install -r requirements.txt
python3 scripts/import_game.py Creator.iso
npm ci
npm run build
./Play\ Creator.command
```

Use `npm run dev` for live edits. If FFmpeg is outside your PATH, supply `--ffmpeg /path/to/ffmpeg`. Pass `--reuse` to regenerate resources from an existing extraction after changing the importer. A different disc edition may require different cabinet paths, resource maps and engine addresses.

The disc image, extracted files, generated game resources, local analysis and static build stay outside Git. The repository includes a selected text snapshot in `decompiled/`. To test locally, serve `dist/` over HTTP with the launcher or `python3 scripts/serve.py --no-open`. Opening `dist/index.html` directly from disk prevents browser asset requests.

For a copy you can open without a server, run `npm run package:offline` after importing the CD and installing the npm packages. Extract [Creator Offline.zip](analysis/Creator%20Offline.zip) into `analysis/` to use the link at the top of this guide. The [offline packager](scripts/offline.py) embeds the game code, font and canvas graphics in a local page. The page reads sounds, films and object data on demand. The packager decodes and compares every resource with the original import. This disc has 1,731 resources.

After `npm run build`, run `npm run package:mac` to make a verified local [ZIP](analysis/Creator%20Web.zip). It bundles the launcher and server, the current browser build, the game data, instructions and license files. The [packager](scripts/package_game.py) skips outdated bundles left by earlier builds. It leaves your saves, the Windows installation and the CD image out of the ZIP. To check the copy, extract it and run the Finder tests below with `CREATOR_GAME_DIR` set to the absolute path of the extracted `Creator Web` folder.

## Deploy the enhanced version

The [Pages workflow](.github/workflows/pages.yml) runs on pushes to `main` or manually from GitHub Actions. It downloads the [versioned browser resources](https://github.com/Montoya/creator/releases/tag/creator-assets-v1), verifies the SHA-256 checksum, builds with `npm run build:pages` and publishes only `dist/` with license notices. The custom domain is configured in the repository’s Pages settings. The release is public and contains converted game content, including audio, films and models. This preservation project does not claim ownership of those materials.

To test the Pages build from a clean checkout without importing a disc, use the GitHub CLI and Node 22. Run these commands in a fresh directory containing the checkout so you don't overwrite an existing import.

```sh
gh release download creator-assets-v1 --repo Montoya/creator --pattern creator-assets-v1.zip
unzip -q creator-assets-v1.zip -d public
npm ci
npm run build:pages
python3 scripts/serve.py --no-open
```

The normal `npm run build` keeps the original local display and first-visit opening sequence. To prepare a new resource release after importing the CD, update the archive version in [pages_assets.py](scripts/pages_assets.py), run `python3 scripts/pages_assets.py` and review the archive. Update the release tag, filename and checksum in the workflow together. Forks need the matching release in their own repository for automatic deployment.

## Inspect the recovered code

The [decompiled folder](decompiled/) contains a snapshot of the English PC version. You can read it directly after cloning the repository. The browser game runs the code in [src/](src/) and loads data imported from your own disc. Editing a listing will have no effect on the running game.

| Folder | What to look for |
| --- | --- |
| [native](decompiled/native/) | C-like pseudocode for 20 Windows modules, paired with x86 assembly and JSON indexes. Start with [construction and collisions](decompiled/native/legocad.dll.c), [the 3D viewer](decompiled/native/ss3dlego.exe.c) or [the software renderer](decompiled/native/grmix.dev.c). |
| [vb5](decompiled/vb5/) and [assembly](decompiled/assembly/) | Reconstructed Visual Basic 5 forms, event bindings and control flow for 277 procedures in Creator.exe. The corresponding assembly files are named by form and method. |
| [scl](decompiled/scl/) | Offset-labelled pseudocode for 310 distinct object scripts. The [index](decompiled/scl/index.json) maps world and object IDs to scripts. [src/scl.js](src/scl.js) implements the interpreter. |
| [cad](decompiled/cad/) | Individual assembly listings for 231 construction routines. Use these to check how native calls handle arguments and return values. |
| [juggler](decompiled/juggler/) | Pseudocode, assembly and metadata for the separate opening program. |

Names such as `FUN_10004ca0` and `DAT_1001bbf0` identify addresses in a particular module. Types, variable names and some call signatures are inferred. Search the matching `.asm` file for the address when a branch, signed value or indirect call is unclear. Large files may be easier to search locally than in GitHub’s preview.

### Building a portable version

Start with a single operation that you can test without opening a window. Brick rotation is a useful example because it connects the interface, script interpreter and construction engine.

1. In [frmButsEd.vb.txt](decompiled/vb5/frmButsEd.vb.txt), find `but_rotate_Click`. It enables a timer. The first timer step in `tmr_rotate_Timer` calls `SetMarker(0, 1)`.
2. The [master controller](decompiled/scl/004_913_SCL_Master_Controller.scl) checks marker 0 at offset 01136 and calls [script 911](decompiled/scl/003_911_SCL_Rotate.scl). Follow `RotBrick`, the intersection check and the undo calls to see what happens when a turn is blocked.
3. Find `RotBrick` at address `10003b90` in [legocad.dll.c](decompiled/native/legocad.dll.c). Compare it with [RotBrick.asm](decompiled/cad/RotBrick.asm). The wrapper reads the script arguments and calls `FUN_10004ca0`. The web port handles the same operation in [commands.js](src/commands.js), [connections.js](src/connections.js) and [movement.js](src/movement.js).
4. Implement the turn in C or C++ using explicit integer widths and the original coordinate units. Give the function a selection and return the proposed positions and orientations. Compare those values against the JavaScript for a single brick, an uneven group and a blocked turn. After [importing your disc](#rebuild-from-the-cd-image), run `node scripts/cad-check.mjs` to exercise the web implementation. Its [four-turn checks](scripts/cad-check.mjs) show why relative spacing and orientation matter even when rounding shifts a whole group.
5. Extend the same approach to placement, collision detection and undo. Keep the simulation independent of windowing, input, graphics and audio. A platform layer can then connect it to a desktop library such as SDL or to a browser through WebAssembly. Use the [Windows comparisons](#what-matches-the-original) to check behavior as you go. The full recordings are local verification artifacts and are excluded from Git.

### Local analysis tools and outputs

The links below into `analysis/` require locally generated files. The repository snapshot above can be read without these tools.

The [source ZIP](analysis/Creator%20Source.zip) contains the editable project, plain-text listings, the offline source browser, the control map and 182 Windows comparisons. Those include the 42 views linked from the control map and [140 more gameplay examples](scripts/portable-scenes.json). Extract it and start with **Start Here.txt**. You only need the CD image to build a playable copy. The archive leaves out the emulator, game installation and the rest of the test recordings. To recreate it from a complete working directory, activate the Python environment, generate the source browser, control map and comparison gallery, then run `npm run package:source`. The [packager](scripts/package_source.py) checks the embedded JavaScript against the project and compares the screen pixels again. In an extracted copy, `npm run smoke -- --control-map --with-comparisons` checks the links after `npm ci`.

Open [the local source browser](analysis/decompiled/index.html) directly in a modern browser after generating it. It links reconstructed VB5 handlers, native routines, scripts and the corresponding web implementation. Search by name or address and follow links to the disassembly. It works offline. The index links 267 of the 277 Creator procedures to related web files. The other ten have a **Port notes** tab. Six read Windows memory statistics, three handle installation settings or the Windows process and [one sets a timer](analysis/decompiled/index.html#vb/frmViz.unknown_13) with no recovered caller or event binding. Search for `WinHelp` or `wizardtimer` to trace spoken help from the original event handlers to the web animation and sound code. To follow the opening sequence, search for `JUGGLER.ShowForm` and use the Startup sequence links. Both the film and the loading screen are centered at their original fixed sizes in the two layouts.

| Recovery stage | Local output |
| --- | --- |
| `disc.py`, `cab.py` | `analysis/disc/` and `analysis/game/` contain 3,487 disc entries and 1,720 installed files |
| `extract.py`, `vb5.py`, `vbflow.py`, `vbsource.py` | Form layouts, 727 bitmaps, event mappings, assembly and 277 reconstructed procedures in `analysis/decompiled/*.vb.txt` with control flow in `control-flow.json` and shared variables in `globals.json` |
| `vb_bindings.py` | Control event tables, method addresses and callers in `analysis/decompiled/form-bindings.json` |
| `forms.py`, `vbsource.py`, `source_members.py` | VB5 object fields, array layouts, static storage and interface slots in `analysis/decompiled/members.json` and the opening program’s corresponding file |
| `opening.py`, `activex.py` | 11 startup procedures in `analysis/juggler/decompiled/`, the movie control's properties and events, and the COM methods that Creator calls to show and close the loading screen |
| `vrt.py`, `library.py`, `saves.py` | Opening scene, 533 Creator saves, 1,550 unique shapes, 230 textures, lighting, sounds and file templates in `public/art/` |
| `scl.py` | 1,279 object scripts with 310 distinct bytecode images. `analysis/scl/` contains offset-labelled pseudocode and initial variables. `src/scl.js` interprets recovered instructions in the browser |
| `cad.py` | 44 script bindings and disassembly of 231 routines in the embedded construction DLL under `analysis/cad/` |
| `trainer.py`, `media.py` | The DemoShield database, 106 trainer scenes, images, sound clips, films and game manual |
| `decompile.py`, `source_browser.py` | Optional native C-like output, assembly and metadata in `analysis/decompiled/native/` and the linked HTML index |

Open the [control map](analysis/decompiled/controls.html) to trace a button from the game screen to its code. Choose one of 18 screens and either layout, then click an item on the image. Try [Target](analysis/decompiled/controls.html#800/build/Target), [the minifigure's face](analysis/decompiled/controls.html#1024/figure/Face) or [the red timer](analysis/decompiled/controls.html#800/detonators/Timer%20Red). The map includes 135 original controls and 94 help entries. It links the Windows handlers to the web files and the [side-by-side comparisons](analysis/comparison.html). Press **/** to search across screens by control name, event, file or address. The [comparison guide](scripts/desktop-tests.md#inspect-the-controls) covers how to rebuild the map.

In **Keyboard**, open [Up](analysis/decompiled/index.html#keys/0068) and choose [CFG program 2](analysis/decompiled/index.html#cfg/2?op=00039). At offset 39, the Play branch switches off joystick control on object 978. The Build branch requests one step forward on the next line after `else`. The [keyboard reader](scripts/source_keyboard.py) checks the three modifier tables and all 32 configuration programs. Five programs have keyboard bindings. The source browser links the original 469 instructions to their operations, script statements and object references.

To see how saves work, open [ImportViewerFile](analysis/decompiled/index.html#ss3dlego.exe/0045bff0) and search the C view for `0x7fbc`. The viewer stops looking for a free object number at this value. Follow the [browser object table](analysis/decompiled/index.html#port/handles) to see which numbers can be reused when you change worlds. [ImportObjects](analysis/decompiled/index.html#ss3dlego.exe/0045e980) and [ExportViewerFile](analysis/decompiled/index.html#ss3dlego.exe/0045a410) link to the [browser file reader and writer](analysis/decompiled/index.html#port/lca).

Select **Windows forms** to inspect the 19 forms in Creator.exe. For example, open [frmViz](analysis/decompiled/index.html#forms/frmViz), choose `frmViz.console_MouseMove` and follow `frmViz.unknown_33`. The **Form binding** tab shows the original method slot, destination and calls from other routines. The 210 event handlers and 29 helper methods include 11 helpers whose names are missing from the executable. Their labels use the method index. **Positions** compares the two screen sizes for 233 controls across ten forms. Hidden panels may overlap.

Follow an [address in Console_Click](analysis/decompiled/index.html#vb/frmViz.Console_Click?vb=005c2aeb) to the original instruction. Click the jump destination `0x5c2b0f` to see where the viewer continues, then go back and click `005c2aeb` to return to the statement. Search accepts full instruction addresses such as `0x005c9ce7` or `5c9ce7`. The index checks 181,128 instruction starts in 288 VB procedures across Creator and Juggler. The 6,665 statement labels refer to 6,479 locations. When several statements share a location the browser highlights them together. It also links 7,526 jumps to instructions inside the same routine and 252 direct calls to known VB procedures.

In the source browser, **VB globals** links 100 shared variables to 942 reconstructed statements and 1,051 direct assembly operands. The names of 96 variables are inferred, including 34 sound handles. Try `Sound_I0006` or search for an address such as `g_5E01B0`. The names and structured code are reconstructions. Use the linked assembly to check a particular operation.

**VB fields** lists 81 locations in the game and opening program. The index links 76 of them to 519 instructions. The other five have storage or interface records with no identified use. Search for [torso](analysis/decompiled/index.html#members/frmMinifig.field_58) to trace a jacket click, or open the [pilot dial angles](analysis/decompiled/index.html#members/frmWalker.field_64). **Storage** shows the original offsets and array limits. Descriptions of each field’s purpose are inferred. From a Windows form, choose **Fields** to see the entries together.

In **Game scripts**, search for [003:00159](analysis/decompiled/index.html#scl/003_911_SCL_Rotate?op=00159) to find the brick rotation operation. The first number identifies a script. The second is a decimal byte offset inside it. Click the offset to see [the complete statement](analysis/decompiled/index.html#scl/003_911_SCL_Rotate?scl=00161). Click `RotBrick` or the operation number `1031` to open the [construction routine](analysis/decompiled/index.html#legocad.dll/10003b90). Use Back to return to that line. In the instructions, an arrow leads to a branch destination. A linked object number opens that object's script.

The index checks 282,973 original instructions against 270 operation types, 35,795 statement labels, 9,931 branch destinations and 3,564 object references. The 433 internal `init` and `resume` instructions have no separate pseudocode lines. Follow [a navigation event](analysis/decompiled/index.html#scl/044_936_SCL_Navigation_Control?scl=02095) through [fireevnt](analysis/decompiled/index.html#wwwlinkw.dll/1000291d), the viewer's [message handler](analysis/decompiled/index.html#ss3dlego.ocx/100040b0) and the [Visual Basic form](analysis/decompiled/index.html#vb/frmViz.Viz_SCLEvent). The **Script event** tab shows the route. The **Registration** tab on a plug-in routine displays the driver's own descriptor and the call that installs the operation. The importer reads 15 such descriptors, including the five playback operations used in [Active Movie](analysis/decompiled/index.html#scl/047_6_SCL_Active_Movie?scl=00427).

For a sound example, follow [the minifigure's greeting](analysis/decompiled/index.html#scl/058_869_Minifigure?op=06306). The figure waits until [the sound query](analysis/decompiled/index.html#ss3dlego.exe/0042bb1b) returns zero. [Sound](analysis/decompiled/index.html#ss3dlego.exe/0042b1fd) combines the viewing angle with the heading of the vehicle. The [DirectSound driver](analysis/decompiled/index.html#dsound.dev/10002600) reports bytes while the sound is queued and remaining samples once it starts. Open the [viewer frame](analysis/decompiled/index.html#ss3dlego.exe/0040e2d0) and choose **Sound update** to follow the call into [UpdatePlayAudio](analysis/decompiled/index.html#dsound.dev/10002f40). The port performs the corresponding calculations in [mixer.js](src/mixer.js) and [audio.js](src/audio.js).

In **Game scripts**, open the [telecom truck radar](analysis/decompiled/index.html#scl/138_792_models_6422-telecom_truck) and choose **Runtime differences**. The shared program turns part 5. The dish on this truck is object 833. The [variant check](scripts/script-variants.mjs) in `npm run test:vrt` verifies these links after the game enters Play. It checks 120 instances of 14 variants, including 1,443 links on 111 minifigures. Of the other scripts, 1,148 instances match the imported code and initial values exactly. The remaining 11 are file or bin controllers, hidden stud and tube templates, two dormant helpers and the movie surface controller. Their entries explain how the port handles them.

In **Interface pictures**, pick [the Wizard background](analysis/decompiled/index.html#pictures/BACKGROUND_WIZ_800) and switch screen sizes using **Other screen size**. The index decodes all 727 DIBs, the wand and three icons from the executable. It links 700 of these pictures to a form assignment or a matching load pattern. A numbered pattern can match more images than the form uses. **Messages** lists all 13 strings and their original offsets. **Wizard help** links the [101 context numbers](analysis/decompiled/index.html#help/10081) to the calling procedures, text and WAV file details.

In **Wizard Trainer**, start at [Contents](analysis/decompiled/index.html#lessons/Contents). Follow a linked scene name or search for a movie such as [figureview_norm.avi](analysis/decompiled/index.html#lessons/minifig_walk). **Actions** shows the event, action code and file offset. **Layout**, **Text** and **Media** identify the controls and their resources. **Records** shows the original bytes. All 106 pages, 2,459 objects, 5,607 actions and 659 resources are indexed. Follow [PlayMovieAction](analysis/decompiled/index.html#demo32.exe/00438820) into the Windows player or [trainer.js](analysis/decompiled/index.html#port/trainer) into the web implementation. The importer reads 18 named transitions, four jumps to the next page and 84 pages that wait for user input.

The standard import produces the VB5 reconstruction, scripts and construction disassembly. To regenerate the full native output and offline index, install Ghidra and its JDK, set `GHIDRA_HOME` to the unpacked directory and run these commands in the activated environment.

```sh
python3 scripts/decompile.py
python3 scripts/source_browser.py
npm run smoke -- --sources
```

The native analysis covers 20 modules and 9,221 entry points. It includes 7,769 C-like routines and 1,452 forwarding stubs. The index links the 111 ActiveX methods and properties to 288 call sites and includes 499 direct references to function addresses. Open `RasterizeSolidPolygon` and follow a span routine to see how the graphics driver chooses a drawing function. Recovered names, types, boundaries and high-level expressions include inferences. Treat the assembly and script offsets as the reference when investigating a difference. The web port combines translated routines with original bytecode and browser implementations of the Windows host, renderer, file and audio services.

The index checks all 78 named exports in those files. From the [viewer loader](analysis/decompiled/index.html#ss3dlego.exe/0044f450), choose **Plug-ins** to see the eight modules with a matching entry point. Follow [WriteBitmap](analysis/decompiled/index.html#legocad.dll/10013d10) to the image library to see how a saved picture gets written. The **Callback table** tabs show 849 indirect calls, including three where the image module installs functions at startup. A table can change again while playing. The [trainer](analysis/decompiled/index.html#demo32.exe/0043e9fc) imports eight functions by number. The [browser module](analysis/decompiled/index.html#wwwlinkw.dll/10002963) looks up twelve names, eleven available on this disc.

The standalone executable used during development differs from the CD file. With the same supporting files, its 277 assembly listings, 21 recovered VB5 files, control-flow graph and 793 exported pictures match the CD import. To repeat the comparison, run `python3 scripts/compare_exe.py LEGO_Creator_NoCD/Creator.exe` after importing the disc. The comparison reads both files without running them. The port uses the CD as its reference.

## Check the importer against a Windows install

The ISO is enough to build and run the web game. For an independent check with [BoxedWine](https://github.com/danoon2/Boxedwine/releases), choose Full in the original CD installer, keep the default directory and use **Save Overlay** after setup, before starting the game. Keep the archive private, since it contains a copy of the installed game.

```sh
python3 scripts/install_check.py /path/to/overlay.zip
```

For the English CD used during development, this checks 1,715 installed files and the second copy of `s3d_dflt.cfg` that Setup creates as `s3d.cfg`. Five system components are version dependent and excluded. Both clean imports matched all 195,794,608 bytes checked.

## Verify changes

After a full import, with the virtual environment active, run the following checks. Browser tests use an isolated local server and installed Google Chrome. Their live audio goes to a silent stream inside the test page. This keeps the sample clocks running without using the speakers or changing the game’s volume. Set `CREATOR_SNAP_DIR` to choose a screenshot directory.

```sh
npm test
npm run test:io
npm run test:catalogue
npm run test:paint
npm run test:vb
npm run test:trainer
npm run test:vrt
python3 scripts/shelf_check.py
python3 scripts/serve_check.py
npm run smoke -- --quiet-check
npm run smoke
npm run smoke -- --sound
npm run smoke -- --slots
npm run smoke -- --storage
npm run smoke -- --keyboard
npm run smoke -- --instrument-cache
npm run smoke -- --wardrobe
npm run smoke -- --large --depth16 --film-frames --launch
npm run smoke -- --large --film-frames --launch
npm run smoke -- --depth16 --film-frames --launch
npm run smoke -- --film-frames --launch
python3 scripts/opening_pixels.py
npm run build
npm run smoke -- --production --finder
npm run smoke -- --button-images
npm run smoke -- --finder-edits
npm run smoke -- --finder-resume
npm run smoke -- --production --large
npm run smoke -- --production --finder --retina
npm run smoke -- --production --finder --retina --large
npm run smoke -- --resolution --retina
```

After collecting the local Windows references, run `npm run smoke -- --production-cd` for a [direct check of the Finder build](scripts/release-reference.mjs). This plays through the visible controls at normal speed with the development interface disabled. It checks 713 screens, 54 saved worlds, 24 models and all 78 corresponding previews. These repeat cases from the full comparison.

Use `npm run smoke -- --production-cd --only-traffic` to [try an exchange with Windows](scripts/release-traffic.mjs) at full speed. Add `--offline` to test the local HTML copy. The browser reopens a truck crash, drives again, imports a Windows LCA with its separate BMP and plays a second scene with four figures. All four exported pictures matched Windows. The drive restored all 190 placements. The Windows pair returned all 1,524 object records in order. The second scene retained the new roles and activation flags across 289 records.

The [save and reload tests](scripts/roundtrip.mjs) check 522 Toy Box entries in all four orientations. The second pass uses the same model selection and object numbers as the browser. It checks 2,088 files with 53,800 objects, including 1,860 single-piece selections. Both passes check 4,514,864 vertices, textures, connectors and collision boxes. The second pass also checks all those vertices again with Build active after both My Toy Box and file imports. They also repeat 372 walks and drives to compare motion, camera positions and poses.

The largest shift after writing a vertex to a file and reading it back was about 0.0001 engine units. Adjacent studs are 80 units apart. This comes from rounding the vertex coordinates to 32-bit floats.

When you turn and save a cupboard, its door can look lighter or darker after you load it again. The same thing happens in Windows. The [native reload check](scripts/model_reload.py) gives each exported file to the original `AddBrick` routine and records the colour and texture tables before and after loading. It checks 34,136 records. The game changed 108 colour tables in 42 files, across 14 catalogue entries. The changed parts include drawers and doors on trucks. No texture index changed.

The [browser check](scripts/model-pixels.mjs) uses the recorded colours and the original palm script's joint positions to predict the new image. It compares every pixel and both depth buffers after loading a Creator file and again after reopening the same selection from My Toy Box. In 30 of the 2,088 views, the colour changes affected visible surfaces. This accounts for 54,791 changed pixels at 800 × 600 and 90,257 at 1024 × 768. All 2,088 views matched the predictions in both layouts through both save paths.

To try the [mixed cupboard scene](analysis/comparison.html#800-cabinets/turn-6), choose **? → Add to My Toy Box**, select [scene.zip](analysis/frames/cabinets-800/scene.zip) and open the new world card. It combines seven types of cupboards and drawers, two trucks and two larger structures. Windows reuses the first matching shape in the file, including its lighting. The [shape check](scripts/shape_checks.py) compares all 2,402,500 ordered pairs of shapes using the original Windows routine. The web and Windows saves of this scene match across all 831 objects and the 3,370 bytes of the preview. The [Toy Box check](scripts/shelf-order-check.mjs) repeats the save in both loading orders. In the [browser storage test](scripts/cabinet-check.mjs), saving through the panel and reloading the page gives the same 17 screens and the same two exported files as importing from disk.

The source ZIP includes this scene and the matching Windows pictures and save. After building the game from the CD, run `npm run smoke -- --production-cd --only-cabinets` to replay the full 17-screen route using the release build. Add `--offline` after running `npm run package:offline` and extracting the offline folder in `analysis/` to check the HTML edition.

### Try every Toy Box model

Use **? → Add to My Toy Box** and choose [the first sample world](analysis/frames/display-800/display0.zip). Open the new card and move into the 3D window. The ten [sample worlds](analysis/frames/display-800) numbered 0 through 9 contain all 522 placeable Toy Box entries between them. To try a particular set after a quarter turn, add ten to its number. For example, compare [Set 01](analysis/comparison.html#800-display0/opened), [90°](analysis/comparison.html#800-display10/opened), [180°](analysis/comparison.html#800-display20/opened) and [270°](analysis/comparison.html#800-display30/opened).

The browser can also load all 522 entries together. The [catalogue test](scripts/catalogue-check.mjs) runs that construction through 500 Play updates. Run `npm run test:catalogue:combined` for the [construction engine comparison](scripts/catalogue_combined.py). The original DLL processed 13,579 saved object records. The port matched 1,809 objects in Play. Back in Build, it matched 687 top-level objects, including 76 groups with 1,026 members. Both the file and shelf copies passed.

The full Windows desktop game stopped while opening the combined world in the emulator. The screen comparisons therefore use the ten smaller builds at each orientation. They include 6,692 editable pieces and 58,789 object records across 40 files.

Try pressing the **Build / Play** rocker twice. In [Set 01](analysis/comparison.html#800-displayplay0/build) the click at the top of the tower selects a brick. When you return from Play, the brick is still selected. In [Set 08 after three turns](analysis/comparison.html#800-displayplay37/saved), the lamp travels with the trike. Starting a vehicle can change its speed and ignition settings in the save even if all the pieces return to the same places.

The [save comparison](scripts/catalogue-play-check.mjs) checks 1,768 property tables, 10,330 activation records and 3,344 programs in the 40 Windows saves. It covers 1,637,952 bytes of settings and 11,364,204 bytes of script data. To try switching back during ignition, run `npm run test:catalogue:ignition -- 34`. Over all the sets, the ignition test matched 868 actor states and 220 sound cues.

The [Play tests](scripts/catalogue-play-check.mjs) compare file and Toy Box loads for 44,160 updates with 184 drivers and 169 changes of control. The original construction engine and the port agree on 7,370 objects in the Play hierarchy. On return to Build they agree on 2,909 top-level objects including 276 groups with 4,059 members. The [camera tests](scripts/catalogue-views.mjs) compare 320 selections on 68 pages of monitors. At the switch to Play the tests compare four 244 × 182 views per file with the original software renderer. All 7,105,280 colour and depth samples match. The checks also cover 897,666 faces and 3,931,273 projected vertices.

The [traffic test](scripts/traffic-check.mjs) starts 104 drivers and 20 pilots across 36 of the samples. The port and the disc agree on all 44,764 recorded vehicle states, including 40,891 contact checks, 1,839 hits and 664 sound cues. To try a control change, run `npm run test:catalogue:handoff -- 9`. Switch from the pilot to both drivers and then back to the pilot. The test plays back the keyboard and a simulated controller, including a disconnect. Across all sets, 108 handoffs and 11,520 frames of camera and control data matched the original scripts. These isolated tests compare the sound commands. They hold the sound channels open on both sides so a device's playback timing cannot change when a figure greets you.

For a replay with the original sound driver, run `npm run test:catalogue:spatial -- 37`. When a greeting ends, the figure's next decision can change when a nearby driver starts the engine. The silent test checks these decisions against the original scripts, updating each sound's position every 40 ms. The 40 samples matched 116,514 DirectSound commands, 39,804 actor states and 11,520 camera frames.

The walking test assigns **Walk** in the Minifigure Designer, drags across the figures and switches between automatic control, keyboard and gamepad. Try `npm run test:catalogue:walking -- 6` to see two walkers brush arms. Across the 40 samples, 195 figures matched 625,950 part positions and rotations, including hands and held tools. The test also matched 113,378 contact checks, 2,875 hits, 3,718 sound commands and 12,800 camera frames. It checks starting positions against each saved hierarchy. A figure inside a model in sample 6 stands on its own in samples 16, 26 and 36.

For a sloping landing, try `npm run test:catalogue:landings -- 32`. The police helicopter can bank until the skid crosses the floor. The original [contact routine](analysis/decompiled/index.html#legocad.dll/10013640) exempts the parts that [started on the ground](analysis/decompiled/index.html#legocad.dll/100083c0) and tests the bricks above them. The browser matched both sides of the contact point at 90 combinations of pitch, heading and roll on each of the 20 aircraft, giving 3,600 checks.

The [free camera checks](scripts/catalogue-approach.mjs) compare 23,221 positions in the 40 samples, including 13,188 moves blocked by an object or the floor. To see why the direction of movement matters, try `npm run test:catalogue:approach -- 32`. A truck side panel projects one unit beyond its frame. The camera can approach to the frame itself. Once it has touched the panel, the original engine remembers the contact and tests that panel first on the way back.

The short Windows runs also test each saved program, its settings and any pending clicks. [The trike](analysis/comparison.html#800-displayplay30/saved) keeps its script state two levels below the figure. [The helicopter](analysis/comparison.html#800-displayplay34/saved) keeps the initial speed of both rotors if you switch back during ignition. When both rocker presses land during the setup picture, the truck clears clicks on the load, but a manual hinge keeps its saved angle. After one active frame, the hinge can set a new angle. The source ZIP includes the reference data. After importing the disc, run these commands from the project directory. Append a scene number after `--frames` to inspect one set.

```sh
npm run test:catalogue:play
npm run test:catalogue:combined
npm run test:catalogue:return
npm run test:catalogue:settings
npm run test:catalogue:traffic
npm run test:catalogue:handoff
npm run test:catalogue:spatial
npm run test:catalogue:walking
npm run test:catalogue:ignition
npm run test:catalogue:landings
npm run test:catalogue:approach
npm run test:catalogue:views -- --frames
```

### Repainting saved models

Try the [painted world](analysis/frames/painted-800/scene.zip) with **? → Add to My Toy Box**. Open the world card and click the third door from the left. Press **F7**, **F6**, **F7**, **F7**. The door should go red, turn sideways, then change to blue and green. Save it as a model in My Toy Box and place a copy. The first **F7** on the copy makes it red.

Follow the [same steps on Windows](analysis/comparison.html#800-painted/selected). The [browser test](scripts/painted-check.mjs) checks 15 screens, all seven records in the saved model, 1,076 in the world and both previews. It repeats the same actions after a page restart. The source ZIP includes this world and the Windows references. Use `npm run smoke -- --production-cd --only-painted` after rebuilding the game from the CD, or add `--offline` for the HTML edition.

The [paint test](scripts/shelf-paint-check.mjs) picks a colour for each of 343 models in each orientation. It uses My Toy Box and a Creator file to reopen each one. It then turns the model, presses F7 to cycle the paint and saves again after the second turn. The test covers 2,744 saves and 10,976 editing states, including 334 clear paint choices and 32 requests where no part changes colour.

After importing the CD, use `npm run test:paint -- --original` with the tables from the source ZIP. To refresh them, run `npm run test:paint -- --export` and then `python3 scripts/model_reload.py --painted` in the analysis environment. The [native check](scripts/model_reload.py) loads each model into the original engine and compares 59,224 colour and texture records. It also checks the results of 85,064 paint requests, including what happens to the objects and which sound the game chooses.

Three details matter on reload. The revolving door keeps its paint, but the centre stud resets the starting colour for F7. Build reconnects the studs and updates which printed details are hidden, even after turning a group without separating its pieces. The palm script puts six joints back at their starting coordinates while leaving the base where you turned it.

The [turn check](scripts/shelf-turn-check.mjs) loads every model from both My Toy Box and a Creator file. It then turns the model three more times. The positions, sizes, pivots, angles, collision boxes, shade tables, decals and settings agreed across 8,352 model orientations. Two shapes can pick up an extra bracketed number in a file name field. Their binary shape records are identical.

Two Windows runs of the last camera turn differ by four pixels on a distant glass door. Compare [the usual view](analysis/comparison.html#800-cabinets/turn-7) with [the second detail level](analysis/comparison.html#800-cabinet-early/turn-7). The browser reproduces both when the first step of the orbit differs by one millisecond. The [timing check](scripts/desktop-tests.md#cupboard-doors-after-a-reload) explains how to repeat this.

The source ZIP includes the Windows reference tables. After importing the CD, run the last two commands to check the images. To make new tables, install Unicorn as described below and run the first two commands first.

```sh
npm run smoke -- --model-pixels --export-reloads
python3 scripts/model_reload.py
npm run smoke -- --model-pixels
npm run smoke -- --model-pixels --large --depth16
```

Run `npm run test:long` to simulate an hour in each of the 12 worlds at 25 updates per second. This [continuous Play check](scripts/long-play-check.mjs) changes the time of day and viewpoint, takes control of drivers, brakes, steers and fires catapults. It checks for invalid positions and rotations, tracks flying pieces and spare ammunition, returns to Build and reopens each world as a Creator file. It skips drawing and sound output so the test can run faster than real time. The [one-hour runs](analysis/extended-hour26.log) completed 1,080,000 updates, 365 switches into driver control, 240 shots and 450 flying pieces. Across the reopened saves, all 1,083 editable parts retained their positions and sizes. Play recovers the spare round stored outside Target.

A [four-figure scene](analysis/comparison.html#800-legacyroles/204) checks the earlier programs carried by the pilot and passenger from worlds 1 and 3. They can be reassigned to walk, drive or fly. All 86 screens matched Windows. On returning to Build, the 289 object records and the preview also matched. The [role test](scripts/role-check.mjs) covers 40 combinations of role, posture and direction, comparing 12,800 steps before and after a native file transfer.

The [My Toy Box test](scripts/shelf-order-check.mjs) checks all 12 worlds, including Target. It saves 1,084 pieces, reopens each world twice and compares all 24 results against the full Creator file round trip. The card keeps the original editable parts and restores their object order and grouping. A further 27 edit and import cases produced 54 matching resaves.

For the [repeated loading test](scripts/desktop-swaps.mjs), open the lower Toy Box, save the opening world, load a copy, then [switch to Target](analysis/comparison.html#800-swaps/load3) and [reopen the earlier copies](analysis/comparison.html#1024-swaps/card5). Across both layouts the browser reproduced all 28 screens, ten world files and ten previews. The comparison accounts for session values in the world files.

The [browser restart test](scripts/finder-resume.mjs) opens an 8,000-brick build from My Toy Box twice. Each time it quits and relaunches the browser in a temporary profile. Chromium, WebKit and Firefox kept the positions, turns and paint of every brick. The final Creator files contained 24,129 distinct objects. When the incoming and outgoing worlds together would exceed the original viewer’s limit, the web game reuses the outgoing object numbers during the switch.

The [import memory test](scripts/lifetime-check.mjs) runs with `npm run smoke -- --file-lifetime`. It checks that Undo can recover a deleted part from a Creator file. After 19 imports and a switch to Target, Chromium, Firefox and WebKit released all 1,292 custom part definitions once the earlier worlds and edits were out of use.

To move a build between editions, use **? → Save to file → Browser backup (.json)** in one and **? → Open file** in the other. Use **World with preview (.zip)** and **Add to My Toy Box** for a shelf copy. Run `npm run smoke -- --edition-transfer` with both builds available. The [transfer check](scripts/edition-transfer.mjs) opens 169 placements in each edition, reloads the scene and returns the world by way of the shelf. Both directions matched the Windows preview, all 1,470 objects and the 1,593,383 bytes of the unpacked world after [accounting for session data](scripts/save-comparison.mjs).

The [large save test](scripts/finder-edits.mjs) runs the Finder build with 8,000 bricks and four scenery objects. It lifts, turns and paints the top brick twice and then reloads the page. After saving both a JSON backup and a Creator world, it opens each file with fresh browser storage. Chromium, WebKit and Firefox each restored the positions, sizes, colours and orientations, including after a second reload from autosave. The test also checks that reloading preserves the 3D image. This is a browser test. The Windows file exchange checks use smaller worlds.

The [delayed picture test](scripts/button-images.mjs) holds back the four main menu pictures at both resolutions. It opens each Toy Box twice while the pictures are still loading, then checks that every button kept its position and size. The game takes these dimensions from the bitmap headers in Creator.exe. This keeps a quick click on My Toy Box from passing through to the background after leaving the main menu and coming back.

The [Finder test](scripts/production-check.mjs) starts a second copy of the local server on an available port. With `--retina` the browser uses two display pixels per CSS pixel along each axis. It resizes the window during a drive and again before placing, turning and saving a brick. The [layout check](scripts/resolution-check.mjs) covers seven window and resolution combinations. It checks picking after a resize and cancelling an active lift on loss of focus.

To measure speed at 1024 × 768, run these tests one at a time. Omit `--large` for 800 × 600.

```sh
npm run smoke -- --large --release-speed
npm run smoke -- --large --release-speed --offline
npm run smoke -- --large --profile
npm run smoke -- --large --monitors
npm run smoke -- --large --stress-profile --no-sample
npm run smoke -- --large --edit-profile
npm run smoke -- --large --stress-frames
npm run smoke -- --large --stud-ranges
npm run smoke -- --large --build-poses
npm run smoke -- --large --fixed-view
```

The [first two tests](scripts/release-speed.mjs) open the local server and the double-click HTML edition in a fresh browser profile. They skip the opening films and time the first submission of the 3D scene after navigation, then repeat on a second visit. In the opening world the test counts submissions of the full 3D view to WebGL during automatic Play, keyboard driving and a right turn, for ten seconds each. The automatic run can end with a crash. The test switches back to Build and then to Play again before choosing Driver 1 for the two keyboard samples. The game uses its normal clock and audio mixer with the speakers disconnected. The browser and display can present a frame later. The two idle samples each last two seconds in Build.

In the same reports, `resources.build` gives the number and combined size of the local files requested through the second visit to Build. `resources.throughPlay` includes the drive and return to Build. These are file sizes on disk. Each file counts once, including the entry page. The totals exclude network headers and do not measure memory use. The HTML edition carries the button pictures and browser code in the page, and the launcher serves them as separate files.

The following runs used the unzipped editions at 1024 × 768 on this Mac. Each time is from navigation to the first submitted 3D view with the films skipped. The file totals cover both visits, a drive and the return to Build. They can differ slightly when a browser also requests an icon or a cursor.

| Browser | Launcher, first visit | HTML, first visit | Files used by launcher | Files used by HTML |
| --- | ---: | ---: | ---: | ---: |
| Chromium | [321 ms](analysis/frames/profile-server-1024.json) | [470 ms](analysis/frames/profile-file-1024.json) | 6.17 MiB | 15.55 MiB |
| WebKit | [411 ms](analysis/frames/webkit/profile-server-1024.json) | [513 ms](analysis/frames/webkit/profile-file-1024.json) | 6.19 MiB | 15.55 MiB |
| Firefox | [559 ms](analysis/frames/firefox/profile-server-1024.json) | [711 ms](analysis/frames/firefox/profile-file-1024.json) | 6.17 MiB | 15.55 MiB |

All six runs submitted about 25 views per second during Play. Individual gaps reached 90 ms. No additional 3D views were submitted during the idle samples. The numbers describe these scenes and this computer. The live browser can run more slowly on other hardware or while other programs are busy.

The [rendering tests](scripts/profile.mjs) exercise the opening scene and eleven disc worlds in Play, the Viewpoints panel, and a separate 8,000-brick Build scene with the camera orbiting. Each test reads a pixel to wait for WebGL to finish. Look for `complete` in the per-world reports and `median` in the large build. A 25 Hz simulation has 40 ms per update. These rendering times exclude sound and are specific to the browser, machine and graphics driver. Add `--stages` to the large build to break down the time spent on studs, projection, sorting and drawing. Results go under `analysis/frames/`.

The following local measurements use the default renderer at 1024 × 768, with one browser running at a time. The Play column gives the range of medians across the ten disc worlds. Six previews gives the slower of the two six-camera refresh medians. Click a timing to open the local report.

| Browser | Play | Six previews | 8,000 bricks, median | 8,000 bricks, 90th percentile |
| --- | ---: | ---: | ---: | ---: |
| Chromium | [1.9–8.4 ms](analysis/frames/profile-software-1024.json) | [15.4 ms](analysis/frames/profile-monitors-1024.json) | [26.9 ms](analysis/frames/profile-stress-1024.json) | 29.4 ms |
| WebKit | [1–14 ms](analysis/frames/webkit/profile-software-1024.json) | [19 ms](analysis/frames/webkit/profile-monitors-1024.json) | [19 ms](analysis/frames/webkit/profile-stress-1024.json) | 20 ms |
| Firefox | [2–12 ms](analysis/frames/firefox/profile-software-1024.json) | [20 ms](analysis/frames/firefox/profile-monitors-1024.json) | [33 ms](analysis/frames/firefox/profile-stress-1024.json) | 34 ms |

For a larger Play test, run `npm run smoke -- --catalogue-profile --large`. This puts all 522 Toy Box entries into the world at once, with 1,637 pieces and 105 actors. The emulated Windows game stopped while loading this combined scene. These timings measure the web simulation and drawing together, including a wait for WebGL to finish. Across 80 updates at 1024 × 768, median frame times were [30.5 ms in Chromium](analysis/frames/profile-catalogue-1024.json), [35 ms in WebKit](analysis/frames/webkit/profile-catalogue-1024.json) and [41 ms in Firefox](analysis/frames/firefox/profile-catalogue-1024.json). In this unusually busy world Firefox sometimes needs more than the original 40 ms per update.

After timing, the same test checks 60 moving views against a fresh calculation. It compares the drawing order of the pieces and their children, projected polygons, final colours and both depth buffers. A flying piece can acquire a new temporary parent for each drawing. The check identifies the piece by its source node and mesh, and compares its position and orientation. The results matched at both 800 × 600 and 1024 × 768 in all three browsers.

The last four commands check the rendering optimizations. The first compares ten views of the large build against the browser images, depth buffers and drawing order recorded before the changes. The second repeats 39 views of a build with 768 extra bricks, once with the distance check for groups of studs and once checking each brick separately. It includes moving a brick out of the group, Undo, Redo and changing worlds. The [placement check](scripts/placement-check.mjs) draws all 12 worlds. It also draws each of the 522 catalogue entries in four directions. It compares the stored Build positions and centres with fresh matrix calculations. All 388 views per layout matched in Chromium, WebKit and Firefox, including detail choices, object order, both depth buffers and every pixel. The final command checks 78 edits and views per layout, with and without the stored projections of unchanged pieces. It exercises lifts, turns, transparent bricks, Undo, reordering, zoom and all four times of day.

To check memory use, run `npm run smoke -- --lifetime --large --each-world`. The [test](scripts/lifetime-check.mjs) visits all twelve scenes repeatedly on one page, opens Viewpoints in Play and returns to Build. Add `--reverse` to finish in the opening scene, where unused stud objects once kept old vehicles in memory. The test checks that studs release their parents, graphics resources settle to the same counts and the old sessions can be collected. Chromium reports JavaScript heap and buffer use separately in MiB. Other browsers can delay collection.

The opening check reads full browser screenshots. It checks RGB values against fingerprints of the original JUGGLER.EXE running at 800 × 600 and 1024 × 768 on 16-bit and 32-bit Windows desktops in BoxedWine. This includes the one-pixel movie border, nearest-neighbour stretching into 638 × 478 pixels, the margins and any of the twelve loading poses. Use `python3 scripts/opening_pixels.py --guest analysis/windows/frames` with the local reference captures to compare the bytes directly.

The [camera tests](scripts/camera-wall.mjs) run the original navigation and viewpoint programs in sequence. The browser implementation matched 1,848 steps across 16 routes in Build and Play, including 202 collisions and 28 ground corrections. After generating the native references, use `npm run smoke -- --camera-wall` to replay five routes by holding and releasing the on-screen controls. Add `--large --depth16` to repeat at 1024 × 768.

The optional native comparisons use Unicorn to run selected x86 routines with controlled inputs, memory and host calls. Recording the reference data can take a long time. With an existing reference set, only the last command is needed to replay comparisons.

```sh
python3 -m pip install unicorn==2.1.4
npm run test:export
python3 scripts/record_references.py
npm run test:native
npm run smoke -- --gamepad
```

To refresh just the controller recordings, run `python3 scripts/gamepad_checks.py`. The [recorder](scripts/gamepad_checks.py) feeds synthetic Windows joystick readings to the disc’s own joystick routine. The DLL reads the axes and buttons and writes the script variables. The [browser replay](scripts/gamepad-check.mjs) sends ordinary key events and simulates the controller through the Gamepad API. Both layouts matched 1,280 updates across four routes in Chromium, WebKit and Firefox. These include 224 changes between keyboard and controller, readings on both sides of the joystick dead zone, simultaneous buttons and 108 reads after disconnect. Physical controller mappings still depend on the device.

## What matches the original

Open the [local Windows comparison](analysis/comparison.html) to compare the CD game and the web port. Drag the divider, pick a browser or use the arrow keys to move between captures. Try [the opening world](analysis/comparison.html#800-32/build), [two cars colliding](analysis/comparison.html#800-clocksites/150), [a walk between towers](analysis/comparison.html#800-walkway/follow-105), [the street drive](analysis/comparison.html#1024-street/driver-114), [the helicopter in flight](analysis/comparison.html#1024-runway/track-136), [the cockpit](analysis/comparison.html#800-runway/right-181), [32 flashing lamps](analysis/comparison.html#1024-lamps/lamp-91), [night driving](analysis/comparison.html#1024-camera/night-first), [a moving hinge](analysis/comparison.html#800-powered/phase-180), [the truck speedometer](analysis/comparison.html#800-dash/reverse) or [an explosion](analysis/comparison.html#800-fuse/flight-217). The dashed box on controls-only checks shows the area left out of the count. Each of these 69 checks links to a separate timed run with the same buttons selected. Use the link below the picture to compare the entire scene, then use Back to return. The instruments in both runs are checked against their own Windows images.

With this disc, Chromium, WebKit and Firefox each matched 10,512 complete screens and 69 sets of Play controls, covering 6,307,453,212 RGB pixels per browser. The [Windows comparison guide](scripts/desktop-tests.md) gives the steps to repeat the checks. They cover both original layouts, true colour and RGB565. The opening films have separate frame comparisons. For the blinking Target control, the checks cover both pictures and the 100 ms timer separately. Windows and the browser can start the blink at different times.

Three mouse camera recordings cover 5,046 movement steps and 219 complete screens. The [route over the control panel](analysis/comparison.html#800-mouse-edge/restored) includes a stop at the scenery in Play and a return to Build. The comparison checks the pointer, buttons, centre, movement on six axes, camera position and heading at each step. The [two-button and Shift tests](analysis/comparison.html#800-stackshift/hover-low) add 81 screens and check the selected pieces and undo history after each gesture.

The Wizard Trainer comparison follows 250 clicks through all 106 pages. The 469 screens include 67 frames sampled during lesson movies. Follow [the first build](analysis/comparison.html#800-firstbuild/choose-model), [camera zoom](analysis/comparison.html#1024-moveclass/movie-zoom), [connecting bricks](analysis/comparison.html#800-chooseclass/demo-46), [walking](analysis/comparison.html#800-dressclass/walk-95), [advanced selection](analysis/comparison.html#1024-linkclass/all-yellow), [a blast](analysis/comparison.html#1024-linkclass/blast-78) or [sunset](analysis/comparison.html#800-roadclass/sunset-4). The browser tests use a controlled lesson clock to align these frames. They also check 636 interactive controls and play a complete movie in real time.

Try [turning a Toy Box page](analysis/comparison.html#1024-catalogue/turn), [scrolling after choosing a piece](analysis/comparison.html#800-shelf-pick/scroll), [six saved worlds](analysis/comparison.html#1024-my-box/save6) or [editing behind a question](analysis/comparison.html#800-quit-input/behind-paint). The save tests open all six cards after a restart in both layouts. The original six saves and their six re-saves each match 1,194 Windows objects and the full preview at both sizes. The scene byte comparison excludes the temporary filename, memory addresses and unused bytes after generated names.

The [Toy Box return](analysis/comparison.html#800-back-shelf/buildhand), [loose brick](analysis/comparison.html#800-hand-out/colour) and [world replacement](analysis/comparison.html#800-import-live/live) comparisons follow a choice through the Play switch. Five more save checks cover hovering before placement, pressing immediately and using Escape then Redo at three positions outside the scene. The full previews match, as do the placements and object order. Six numbers on moving vehicles vary with the simulation clock and random starting delays.

Try a [collision on the straight road](analysis/comparison.html#800-neighbour1/189), [the remote aircraft](analysis/comparison.html#800-neighbour2/204), [winding roads](analysis/comparison.html#800-neighbour3/204), [traffic on the test track](analysis/comparison.html#800-neighbour4/204), [the garage](analysis/comparison.html#800-neighbour5/204) and [the striped tower](analysis/comparison.html#800-neighbour6/204). These six Toy Box worlds account for 636 complete screens across twelve Play sessions. The [traffic test](scripts/desktop-traffic.mjs) also follows 3,494 recorded launches, bounces and stops. The order matters when a wheel, a brick and a transparent windscreen cover the same pixel. The Windows driver and browser placed 29,707 objects in the same order across 1,101 frames.

Switching back to Build [as an engine starts](analysis/comparison.html#800-neighbour1before/177), [with cargo in the air](analysis/comparison.html#800-neighbour1early/192) or [after the last landing](analysis/comparison.html#800-neighbour1return/build) also checks what the trucks leave behind. Each save matched all 1,524 Windows objects, the preview picture and 1,467,034 bytes of world data after accounting for temporary names, unused padding and session addresses. In the midair case a tumbling Destructor Brick crossed a truck side panel that the game had lowered to zero height. The [collision checks](scripts/collision_checks.py) cover 1,440 variations on that contact, with both moving objects and targets.

For [another drive after the crash](analysis/comparison.html#800-neighbour1reload/281), the Windows game and each browser loaded the same web export. All 42 screens matched, including [the reopened world](analysis/comparison.html#800-neighbour1reload/loaded) and [the second return to Build](analysis/comparison.html#800-neighbour1reload/build). The two saves each matched all 1,524 objects and the complete preview. The test also checks all 646 recorded flight segments in order.

The moving scene is checked at known simulation steps. The walking replay covers 160 complete screens, including the live monitors, camera attachment, a turn, forward and reverse steps and braking. The street drive covers 235 complete screens with live camera selection, Follow, first person, Track, acceleration, reverse, braking, and a return to Automatic control and Build. The helicopter replay checks 269 screens. It follows both rotors and the flashing lights from startup through live camera selection and the exterior views. It also checks cockpit pitch and steering changes, resuming Automatic and returning to Build. The flight deck, compass and dashboard update every 100 ms on a separate timer from the 3D view. Some replay timings, timer counts and random seeds are inferred from the Windows captures. Separate tests compare the original routines with the port on movement, collisions, animation, camera movement, audio commands, object selection and highlighting. The save checks include the original file-reading and writing scripts, the catalogue, previews and transfers to and from Windows.

Five additional runs of the opening world use the clock readings and starting random seed recorded in Windows. The browser computes the motion, collisions, sounds, lighting and camera views. The 435 complete screens cover both layouts at 16 and 32 bits, including a second blast while bricks from the first are still in flight. The recordings exercise 3,387 simulation updates. In these scenes even the sound of the moving parts matters. Changing the pitch of three samples uses the same sequence of random numbers as the next blast.

Seven more recordings cover [the live cameras](analysis/comparison.html#1024-clockmirrors/145), [driving a truck](analysis/comparison.html#800-clockdash/194), [a crash with six monitors open](analysis/comparison.html#800-sortchopper/151) and returning to Standard. They add 690 complete screens and 7,062 simulation updates. In three of the recordings, the browser also produced the same 2,635 active camera positions and 3,302 live monitor positions as Windows. In 287 of the helicopter views, we also checked the drawing order and depth flags on 21 parts. The camera positions are measured outputs. The click times and some readings of the dashboard timer are inferred.

Four further runs test the [helicopter through the windscreen](analysis/comparison.html#800-clockheli/156), [following a crash](analysis/comparison.html#800-clockflight/168), [two cars colliding](analysis/comparison.html#800-clockrotor/134) and [choosing an empty seat](analysis/comparison.html#800-clockpilot/149). They add 386 complete screens, 3,596 active camera positions, 4,704 live previews and 2,136 blank slots. The two crash tests with piece measurements compare the spinning parent, trajectory start, velocity and position for 44 pieces. Two of the observations were taken after the first bounce. The [first monitor](analysis/comparison.html#800-clockflight/132) can show Standard while the other five still show the original panel artwork. One capture with a white rectangle in place of the controls is excluded.

In the [runway recording](analysis/comparison.html#1024-lampglass/274), pressing the helicopter preview can turn its flashing beacon off or on as you board. A moving blade can intercept the click. The pilot's gauge continues to turn while the camera list covers it. All three picks, 1,731 camera positions and 134 complete screens matched Windows. One partly painted flight deck is excluded.

In the [street test](analysis/comparison.html#800-ignition3/212), clicking the driver starts the engine early. Clicking [a wheel](analysis/comparison.html#1024-ignition4/194) or the body leaves the original delay running. Three recordings span 20 trips into Play, 6,745 updates, 40,006 script clock readings and 224 complete screens. Each recording keeps the same random stream across the trips. One click during a slow switch into Play missed the viewer in Windows. The screen count excludes that trip.

Two more recordings check [steering while using the Wizard and Home](analysis/comparison.html#800-steeringclock/280) and [steering and braking on the road](analysis/comparison.html#800-steerroad/320). The browser matched all 7,104 sets of steering, throttle and pitch values, the corresponding camera positions and 381 complete screens. One shows the [first instant of selecting a driver](analysis/comparison.html#800-steerroad/224). The speedometer needle still has its original form length and the monitors have yet to disappear.

Try the [forklift at its lower limit](analysis/comparison.html#800-springs/fork-full) or [pull a catapult back just short of firing](analysis/comparison.html#1024-springs/safe-short). In one recording two shots [land on the same step](analysis/comparison.html#800-salvolo/218) and [send pieces flying](analysis/comparison.html#800-salvolo/222). In another they [fly together](analysis/comparison.html#1024-salvohi/215) and [hit separately](analysis/comparison.html#1024-salvohi/219). All three browsers matched 314 complete screens and 1,042 mouse targets across 4,058 steps. A separate run checks 54 points along the paths of six flying pieces.

The first world in **My Toy Box** is [Target](analysis/comparison.html#800-aimsave/loaded). In Play, [press the brick on the rotating launcher](analysis/comparison.html#800-bullseye/184), drag down and release. See [a direct hit](analysis/comparison.html#1024-bullseyehi/278), [the flying pieces](analysis/comparison.html#1024-bullseyehi/281) and the [return to Build](analysis/comparison.html#1024-bullseyehi/build). Across 4,206 updates the browser matched all 452 held mouse samples. A short drag can begin and move before the game first samples the spring.

Two more recordings keep the pointer inside the window between launches. See [a shot on the fourth drag](analysis/comparison.html#1024-bullseyetrack/273) and [a direct hit on the first shot](analysis/comparison.html#1024-bullseyeflight/211). The two runs cover 5,399 updates, 442 mouse targets and 311 full screens. In the second, 305 observed flight segments matched down to the original integer positions, velocities and clocks. Some pieces fly without spinning once all 50 rotating parents are in use.

In [a larger impact](analysis/comparison.html#1024-bullseyepool/211) 62 pieces fly in one update. Fifty spin and twelve travel without spinning. The game removes its final record for a resting piece on the next update. A [second run](analysis/comparison.html#1024-bullseyelanding/216) recorded the list at the start of each update. All three browsers matched all 538 records in order, including 63 stops from two shots.

To trace this in the recovered code, open [ApplyBlast](analysis/decompiled/index.html#legocad.dll/100019e0), [AppendFragment](analysis/decompiled/index.html#legocad.dll/10002310) or [UpdateFragmentSound](analysis/decompiled/index.html#legocad.dll/10001830). The last routine changes the pitch of three sounds, consuming random numbers that affect the next impact even with sound off.

This card carries one spare projectile outside the playing area. Play puts it back in the launcher stock. Saving the world before Play records 687 objects. Saving [after Play](analysis/comparison.html#1024-aimsave/shelf) records 684. [Reopening the first save](analysis/comparison.html#1024-aimsave/restored) brings back all 687 with new object numbers. The six saves and all six preview images matched the Windows captures after accounting for session data.

Two vehicles have a remote control aerial and no minifigure. Open the [car’s live views](analysis/comparison.html#800-radioroad/218), [take the controls](analysis/comparison.html#800-radioroad/244) or [drive in reverse](analysis/comparison.html#800-radioroad/281). In the [aircraft](analysis/comparison.html#1024-radioflight/241), try [holding two arrow keys](analysis/comparison.html#1024-radioflight/278) and [switching back to Automatic](analysis/comparison.html#1024-radioflight/310). These recordings cover 6,313 updates and 298 complete screens. Each excludes a screenshot of a partially painted Windows form.

Seven more sessions cover [zooming in the monitor panel](analysis/comparison.html#1024-clockfocus16/160), [panning after a crash](analysis/comparison.html#1024-focusclock1024/198), [clicking Play again at the divider](analysis/comparison.html#800-rockclock800/159) and [selecting the yellow car](analysis/comparison.html#800-cabinclock800/206) in a saved world. All 3,011 camera positions, 6,422 live previews, 718 empty slots and 415 complete screens matched. The saved-world comparison ends before a pause in the Windows viewer.

[Switching to Play](analysis/comparison.html#1024-clockdash1024/123) links the vehicles and adds shadows before the first flash of the tower lamps. A longer drive includes [leaving the spectator](analysis/comparison.html#1024-clockdash1024/156), [opening the cameras after a crash](analysis/comparison.html#1024-clockdash1024/276) and [returning to Standard](analysis/comparison.html#1024-clockdash1024/387). The browser matched 273 screens, 2,399 camera positions, 3,432 live previews and 1,512 empty slots.

Two uninterrupted trips through that saved world add 600 complete screens. Follow the [driver](analysis/comparison.html#1024-cabinmix1024/225), [pilot](analysis/comparison.html#800-cabinmix800/297) and [walker](analysis/comparison.html#800-cabinmix800/391), then [return to Standard](analysis/comparison.html#1024-cabinmix1024/470). The browser matched 9,474 camera positions and 4,820 live previews. Opening the flight deck first shows a level horizon. The hidden compass continues to read the pilot's bearing until you open Viewpoints. The [walker's compass](analysis/comparison.html#1024-cabinmix1024/397) uses its last reading until the next timer update.

Two more runs follow [the pilot](analysis/comparison.html#1024-cabintrack1024/230) and [the walking figure](analysis/comparison.html#800-cabintrack800/290) in Track. Switch to [User control](analysis/comparison.html#800-cabintrack800/307) and [back to Automatic](analysis/comparison.html#800-cabintrack800/315) without changing the lens. The 342 complete screens include [the first monitor](analysis/comparison.html#1024-cabintrack1024/261) before the other views appear and [the compass over the monitor list](analysis/comparison.html#800-cabintrack800/275) during a switch. The browser also matched all 4,932 camera positions in these sessions.

For [overlapping shortcuts](analysis/comparison.html#800-key-overlap/resume), F7 takes priority over Enter and F6. Releasing F7 while holding F6 lets turning resume. All three browsers matched the order of 34 edits, then stepped back through five turns with Undo. A second [Undo and Redo test](analysis/comparison.html#800-key-modifiers/both) covers 23 history commands, including holding Z and Y together with Ctrl. In [the Copy test](analysis/comparison.html#800-key-priority/undo-last), F8 wins over F5 and Delete wins over both F8 and Insert. Two other Windows runs stopped advancing when Copy repeated. The browser passed a separate test of 12 copies followed by 12 undos.

The [lamp test](analysis/comparison.html#800-sweep/both) checks all the parts under a held mouse button. Crossing more than one light can activate them together when you release. The large-screen run also checks [crossing a lamp twice](analysis/comparison.html#1024-sweep/through). Holding [both buttons](analysis/comparison.html#800-chords/over-first) suspends new picks. Release the right button and you can turn off another light before letting go of the left button.

On a [turntable](analysis/comparison.html#800-turn/held), the left button keeps turning the build even with the right one pressed. If you release just the left button, [the turntable stops](analysis/comparison.html#1024-turn/move-right). You can also [open a door while turning](analysis/comparison.html#800-tap/door-open). To slide the drawer, release the button within half a second of reaching it.

[Bend a palm tree](analysis/comparison.html#800-palms/first-bend) by dragging one section of its trunk. Moving across a second tree keeps control of the first one. Right-click a section to straighten it.

A [click on a Destructor Brick in a preview](analysis/comparison.html#800-monitor-hit/pressed) changes the viewpoint as soon as you press the mouse button. The charge stays intact. [Click it in the main view](analysis/comparison.html#1024-monitor-hit/direct) to set it off. These checks use the camera stored in the scene and cover quick taps and longer presses in both layouts. A separate run checks the [top-left return button](analysis/comparison.html#800-monitor-return/first), right clicks and an empty picture.

The [instrument check](scripts/instrument_checks.py) records both moving needles for 7,400 ticks of the original pilot timer. The hidden car speedometer advances by 0.5 radians per tick and the visible aircraft dial by 0.1. Each resets separately after passing 360. Switching to a car briefly reveals the last hidden reading before the driving timer updates it.

The [navigation checks](scripts/camera_overlap.py) run another control while the original camera script is still moving. The browser script matched 11,552 steps and 248 events in 432 combinations. It also matched 408 Target previews and 1,582 steps after 119 button sequences. Another 28 tests release Examine just as a previous move finishes. Run `npm run smoke -- --camera-overlap --exam-release` for the on-screen controls and `npm run smoke -- --target-hold` for long presses, pointer cancellation and loss of focus in Build and Play. The [Examine replay](analysis/comparison.html#1024-examkeys/03-clockwise-target) compares the screen, camera position and direction after each of 16 paired clicks at both sizes.

The [Mac editing tests](scripts/desktop-tests.md) repeat four Windows routes with Command in place of Ctrl and Command + Shift + Z for Redo. All three browsers matched the same 73 Windows screens for selection, movement, building instructions, Undo and Redo. These are repeat checks of screens already in the gallery.

The [Target timer check](scripts/desktop_blink.py) verified 7,698 changes of the Windows button across the gesture tests and two long stationary recordings. Median intervals were 102 and 103 ms for the original 100 ms timer. Windows briefly painted the edges of Up and Left over Target three times. The overlapping bitmap regions account for both early image fingerprints and all the pixels in a later RGB capture. Browsers present the completed button without deliberately introducing these intermediate paints.

The [button-edge checks](analysis/comparison.html#800-edges/undo-last) use clicks one pixel apart at both sizes. The active area follows the loaded image. At 800 × 600, Undo accepts a press at x = 436 but ignores x = 437, even though the VB form originally reserved 79 pixels starting at x = 365. The check includes the resulting brick, selection and Undo and Redo pictures. [Compare the larger layout](analysis/comparison.html#1024-edges/undo-edge).

The [camera console check](scripts/navigation_checks.py) runs the original Examine button routines. It compares 37 direction messages and 64 timer steps against the browser's choice of frames from the original image list. The navigation script can set the direction independently of the timer.

The [outfit check](scripts/wardrobe_checks.py) runs the original seven clothing and equipment buttons for 143 inputs, including their wrap points. It then feeds the results through the CD’s construction engine. The browser test clicks through 136 choices on a figure and 98 on a trike rider, reopens a Creator save after every click and checks the stored properties against the Windows routines. At the four corners of the world, 3,456 further changes produced the same results across 127,872 part states. These include 2,820 blocked changes that would have placed a part outside the world.

The [sound check](scripts/audio-check.mjs) compares 84 calls in 65 VB5 handlers. It checks which samples play and when a control silences other buttons. A missing interface sound on this CD stays silent. The browser uses the disc recordings, including for the Wizard.

The hidden-tab test measures the audio from both the effects mixer and the narration player. It verifies that both go silent, the clocks keep running and the previous sound setting returns. The mute check follows a walker from the first sample world as it turns its head, waits for the last greeting sample and looks forward again. It checks the Wizard’s prompts, interrupted speech and steering flag. The [driving audio replay](scripts/sound-ride-check.mjs) compares the same 8,671 DirectSound commands twice, once at normal volume and once while switching sound off and on.

Two footsteps can finish together. The [Windows viewer](analysis/decompiled/index.html#ss3dlego.exe/0040e2d0) checks finished sounds just after running the object scripts. When the [driver](analysis/decompiled/index.html#dsound.dev/10002e60) removes the newest sound it skips the next one until another check. In walking sample 32, that lets a quiet step release the earlier sound on update 131. The browser test renders both footsteps in memory and checks which one the driver releases.

The [stereo comparison](scripts/desktop-tests.md#compare-the-sound) checks 23 cues against the audio produced by the installed game. It covers the Wizard, Zoom, Home, the Build and Play switch, both ladder movements, the mug, the horn and all nine bites of pizza. The port uses the ladder’s base assembly to position its sound. The tests check the settings sent to the sound device. Playback timing and resampling can vary across devices.

While the Wizard arrives, Windows holds portrait 13 during the sound effect. Portrait 14 appears as the greeting begins. The [recording check](scripts/desktop_wizard.py) identified 327 portrait changes across both layouts, covering all 28 images. The browser tests also check that an interruption cancels the queued greeting.

At the [far wall](analysis/comparison.html#800-arena/edge), F6 skips a quarter turn that would push the brick outside and [turns it halfway around](analysis/comparison.html#800-arena/blocked-turn). Move back twice, and [a quarter turn fits](analysis/comparison.html#800-arena/turn). The Windows and browser saves matched in both layouts, including the 132 object records and the preview pictures.

Copying a road near the far wall shows why a blocked copy can still affect Undo. If [the next tile fits](analysis/comparison.html#1024-roadcopy/copy), F8 places it immediately. If [all candidate positions fail](analysis/comparison.html#800-roadcopy/copy), Creator automatically undoes the attempted copy. F4 can then restore a road beyond the visible world. The [copy test](scripts/copy-replay.mjs) checks 288 placements of all 24 catalogue entries that include a baseplate, plus 1,728 Undo and Redo commands. The [shadow test](scripts/shadow_checks.py) includes the zero-height [road preview](analysis/comparison.html#800-roadcopy/hover) case and checks 864 Build and Play views, including tilted parts casting shadows over the edges of other bricks.

The [Build boundary checks](scripts/arena_checks.py) test 522 parts and models in all four orientations against the floor and four walls. All 102,312 placements agreed with the [disc collision routines](analysis/decompiled/index.html#legocad.dll/10013390). The [160 editing scenes](scripts/manipulate.mjs) cover 37,280 command updates, 1,440 turn previews, 17,280 mouse drags and 12,700 Shift-link updates. They include plates, moving parts and groups with nearby obstacles.

[Right-drag the chain](analysis/comparison.html#800-carry/high) to lift it, [bring a truck underneath](analysis/comparison.html#1024-carry/over), then [move the chain over the roof](analysis/comparison.html#800-carry/on-top). The comparison follows the 13 separate shadows of the chain and the moving route of the truck. The two saved worlds also show what happens when a lift leaves the mouse over empty space. The viewer keeps the right-click flag on the original link.

[Select the van and helicopter together](analysis/comparison.html#800-pairride/both) to see both travel routes. The straight sections and corners follow the selection as you [drag](analysis/comparison.html#1024-pairride/drag) or [turn](analysis/comparison.html#1024-pairturn/rotate) the vehicles. Try [lifting the driver out](analysis/comparison.html#800-pairturn/free) and using [Undo](analysis/comparison.html#800-pairturn/return) to put the figure back. The [rotation test](scripts/pair-check.mjs) checks both selection orders and a second set of turns after putting the driver back. Across 96 states it matches 21,888 body bounds and stud visibility decisions, 27,532 contact rectangles and 290,112 texture indices.

In My Toy Box, choose Models. [Save the helicopter](analysis/comparison.html#800-pairmodel/one), add the van with Ctrl and [save both](analysis/comparison.html#1024-pairmodel/two). Turn them with F6 and [save the new orientation](analysis/comparison.html#800-pairmodel/three). Undo with F3, select the driver alone and [save just the figure](analysis/comparison.html#1024-pairmodel/four). The preview includes the visible routes. In both layouts all four models and the [following world](analysis/comparison.html#800-pairmodel/end) match the Windows files under the same comparison rules.

Try [saving one brick](analysis/comparison.html#800-solomodel/one), [turning it](analysis/comparison.html#1024-solomodel/rotate), [copying it](analysis/comparison.html#800-solomodel/copy) and [painting the copy](analysis/comparison.html#1024-solomodel/colour). The copied brick keeps its new Windows object name when saved by itself. Each small file contains three objects. The final [world](analysis/comparison.html#1024-solomodel/end) contains 1,200.

Try [deleting the lower brick](analysis/comparison.html#800-copytrash/deleted) and [selecting the copy](analysis/comparison.html#1024-copytrash/rest3). The original stays in the undo history, so each new copy gets a different object number. In a second run, [undo the first copy and save the world](analysis/comparison.html#800-copybranch/before), then [copy twice](analysis/comparison.html#1024-copybranch/copy3). The first action replaces the redo history. The second reuses the numbers it freed. You can see [Redo light up again after saving](analysis/comparison.html#800-copybranch/end) even though there is nothing left to redo. [Hover over the button](analysis/comparison.html#1024-copybranch/redoaim) and it turns grey. You can still click it. [Undo](analysis/comparison.html#800-copybranch/back) and [Redo](analysis/comparison.html#800-copybranch/real) still remove and replace the top brick.

[Delete the last brick you added](analysis/comparison.html#800-deleteafter/deleted) and [save again](analysis/comparison.html#1024-deleteafter/after). Turn, Copy, Trash and Steps can light up when nothing is selected. The Windows and web saves both contain the 1,194 objects of the original scene.

The [Toy Box test](scripts/carry_checks.py) runs the original highlighting routine on every placeable entry in all four orientations. The browser matched 61,913 outline segments, 22,892 source polygons and 18,184 merged shadow polygons across the 2,088 selections. See [CollectShadowFootprints](analysis/decompiled/index.html#legocad.dll/10016010) for how angled arms and chain links cast shadows.

The original construction code and the web game returned all 1,084 pieces in the same order across the opening scene, ten main worlds and Target when switching back before the first update. The tests check 454 top-level objects and 67 assembly parents, including their sizes, pivots and child placements. A short Play session also produced the same preview and scene data as Windows, including after restoring from browser storage.

These measured cases cannot establish complete parity for every interaction. Timing, physical controllers, audio output, fonts and accelerated graphics can depend on the browser and device. The full desktop checks use 16- and 32-bit colour. Separate tests cover the 8-bit and 15-bit 3D renderers. At 15 bits, 8,361,301 control pixels in 20 captures also matched the true-colour Windows images converted to RGB555. Creator.exe checks the desktop size and the number of available colours at startup. [Message 105](analysis/decompiled/index.html#strings/105) specifies a minimum of 800 × 600 and 16-bit colour. The optional 8-bit test mode uses the engine’s indexed palette for the 3D view and leaves controls in true colour. The emulator showed incorrect colours at that depth, including in saved thumbnails. Browser-specific conveniences include autosave, file pickers, additional Mac shortcuts and the **?** menu.

Use the green **OK** button to close the detonator panel before returning to Build. Some Windows tests produced Visual Basic error 11. In two [traced cases](scripts/desktop-tests.md#check-the-detonator-panel), the emulator marked a nonzero divisor as zero. Correcting this in a separate test emulator allowed the original game to complete three routes. Each browser matched all 24 sampled screens from those runs, counted separately from the main comparison. The game on the web runs independently of that emulator.
