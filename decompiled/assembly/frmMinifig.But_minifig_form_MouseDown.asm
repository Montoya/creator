005832b0  push ebp 
005832b1  mov ebp, esp 
005832b3  sub esp, 0xc 
005832b6  push 0x402376 
005832bb  mov eax, dword ptr fs:[0] 
005832c1  push eax 
005832c2  mov dword ptr fs:[0], esp 
005832c9  sub esp, 0x88 
005832cf  push ebx 
005832d0  push esi 
005832d1  mov esi, dword ptr [ebp + 8] 
005832d4  push edi 
005832d5  mov eax, esi 
005832d7  and esi, 0xfffffffe 
005832da  mov ecx, dword ptr [esi] 
005832dc  mov dword ptr [ebp - 0xc], esp 
005832df  and eax, 1 
005832e2  mov dword ptr [ebp - 8], 0x401748 
005832e9  push esi 
005832ea  mov dword ptr [ebp - 4], eax 
005832ed  mov dword ptr [ebp + 8], esi 
005832f0  call dword ptr [ecx + 4] 
005832f3  xor edi, edi 
005832f5  push 0x40ff1c 
005832fa  lea edx, [ebp - 0x2c] 
005832fd  push edx 
005832fe  mov dword ptr [ebp - 0x30], edi 
00583301  mov dword ptr [ebp - 0x34], edi 
00583304  mov dword ptr [ebp - 0x38], edi 
00583307  mov dword ptr [ebp - 0x3c], edi 
0058330a  mov dword ptr [ebp - 0x40], edi 
0058330d  mov dword ptr [ebp - 0x44], edi 
00583310  mov dword ptr [ebp - 0x48], edi 
00583313  mov dword ptr [ebp - 0x58], edi 
00583316  mov dword ptr [ebp - 0x68], edi 
00583319  mov dword ptr [ebp - 0x6c], edi 
0058331c  call dword ptr [0x5ea3d8] __vbaAryConstruct
00583322  mov eax, dword ptr [ebp - 0x20] 
00583325  mov word ptr [eax], 0xa 
0058332a  mov ecx, dword ptr [ebp - 0x20] 
0058332d  mov word ptr [ecx + 2], 0xb 
00583333  mov edx, dword ptr [ebp - 0x20] 
00583336  mov word ptr [edx + 4], 0xc 
0058333c  mov eax, dword ptr [ebp - 0x20] 
0058333f  mov word ptr [eax + 6], 0xd 
00583345  mov ecx, dword ptr [ebp - 0x20] 
00583348  mov word ptr [ecx + 8], 0xe 
0058334e  mov edx, dword ptr [ebp - 0x20] 
00583351  mov word ptr [edx + 0xa], 0xf 
00583357  mov eax, dword ptr [ebp - 0x20] 
0058335a  mov word ptr [eax + 0xc], 0x10 
00583360  mov ecx, dword ptr [esi] 
00583362  push esi 
00583363  call dword ptr [ecx + 0x328] 
00583369  push eax 
0058336a  lea edx, [ebp - 0x40] 
0058336d  push edx 
0058336e  call dword ptr [0x5ea358] __vbaObjSet
00583374  mov edx, dword ptr [ebp + 0xc] 
00583377  lea ecx, [ebp - 0x44] 
0058337a  push ecx 
0058337b  xor ecx, ecx 
0058337d  mov cx, word ptr [edx] 
00583380  mov ebx, eax 
00583382  mov eax, dword ptr [ebx] 
00583384  push ecx 
00583385  push ebx 
00583386  call dword ptr [eax + 0x40] 
00583389  cmp eax, edi 
0058338b  jge 0x58339c 
0058338d  push 0x40 
0058338f  push 0x40dadc 
00583394  push ebx 
00583395  push eax 
00583396  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058339c  mov edx, dword ptr [ebp - 0x44] 
0058339f  mov eax, dword ptr [esi] 
005833a1  push 0x40c928 
005833a6  push edi 
005833a7  push 4 
005833a9  push esi 
005833aa  mov dword ptr [ebp - 0x8c], edx 
005833b0  call dword ptr [eax + 0x344] 
005833b6  mov esi, dword ptr [0x5ea358] 
005833bc  push eax 
005833bd  lea ecx, [ebp - 0x30] 
005833c0  push ecx 
005833c1  call esi 
005833c3  push eax 
005833c4  lea edx, [ebp - 0x58] 
005833c7  push edx 
005833c8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005833ce  add esp, 0x10 
005833d1  push eax 
005833d2  call dword ptr [0x5ea3d4] __vbaCastObjVar
005833d8  push eax 
005833d9  lea eax, [ebp - 0x34] 
005833dc  push eax 
005833dd  call esi 
005833df  mov ecx, dword ptr [ebp + 0xc] 
005833e2  movsx ebx, word ptr [ecx] 
005833e5  cmp ebx, 8 
005833e8  mov esi, eax 
005833ea  jb 0x5833f2 
005833ec  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005833f2  mov edx, dword ptr [ebp - 0x20] 
005833f5  lea eax, [edx + ebx*2] 
005833f8  mov dword ptr [ebp - 0x60], eax 
005833fb  lea edx, [ebp - 0x38] 
005833fe  push edx 
005833ff  lea eax, [ebp - 0x68] 
00583402  push eax 
00583403  mov dword ptr [ebp - 0x68], 0x4002 
0058340a  mov ecx, dword ptr [esi] 
0058340c  push esi 
0058340d  call dword ptr [ecx + 0x24] 
00583410  cmp eax, edi 
00583412  jge 0x583423 
00583414  push 0x24 
00583416  push 0x40c928 
0058341b  push esi 
0058341c  push eax 
0058341d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583423  mov eax, dword ptr [ebp - 0x38] 
00583426  mov ecx, dword ptr [eax] 
00583428  lea edx, [ebp - 0x3c] 
0058342b  push edx 
0058342c  push eax 
0058342d  mov esi, eax 
0058342f  call dword ptr [ecx + 0x34] 
00583432  cmp eax, edi 
00583434  jge 0x583445 
00583436  push 0x34 
00583438  push 0x40c970 
0058343d  push esi 
0058343e  push eax 
0058343f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583445  mov eax, dword ptr [ebp - 0x3c] 
00583448  mov esi, dword ptr [ebp - 0x8c] 
0058344e  push eax 
0058344f  lea eax, [ebp - 0x48] 
00583452  mov dword ptr [ebp - 0x3c], edi 
00583455  mov ebx, dword ptr [esi] 
00583457  push eax 
00583458  call dword ptr [0x5ea358] __vbaObjSet
0058345e  push eax 
0058345f  push esi 
00583460  call dword ptr [ebx + 0x5c] 
00583463  cmp eax, edi 
00583465  jge 0x583476 
00583467  push 0x5c 
00583469  push 0x40c980 
0058346e  push esi 
0058346f  push eax 
00583470  call dword ptr [0x5ea324] __vbaHresultCheckObj
00583476  lea ecx, [ebp - 0x44] 
00583479  push ecx 
0058347a  lea edx, [ebp - 0x48] 
0058347d  push edx 
0058347e  lea eax, [ebp - 0x40] 
00583481  push eax 
00583482  lea ecx, [ebp - 0x38] 
00583485  push ecx 
00583486  lea edx, [ebp - 0x34] 
00583489  push edx 
0058348a  lea eax, [ebp - 0x30] 
0058348d  push eax 
0058348e  push 6 
00583490  call dword ptr [0x5ea300] __vbaFreeObjList
00583496  add esp, 0x1c 
00583499  lea ecx, [ebp - 0x58] 
0058349c  call dword ptr [0x5ea2d8] __vbaFreeVar
005834a2  mov dword ptr [ebp - 4], edi 
005834a5  push 0x5834f0 
005834aa  jmp 0x5834dd 
005834ac  lea ecx, [ebp - 0x48] 
005834af  push ecx 
005834b0  lea edx, [ebp - 0x44] 
005834b3  push edx 
005834b4  lea eax, [ebp - 0x40] 
005834b7  push eax 
005834b8  lea ecx, [ebp - 0x3c] 
005834bb  push ecx 
005834bc  lea edx, [ebp - 0x38] 
005834bf  push edx 
005834c0  lea eax, [ebp - 0x34] 
005834c3  push eax 
005834c4  lea ecx, [ebp - 0x30] 
005834c7  push ecx 
005834c8  push 7 
005834ca  call dword ptr [0x5ea300] __vbaFreeObjList
005834d0  add esp, 0x20 
005834d3  lea ecx, [ebp - 0x58] 
005834d6  call dword ptr [0x5ea2d8] __vbaFreeVar
005834dc  ret  
005834dd  lea eax, [ebp - 0x6c] 
005834e0  push eax 
005834e1  lea edx, [ebp - 0x2c] 
005834e4  push 0 
005834e6  mov dword ptr [ebp - 0x6c], edx 
005834e9  call dword ptr [0x5ea330] __vbaAryDestruct
005834ef  ret  
005834f0  mov eax, dword ptr [ebp + 8] 
005834f3  mov ecx, dword ptr [eax] 
005834f5  push eax 
005834f6  call dword ptr [ecx + 8] 
005834f9  mov ecx, dword ptr [ebp - 0x14] 
005834fc  mov eax, dword ptr [ebp - 4] 
005834ff  pop edi 
00583500  pop esi 
00583501  mov dword ptr fs:[0], ecx 
00583508  pop ebx 
00583509  mov esp, ebp 
0058350b  pop ebp 
0058350c  ret 0x18 
0058350f  nop  
