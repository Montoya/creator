# Compare Creator with the Windows CD

The web game runs independently of these tests. The tests use your own copy of the English PC CD-ROM, a local installation made from it, and captures of the installed game running in BoxedWine. All disc files, captures, save files and guest layers stay under the ignored local directories.

## Inspect the local captures

Open [the comparison page](../analysis/comparison.html) directly from Finder. The page reads local files and works offline. Search by scene, step or recording name. Select a size or choose **Controls only** to see the cases with an excluded area. Press / to search, then use the left and right arrows outside the search field to step through the results. When the divider has focus, these arrows move it instead. Open either PNG to view it at the original resolution.

After gathering the screenshots for all three browsers, rebuild the comparison page and test the controls.

```sh
python3 scripts/desktop_gallery.py
npm run smoke -- --gallery
```

The generator checks the Windows image fingerprints and compares each browser's RGB bytes with the corresponding Windows bytes. It records the results in `analysis/comparison.json` and embeds them in `analysis/comparison.html`. The page links to the existing images under `analysis/`. Rerun the generator after replacing any images. The report shows when the last comparison ran.

[The panel links](desktop-panels.json) take each controls-only capture to a full screen from a separate timed session. Use Back to return. The generator checks that the two Windows runs use the same layout and button states. For 27 pairs every pixel outside the viewer matches. The other 42 pairs differ only within the compass needle, speed needle, pilot dial or artificial horizon. Each browser must still match its own Windows reference exactly, including the instruments. These links add no new comparisons to the total.

## Inspect the controls

Open the [offline control map](../analysis/decompiled/controls.html). It uses locally captured screenshots of the Windows game. Click a control to see the matching form descriptor, event handlers, help topic, source files and any associated world scripts. Choose **Show all bounds** to inspect overlaps. Press **/** to search, then use the up and down arrows and Enter to open a result. Escape returns to the selected control.

The [recorder](control-bounds.mjs) reads the real position of each browser control, including the final image dimensions. It checks the centre, the corners and the edge midpoints with the browser's hit test. The two arrows and the thumb of a slider appear as one control with 27 samples. The coordinates show the full control rectangle. A neighbouring button or the containing panel may cover an edge. The status indicates whether the web control was disabled at that moment. On the three instrument screens the comparison excludes the moving 3D window.

The full suites collect these measurements. To repeat only the 18 routes that populate the map, use these commands after preparing the source index and comparison captures. The last command adds a link back from the source browser.

```sh
npm run smoke -- --desktop-suite --collect-controls
npm run smoke -- --desktop-suite --collect-controls --webkit
npm run smoke -- --desktop-suite --collect-controls --firefox
python3 scripts/control_map.py
python3 scripts/source_browser.py
```

Run `npm run smoke -- --control-map` to test the local page, both screen sizes, three window widths, all 1,068 displayed controls, the search and the source links. The [generator](control_map.py) checks each source reference, the Windows image fingerprint and the corresponding browser image bytes. It also compares control measurements across the available engines.

## Check the Finder build

After building, run `npm run smoke -- --button-images` to try rapid clicks with the four main menu pictures delayed. The test uses the Finder launcher and holds the image requests until it has checked the button sizes and opened both Toy Boxes twice. The imports contain dimensions for all 727 bitmaps in the executable. The stored picture size matters here because a form rectangle and its image can differ by a pixel.

After `npm run build`, run `npm run smoke -- --production-cd`. Repeat with `--webkit` and `--firefox`. This needs the local Windows images, saves and overlays. The [test](release-reference.mjs) starts the Finder launcher on a temporary port, skips the films and dismisses the Wizard with Escape. It uses the visible buttons, mouse and keyboard in a fresh profile for each route. It checks 713 still screens across both layouts and colour depths, including the editing keys, catalogue, placing and copying bricks, opening all ten main worlds and reopening Target from My Toy Box. The desktop transfer check compares 78 exported ZIPs (54 worlds and 24 models) with the original saves, including the alternate camera and the edit after Redo. It checks the complete preview files and accounts for session values when comparing the decoded world data.

The test writes separate captures under `analysis/frames/release-*`. It reuses these Windows references, so the comparison page counts them only once. For a single screenshot, add `--only 800-32/build` to the arguments of `scripts/desktop_pixels.py`.

For a [second drive from the Windows save](release-traffic.mjs), run `npm run smoke -- --production-cd --only-traffic`. Repeat with `--offline` for the double-click edition. This needs the export from `neighbour1return`, the `neighbour1reload` recording and the `--prepare-roles` scene with its `legacyroles` recording. Open the ZIP on the shelf, save it and check the full window. Let the live game run without a controlled clock. The test compares the 190 placements after returning to Build, then imports the Windows LCA and BMP pair and checks all 1,524 object records. It also plays the scene with four reassigned figures and compares all 289 records after returning to Build. Live movement can differ in duration, so the test checks the ranges of speed, bearing, pitch and roll and checks that reverse is a Boolean. Activation flags must match exactly. The test compares all four previews byte for byte.

### Check the offline folder

Run `npm run package:offline` and extract `analysis/Creator Offline.zip` under `analysis/`. If you put the folder elsewhere, set `CREATOR_HTML` to the absolute path of the extracted folder. Each command opens the local HTML file directly. It runs with ordinary browser file permissions and the same isolated sound output as the server tests.

```sh
npm run smoke -- --production --offline --all-films
npm run smoke -- --production --offline --retina --large
npm run smoke -- --finder-edits --offline
npm run smoke -- --finder-resume --offline
npm run smoke -- --production-cd --offline
```

The [movie check](release-movies.mjs) plays each of the 22 movies from the visible list, pauses it and seeks to both ends. It identifies the film from the RGB data and frame number of all three pictures. The two large-world checks import 8,004 objects and reopen the saved work in the same profile, including across two browser restarts. The last command uses the same desktop reference images and exports as the server build, with independent captures under `analysis/frames/html-*`.

## Check a change

Run the commands from the project root after importing the disc. This workspace already has the reference files. The default browser is Chrome. The other two commands require the matching Playwright browsers. Use `--executable=/path/to/browser` to select a local installation.

```sh
npm run smoke -- --desktop-suite --guest
npm run smoke -- --desktop-suite --guest --webkit
npm run smoke -- --desktop-suite --guest --firefox
```

Each command starts isolated web sessions, compares the captures, then checks the files written by the game. The full run can take over half an hour, depending on the machine. For a quick recheck of the most recent images and files, append `--verify-only`. Omit `--guest` to check just the image fingerprints. Capturing new browser frames still needs the sample files in `analysis/windows/saves`. After an interruption, resume at an exact entry in the capture list, for example `npm run smoke -- --desktop-suite --guest --firefox --resume='--desktop-web --depth15'`. The final comparisons still check the whole set.

- For a Mac keyboard, run `npm run smoke -- --desktop-suite --mac-edits --guest`. Repeat with `--webkit` and `--firefox`. These four routes use Command for multiple selection, climbing, diagonal moves and Undo, and Command + Shift + Z for Redo. They save into a separate `mac/` directory under each browser's frames. The 73 complete Windows screens are the same references as the PC keyboard tests. Add `--verify-only` to repeat the comparison with existing captures.
- [The capture list](desktop-suite.mjs) has the flags for individual tests. For example, `npm run smoke -- --desktop-shortcuts` replays the truck editing sequence with function keys, Tab and Escape.
- `--desktop-load-stack --desktop-instruction-keys --stored-eye` replays `stepskeys`. Controller 913 uses markers 17 and 18 for the form arrows. Step Movement 941 still reads marker 11 in mode 3. Moving both bricks with one hidden tests the selection, the reveal order and the positions restored on leaving Instructions. The `--large --depth16` test uses `stepslift3` and holds the form buttons through a timer tick. The viewer paused for 19 s and 20 s in `stepslift`. In `stepslift2` the short press did not hide the top brick. The browser samples a short click at least once. Both complete Windows movement traces have ten MoveBy calls in five groups and seven history commands after leaving Instructions.
- `--desktop-load-stack --desktop-key-motion --stored-eye` replays the first part of `keymotion`. Script 941 used its 250 ms wait after the first move. Script 911 turned the selection just before the third move. The comparison includes all eight moves, the turn and six history commands. The guest also exercised 14 more history commands with no further moves. The clock check verifies both sequences.
- `--desktop-load-stack --desktop-key-paint` follows two lifts in `keypaint`. The first lift spans the third of five F7 colour changes. The second lift spans a Tab press on the frame with the second of its five movement calls. In both recordings, `desktop_shortcuts.py` identifies the step clock using the spacing of the two clock reads at bytes 1312 and 1318 in Step Movement.
- `--desktop-load-stack --desktop-key-change --stored-eye` replays `keychange`. Two opposite arrows overlap during the first 250 ms of a move. The same keys in the same press order give different results depending on which is released first. Two longer holds create separate undo groups for the second direction. Check the nine MoveBy calls and the 14 history commands with the script below.
- [The shortcut check](desktop_shortcuts.py) identifies the second clock call in each edit script by instruction spacing, including two calls that return the same millisecond. `--desktop-load-stack --desktop-overlap --stored-eye` holds Turn and Colour in both orders. `--desktop-load-stack --desktop-modifiers` changes the order of Ctrl, Z and Y. The browser synchronizes releases to the number of completed edits and verifies the operation order and resulting screens.
- `--desktop-load-stack --copy-priority` and its `--large --depth16 --stored-eye` variant replay `keypriority4` and `keypriority2`. F8 wins over F5. Delete wins over Insert and F8. In two other runs (`keypriority` and `keypriority3`), Windows stopped responding when Copy repeated. The browser-only stress test `--desktop-load-stack --copy-stack` holds F8 for 12 copies and F3 for 12 undos, then checks the order and identity of the remaining pieces and the selection. Repeat with `--large --depth16`.
- `--desktop-catalogue --version --stored-eye` and `--desktop-catalogue --version --large --depth16` cover `mediainfo` and `mediainfo1024`. Shift plus the right button on either category arrow opens the hidden LEGO Media panel. Clicking one of its three text labels closes it. Both captures show the version and date from the disc. The smaller panel retains the parent frame's original dimensions.
- `--desktop-load-stack --desktop-advanced` follows the five extra selection buttons through Steps, Play and Settings in `chooseplay`. Repeat with `--large --depth16 --stored-eye` for `chooseplay1024`. An earlier run (`advreturn`) had a white viewer after returning from Settings.
- `--desktop-catalogue --right-menu`, `--desktop-catalogue --middle-menu --large --depth16` and `--desktop-load-stack --desktop-right-edits` exercise menus, shelf navigation and editing with secondary buttons. `--desktop-prompt --extra-buttons` checks cancelled releases, the exit dialog and replacing a world. The references use the first four shots of `auxhold` before a missed selection and the longer presses in `auxdialog`. The right-button menu comparison ends at Settings, before the guest displayed a blank viewer.
- [The edge replay](desktop-edges.mjs) uses `--desktop-control-edges` and `--desktop-control-edges --large --depth16`. Each run exercises adjacent pixels on the Toy Box, Choose, Undo and Redo. The 36 complete images are from `edgecontrols800` and `edgecontrols1024`.
- `--desktop-load-stack --desktop-target-keys --check-orbits` compares 16 eye positions and distances with the [recorded script variables](desktop-time-log.mjs) in `targetreopen`. The file import can move the active script's local storage. The recorder finds its new position after the Toy Box closes.
- `--desktop-navigation --repeat-target` and `--desktop-load-stack --desktop-target-keys` check repeated clicks, Escape, moving, editing and history while waiting for a camera target. In `retarget` the view begins its first orbit between frames. The replay uses the measured interval. In `targetkeys`, the keyboard movement script still runs with marker 6 set. Turn, Colour, Copy and Trash do nothing until the wait ends.
- [The reference list](desktop-frames.json) maps each browser screenshot to its Windows capture and RGB fingerprint. The first two numbers in a profile such as `1024-16` indicate width and colour depth. The browser images are under `analysis/frames`, with subfolders for WebKit and Firefox. The Windows images are under `analysis/windows/frames`.
- [The image comparison](desktop_pixels.py) reads the RGB bytes of every pixel, including the edges of the 3D window. The `controls_only` function lists the Play screens where the test omits the moving 3D scene. The report counts complete frames and control panels separately. Moving content has separate tests at specific simulation steps in `npm run test:native`. The opening sequence has its own [frame check](opening_pixels.py).
- [The RGB555 check](desktop_rgb555.py) compares 20 sets of controls with the 32-bit Windows captures converted to 15-bit colour. It checks the viewer bounds, skips the interior of that rectangle for the comparison and checks the full screenshot for values outside RGB555. This is a conversion test, separate from the complete Windows screen counts. To repeat it alone, run `npm run smoke -- --desktop-web --depth15` and the same command with `--large`, then `python3 scripts/desktop_rgb555.py`. For the 3D pixels, `npm run smoke -- --display --depth15` and `npm run smoke -- --display --depth8` compare with the original renderer. Repeat these commands with `--large` to check the second layout. In 8-bit mode the emulator displayed the wrong palette even in screenshots saved by the Windows game. The web version uses the renderer's logical palette.
- [The navigation replay](desktop-ball.mjs) moves the red ball with each mouse button, tilts the lever and presses Home after each move. It checks 38 full screens per layout, including 15 angles during a continuous turn. Add `--measure-ball` to find the corresponding script steps in a new Windows recording. Home uses the last sample before one second in script 936. For two slow frames the replay advances the clock to one second after lowering the camera in the small layout, or to 990 ms after moving forward in the large layout.
- [The opening Play replay](desktop-start.mjs) checks the 800 and 1024 screens in true colour and RGB565 before opening Viewpoints. The dish angle, rotating lamps and starting car positions constrain the step count, period and random stream. The values in the test are one way to produce those frames. Add `--desktop-start --period=40 --seed=64` to a smoke run to measure nearby frames in a recording.
- [The Wizard replay](desktop-wand.mjs) starts help for Zoom and interrupts the voice with a click on Zoom, the Wizard or the Play switch. It checks which click the VB5 handler consumes. The first small-screen Zoom advances one millisecond between the two clock reads in the same script step. It then enters Play and checks six consecutive full screens at 800 and seven at 1024, including the moving lamps, dish, shadows and the start of the first drive at 800. The elapsed intervals and random seed are test inputs inferred from the images. The guest logs WinHelp calls but does not display their pop-ups. `--help-controls` separately checks the topic and recording numbers in the browser.
- [The Target replay](desktop-targets.mjs) uses `--desktop-target-buttons`, `--desktop-target-edge` and `--desktop-target-edge --large --depth16`. Add `--check-eyes` to compare the eye and yaw after the run. The browser receives 150 pointer actions and 1,041 time readings. The camera script can read the clock more than once in a frame. A millisecond between two calls changes the first zoom step.
- Run `python3 scripts/desktop_targets.py --frames analysis/frames` to [check the clock data](desktop_targets.py) and all 114 settled captures, including repeated images. Substitute `analysis/frames/webkit` or `analysis/frames/firefox` for the other browsers. After a new recording, use `--write` to export the measured intervals. During a long pick or after panning away from Target, the comparison allows either of the two frames that the browser actually displays 100 ms apart. It compares the entire image. This checks both pictures and the timer in the browser independently of the phase when Windows took the screenshot. The gallery includes one example of each observed phase at each stop.
- [Overlapping commands](camera-overlap.mjs) use `--camera-overlap --exam-release` to release the button during the last 20 or 72 ms of another move. `--target-hold` checks the pick through arrival, release, cancellation and blur. `--outside-target` checks 80 samples of the steady light while a pick is pending and after a pick. Repeat each with `--large --depth16` for the large layout.
- [Viewpoints while targeting](camera-overlap.mjs) uses `--target-views --check-orbits`. For the 800-pixel recording, add `--stored-eye`. For the 1024-pixel recording, add `--large --depth16`. Repeat with `--driver-path` and reverse the choice of `--stored-eye`. These flags select the two original Home positions. After returning to Standard from the list, a spectator or a driver, compare the actual eye, range and preview centre. The last trip switches directly to Build and checks the next ground pick.
- The [Target lamp check](desktop_blink.py) reads the Windows button at display refresh. Run `python3 scripts/desktop_blink.py` to check 14 gesture sequences at each size, seven trips outside the viewer, a repeat with camera measurements in both layouts and two stationary tests. It verifies 7,698 changes. It also identified three intermediate paints. The left and upper arrows overlap the previous Target picture. The test derives those regions from `frmViz` and the original bitmaps. The early recordings' two fingerprints matched, and a later raw crop matched in every RGB byte. Each intermediate paint ended within one 40 ms viewer step. Unknown pictures fail the comparison.
- The first large run with 200 ms clicks (`targetpress1024r`) stopped updating the viewer for eight seconds after a scenery pick, so its next Home click overlapped the last Target test. `targetpress1024s` keeps the same presses with an extra 12 seconds of idle time before Home.
- For the final camera positions, `--target-panel --check-orbits` reads the same seven trips in `targetsettle800`. The [recorder](desktop-check.mjs) waits for a few real viewer updates between gestures when all buttons are released. It logs each delay in `ready.json`. The [time reader](desktop_targets.py) extracts only the elapsed times at the original script’s Target and Home clock calls. On the sixth pick at 800, the second pass arrived 7,227 ms late. The original camera had no intermediate step and stayed at the old eye. The browser reproduces this with the measured clock. Without `--check-orbits`, the test uses the regular 40 ms clock. Neither replay sets the camera from measured coordinates. Use `--large --depth16` for `targetsettle1024`. Its recorder located the clock during the first pick. That pick uses the regular clock and the other 13 use 539 clock readings. The small version uses all 637 readings. The test checks 21 cameras or previews per layout, including the first pick in both.
- [The Examine replay](desktop-examine.mjs) uses `--desktop-exam-keys --check-eyes` and its `--large --depth16` variant. It sends 16 pairs of clicks without resetting the view. The second button arrives 260 ms into the turn. The comparison covers the screen, eye and yaw at each stop. The first large recording (`examkeys1024`) paused across the third turn and missed the button. The repeat (`examkeys1024r`) registered all 16 turns. The `navigation` timing option also logs object 936's orbit centre, distance and angles.
- [The camera tests](desktop-web.mjs) cover zoom, pan, targeting the truck, house and grass, Examine and Home in both layouts. A window in the background changes by 14 pixels between repeats of the same orbit in Windows. The test compares the regular 40 ms steps with `orbittimes/111` and a first interval of 20 ms followed by 40 ms steps with `targetcheck/087`. The second timing is a test input. Windows does not record the time of each displayed frame in these images.
- The [action control test](desktop-action.mjs) uses the same four parts, pointer positions and slider drags as the Windows recording. [The timing helper](desktop-guides.mjs) waits for the original Action lamp cycle and samples the moving arrow at a measured time in the hinge script. Add `--guide-motion` to `--desktop-action` to compare the projected scene at 720 points in each cycle. The screen check always compares the final displayed RGB bytes.
- `--desktop-action --inspect-only` checks the difference between loading a world and looking at a hinge. Opening the form consumes a property flag in the Windows save. The full action and minifigure tests also reload browser storage and export again. `--stored-eye` starts at the eye saved on the disc, one world unit behind the calculated Home position.
- [The action brick replay](desktop-props.mjs) uses the same ladder, mug, horn, two lamps and pizza at both resolutions. It checks four positions between the ladder stops, the 500 ms click limit, a partially emptied mug, the nine slices and the sound triggers. For a new recording, `--desktop-props --measure-props` or `--desktop-props --measure-mug` can identify how far the part has moved in a screenshot. The normal replay advances the game clock to that point.
- [The joint replay](desktop-joints.mjs) drags three turntables. One stops at 3 degrees against a brick. One keeps its 74 degree turn through Build and back to Play. The last reaches 305 degrees and resets. The replay also opens a door and pulls out a drawer. [The input list](desktop-joints.json) gives the coordinates for each display size. The same drag travels the same number of pixels on either display.
- [The held mouse replay](desktop-sweep.mjs) uses six steady lamps. Start on a lamp or on empty ground, move across two lamps or revisit one, then release. Each covered lamp waits for the release before changing. Right drags leave all six alone. Run `--desktop-sweep` or add `--large --depth16`. With `--check-picks` the comparison also checks which low-detail models were picked during each of the first four presses. Windows checks the button each viewer frame (0047EDE0). The CFG action 46000032 uses trigger 0. A right press uses 4600011D and trigger 13. [The matching test](desktop-picks.mjs) uses the handle of the drawn object even if its higher-detail sibling owns the script.
- Run `--desktop-sweep --chords` or add `--large --depth16 --stored-eye` to press both mouse buttons, release each first in turn and cross more lamps. The original viewer suppresses new picks with both buttons down. The previously selected lamps wait for both to lift.
- On the same scene as the joints check, `--desktop-sweep --turn` tests the Master Controller's separate left-button check. Offsets 08198 and 08664 in script 913 test bit 0, so you can start turning a table while pressing both buttons. Lifting the left button stops turning even with the other button down. Add `--large --depth16` for the second test.
- `--desktop-sweep --drawer-tap --stored-eye` and `--desktop-sweep --drawer-tap --large --depth16` test rotation over a door and a drawer. The first mechanism opens after mouse release. Script 107 changes the drawer only if fewer than 500 ms pass from its first hit to release. Each sequence includes a short drag across the drawer after holding the button on the floor for several seconds.
- `--desktop-sweep --palms` and `--desktop-sweep --palms --large --depth16 --stored-eye` check a drag across two palm trees. Script 113 sets marker 60 before rotating a trunk section. This marker is shared by all palm trees. Movement pauses while both buttons are down. A right click straightens the chosen section.
- [The lamp replay](desktop-lamps.mjs) uses all eight lamp designs with four flash rates and a beam turning once every 12 seconds. The guest spent over 20 seconds in Build before starting Play. SS3DLEGO 004290c2 starts the script clock at 1,000 ms on first use. The viewer keeps that clock across mode changes. All 32 lights have already passed their initial delay on the first Play step. The beam provides a separate check on the time since the switch. The native function tests that initialise 004fc5b0 to zero still use a zero time origin.
- [The powered hinge replay](desktop-powered.mjs) checks 68 consecutive moving screens in each layout. It uses a turntable carrying two bricks, two levers, a hinged plate, a rotor and a radar dish on a four-second cycle. SCL 1144 reads the clock separately on each part. [The replay inputs](desktop-powered.json) are elapsed milliseconds and relative clock offsets in script order. These times are inferred from the motion. Add `--measure-powered` to examine the possible intervals for each part in a recording. Four samples include one-millisecond adjustments between clock reads. These comparisons check the calculated motion and rendering at the specified times. They cannot establish how long a different machine takes to start each part.
- [The monitor input replay](desktop-monitor-hit.mjs) holds the mouse over a Destructor Brick in the Standard preview, taps it and then clicks it in the main view. In both layouts the console changes while the button is down. SCL 2377 reads the previous console until 1125 runs. Only the direct click starts the explosion. These 16 full screens use the saved camera position. Another ten screens in `glasskeys` check the top-left return icon, an empty feed and a right click using the calculated Home position.
- [The fuse replay](desktop-fuse.mjs) checks the green ten-second timer, the random red fuse and the blue plunger. The red fuse uses seeds 208 and 24 to put it in the same waiting or spent state as the corresponding recording. Windows raised VB error 11 in some uses of this panel, even with a single untouched brick. The replay compares screens before the guest error, then checks the remaining web controls and the number of bricks in Build. The `--desktop-charges` tests also wait for the final fragment to leave the scene after firing via the controls or directly clicking a charge. They compare the complete scene as well as the spent control.
- The same replay checks seven consecutive screens of the green explosion in each layout. [The clock data](desktop-fuse.json) gives update number and elapsed milliseconds since launch. The extra rows marked `impact` are intermediate clock samples. The inputs were inferred from the recordings. `--measure-fuse` searches the first arc and `--measure-impacts` tests neighbouring bounce times. In the comparison itself, the browser advances Play continuously through launch, flight, rebounds and return. No positions, angular rates or colours come from the Windows captures.
- [The spring replay](desktop-springs.mjs) checks identical copies and quarter turns of the forklift and catapult. [The recorded coordinates](desktop-springs.json) exercise two different moving parts, the travel limits and both sides of the launch threshold. It compares the empty carrier during flight and the two final outcomes after impact. With seed 8, a 40 ms step reproduces two surviving catapults. A 52 ms step breaks the right one, as in the 1024 capture. The intervals are replay inputs. They do not change the normal 25 Hz game clock.
- Two clock replays use the same world. In `salvolo` both shots land on update 692. In `salvohi` they launch on updates 606 and 663, then land on updates 667 and 685. [The clock converter](desktop_times.py) locates the start of Play using offsets 258 and 670 in object 1026. It follows two copies each of the catapult and projectile scripts (100 and 042). [The mouse check](desktop-picks.mjs) compares every target under a held button, including an empty hit. The large replay also uses `salvoaim.json` and `frames/salvoaim/timing.json` from the Windows folder. It checks eight points on and around a thin edge. The first press, held button and cursor can each select a different surface there.
- [The repeated shelf check](desktop-swaps.mjs) uses the `patient800` and `patient1024` runs. Save the opening world and load it again. Load Target, then go back to the two copies of the opening world, saving a card at every step. The test compares 14 screens and five pairs of files per layout, including the previews. Run `--production-cd --only-swaps` to check just these controls and exports in the Finder build.
- [The Target card](desktop-bullseye.mjs) opens in My Toy Box. The two `aimsave` sessions check 42 screens, three world saves per size and the six preview files. Use `--production-cd --only-target` to run this route directly from the Finder build. The check after Play accounts for the three objects in the extra round returned to 975. After reopening the first copy, the browser also checks that both rounds are available and keep their own IDs.
- The `bullseye` and `bullseyehi` recordings use the original world with the turntable, hinge and launcher still linked. They check 4,206 camera positions, 9,331 script clock readings, 452 held pointer samples, 354 complete Play images and both returns to Build. At 1024 × 768 the third shot hits the target. The original projectile takes its position in the CAD selection among the bricks. This determines the spin and velocity of each fragment. The last projectile reaches ground level on its launch clock reading. LEGOCAD 100023C0 can already bounce it there.
- The first large-screen pointer gesture spans a long pause in the Windows viewer. The timing log records seven effective presses and five launches. Repeated screenshots of the same stopped viewer tick count once. Tick 1539 receives both a press and a move. The press identifies the struck part, and Mouse3D reads the new position at the next spring update. Both launcher runs omit the half-painted transition into Play. Compare the complete Build windows again after both the controls and the 3D buffer have returned.
- In [bullseyetrack](../analysis/comparison.html#1024-bullseyetrack/273) the pointer stays in the viewer for six drags. Four launches result. The replay compares 2,340 positions of the camera, 5,012 script clock readings, 226 mouse targets, eight arcs of the recovered projectile and 150 screens.
- [Bullseyeflight](../analysis/comparison.html#1024-bullseyeflight/211) uses five pulls of 25 pixels at 1024 × 768. The browser matches 3,059 steps, 6,730 script clock readings, 216 mouse targets, 305 distinct flight segments of 45 objects and 161 complete windows. CFG can pick before the game scripts sample the button and the pointer. The first two releases and the last downward move arrive between these samples. The replay marks those three events with `after-pick`.
- [Bullseyepool](../analysis/comparison.html#1024-bullseyepool/211) captures 62 simultaneous trajectories on the first hit. The test checks the exact launch order of 50 spinning pieces and the remaining twelve. It matches 122 full screens, 214 mouse targets, 2,081 steps and 4,507 script clock readings. The interval observer saw all 482 moving segments and 48 of the 64 final zero-velocity records. The remaining sixteen disappear between samples.
- [Bullseyelanding](../analysis/comparison.html#1024-bullseyelanding/216) samples the table at the start of each viewer update. The first impact releases another 62 pieces. The comparison requires all 538 records from the two shots in order, including 63 stops. It checks 81 full screens, 86 mouse samples, 1,592 camera positions and 3,398 script clock readings. To write the browser records as a local JSON file, add `--flight-audit`.
- [AppendFragment](../analysis/decompiled/index.html#legocad.dll/10002310) grows a list of 32-byte records by 20 at a time. The observer finds the table again after it moves. [ApplyBlast](../analysis/decompiled/index.html#legocad.dll/100019e0) writes the piece number twice if the 50 spinning parents are all in use. The runner compares both numbers, launch time and all three components of position and velocity. The observation log stays outside the game.
- [The observer](desktop-time-log.mjs) records fragment positions and the active shot list in `crosslo`. The extra recording work slows the first launch in the emulator. Replay its own clock readings with `--check-fragments` to check 54 states of six fragments over 1,973 updates. This diagnostic contributes no screenshots to the totals. All four input plans are generated by `flight_plans` in [desktop_files.py](desktop_files.py) after preparing the spring world.
- [The prompt replay](desktop-prompt.mjs) checks the exit and world replacement warnings after editing. It verifies that cancelling leaves the selection intact. The `--saved` variant checks the delete prompts with private copies of a saved world and model. The `--lessons` variant checks the Wizard Trainer contents, rollover text, minifigure lesson and animated pointer. The trainer keeps its original 480 × 353 dimensions in both layouts.
- [The six interactive lesson runs](desktop-lessons.mjs) replay every page of Wizard Trainer with 250 mouse presses, including right clicks. The 469 complete screens include 67 samples during AVI playback. [The input list](desktop-lessons.json) gives the lesson time in milliseconds, screenshot label or target, and stage coordinates for a click. A fifth value can name the mouse button or select a movie time in milliseconds. A row with just the time waits for the previous page to advance. The browser sets the lesson and movie clocks independently and checks the actual hit target and animation positions. The Windows captures use real time. The selected times and frame numbers align observed states and do not compare wall-clock speed.
- Run `--desktop-lesson=firstbuild`, `--desktop-lesson=chooseclass`, `--desktop-lesson=dressclass` or `--desktop-lesson=roadclass` for 800 × 600 in true colour. Use `--desktop-lesson=moveclass --large --depth16` and `--desktop-lesson=linkclass --large --depth16` for 1024 × 768 in RGB565. The [scene reader](trainer.py) parses the property and object streams in creator.dbd. The [offline index](../analysis/decompiled/index.html#lessons/Contents) has their addresses. Action 189 plays a movie on a click. Type 8 starts one at a scheduled time. The scheduled movie can remain on its last frame after the lesson resumes. `--trainer` additionally visits 636 interactive controls, including the mouse-over step in build_template. It checks the timing of the Home movie with live sound and leaving while playback is still active.
- Run `--desktop-prompt --noweb` for the WWW button. The guest uses an unavailable browser command in its temporary registry. The web test intercepts navigation locally and verifies that the tab has no opener or referrer. No external website receives requests. Add `--background` to exercise the Toy Box, Zoom, the Play rocker and Escape while the warning is open. The reloaded form has one button and a 260 × 208 client area. The extra comparison checks that exact window in both layouts, separately from the moving Play background. Without `--noweb`, the background test checks direct editing under the exit question.
- [The Toy Box replay](desktop-shelf.mjs) uses the [same clicks](desktop-shelf.json) in the browser and the guest. Both category arrows toggle the bank of four icons. The round trip through Kits also reproduces the original discrepancy between the displayed icon and the selected item after reopening. The left arrows change the icon bank, while selecting a category restarts its shelf. `--shelf-pick` checks the narrow picture border and the independent yellow highlight. Scrolling hides the highlight but keeps the pending import.
- Add `--return-shelf` to alternate between both Toy Boxes, Steps, Play and Build. A single random stream spans all three Play sessions. `--hand-pass` and `--hand-world` move into the 3D window during Play with a pending brick or world. `--hand-tools`, `--hand-focus` and `--hand-keys --stored-eye` check focus, editing and shortcuts before and after choosing a thumbnail. Some Windows sessions stopped responding after importing or dismissing prompts. The comparisons use only responsive parts of those recordings.
- `--hand-move --stored-eye`, `--hand-click` and `--hand-out` pick up the same yellow 2 × 3 brick. The first two place it at different positions. The third turns and paints it, leaves the viewport, then uses Escape and Redo. The additional `--hand-left` and `--hand-below` checks repeat the cancellation at two different edges without painting or turning. The last Mouse3D sample projects beyond the view. In the recording the corner ended up at (1992840, 3328, 2014520) in world units. `node scripts/desktop-transfer.mjs --hand` checks the five complete BMPs and the decoded order, properties and geometry of 1,198 objects per world. It resolves temporary handles and reports the six changing script values from two rotors, a pilot and two drivers separately.
- `--desktop-prompt --import-live` and `--import-paint` switch to Play with a replacement question open. The old world survives OK in Play. `--import-swap` picks a different picture behind the first question. Windows loads the newer filename while showing a second question. Both saves in the guest contain the third card’s 29 pieces.
- `--desktop-catalogue --own-scroll --stored-eye` creates six saves, scrolls, changes category, reopens the panel, reloads the browser and exports all six worlds. Repeat with `--large --depth16` and replace `--own-scroll` with `--own-delete` for the additional large-layout deletion test. After the original `ownscroll` and `ownscrollhd` Windows recordings, run `python3 scripts/desktop_files.py reload-six` and capture `--desktop=sixread800` and `--desktop=sixread1024`. These second visits start from the six files in each Windows shelf and save another six in a fresh session. `node scripts/desktop-transfer.mjs --own-scroll` checks all 24 exports, including the distance flags written before each thumbnail was drawn. Use `CREATOR_SNAP_DIR=analysis/frames/webkit` or `CREATOR_SNAP_DIR=analysis/frames/firefox` for the other two engines.
- `--desktop-navigation --large --depth16 --step-batch=5` advances up to five viewer steps between paints after the mouse is released. The `--extra` option in [the pixel comparison](desktop_pixels.py) checks the same twelve navigation frames at this slower display rate and the two reloaded website warnings. These extra comparisons stay outside the full-screen totals.
- [The file comparison](desktop-transfer.mjs) checks the pairs of LCA worlds and indexed BMP previews. For opening, edited truck, post-Play and reopened saves, it also compares the unwrapped VRT files, including script bytes, detail references and editor metadata. It ignores the generated temporary filename number, two memory addresses per object and unused bytes after the NUL terminator in generated parent names. The combined model test also compares positions, colours, hierarchy and detail links independently of IDs assigned during a session.
- The `--desktop-return` test sets the original script generator to seed 1323528 and runs 80 steps. That puts the first driver into the same state as the short Windows run. It checks the entire Build screen and both exported files again after a browser reload. The separate native `return_checks.py` recording compares grouping in every supplied world without advancing the simulation.
- [The return camera replay](desktop-dash.mjs) checks where Build leaves you after looking through a camera. `--desktop-ride --fixed` zooms before boarding and checks eleven screens including First person and Track. `--desktop-ride --target` uses Target on a walking figure before boarding the car. It compares the two complete Build views after leaving Follow and First person. Seed 7688 and the replay intervals put the figure at the position seen in the Windows image. Ordinary play uses a fresh seed.
- [The moving pointer check](play-target-check.mjs) compares the six integer outputs of StrucDim with the construction DLL while actors are moving. At the same simulation steps it runs Mouse3D with several camera angles and compares the object, face and three coordinates, including cases where the active object is excluded. These are independent of desktop timing. Run `python3 scripts/target_checks.py --play` to regenerate the two compressed files or `node scripts/play-target-check.mjs` to replay them.
- `--desktop-camera` opens a stationary scene made from the disc's camera, bricks and trees. The tests switch among Follow, First person and Track and back through the monitor list. [The lighting check](desktop-motion.mjs) samples 21 intermediate dawn and dusk frames. It distinguishes the first and second 40 ms steps at a given palette level because the solid faces can still use the preceding colours.
- [The camera control replay](desktop-lens.mjs) checks 28 complete screens per layout. It uses the same stationary camera and [the same mouse movements](desktop-lens.json) in Follow, First person and Track. The replay draws the intermediate views on the way to each limit. This matters when trees enter a different detail band during a drag. The Windows viewer sometimes pauses after switching views even though the red ball still responds. The reference runs wait an extra 36 seconds before the first turn at 800 and before lowering the camera at 1024.
- `--desktop-tower` uses the rotating camera in world 5. The guest's initial random state is unknown. Seeds 64 and 72 reproduce the two sets of flashes. The first 40 steps use a 50 ms interval, followed by 40 ms intervals. The turntable, beacon, flags and lamps then match the Windows captures at the recorded steps. [The native trace](tower_checks.py) also checks both monitor poses, 185 attached viewpoint updates and the mount over 272 steps.
- [The parked car test](desktop-wheel.mjs) compares the complete dashboard and scene, including the shadows in the live pictures. The [recording](desktop-wheel.json) switches between three cameras, enables User control, presses Space and returns through night and daylight to Build. The saved yellow car's maximum speed of 0.05 keeps the displacement below one game unit in a normal 40 ms update. This keeps the camera position fixed across different random engine start times. The motion tests retain the regular speed.
- The [ignition test](desktop-ignition.mjs) uses the street save with `--desktop-ignition=ignition1`, `--desktop-ignition=ignition3` and `--desktop-ignition=ignition4 --large --depth16`. Add `--check-picks` to check every hit in the Windows logs. Script 060 at 02610 tests the subtree of the minifigure. Presses on the chassis, engine and wheels leave the ignition delay intact. The tests also include waiting without a click.
  - Run `python3 scripts/desktop_ignition.py ignition3` to regenerate that recording's clock data. The positions and random values come from the browser simulation. A single seed covers each sequence, including the repeat trips through Build. A measured press contains two step numbers and the requested pixel. The handle is checked separately. The first press in ignition1 arrived before the guest was ready. Its clock interval is preserved, but it contributes no clicks or images. A slower capture, ignition2, missed key presses during several pauses and is excluded.
  - To measure pictures for a fresh run, add `--measure` to the Python command and `--measure-ignition` to the browser test. The final number in each picture triple is the count of differing 3D pixels. Select the frames with zero differences, keep just the image and step numbers in each row, then pass the list of lists to Python with `--pictures`. The final check uses the entire screen, including the controls.
- [The street replay](desktop-street.mjs) imports the same car and roadside markers in both games, then sends [clicks and held keys](desktop-street.json). Each complete screen includes the wheels, shadows, instruments and camera view. The replay switches between the live thumbnails, Follow, first person and Track. It holds Up, Space, Down and Space in User control and then returns to Automatic and Build. Use `--desktop-street` or `--desktop-street --large --depth16 --stored-eye`. Add `--street-trace` for the simulated positions and speeds. The larger recording started at the saved VRT viewpoint.
  - [Replay timings](desktop-street-ticks.json) give elapsed time, an optional image name and optional frame duration. Times are in milliseconds. A missing duration uses the normal 40 ms. The recordings did not include the guest's internal clock. The test uses seed 64 and a sequence of intervals inferred from the visible motion, including a few slower updates on the guest. This matters when the monitor script reads a position before the car moves, and when rounding wheel angles or movement. Each step runs the scripts. The replay does not supply poses or camera transforms.
- [The helicopter replay](desktop-runway.mjs) loads the opening world's helicopter over a line of plates. It checks both original screen sizes from engine startup through the live monitors, Follow, first person and Track. The pilot switches to User control, pitches up and down, turns, releases the steering, holds Space in the air and returns to Automatic control. The replay switches to an exterior view before returning to Build. Use `--desktop-runway` or `--desktop-runway --large --depth16`. Add `--runway-trace` to print positions, attitudes and speeds.
  - [The flight timings](desktop-runway-ticks.json) use the same format as the car. A fourth value counts delivered timer events on the Windows flight deck, inferred from the animated needle. A fifth value of `panel` means the timer ran between two paints of the 3D view. In those cases the artificial horizon can show a newer attitude. Other frames can show an earlier reading. [The shared replay](desktop-drive.mjs) advances the scripts and draws the instruments on their separate schedules.
  - The two replays use seeds 141351944 and 3422821968. SCL 878 uses the ignition delay and pitch to set the rotor period. SCL 1144 then reads the viewer clock independently for each rotor. The replay accounts for 168 and 167 ms between the initial readings. The optional sixth field gives the interval between reads on a later frame, in milliseconds. These times and seeds are inferred from the captures. The test supplies no blade angles, vehicle positions, camera coordinates or lamp colours.
  - The comparison includes 134 full captures at 800 and 135 at 1024. Both contain the opening and final build. Frame 109 at 800 shows the Windows form halfway through repainting, with a white rectangle where the instruments should be. The replay advances past it without counting a screen. The two live feeds use different points in the update loop. The pilot moves after the monitor script records the position of the pilot's head.
- [The walking replay](desktop-walkway.mjs) follows a minifigure past coloured posts. The two recordings cover 80 complete screens each, from loading the save to returning to Build. During the larger recording the figure turns nearly 97 degrees on its own. [The inputs](desktop-walkway.json) then select first person and User control, walk forward, steer, stop, reverse, switch to Track and Follow and return to Automatic. Use `--desktop-walkway --stored-eye` or `--desktop-walkway --large --depth16 --stored-eye`. Add `--walkway-trace` to inspect the position, stride and camera angles.
  - [The walking intervals](desktop-walkway-ticks.json) and initial seeds 96 and 1209288216 reproduce the observed strides and headings. They are inferred from the pictures. A fifth field of `switch` captures the change of mode before the first shadow update. In SCL 872, a short interval can round the step to zero. During a turn, the limbs can advance while the two components of a step each round down to zero.
  - Monitor selection also depends on script order. SCL 1125 publishes the selected camera when it reads marker 3. The loose figure has already moved at that point. On the next update its face script calls the camera and reduces the head movement. [The schedule test](schedule-check.mjs) checks this order and direct camera attachment separately.
- `--desktop-dash` checks the opening vehicle controls. In this legacy recording the camera list changes between visits. In the small layout the two yellow cars have crashed. The second vehicle picture now selects the blue truck and clicking the empty lower right picture leaves the list open. The larger layout still has five occupants and selects the yellow car and then the pilot. The test uses seeds 1075890368 and 1821168320 from two other opening-world runs and checks the vehicle identifiers. These choices reproduce the observed rosters and readings. The actual seeds and frame times in these two early recordings are unknown. The truck's speedometer is sampled in order through the handoff to Automatic, including its slowdown, reversal and acceleration. The test checks the sign of the simulated velocity separately from the dial. Adding `--cabin`, `--pilot` or `--walker` loads a saved test world with the actors spaced apart. The [recorded inputs](desktop-gauges.json) include the 100 ms form timer readings inferred from successive positions of the flight dial. [The replay](desktop-dash.mjs) advances the original scripts and draws the controls. It uses some longer viewer frames to reach the observed pitch and compass states, since these slow actors round their displacements to whole units. The controls are checked independently of the 3D scene and the speed of the emulator. The large walking capture paused during the first switch from Follow. Only frames where Windows had finished the requested action are references.
- `npm run smoke -- --keyboard` starts manual control without a joystick. The `--large` version starts with a simulated centred stick. Both also exercise a deflected stick, unplugging it, arrow keys, J, brake, reverse and button handoff. `node scripts/key-drive-check.mjs` separately compares 764 input frames with the original x86 routines.
- [The file picker check](import-browser.mjs) runs separately with `npm run smoke -- --world-files`. It opens all ten disc worlds from their LCA files, exports each one, reloads the browser and compares the two exports byte for byte. It also verifies the saved piece order and positions.

If a screen differs, inspect both PNGs before changing the port. Verify that the guest had reached the intended menu and that the pointer had left the button. A slower host may need longer pauses. The matching frame numbers can move between guest runs.

## Mouse travel and editing

Use the following replays for the middle button, simultaneous buttons and stud connections.

```sh
npm run smoke -- --mouse-camera
npm run smoke -- --trackpad
npm run smoke -- --trackpad --large
npm run smoke -- --desktop-analog --edge-camera --check-eyes
npm run smoke -- --desktop-analog --stored-eye --check-eyes
npm run smoke -- --desktop-analog --large --depth16 --check-eyes
npm run smoke -- --desktop-load-stack --desktop-buttons
npm run smoke -- --desktop-load-stack --desktop-stackshift
npm run smoke -- --desktop-load-stack --desktop-stacklock
npm run smoke -- --desktop-place --place-run=arena
npm run smoke -- --desktop-place --place-run=arena --large --depth16
npm run smoke -- --desktop-place --place-run=roadcopy --stored-eye
npm run smoke -- --desktop-place --place-run=roadcopy --large --depth16
npm run smoke -- --desktop-place --place-run=carry
npm run smoke -- --desktop-place --place-run=carry --large --depth16
npm run smoke -- --desktop-place --place-run=pairride --stored-eye
npm run smoke -- --desktop-place --place-run=pairride --large --depth16
npm run smoke -- --desktop-place --place-run=pairturn
npm run smoke -- --desktop-place --place-run=pairturn --large --depth16
npm run smoke -- --desktop-place --place-run=pairmodel
npm run smoke -- --desktop-place --place-run=pairmodel --large --depth16
npm run smoke -- --desktop-place --place-run=solomodel
npm run smoke -- --desktop-place --place-run=solomodel --large --depth16
npm run smoke -- --desktop-place --place-run=copytrash
npm run smoke -- --desktop-place --place-run=copytrash --large --depth16 --stored-eye
npm run smoke -- --desktop-place --place-run=copybranch --stored-eye
npm run smoke -- --desktop-place --place-run=copybranch --large --depth16
npm run smoke -- --desktop-place --place-run=deleteafter --stored-eye
npm run smoke -- --desktop-place --place-run=deleteafter --large --depth16
node scripts/desktop-transfer.mjs --arena --roadcopy --carry --pairs --copy-history
```

The [camera test](desktop-analog.mjs) sends real pointer events. It advances the 25 Hz clock by the number of steps observed in each Windows recording. The eight movements in each layout cover turning, travelling, tilting, looking around, moving sideways, changing height and combining buttons. `mousesmall` and `mousewide` are the stationary middle-click controls. `flysmall` and `flywide` add a one-pixel movement during each middle press. The origin appears on the first movement after release. The six-pixel dead zone comes from the mouse profile in S3D_DFLT.CFG.

The [step counts](desktop-analog.json) pair 74 moving frames and 16 resting frames per size with the desktop captures. For new recordings, `--measure-analog` finds the closest times by sampling every 23rd pixel outside the centre marker. Several times can share the same image at the pitch limit. The fixture takes the midpoint of that interval. The usual replay uses the timings alone. The final comparison includes every RGB byte, including the marker. With `--check-eyes` the test also checks the final device reading and viewpoint for each viewer clock against `timing.json` after completing the replay.

`--edge-camera` follows `flyexit`. It checks 1,667 updates including two short crossings of the left edge, the 85 ms presses on Play and Build and three journeys up to the limits of the world. The recorder keeps both button transitions in the viewer clock. At the second switch, two updates still use the Play collision state. In [the recovered module](../analysis/decompiled/Module.vb.txt), 005B81C6 sets `COLLIDING` and 005B716D clears it. The [Viewpoint script](../analysis/scl/021_1024_SCL_Viewpoint.scl) uses the axis-aligned volume of its parent to test the building. The [39 screens](../analysis/comparison.html#800-mouse-edge/anchor) are in Build, before and after this trip. `--mouse-camera` separately checks the real-time clock, switching on and off, the dead zone, camera movement, Follow, restored controls, focus loss and the help menu.

The three editor recordings use the same [button sequences](desktop-mouse.json) in the guest and the browser. Check the height change after a partial release, the first successful stud connection, holding through a blocked join, and pressing or releasing Ctrl while a button is down. Windows keeps the selection and history in several states that look identical on screen. The browser checks those states in addition to the images.

The two vehicle tests start in the opening world. [Select the van first](../analysis/comparison.html#800-pairride/van), add the helicopter with Ctrl and [drag both](../analysis/comparison.html#1024-pairride/drag). The second route selects the helicopter first, [turns both vehicles](../analysis/comparison.html#800-pairturn/rotate), undoes the turn and lifts the driver. [The route disappears](../analysis/comparison.html#1024-pairturn/free) once the driver is no longer on the seat. [Undo](../analysis/comparison.html#1024-pairturn/return) restores it. The 82 screens include the Action lamp at the observed phase. Each world save precedes the 98 × 68 view used for the card. The small view can change which details are visible on a distant building, even after restoring the full window.

The [driver lift](../analysis/comparison.html#1024-pairturn/pull) at 1024 × 768 also checks a one-pixel difference in picking. At console pixel (425, 361), the cursor and first button sample report object 2292, face 17. Repeating the button on the same pixel returns object 0. The anonymous white selection line wins. In [TestProjectedFaces](../analysis/decompiled/index.html#grmix.dev/1000ca10) the horizontal edge at 1000CC90 can leave an endpoint from an earlier call. The Windows trace shows the first Y coordinate of the last [ground strip](../analysis/decompiled/index.html#legocad.dll/1000f3e0) in that slot. The browser uses the projected strip from the current view. The arm keeps its original left-click bit after Undo.

The two `pairmodel` runs add 50 screens. Save the helicopter, both vehicles, the pair after a quarter turn and a single driver. Finally save the whole world. At 1024 × 768, use the driver's cap for the last pick. Saving a card has changed the dimensions of the console and the earlier point on the driver is on the selection outline. The [input file](desktop-build.json) records each such adjustment under `overrides` for that screen size. A `null` entry skips a pointer move. The model files have 175, 281, 281 and 37 records. The final world has 1,193. The comparison includes the full preview with the travel routes still visible.

The two `solomodel` runs cover another 48 screens. Save a newly placed 2 × 2 brick, turn it, save again, copy it and save that copy before and after repainting. Compare each of the four three-object files and the 1,200-object world. A standalone export of the copy still carries the suffix assigned while the original brick was in the scene. Use `node scripts/desktop-transfer.mjs --pairs` to check both kinds of model exports and the vehicle moves in both layouts.

The `copytrash`, `copybranch` and `deleteafter` runs follow a brick through the undo bin in both layouts. Run `node scripts/desktop-transfer.mjs --copy-history` to check the twelve world files and eight models. Deleting the lower brick leaves its three objects in the undo bin. The next duplicate takes three new slots. Undoing a Copy also sets aside three slots. Making a different copy allocates its slots first, then discards the old Redo branch. The next copy can reuse the freed slots. The test checks the object identifiers in both the model and the world, the order of the objects and their preview images.

A [model save](../analysis/scl/004_913_SCL_Master_Controller.scl) temporarily switches to LegoMode(3) to draw the selection by itself. On return, [Enable User Interface](../analysis/scl/051_788_SCL_Enable_User_Interface.scl) can report a change in CanUndo. A world save leaves the mode alone. In both cases [the form](../analysis/decompiled/Module.vb.txt) restores every button that has previously acquired the `wasalive` tag. This explains why Redo can light up after a world save even when the last copy has cleared the redo history.

The six history runs add 84 full screens. During the five saves in each `copybranch` run a read transaction holds the write open. This checks the toolbar and Play switch [while the save is pending](../analysis/comparison.html#800-copybranch/writing-before), then checks the restored buttons after the write completes. The archive test checks that exporting a ZIP preserves the console and the current levels of detail.

In `copybranch`, hover over [the restored Redo](../analysis/comparison.html#800-copybranch/end). [The timer](../analysis/decompiled/frmButsEd.vb.txt) at 00569590 consults the previous event flag at the end of the animation. The picture [turns grey](../analysis/comparison.html#800-copybranch/redoaim). Clicking it still reaches the handler and clears FormSaved. Neither that click nor F4 adds a brick. Undo removes the top brick and Redo puts it back. The last save checks all 1,203 objects again. In `deleteafter`, delete the last added brick and [save a second time](../analysis/comparison.html#1024-deleteafter/after). The four selection buttons return along with Redo. The world contains only the 1,194 objects of the opening scene.

To exercise the same two selection orders without a browser, run `python3 scripts/pair_checks.py` followed by `node scripts/pair-check.mjs`. These compare the selection order, the child list, body bounds, stud coverage, contact rectangles and texture indices against Select, RotBrick and LegoUndo in the supplied DLL.

The [chain test](desktop-build.json) lifts a chain 32 plates by right-dragging. It then previews a 13-piece truck, turns it, undoes and repeats the turn, carries the chain over the truck and saves the world. Compare [the lift at 800 × 600](../analysis/comparison.html#800-carry/lifted) with [the same lift at 1024 × 768](../analysis/comparison.html#1024-carry/lifted). Only the larger layout leaves the cursor over open space. Its saved link retains bit 13 from [TriggerPickedObject](../analysis/decompiled/index.html#ss3dlego.exe/0047fb00). Each layout checks the 251 objects and the complete bitmap. The final right-button bit depends on whether the cursor samples the link again. Some shorter Windows recordings ending over open space differed by this bit even with the same input schedule. The file comparisons include it. The [browser replay](desktop-web.mjs) waits for the recorded phase of the blinking Action button.

The road test places a 32 × 32 curved baseplate near the same wall. Compare the [hover](../analysis/comparison.html#800-roadcopy/hover), [blocked copy](../analysis/comparison.html#800-roadcopy/copy) and [successful copy](../analysis/comparison.html#1024-roadcopy/copy). Windows skips the preview shadow for a zero-height plate. When all 150 attempts fail, F8 calls Undo automatically. F4 brings back the last attempt, 1,800 studs away. The save check inspects all 137 object records in each layout, including that invisible tile and the original click bit on both copies. It also compares both preview images. The 800 × 600 run starts from the stored disc viewpoint.

The [world-edge test](desktop-build.json) targets the ground at the far end of the empty world and places a 2 × 6 brick. At 800 × 600, the wall blocks the first quarter turn and F6 [finds a half turn](../analysis/comparison.html#800-arena/blocked-turn). At 1024 × 768, the projected pointer lands two studs closer and [a quarter turn fits](../analysis/comparison.html#1024-arena/blocked-turn). The test checks that Up stays blocked, changes the colour, backs away, turns, undoes and redoes the turn, then saves the world. The 62 screens use the same phase of the Target lamp. The final comparison also checks the VRT data after normalizing session fields and compares the BMP bytes directly. To run the file check on another browser, set `CREATOR_SNAP_DIR=analysis/frames/webkit` or `CREATOR_SNAP_DIR=analysis/frames/firefox`.

## Cupboard doors after a reload

Load [the scene with all seven door and drawer variants](../analysis/comparison.html#800-cabinets/opened) from My Toy Box. Use Target on the grey door, then click Examine seven times. All eight angles are included. The [sixth turn](../analysis/comparison.html#800-cabinets/turn-6) shows the door face and handle. Go Home, select the same cupboard and press F6 twice. [Undo twice](../analysis/comparison.html#800-cabinets/f3-again) with F3, open My Toy Box and [save the world](../analysis/comparison.html#800-cabinets/saved).

The test uses a single web export as the input for Windows and all three browsers. The scene also contains two vehicles and two larger structures with the same surfaces. The comparison checks the complete game window, then the saved picture and 831 object records. The independent [model reload test](model-pixels.mjs) covers all four orientations of each catalogue entry.

Repeat the seven turns twice. The [standard last view](../analysis/comparison.html#800-cabinets/turn-7) uses frame 160 of `cupboardlight`. The [other last view](../analysis/comparison.html#800-cabinet-early/turn-7) uses frame 163 of `cupboardview`. The other 16 images come from `cupboardview`. The angle of the camera is the same in both final views. Four pixels at x = 657–660, y = 92 have a different shade. They belong to the translucent door on the building behind the foreground model.

During the first turn the door can briefly come close enough for the viewer to select a more detailed mesh. The viewer keeps that choice until the door passes the outer distance threshold. In `cupboardlight` the first recorded step took 40 ms, and the viewer eventually drew shape 2518. In the browser, advancing the first step by 39 ms instead of 40 ms reproduces the other Windows picture. The first recording has no clock trace, so this is a timing sensitivity test. It changes only the first time value read by the navigation script. All positions, visibility decisions and drawing use game code.

Use these commands with the prepared Windows layers. When using recorded Windows images and saves, skip the plan generation and the two Windows runs.

```sh
npm run smoke -- --prepare-cabinets
python3 scripts/desktop_files.py cabinets
npm run smoke -- --desktop=cupboardview
npm run smoke -- --desktop=cupboardlight
npm run smoke -- --desktop-cabinets
npm run smoke -- --desktop-cabinets --early-camera
npm run smoke -- --desktop-cabinets --local-card
python3 scripts/desktop_pixels.py --frames analysis/frames --guest analysis/windows/frames --only 800-cabinets --only 800-cabinet-early
python3 scripts/desktop_pixels.py --frames analysis/frames/cabinet-local --guest analysis/windows/frames --only 800-cabinets
node scripts/desktop-transfer.mjs --cabinets --local-card
```

The local card test uses the same 92 starting pieces, presses Save, reloads the page and chooses World 1. It runs all 17 steps again and compares the final LCA and BMP with the import route byte for byte. Those repeated screens count only once in the gallery.

To test a packaged game, use `npm run smoke -- --production-cd --only-cabinets` for the launcher or add `--offline` for the direct HTML file. Both use the original input pair with a later date in the filenames. This puts the new card first in the saved list, as it was on Windows. They use the regular clock, buttons and keyboard.

Windows sometimes starts at the camera stored on the disc. When collecting a new recording, compare the opening view against both camera positions before choosing between `--desktop-cabinets` and `--desktop-cabinets --stored-eye`. The original eye is one world unit behind the calculated position. It can change small details on distant bricks.

## Repaint a door after reloading

The [painted scene](../analysis/frames/painted-800/scene.zip) contains seven revolving doors, two palms, vehicles and buildings. With the world open in Build, select the third door from the left. Use F7, F6, F7 and F7. The door changes to red, turns and goes through blue to green. Save the selection on the Models shelf in My Toy Box. Place a copy on the right. F7 starts with red again. Turn the copy with F6 and save the world.

The [15 pictures](../analysis/comparison.html#800-painted/opened) follow the clicks, both saves and the two F7 starting colours. The [replay](painted-check.mjs) runs twice per browser. It imports the ZIP on the first run and opens the card after restarting the page on the second. Both paths must agree on the entire model, world and previews. The game also keeps track of which side of a printed piece a neighbouring part should cover.

```sh
npm run smoke -- --desktop-painted
npm run smoke -- --desktop-painted --local-card
node scripts/desktop-transfer.mjs --painted --local-card
npm run smoke -- --production-cd --only-painted
npm run smoke -- --production-cd --only-painted --offline
```

For a new Windows capture only, use `npm run smoke -- --prepare-painted`, `python3 scripts/desktop_files.py painted` and `npm run smoke -- --desktop=painted` in that order.

## Mixed catalogue scenes

Ten worlds hold one of each of the 522 placeable cards. There are three more groups of ten with each part turned 90°, 180° and 270° from its starting angle. [Set 01](../analysis/comparison.html#800-display0/opened) is display0. Its quarter-turn is display10. The [builder](catalogue-world.mjs) keeps the models intact and packs them into rows. The [data check](catalogue-check.mjs) verifies the orientations, spacing and file and My Toy Box save paths. Use `npm run test:catalogue` to run it, including 500 Play updates with all 522 in one world.

To check all 522 entries in one build, run `npm run test:catalogue:combined`. The source ZIP includes the two trees from [the original construction DLL](catalogue_combined.py). The full desktop emulator stopped loading this large file. This separate test uses LEGOCAD in an isolated viewer with space for the 13,579 saved records and the existing startup objects.

These commands regenerate the reference after importing the CD.

```sh
npm run test:catalogue:combined -- --export
python3 scripts/catalogue_combined.py --twice
npm run test:catalogue:combined
```

The first pass reuses the viewer's free object numbers. The second allocates temporary groups in a separate range and reports the equivalent viewer numbers. Both must produce identical trees in Play and after the return to Build. A reused number gets a fresh attribute table, even when the old object had rotation data or a script. The browser checks the order, sizes, positions and pivots of the groups. It also compares the file and My Toy Box saves after the return.

For a single scene, replace 15 with its index. The second save applies only to display15. Add `--stored-eye` if the [camera list](catalogue-capture.mjs) specifies that index. The [Windows recording](desktop_files.py) captures the imported world with My Toy Box visible, saves it and returns to the main menu. The two extra screens for [the second save](../analysis/comparison.html#800-display15/second) use the recording called display15repeat. The wider preview changes the detail setting on a part at the edge of the view. The second saved file should reflect that change.

```sh
npm run smoke -- --desktop-display=15 --save-again
python3 scripts/desktop_pixels.py --frames analysis/frames --only 800-display15 --guest analysis/windows/frames
npm run smoke -- --spring-angles --stored-eye
node scripts/desktop-transfer.mjs --spring-angles
```

The [spring test](../analysis/comparison.html#800-springangles/opened) turns the camera once and saves, then turns it twice more and saves again. The four flat spring images face the viewer. Each file must contain both the displayed angle and the original part angle. The source ZIP includes this world, six screen comparisons and both Windows saves. Use `npm run smoke -- --production-cd --only-springangles` with the rebuilt game.

In the full workspace, run `node scripts/desktop-transfer.mjs --displays` after all 40 captures. It compares each picture, scene file and object with the corresponding Windows save, including both passes of display15repeat. Use `npm run smoke -- --production-cd --only-displays` to repeat the 122 screens and the file comparisons with the regular game clock. Add `--offline` to the production commands to test an extracted HTML edition.

Run the following checks on the mixed worlds after importing the disc. The source package includes the engine recordings for all 40 sets.

```sh
npm run test:catalogue:play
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

The [Play check](catalogue-play-check.mjs) loads each construction from a Windows file and from My Toy Box. It compares control changes, object positions, shots, sound requests and the saved world after restarting. The return check uses the original assembly and disassembly routines on the same arrangement. The settings check advances to the recorded point in each Windows return. It checks every byte in the script property tables and the activation flags of each object. The [view check](catalogue-views.mjs) uses the original monitor script, including camera selection after scrolling. With `--frames` it also compares four 244 × 182 views at the transition into Play. For each view it checks the drawing order, individual faces and vertices, then compares every colour and depth sample.

The [second Windows run](../analysis/comparison.html#800-displayplay0/build) opens each world, clicks the rocker to enter Play, returns to Build and saves. In Set 01 the last click when opening the shelf selects a brick on top of the tower. Check the selection outline after returning from Play. The [web test](catalogue-capture.mjs) fixes the script clock seed and advances a set number of updates between switches. This places the engines at the ignition stage visible in the Windows save. It also sets the file date so the two cards appear in the recorded order. Both settings are confined to the test. The [timing table](catalogue-timing.mjs) reproduces observed states. More than one clock reading can yield the same save. The test checks the digest of every saved script as well as comparing each property table and activation flag. In 30, returning from the trike clears a continuation inside a grandchild. In 34, clearing marker 1 ends the ignition loop before the next rotor period update.

```sh
npm run smoke -- --desktop-displayplay=0
python3 scripts/desktop_pixels.py --frames analysis/frames --only 800-displayplay0 --guest analysis/windows/frames
node scripts/desktop-transfer.mjs --display-returns
npm run test:catalogue:return -- --windows
```

Use the last two commands in the full workspace after all 40 return runs. To repeat them with the packaged controls, run `npm run smoke -- --production-cd --finder --only-display-returns`. Replace `--finder` with `--offline` to use the double-click edition. These two tests press the rocker with the mouse and set the browser clock before loading and while the rocker is in Play. The game has no access to the test interface in either package. For other indices, add `--stored-eye` when `afterStoredEye` in [catalogue-capture.mjs](catalogue-capture.mjs) selects the camera stored on disc.

To record a fresh set of Windows runs on a separate copy, the following commands replace the test worlds. Allow several hours. Keep each set of Windows captures with the exact input ZIPs used to make them. The input filenames put the card imported from disk and the new saves in the recorded order.

```sh
npm run smoke -- --desktop-springs --prepare-springs
npm run smoke -- --prepare-displays
python3 scripts/desktop_files.py displays
npm run smoke -- --desktop=springangles
for i in {0..39}
do
  npm run smoke -- --desktop=display"$i" || break
done
npm run smoke -- --desktop=display15repeat
for i in {0..39}
do
  npm run smoke -- --desktop=displayplay"$i" || break
done
python3 scripts/catalogue_return.py --monitors --frames
python3 scripts/catalogue_return.py --settings
python3 scripts/catalogue_return.py --traffic
python3 scripts/catalogue_return.py --handoff
python3 scripts/catalogue_return.py --spatial
python3 scripts/catalogue_return.py --walking
python3 scripts/catalogue_return.py --ignition
python3 scripts/catalogue_return.py --landings
python3 scripts/catalogue_return.py --approach
```

The [traffic test](traffic-check.mjs) runs the same driver, movement and face callbacks as the [disc engine](catalogue_return.py). It holds unrelated scripts, hinges and explosions still. It lets the truck scripts set their contact surfaces first. The twenty pilots and 104 drivers share the full scenery and the same sequence of random numbers. In each of the 36 sets with these actors the test compares 361 frames of positions, angles, speeds, flags, obstacles and sound commands.

The ignition check starts the drivers and pilots together on update 2. During startup, the original interpreter has suspended their scripts at a frame wait. On update 6 it clears marker 1 to end Play. Check the top speed, travel speed, phase and brake flags on disk after that switch. For a helicopter with two rotors and a waiting driver, run `npm run test:catalogue:ignition -- 34`.

The original sound device is absent during the isolated traffic runs. Both interpreters treat each positive channel as playing so the greeting script waits at the same instruction. Letting the browser's short test clip expire here would also advance the shared random number sequence. The browser reports the queued buffer size in bytes, then counts the remaining samples during playback.

The spatial replay repeats the handoffs with the original sound commands and DSOUND.DEV attached. The driver reads PCM cursors from the 40 ms sample clock. The camera position, parent heading and lens angles are updated together for distance, level and pan. In set 37, wait for the minifigure's greeting to end. The next script callback consumes a random number that can change the ignition timing of another driver. Run `npm run test:catalogue:spatial -- 37` to compare these callbacks with no speaker output.

Run `npm run test:catalogue:walking -- 32` to check overlapping steps. The viewer calls the sound driver at 0040E61D after running the object scripts. Driver entry 10002F40 dispatches 10002E60 in Play mode. Both footsteps at tick 127 finish before the next step. The driver releases voice 28 first. It starts at the head of the list and advances one link after each removal, so voice 27 remains available for a silent note at tick 131. The [browser check](audio-check.mjs) repeats the two simultaneous steps through an offline audio context.

The walking replay assigns Walk to the freestanding figures, using the Minifigure Designer on each side. Starting on update 2, the pointer moves four pixels per tick, reaching a new figure every second tick and releasing on update 19. The follow camera and controls continue to change throughout the run. The comparison covers each figure's position, orientation, movement properties, ten animated parts and sound commands. It includes both contact queries in the gait cycle and extra queries while stepping up. Run `npm run test:catalogue:walking -- 6` to see the case where the walkers' arms come into contact. The test recreates the controllers for the isolated replay and discards any collision hierarchy connected to the previous controllers.

The landing check calls the original collision routine at 10013640 with the aircraft and object 0, the floor. It keeps the CAD records at their initial Play positions and varies the aircraft's height, pitch, roll and heading. After each movement it resets the native transformed volume cache. The test finds the lowest clear height by binary search and tests that height and one unit below in the browser engine. In set 32, the police helicopter starts with its skids on the floor. Inspect the call to TouchesFloor at 100083C0 to see why they stay exempt when the aircraft banks. Other parts can still strike the ground.

The handoff check adds the cursor and viewpoint routines. Every 80 updates it changes drivers in Follow and presses User control. It feeds ascending keyboard scans and simulated controller positions to the original viewer. It records the camera, controller reads, shared counters, current keys and the commands sent to the explosion routine. The test holds debris stationary on both sides, so it also exercises motion after a collision. A missing handler for an extension would end the script before its final change of control. The test consumes the two operands, records the original floating-point bits and allows the script to finish. Use `npm run test:catalogue:handoff -- 2 7 9` for a ground collision, a brick collision and a return to the pilot.

To check the three contact cases together, run `npm run test:catalogue:traffic -- 32 37 39`. In set 32 a truck panel extends one unit beyond its parent. The enclosing boxes only touch at frame 54 and overlap on the following frame. In set 37 a rider's cab and its load can both be hit. Check the cab first, following the original child order. In set 39 a helicopter skid remains linked to a stationary brick. A different part on that aircraft can still hit the brick.

The [camera test](catalogue-approach.mjs) checks the 100-unit camera box against the same constructions. The disc engine and browser approach and withdraw from each model with the mechanisms stationary. The comparison includes the object that blocks a move and the sign of a floor hit. In set 32 the camera can stop at the flatbed edge on approach. Moving past that point, then withdrawing, leaves the last pair in the game's contact history. In set 6 the camera can pass behind the radar.

## Reassign the older figures

In the original first and third Toy Box worlds, a pilot and a passenger carry earlier versions of Walk, Drive and Fly. Those routines stay with their figures when you change roles. The [save check](role-check.mjs) in `npm run test:io` tests standing and seated figures in all four directions. It compares 12,800 steps before and after a native file transfer, including a switch from automatic movement to the arrow keys, braking, and a return to automatic movement.

To reproduce the [four-figure scene](../analysis/comparison.html#800-legacyroles/204) use the following commands. The two middle steps are for recording Windows again. New recordings have their own clock inputs.

```sh
npm run smoke -- --prepare-roles
python3 scripts/desktop_files.py roles
npm run smoke -- --desktop=legacyroles
npm run smoke -- --desktop-clocks=legacyroles --check-fragments
```

The two drivers, pilot and walker use four different script versions in one world. There are 1,978 simulation steps, 29,691 clock readings and 86 full screens. The viewer recorded both the creation order and the final drawing order in 1,946 complete lists with 8,787 entries. Run `node scripts/desktop-transfer.mjs --traffic` after the truck saves below to check the world after returning to Build. It includes the activation status of the 36 body parts that had a previous click in the saved templates.

## Measured Play sessions

The six moving examples in the upper Toy Box have twelve [recorded visits](desktop_files.py) at 800 × 600. The first visit to each world checks 73 consecutive screenshots taken one second apart. Six more visits to the truck scene check 198 screens, including four returns to Build. The last visit loads an exported game from My Toy Box. All 636 checks compare the entire window, including the Wizard and the toolbar.

```sh
npm run smoke -- --desktop-clocks=neighbour1
npm run smoke -- --desktop-clocks=neighbour1order --check-fragments
npm run smoke -- --desktop-clocks=neighbour1sort --check-fragments
npm run smoke -- --desktop-clocks=neighbour1before --check-fragments
npm run smoke -- --desktop-clocks=neighbour1early --stored-eye --check-fragments
npm run smoke -- --desktop-clocks=neighbour1return --check-fragments
# For new Windows recordings only, prepare and capture the second drive.
python3 scripts/desktop_files.py reload-trucks
npm run smoke -- --desktop=neighbour1reload
npm run smoke -- --desktop-clocks=neighbour1reload --stored-eye --check-fragments
node scripts/desktop-transfer.mjs --traffic
npm run smoke -- --desktop-clocks=neighbour2
npm run smoke -- --desktop-clocks=neighbour3
npm run smoke -- --desktop-clocks=neighbour4 --stored-eye
npm run smoke -- --desktop-clocks=neighbour5
npm run smoke -- --desktop-clocks=neighbour6
```

[Clock identification](desktop_samples.py) uses the byte spacing of calls in the recovered programs. The runs cover 9,484 steps and 223,288 script clock reads. After recording new Windows timings, regenerate the matching JSON with `python3 scripts/desktop_times.py neighbour1` or substitute another recording name. To locate a screenshot use `npm run smoke -- --desktop-clocks=neighbour1,189,191`. The [motion check](desktop-motion.mjs) compares the RGB frames close to each Windows capture time. A beacon can repeat its appearance many times in a run. The saved step numbers keep playback independent of later matches.

The [traffic test](desktop-traffic.mjs) checks 725, 931, 520, 672 and 646 flight records in sequence. They include launches, ground contacts, bounces and stops. Each entry identifies the original piece, its rotating parent if any, the time, velocity and position. The Windows driver also provided 1,399 complete scene lists with 36,679 objects, including shading flags. The recordings supplied the insertion order for 1,039 of those lists. The test compares all three results outside the game. To inspect the overlap, open [the truck windscreen](../analysis/comparison.html#800-neighbour1/189), [the loose wheel](../analysis/comparison.html#800-neighbour1order/193) and [the second blast](../analysis/comparison.html#800-neighbour1sort/194).

In the early return, one 32-byte flight record straddles two pages of the Windows emulator. The test applies the same page boundaries on the comparison side. It checks a previously hidden arc if it later shifts into a readable slot. Six arcs ended before they became visible to that recorder. They are excluded from the total. The simulation always runs every piece.

The first three switches back to Build happen during ignition, with 35 fragments still moving and after all 84 have landed. The last check compares the Build image and [exported world](desktop-transfer.mjs) with the corresponding Windows Save from My Toy Box, including the driver and vehicle settings, script continuations, distance flags, part order and the BMP preview.

In the [second drive](../analysis/comparison.html#800-neighbour1reload/281), Windows and the web version each open the file exported after landing. They save it, play another 420 steps, return to Build and save again. Compare both files to check the new object numbers, the restored script state and the resulting preview. The smaller screen left by SavePic affects shadows too. The complete image check includes the strips outside the new drawing area.

The time recordings in [desktop-times](desktop-times) supply a startup seed, script clock readings and frame durations. The browser runs its usual Play scripts. The per-call script names and random generator positions and the index at the end of each step are checks. No movements, camera coordinates, collision decisions or pixel colours are supplied to the game. The screen numbers in `pictures` identify pairs of simulation steps and Windows captures.

```sh
npm run smoke -- --desktop-clocks=clocksites
npm run smoke -- --desktop-clocks=clockcars
npm run smoke -- --desktop-clocks=clockwide --large --depth16
npm run smoke -- --desktop-clocks=clockstreet --depth16
npm run smoke -- --desktop-clocks=clocktown --large
npm run smoke -- --desktop-clocks=clockglass
npm run smoke -- --desktop-clocks=clockride --stored-eye
npm run smoke -- --desktop-clocks=clockmirrors --stored-eye --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=clockempty --check-eyes
npm run smoke -- --desktop-clocks=clockdash --stored-eye
npm run smoke -- --desktop-clocks=clockdash1024 --stored-eye --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=clockview --stored-eye
npm run smoke -- --desktop-clocks=sortchopper --check-eyes
npm run smoke -- --desktop-clocks=clockpilot --stored-eye --check-eyes
npm run smoke -- --desktop-clocks=clockflight --stored-eye --check-eyes
npm run smoke -- --desktop-clocks=clockrotor --check-eyes
npm run smoke -- --desktop-clocks=clockheli --check-eyes
npm run smoke -- --desktop-clocks=lampglass --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=steeringclock --check-eyes
npm run smoke -- --desktop-clocks=steerroad --check-eyes
npm run smoke -- --desktop-clocks=salvolo --check-eyes
npm run smoke -- --desktop-clocks=salvohi --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=crosslo --check-fragments
npm run smoke -- --desktop-swaps
npm run smoke -- --desktop-swaps --large --depth16
node scripts/desktop-transfer.mjs --swaps
npm run smoke -- --desktop-bullseye
npm run smoke -- --desktop-bullseye --large --depth16 --stored-eye
npm run smoke -- --desktop-clocks=bullseye --check-eyes
npm run smoke -- --desktop-clocks=bullseyehi --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=bullseyetrack --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=bullseyeflight --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=bullseyepool --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=bullseyelanding --large --depth16 --check-eyes
node scripts/desktop-transfer.mjs --bullseye
npm run smoke -- --desktop-clocks=radioroad --check-eyes
npm run smoke -- --desktop-clocks=radioflight --large --depth16 --stored-eye --check-eyes
npm run smoke -- --desktop-clocks=clockfocus16 --stored-eye --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=focusclock32 --stored-eye --check-eyes
npm run smoke -- --desktop-clocks=focusclock1024 --stored-eye --large --check-eyes
npm run smoke -- --desktop-clocks=clockfocus800 --depth16 --check-eyes
npm run smoke -- --desktop-clocks=rockclock800 --stored-eye --check-eyes
npm run smoke -- --desktop-clocks=rockclock1024 --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=cabinclock800 --stored-eye --check-eyes
npm run smoke -- --desktop-clocks=cabinmix800 --stored-eye --check-eyes
npm run smoke -- --desktop-clocks=cabinmix1024 --stored-eye --large --depth16 --check-eyes
npm run smoke -- --desktop-clocks=cabintrack800 --stored-eye --check-eyes
npm run smoke -- --desktop-clocks=cabintrack1024 --large --depth16 --check-eyes
npm run smoke -- --instrument-cache
npm run smoke -- --instrument-cache --large --depth16
```

`clocksites` includes two crashes in successive frames. The [isolated collision tests](overlap-blasts.mjs) check the second selection and displacements against LEGOCAD. Four [timed engine replays](desktop-timing-check.mjs) compare 2,638 updates, 13,190 actor states and 12,275 contacts. Like the earlier isolated physics tests, they run with the debris sound callback replaced on both sides. The separate `node scripts/world-check.mjs --flight` test includes the callback and checks 2,928 sound commands over 560 updates. The full Windows recordings include the original sound code.

The eleven camera recordings in the opening world add 10,658 updates and 423,099 clock readings. [Camera clicks](desktop-camera-actions.json) use the game's 800 × 600 coordinates and the step on which the game processed each input. For Viewpoints the recorded step is the first six-console draw. The replay presses the button two steps earlier to allow both waits at SCL 1125 offset 01382. The replay checks the resulting control panel, view and driving mode. [Rendering the monitors](desktop-cameras.mjs) uses the original console order for each layout, including at steps between the saved pictures. A third number in a picture entry gives the step at which the independent 100 ms gauge timer sampled the vehicle. This can be one step ahead of the 3D picture if the timer ran before the new picture appeared. A fourth number counts timer events for the pilot's clock. The [measurement helper](desktop-deck.mjs) matches successive needle positions to count the events. These steps and counts are inferred. The browser draws all the instruments using its own simulated vehicle.

With the local guest captures, `--check-eyes` compares positions after the run using [the lens check](desktop-lenses.mjs). The seven position checks cover 6,231 active positions, 8,006 live views, 2,470 blank slots and five switches. The position log stays outside the game. The full suite runs this check when passed `--guest`.

The last four of those recordings include 386 screenshots. Two show vehicles disappearing from the monitor list before the click. The other two follow the helicopter. `clockflight` also hits the beacon behind the pilot when clicking the last live view. These checks cover input after a crash, both halves of a detached rotor, and camera motion while the borrowed parent spins. Frames 132 in `clockflight` and 127 in `clockheli` show Standard before the other camera views appear. The comparison excludes 135 in `clockheli`, which shows a white rectangle while the panel is being replaced.

Four focus runs, two rocker runs and the start of a saved-world drive add 415 complete screenshots, 3,011 simulation updates and 132,114 script clock readings. The focus tests hold each button across several updates, then check all six views after release. The rocker clicks straddle the divider at 222 and 223 in the small layout, 284 and 285 in the large layout. The second Play click should leave the clock, camera and random sequence running.

- The first linked scene precedes the first script pass in `focusclock32` frame 132 and `rockclock1024` frame 133. In `clockfocus16`, captures 185, 186 and 187 show the same step, counted once. In `focusclock1024`, 151 shows a white window during repaint and is excluded. Frame 152 and the two other panel openings, `clockfocus16` frame 134 and `clockfocus800` frame 143, already show Standard.
- The `cabinclock800` viewer paused for about 85 seconds just after selecting the yellow car. Use `python3 scripts/desktop_times.py cabinclock800 --steps 391` to preserve the recorded portion before the pause. The checked interval includes 32 complete screens and 72 updates with five live cameras and one empty panel.
- The guest audio device reports a 30 ms queue. The greeting at script 869 waits for the sound device before drawing again. The replay uses the sample length and pitch from the CD plus an estimated output delay. The test log reports the integer delay range that gives the same sequence of sound checks. For all three greetings in `focusclock32` it is 7–14 ms. Use `--audio-delay 10` with the converter for that recording. The uninterrupted `cabinmix800` trip also uses 10 ms within a 5–22 ms interval across four greetings. The other sessions use the default 30 ms. A subsequent conversion keeps the existing step limit and delay. These options affect only recorded tests.

The longer `clockdash1024` session includes 273 pictures, 2,399 updates, 98,040 clock readings, 3,432 live previews, 1,512 empty slots and three camera changes. The guest timer log ends partway through second 395. Pictures 396 and 397 fall outside it. The recorder now saves the final partial batch too. The two split button presses at 195 and 2318 let the main form appear one update before the full-size picture. In the saved picture list, `-1` denotes the linked scene before script execution. A third entry of `"standard"` captures the first monitor over the original background before the next five open. All six cameras still render in their usual order.

The two `cabinmix` recordings move the pointer directly between controls to avoid the earlier viewer stall. They use the same four figures saved from the game. Each player goes from the car to the helicopter and the walking figure, then back to Standard. The comparisons cover 9,474 updates, 196,310 script clock calls, 4,820 live previews, 964 empty slots and eight switches. Click times are inferred from the sequence of script calls and changes of view. When the press on the walker reaches the figure, 869:06491 waits for the release. Its usual random calls resume on the next pass.

- At 800 × 600 there are 302 complete matches. Frame 205 shows a white panel loading. Frames 297 and 391 already show the newly selected instruments over the previous previews.
- At 1024 × 768 there are 298 complete matches. The five excluded captures are 205 and 376 during a repaint, 297 before the artificial horizon appears, 391 with the preceding flight panel still visible, and 456 with the viewer blank. At 396 and 397 the compass used the previous simulation step. At 418 and 442 the radio lights still show the previous choice.
- `--instrument-cache` holds back the two level horizon images, then releases them with the simulation paused. The flight deck should paint without a timer message. It also tests the hidden compass and dashboard. See `frmWalker.Form_Load` at 005A0AA4, the pilot selection at 005CEDC8 and the timer stops at 005A2A81.

The two `cabintrack` sessions use the same save. Open Viewpoints, select the helicopter, then Track, User control and Automatic. Repeat with the walking figure and return to Standard. These sessions check 100,747 script clock calls, 4,932 active camera positions, 3,340 live views, 668 empty slots and six switches. The browser receives the seed, script times, intervals and inferred control and timer events. The camera positions and preview coordinates from the guest stay in the test runner.

- At 800 × 600, the standard lens starts at the saved depth of 2,004,955. The 171 full screens include the compass before the previews disappear at 275. Frame 205 is excluded because Windows was painting a white rectangle before the flight deck appeared.
- At 1024 × 768, the standard lens starts at the Home depth of 2,004,956. The 171 full screens include Standard before the other monitors load at 261 and the new controls over the previews at 338. Frame 275 is excluded because the previous flight deck is still visible inside the compass border.

A separate `lampglass` recording loads the same saved runway as the flight test. The input list uses native 1024 × 768 coordinates to preserve the position within each blade. The [recorder](desktop-time-log.mjs) in `pick` mode logs changes to the handle read by TriggerPickedObject at 0047FB00. The test compares the picked parts with their imported object handles on all three presses. The last press also reaches another part for two frames in the full-size view. The first two presses hit the flashing beacon. The third hits another part. The click switches the viewer in all three cases. The 1,731 updates include 24,663 script clock calls, 944 live views and 1,888 blank slots. The comparison includes all 134 complete screenshots. Recording 239 shows a white box where Windows is loading the flight deck.

Frames 274 and 310 show the full instrument panel over the last set of previews. Their entries pair the last visible 3D frame with the later press that displays the instruments. The pilot timer continues through the monitor list. The dial advances from 95 to 172 ticks during one switch and from 292 to 370 during the next. The count is inferred by matching consecutive needle positions to resolve the extra turn during each gap. Switching back with SetVP restores the local offsets from the disc while retaining the parent position and heading. The earlier runway recording has no clock log. Its large-screen press is timed to a passing blade, consistent with the light continuing to flash.

The two `timing: "steering"` recordings compare throttle, steering and pitch after every step. The game sees keyboard and pointer events, with the same recorded clock and starting seed as the other tests. The [lens check](desktop-lenses.mjs) reads the reference counters and camera positions separately. Across 7,104 updates it compares all 7,104 active views, 856 live previews and 848 blank slots. Buttons can repaint before the next view. A picture with a gauge step at a button press can show the old view under the new controls.

- `steeringclock` covers 2,173 updates and 93,686 script clock calls in the opening world. It exercises the Wizard, Home with and without Shift and Ctrl, the arrow keys and Space. Home travel in Play uses the update for script 936. Home with a modifier and the Wizard can write marker 15, also used for steering. The 176 complete screens exclude a partially painted preview in frame 140 and frames 238–240 and 252–263 while speech and mouth animation run on the sound clock.
- `steerroad` covers 4,931 updates and 30,342 script clock calls on the saved street. The ignition script starts one update before the first change in the random generator index. The web inputs reproduce the observed key events. An early Arrow Up press in the guest plan did not reach the steering script. Camera changes, driving in reverse and braking are included. All 205 complete screens from 177 through 381 are compared. Frame 224 records the original needle length before the first dashboard timer message.

[Two more worlds](desktop-radio.mjs) use remote control aerials. The car has no driver. The aircraft carries the aerial from world 002. Both recordings include the ignition, two live monitors, Follow, First person, Track, the switch to User control, overlapping arrow keys, Space and a return to Automatic.

- In `radioroad`, the 089 program runs through 3,525 updates. The recording contains 22,530 clock readings, 402 live pictures and 804 blank monitors. The test checks the three driving counters and the active camera at each update.
- In `radioflight`, the 090 program runs through 2,788 updates with 14,647 clock readings, 378 live pictures and 756 blank monitors. Its six startup clock instructions occur 13 bytes earlier than those in 061. The aircraft starts at the disc eye. The instrument timer and 3D view can repaint in different updates.
- Each run contributes 149 complete screens, one per second from 177 through 326 except 224. In both cases Windows captured the blank white rectangle of a form partway through opening it. The camera checks continue through that switch.

With `timing: "flight"` the recorder also observes the first flight record it can identify for each piece. The two runs record 44 pieces in total. For two pieces the first observation is already a bounce. The browser records the position, velocity and start time at each launch and bounce. The test compares these and the two object numbers outside the browser, after the replay.

The [display list observer](desktop-order.mjs) reads linked records from the emulator after a draw. The helicopter test uses 287 views with the head of the list, a stud section and all 21 original WLD members. It compares the order of these 21 parts and their transparency and depth flags. Studs and temporary groups can change handles when CAD regroups the model. The test excludes their IDs. Windows runs the [integer sorting transforms](../src/display-bounds.js) separately from the floating-point transform used to draw the model.

To measure a fresh run, use a new alphanumeric name. A Windows capture replaces files under its own name. After the guest preparation below, `python3 scripts/desktop_files.py menus` creates the five traffic plans. Use `python3 scripts/desktop_files.py monitors` to recreate the camera, ignition and steering plans after preparing the focus helper below. Copy a plan in `analysis/windows` to another name before starting it. For example, from the project root run the commands below with the local `clocksites` plan. Pick screenshot numbers in the Play interval from `windows.log`.

```sh
cp analysis/windows/clocksites.json analysis/windows/trial.json
npm run smoke -- --desktop=trial
python3 scripts/desktop_times.py trial
npm run smoke -- --desktop-clocks --frames=trial,125,130,135
```

For sessions with an entry in `desktop-camera-actions.json`, use `--inspect-motion` with numbered `--frames` to see the nearest step per camera and the first 128 mismatched pixels. This diagnostic runs separately from the screenshot and position checks. An old frame can stay visible throughout the next six draws, especially during a stall.

[The recorder](desktop-time-log.mjs) observes the installed game in the local emulator. `timing: true` records the two clocks and the random stream. `timing: "opening"` also checks flying pieces. [The converter](desktop_times.py) identifies the script clock calls by relative distances in the decompiled instructions. It needs the imported CD and the guest's `timing.json`. The measurement command searches the viewer for matching steps. Use `--pictures` with the converter to store an array of `[step, screenshot]` pairs, optionally including `gaugeStep` and `timerEvents` for instruments. To check the whole screen, run `npm run smoke -- --desktop-clocks=trial` and compare the resulting PNGs with the guest before adding an entry to `desktop-frames.json`. Repeating the same guest plan generally gives a new seed and a new sequence of frame times.

## Compare the sound

After preparing the local guest and the action scene, use the two guest sessions below. They write to `analysis/windows/frames/mix-wandstop` and `mix-propsmall` independently of the screenshot comparisons.

```sh
npm run smoke -- --desktop=wandstop --measure-audio
npm run smoke -- --desktop=propsmall --measure-audio
python3 scripts/desktop_sound.py
npm run smoke -- --sound
npm run smoke -- --desktop-props
npm run smoke -- --desktop-props --large --depth16
```

The [recorder](desktop-sound-log.mjs) reads the local guest's output buffers before resampling for the host. It never opens a microphone. The [level check](desktop_sound.py) rejects missing samples and aligns the disc recordings to the 11,025 Hz streams by correlation. It compares both channels over 90–3,500 Hz. The horn loops in the background while the pizza disappears. A section of the same loop before the first bite provides a reference for isolating all nine sounds.

The guest mixer uses an amplitude ratio of two per 6 dB. With that conversion the inferred levels differ from [the expected driver settings](desktop-levels.json) by less than 0.01 dB. The browser uses the DirectSound settings in hundredths of a decibel and applies the standard amplitude conversion. The browser checks cover the output gain on all three audio paths and the per-channel settings of all 14 action sounds at both screen sizes. The different resamplers, output clocks and analogue hardware are outside this comparison.

To compare the visible Wizard with the sound clock, sample the portrait at each display refresh. The [recorder](desktop-wizard-log.mjs) follows the visible presentation canvas and stores timestamps and checksums for the changing area. The 800 × 600 recording showed 173 changes after the loading screen and the 1024 × 768 recording showed 154. The smaller capture missed one ten-millisecond entrance frame. The two recordings together show all 28 Wizard portraits. Counts and random gestures can differ on a new run.

```sh
npm run smoke -- --desktop=wandstop --measure-audio --measure-wizard
npm run smoke -- --desktop=wandstopwide --measure-audio --measure-wizard
python3 scripts/desktop_wizard.py
npm run smoke -- --launch
npm run smoke -- --launch --large --depth16
```

The timer at 005A9EC5 assigns the last entrance picture before the wait at 005AA2FE. During that wait Windows still shows picture 13. Both recordings show 14 briefly, just as the voice starts, followed by 16. The port keeps the original timer intervals and waits on the end of the sound without blocking the browser. The opening tests check the sequence, cancellation, greeting rotation and wrap from nine back to one.

## Record new references

Use a separate working copy for a fresh recording. These steps replace the local test archives, layers and captures with the same names. Ordinary regression runs do not need this section.

1. Import the original ISO. Keep it as `Creator.iso` at the project root. Use an isolated full Windows installation from that CD and export its writable layer as `analysis/windows/full-overlay.zip`.
2. Place the [BoxedWine Web distribution](https://github.com/danoon2/Boxedwine/releases/tag/26.1.1) in `analysis/windows/Boxedwine-26R2-Web-build28/`. The harness uses `www/st-jit` and `www/data/TinyCore15Wine11.0-web.zip`. Supply the 32-bit MFC 4 runtime as `analysis/windows/mfc40.dll`.
3. Activate the project Python environment. Run the phases below in order. The installer is separate. These tests start the already installed game.

```sh
python3 scripts/desktop_files.py prepare
npm run smoke -- --archive --desktop-pairs
python3 scripts/desktop_files.py pairs
for name in nativesave modelcheck pairsmore glasscase palettesave
do
  npm run smoke -- --desktop="$name" || break
done
python3 scripts/desktop_files.py collect
python3 scripts/shelf_check.py --saves analysis/windows/saves
```

Preparation checks the Windows installation against the imported disc. It sets up GDI, the VRT file type, the runtime and a guest-only copy of the CD executable. That copy changes the case of three letters in the string `creator.vrt` to `creator.VRT`. This matches the filename check in the viewer under Wine. [The preparation script](desktop_files.py) verifies the original string and the three changed byte positions. The ISO and extracted executable remain untouched.

The next phase makes the browser open a Windows save and send it back. It also prepares browser worlds with a vehicle, two stacks, charges and action bricks for Windows to open, edit and save.

```sh
npm run smoke -- --desktop-world --desktop-pairs
npm run smoke -- --desktop-world --desktop-pairs --large --depth16
python3 scripts/desktop_files.py roundtrip
npm run smoke -- --desktop-vehicle --previews
npm run smoke -- --desktop-combined
npm run smoke -- --desktop-charges --prepare-charges
npm run smoke -- --desktop-charges --prepare-charges --single
npm run smoke -- --desktop-action --prepare-actions
npm run smoke -- --desktop-camera --prepare-camera
npm run smoke -- --desktop-props --prepare-props
npm run smoke -- --desktop-joints --prepare-joints
npm run smoke -- --desktop-lamps --prepare-lamps
npm run smoke -- --desktop-sweep --prepare-sweep
npm run smoke -- --desktop-sweep --palms --prepare-sweep
npm run smoke -- --desktop-powered --prepare-powered
npm run smoke -- --desktop-springs --prepare-springs
python3 scripts/desktop_files.py exports
for name in copycheck fullcheck4 extended565 exportstack stackrefresh chooseplay chooseplay1024 targetkeys targetreopen rightedits trucklong trucktwice stacksteps steps565 stepskeys stepslift stepslift2 stepslift3 keymotion keypaint keychange stackdrag stackclimb keytiming keyover keymodifier keypriority keypriority2 keypriority3 keypriority4 stackpin stackstud staticplay
do
  npm run smoke -- --desktop="$name" || break
done
for name in chargepoint single charges chargeshd chargesidle unlit fuse800 fuse1024 actraw actlook actedit acthd propsmall propwide pizzalo pizzahi jointlow jointhi lamp800 lamp1024 sweep1 sweep2 sweep3 sweep4 turn1 turn2 turn3 turn4 palms1 palms2 powerlow powerhigh springlo springhi salvolo salvohi crosslo salvoaim aimsave800 aimsave1024 bullseye bullseyehi bullseyetrack bullseyeflight bullseyepool bullseyelanding patient800 patient1024
do
  npm run smoke -- --desktop="$name" || break
done
```

The remaining guest runs cover the two original screen sizes, control panels and keyboard sequences.

```sh
for name in panels800x16 panels800x32 panels800x32r3 panels1024x16 panels1024x32 guest800 softwin menu16 menu1024 settings1024 sliders16 slidershd seqkeys staykeys
do
  npm run smoke -- --desktop="$name" || break
done
for name in firstbuild moveclasswide chooseclass dressclass roadclass linkclasswide
do
  npm run smoke -- --desktop="$name" || break
done
for name in teachsmall teachwide confirmlo confirmtab quitcheck erasecheck erasewide noexternal noexternalhd dialoginput dialoginputhd quitinput quitturnhd
do
  npm run smoke -- --desktop="$name" || break
done
for name in mediainfo mediainfo1024 rightmenus middlecontrols auxhold auxdialog retarget shelftravel shelfholdhd shelfpick ownscroll ownscrollhd shelfback shelfbackhd
do
  npm run smoke -- --desktop="$name" || break
done
for name in handmove handclick handout handleft handbelow handpass handworld handtools handkeys handfocus importlive importswap fastpaint
do
  npm run smoke -- --desktop="$name" || break
done
for name in clocksites clockcars clockwide clockstreet clocktown ballsmall ballwide wandstop wandstopwide edgecontrols800 edgecontrols1024 targetbuttons targetedge800 targetedge1024 examkeys800 examkeys1024r navigation targetcheck orbittimes navhd aimhd rocker800 rocker1024 towercam towerlarge playclock briefplay returnbuild twiceplay
do
  npm run smoke -- --desktop="$name" || break
done
for name in dress dresshd newbody pathflags figureprops soundlabels soundlabelshd puttwo arena800 arena1024 roadcopy800 roadcopy1024 carry800 carry1024 pairride800 pairride1024 pairturn800 pairturn1024 pairmodel800 pairmodel1024 solomodel800 solomodel1024 copytrash800 copytrash1024 copybranch800 copybranch1024 deleteafter800 deleteafter1024 stock0 stock1 stock2 stock3 stock4 stock5 stock6 stock7 stock8 stock9
do
  npm run smoke -- --desktop="$name" || break
done
```

In this Wine guest the disabled black background window can cover the focused 3D window in Viewpoints. [The helper](viewfront.c) moves the already focused viewer to the front of that same process. It leaves its size, position, focus and contents alone. The following runs use an additional guest layer for the helper. The browser port runs without it.

```sh
python3 -m pip install ziglang==0.13.0
python3 -m ziglang cc -target x86-windows-gnu -Os -s scripts/viewfront.c -luser32 -lgdi32 -o analysis/windows/viewfront.exe
npm run smoke -- --desktop-dash --cabin --prepare-cabin
npm run smoke -- --desktop-wheel --prepare-wheel
npm run smoke -- --desktop-street --prepare-street
npm run smoke -- --desktop-runway --prepare-runway
npm run smoke -- --desktop-walkway --prepare-walkway
npm run smoke -- --prepare-radiocar
npm run smoke -- --prepare-radioair
python3 scripts/desktop_files.py monitors
# These recordings use the Target light to confirm the desktop is ready.
# The menus and monitors commands above generate these plans.
for name in targetpress800r targetpress1024s targetoutsideb targetreturn800r targetreturn1024 targetdriver800 targetdriver1024 targetsettle800 targetsettle1024 targetsteady800 targetsteady1024
do
  npm run smoke -- --desktop="$name" --measure-target || break
done
for name in clockglass clockride clockmirrors clockempty clockdash clockdash1024 clockview sortchopper clockpilot clockflight clockrotor clockheli glasskeys chargetap chargewide focus800 focus1024 focus32 focus16 clockfocus16 focusclock32 focusclock1024 clockfocus800 rockclock800 rockclock1024 cabinclock800 cabinmix800 cabinmix1024 cabintrack800 cabintrack1024 fixedcam fixedwide lenswait lensdelay dashpanels dashwide cabin cabinwide pilotpane pilotwide walknear walkwide fixedback driverback wheel800 wheel1024 street800 street1024 ignition1 ignition3 ignition4 steeringclock steerroad radioroad radioflight runway800 runway1024 lampglass walkway800 walkway1024
do
  npm run smoke -- --desktop="$name" || break
done
```

## Check the detonator panel

The [error report](desktop_errors.py) matches exception records in Wine to compiled VB5 event handlers. Some Windows sessions produced error 11 after using the panel, including a click on Build without firing a charge. The first handler reporting an error need not be the one that performed the arithmetic.

The [arithmetic check](desktop-vb-math.c) runs independently of Creator. It instantiates the installed slider to initialise MSVBVM50, then uses the same variant operations as Set_detonators at 005DB6FC through 005DB719. The following steps require the prepared guest and the Zig compiler from the monitor tests.

```sh
python3 -m ziglang cc -target x86-windows-gnu -Os -s scripts/desktop-vb-math.c -lole32 -loleaut32 -luser32 -luuid -o analysis/windows/vbcalc.exe
python3 scripts/desktop_files.py vb-math
npm run smoke -- --desktop=vbcalc
npm run smoke -- --desktop=vbcalcslow
python3 scripts/desktop_errors.py --arithmetic
```

The interpreter and JIT each passed all 2,048 tests of eight colour bits on 256 masks and 100 countdown decrements. An extra control calculation sets the x87 divide-by-zero flag in the test process. With that flag set, subtracting one from 100 still gives 99 and computing the Build divider still gives 781.25 twips. The flag survives both operations. The compiled handlers test status bits after those expressions at 005DD65B and 005A8E46. The control calculation shows one possible explanation for a delayed error. It does not establish where the original game first sets a flag.

For a direct test, [desktop_arithmetic.py](desktop_arithmetic.py) reads the local single-threaded BoxedWine 26R2 Web build 28 interpreter. It checks the input digest, observes 127 x87 instruction handlers and writes two separate test builds under `analysis/windows/`. The original distribution, guest files and main comparisons stay unchanged. The test requires `wasm2wat` from WABT and the Python package `wasmtime`. This run used WABT 1.0.39 and wasmtime 51.0.0. Use the directory containing `wasm2wat` as the argument. Prepare the single-charge save and the arithmetic controls first.

```sh
python3 scripts/desktop_arithmetic.py /path/to/wabt/bin
for plan in vbcalcslow crossrow skiprow rowpoints green closed directvalue movevalue
do
  npm run smoke -- --desktop="$plan" --watch-math
done
for plan in vbcalcslow directvalue movevalue green
do
  npm run smoke -- --desktop="$plan" --operand-tag
done
python3 scripts/desktop_errors.py --arithmetic --trace
```

The observer records changes to status bits 0, 2 and 3. It also records successful divisions in the Build and Play switch. For a memory division, the log includes the current and three previous floating-point instruction addresses, EAX, the operand address and bits, temporary register tag and cache flags. The columns for the last memory load are meaningful only when the instruction uses that load.

| Run | First division flagged by the guest | Value read |
| --- | --- | --- |
| `math-movevalue` | MSVBVM50 at 0F06C03F converting a mouse position. The low word of the point enters 0F048D78, then 0F048D86, 0F048D89 and 0F06C03C precede the division | 15.0, bits 41700000, with EAX = 105 for a seven-pixel position |
| `math-directvalue` | Creator at 005A8E0E during the click on Build after pressing OK | 1024.0, bits 44800000, from 00401D00. The same calculation worked on entry to Play |

Both operands were marked zero. The interpreter's `f1994` loads a new value in temporary register 8 without refreshing the old tag. Function `f2003` uses that tag when checking for division by zero. The separate `--operand-tag` build corrects a zero tag on a freshly loaded normal, finite single-precision value. It leaves both signed zeros and the status word alone. Both deliberate divisions by zero in the control still set the flag. Three original game sessions then returned to Build with no error. These results explain the traced failures in this interpreter. The other guest configurations and error reports have separate evidence.

The browser [replays](desktop-panel.mjs) use the same clicks and pointer jumps from the prepared plans. Choose the camera from the initial screen once for each run. Eight screens per route matched in each browser, including green detonation and the return to Build. These 24 screens stay outside the main totals.

```sh
npm run smoke -- --desktop-panel
npm run smoke -- --desktop-panel --stored-eye
python3 scripts/desktop_errors.py --panel chromium
```

Repeat both browser runs with `--webkit` or `--firefox` and supply the corresponding engine name to `--panel`.

Each guest run takes several minutes. Inspect the numbered images and `windows.log` in each capture folder. The guest uses a fresh writable overlay and an isolated browser origin for every run. Keep the references from Windows separate from the files under test. After verifying the reference frame numbers, run the three comparisons at the top of this page.
