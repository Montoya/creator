005cb1d0  push ebp 
005cb1d1  mov ebp, esp 
005cb1d3  sub esp, 0xc 
005cb1d6  push 0x402376 
005cb1db  mov eax, dword ptr fs:[0] 
005cb1e1  push eax 
005cb1e2  mov dword ptr fs:[0], esp 
005cb1e9  sub esp, 0x84 
005cb1ef  push ebx 
005cb1f0  push esi 
005cb1f1  mov esi, dword ptr [ebp + 8] 
005cb1f4  push edi 
005cb1f5  mov eax, esi 
005cb1f7  and esi, 0xfffffffe 
005cb1fa  mov ecx, dword ptr [esi] 
005cb1fc  mov dword ptr [ebp - 0xc], esp 
005cb1ff  and eax, 1 
005cb202  mov dword ptr [ebp - 8], 0x4020e8 
005cb209  push esi 
005cb20a  mov dword ptr [ebp - 4], eax 
005cb20d  mov dword ptr [ebp + 8], esi 
005cb210  call dword ptr [ecx + 4] 
005cb213  mov edx, dword ptr [esi] 
005cb215  xor ebx, ebx 
005cb217  push esi 
005cb218  mov dword ptr [ebp - 0x18], ebx 
005cb21b  mov dword ptr [ebp - 0x1c], ebx 
005cb21e  mov dword ptr [ebp - 0x20], ebx 
005cb221  mov dword ptr [ebp - 0x24], ebx 
005cb224  mov dword ptr [ebp - 0x28], ebx 
005cb227  mov dword ptr [ebp - 0x2c], ebx 
005cb22a  mov dword ptr [ebp - 0x30], ebx 
005cb22d  mov dword ptr [ebp - 0x40], ebx 
005cb230  mov dword ptr [ebp - 0x50], ebx 
005cb233  mov dword ptr [ebp - 0x7c], ebx 
005cb236  call dword ptr [edx + 0x33c] 
005cb23c  mov edi, dword ptr [0x5ea358] 
005cb242  push eax 
005cb243  lea eax, [ebp - 0x1c] 
005cb246  push eax 
005cb247  call edi 
005cb249  mov ecx, dword ptr [eax] 
005cb24b  lea edx, [ebp - 0x18] 
005cb24e  push edx 
005cb24f  push eax 
005cb250  mov dword ptr [ebp - 0x64], eax 
005cb253  call dword ptr [ecx + 0xb8] 
005cb259  cmp eax, ebx 
005cb25b  jge 0x5cb272 
005cb25d  mov ecx, dword ptr [ebp - 0x64] 
005cb260  push 0xb8 
005cb265  push 0x40c980 
005cb26a  push ecx 
005cb26b  push eax 
005cb26c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb272  mov edx, dword ptr [ebp - 0x18] 
005cb275  lea ecx, [ebp - 0x7c] 
005cb278  mov dword ptr [ebp - 0x18], ebx 
005cb27b  call dword ptr [0x5ea4e8] __vbaStrMove
005cb281  lea ecx, [ebp - 0x1c] 
005cb284  call dword ptr [0x5ea514] __vbaFreeObj
005cb28a  mov edx, dword ptr [ebp - 0x7c] 
005cb28d  push edx 
005cb28e  push 0x40ebe0 
005cb293  call dword ptr [0x5ea3bc] __vbaStrCmp
005cb299  test eax, eax 
005cb29b  jne 0x5cb3e6 
005cb2a1  mov eax, dword ptr [esi] 
005cb2a3  push esi 
005cb2a4  call dword ptr [eax + 0x33c] 
005cb2aa  push eax 
005cb2ab  lea ecx, [ebp - 0x30] 
005cb2ae  push ecx 
005cb2af  call edi 
005cb2b1  mov edx, dword ptr [esi] 
005cb2b3  push 0x40c928 
005cb2b8  push ebx 
005cb2b9  push 4 
005cb2bb  push esi 
005cb2bc  mov dword ptr [ebp - 0x74], eax 
005cb2bf  call dword ptr [edx + 0x36c] 
005cb2c5  push eax 
005cb2c6  lea eax, [ebp - 0x1c] 
005cb2c9  push eax 
005cb2ca  call edi 
005cb2cc  push eax 
005cb2cd  lea ecx, [ebp - 0x40] 
005cb2d0  push ecx 
005cb2d1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cb2d7  add esp, 0x10 
005cb2da  push eax 
005cb2db  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cb2e1  push eax 
005cb2e2  lea edx, [ebp - 0x20] 
005cb2e5  push edx 
005cb2e6  call edi 
005cb2e8  lea ecx, [ebp - 0x24] 
005cb2eb  push ecx 
005cb2ec  lea edx, [ebp - 0x50] 
005cb2ef  mov ebx, eax 
005cb2f1  push edx 
005cb2f2  mov dword ptr [ebp - 0x48], 0x12 
005cb2f9  mov dword ptr [ebp - 0x50], 2 
005cb300  mov eax, dword ptr [ebx] 
005cb302  push ebx 
005cb303  call dword ptr [eax + 0x24] 
005cb306  test eax, eax 
005cb308  jge 0x5cb319 
005cb30a  push 0x24 
005cb30c  push 0x40c928 
005cb311  push ebx 
005cb312  push eax 
005cb313  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb319  mov eax, dword ptr [ebp - 0x24] 
005cb31c  mov ecx, dword ptr [eax] 
005cb31e  lea edx, [ebp - 0x28] 
005cb321  push edx 
005cb322  push eax 
005cb323  mov ebx, eax 
005cb325  call dword ptr [ecx + 0x34] 
005cb328  test eax, eax 
005cb32a  jge 0x5cb33b 
005cb32c  push 0x34 
005cb32e  push 0x40c970 
005cb333  push ebx 
005cb334  push eax 
005cb335  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb33b  mov eax, dword ptr [ebp - 0x28] 
005cb33e  mov ecx, dword ptr [ebp - 0x74] 
005cb341  push eax 
005cb342  lea edx, [ebp - 0x2c] 
005cb345  mov dword ptr [ebp - 0x28], 0 
005cb34c  mov ebx, dword ptr [ecx] 
005cb34e  push edx 
005cb34f  call edi 
005cb351  push eax 
005cb352  mov dword ptr [ebp - 0x94], ebx 
005cb358  mov ebx, dword ptr [ebp - 0x74] 
005cb35b  mov eax, dword ptr [ebp - 0x94] 
005cb361  push ebx 
005cb362  call dword ptr [eax + 0x5c] 
005cb365  test eax, eax 
005cb367  jge 0x5cb378 
005cb369  push 0x5c 
005cb36b  push 0x40c980 
005cb370  push ebx 
005cb371  push eax 
005cb372  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb378  lea ecx, [ebp - 0x30] 
005cb37b  push ecx 
005cb37c  lea edx, [ebp - 0x2c] 
005cb37f  push edx 
005cb380  lea eax, [ebp - 0x24] 
005cb383  push eax 
005cb384  lea ecx, [ebp - 0x20] 
005cb387  push ecx 
005cb388  lea edx, [ebp - 0x1c] 
005cb38b  push edx 
005cb38c  push 5 
005cb38e  call dword ptr [0x5ea300] __vbaFreeObjList
005cb394  add esp, 0x18 
005cb397  lea eax, [ebp - 0x50] 
005cb39a  push eax 
005cb39b  lea ecx, [ebp - 0x40] 
005cb39e  push ecx 
005cb39f  push 2 
005cb3a1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cb3a7  mov edx, dword ptr [esi] 
005cb3a9  add esp, 0xc 
005cb3ac  push esi 
005cb3ad  call dword ptr [edx + 0x33c] 
005cb3b3  push eax 
005cb3b4  lea eax, [ebp - 0x1c] 
005cb3b7  push eax 
005cb3b8  call edi 
005cb3ba  mov esi, eax 
005cb3bc  mov edi, dword ptr [esi] 
005cb3be  push 1 
005cb3c0  call dword ptr [0x5ea2b8] __vbaStrI2
005cb3c6  mov edx, eax 
005cb3c8  lea ecx, [ebp - 0x18] 
005cb3cb  call dword ptr [0x5ea4e8] __vbaStrMove
005cb3d1  push eax 
005cb3d2  push esi 
005cb3d3  call dword ptr [edi + 0xbc] 
005cb3d9  test eax, eax 
005cb3db  jge 0x5cb54b 
005cb3e1  jmp 0x5cb539 
005cb3e6  mov ecx, dword ptr [ebp - 0x7c] 
005cb3e9  push ecx 
005cb3ea  push 0x410274 
005cb3ef  call dword ptr [0x5ea3bc] __vbaStrCmp
005cb3f5  test eax, eax 
005cb3f7  jne 0x5cb55f 
005cb3fd  mov edx, dword ptr [esi] 
005cb3ff  push esi 
005cb400  call dword ptr [edx + 0x33c] 
005cb406  push eax 
005cb407  lea eax, [ebp - 0x30] 
005cb40a  push eax 
005cb40b  call edi 
005cb40d  mov ecx, dword ptr [esi] 
005cb40f  push 0x40c928 
005cb414  push ebx 
005cb415  push 4 
005cb417  push esi 
005cb418  mov dword ptr [ebp - 0x74], eax 
005cb41b  call dword ptr [ecx + 0x36c] 
005cb421  push eax 
005cb422  lea edx, [ebp - 0x1c] 
005cb425  push edx 
005cb426  call edi 
005cb428  push eax 
005cb429  lea eax, [ebp - 0x40] 
005cb42c  push eax 
005cb42d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cb433  add esp, 0x10 
005cb436  push eax 
005cb437  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cb43d  push eax 
005cb43e  lea ecx, [ebp - 0x20] 
005cb441  push ecx 
005cb442  call edi 
005cb444  mov ebx, eax 
005cb446  lea eax, [ebp - 0x24] 
005cb449  push eax 
005cb44a  lea ecx, [ebp - 0x50] 
005cb44d  push ecx 
005cb44e  mov dword ptr [ebp - 0x48], 0x11 
005cb455  mov dword ptr [ebp - 0x50], 2 
005cb45c  mov edx, dword ptr [ebx] 
005cb45e  push ebx 
005cb45f  call dword ptr [edx + 0x24] 
005cb462  test eax, eax 
005cb464  jge 0x5cb475 
005cb466  push 0x24 
005cb468  push 0x40c928 
005cb46d  push ebx 
005cb46e  push eax 
005cb46f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb475  mov eax, dword ptr [ebp - 0x24] 
005cb478  mov edx, dword ptr [eax] 
005cb47a  lea ecx, [ebp - 0x28] 
005cb47d  push ecx 
005cb47e  push eax 
005cb47f  mov ebx, eax 
005cb481  call dword ptr [edx + 0x34] 
005cb484  test eax, eax 
005cb486  jge 0x5cb497 
005cb488  push 0x34 
005cb48a  push 0x40c970 
005cb48f  push ebx 
005cb490  push eax 
005cb491  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb497  mov eax, dword ptr [ebp - 0x28] 
005cb49a  mov edx, dword ptr [ebp - 0x74] 
005cb49d  push eax 
005cb49e  lea eax, [ebp - 0x2c] 
005cb4a1  mov dword ptr [ebp - 0x28], 0 
005cb4a8  mov ebx, dword ptr [edx] 
005cb4aa  push eax 
005cb4ab  call edi 
005cb4ad  mov dword ptr [ebp - 0x98], ebx 
005cb4b3  mov ebx, dword ptr [ebp - 0x74] 
005cb4b6  mov ecx, dword ptr [ebp - 0x98] 
005cb4bc  push eax 
005cb4bd  push ebx 
005cb4be  call dword ptr [ecx + 0x5c] 
005cb4c1  test eax, eax 
005cb4c3  jge 0x5cb4d4 
005cb4c5  push 0x5c 
005cb4c7  push 0x40c980 
005cb4cc  push ebx 
005cb4cd  push eax 
005cb4ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb4d4  lea edx, [ebp - 0x30] 
005cb4d7  push edx 
005cb4d8  lea eax, [ebp - 0x2c] 
005cb4db  push eax 
005cb4dc  lea ecx, [ebp - 0x24] 
005cb4df  push ecx 
005cb4e0  lea edx, [ebp - 0x20] 
005cb4e3  push edx 
005cb4e4  lea eax, [ebp - 0x1c] 
005cb4e7  push eax 
005cb4e8  push 5 
005cb4ea  call dword ptr [0x5ea300] __vbaFreeObjList
005cb4f0  add esp, 0x18 
005cb4f3  lea ecx, [ebp - 0x50] 
005cb4f6  push ecx 
005cb4f7  lea edx, [ebp - 0x40] 
005cb4fa  push edx 
005cb4fb  push 2 
005cb4fd  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cb503  mov eax, dword ptr [esi] 
005cb505  add esp, 0xc 
005cb508  push esi 
005cb509  call dword ptr [eax + 0x33c] 
005cb50f  push eax 
005cb510  lea ecx, [ebp - 0x1c] 
005cb513  push ecx 
005cb514  call edi 
005cb516  mov esi, eax 
005cb518  mov edi, dword ptr [esi] 
005cb51a  push 0 
005cb51c  call dword ptr [0x5ea2b8] __vbaStrI2
005cb522  mov edx, eax 
005cb524  lea ecx, [ebp - 0x18] 
005cb527  call dword ptr [0x5ea4e8] __vbaStrMove
005cb52d  push eax 
005cb52e  push esi 
005cb52f  call dword ptr [edi + 0xbc] 
005cb535  test eax, eax 
005cb537  jge 0x5cb54b 
005cb539  push 0xbc 
005cb53e  push 0x40c980 
005cb543  push esi 
005cb544  push eax 
005cb545  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb54b  lea ecx, [ebp - 0x18] 
005cb54e  call dword ptr [0x5ea510] __vbaFreeStr
005cb554  lea ecx, [ebp - 0x1c] 
005cb557  call dword ptr [0x5ea514] __vbaFreeObj
005cb55d  xor ebx, ebx 
005cb55f  mov dword ptr [ebp - 4], ebx 
005cb562  push 0x5cb5b3 
005cb567  jmp 0x5cb5a9 
005cb569  lea ecx, [ebp - 0x18] 
005cb56c  call dword ptr [0x5ea510] __vbaFreeStr
005cb572  lea edx, [ebp - 0x30] 
005cb575  push edx 
005cb576  lea eax, [ebp - 0x2c] 
005cb579  push eax 
005cb57a  lea ecx, [ebp - 0x28] 
005cb57d  push ecx 
005cb57e  lea edx, [ebp - 0x24] 
005cb581  push edx 
005cb582  lea eax, [ebp - 0x20] 
005cb585  push eax 
005cb586  lea ecx, [ebp - 0x1c] 
005cb589  push ecx 
005cb58a  push 6 
005cb58c  call dword ptr [0x5ea300] __vbaFreeObjList
005cb592  add esp, 0x1c 
005cb595  lea edx, [ebp - 0x50] 
005cb598  push edx 
005cb599  lea eax, [ebp - 0x40] 
005cb59c  push eax 
005cb59d  push 2 
005cb59f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cb5a5  add esp, 0xc 
005cb5a8  ret  
005cb5a9  lea ecx, [ebp - 0x7c] 
005cb5ac  jmp dword ptr [0x5ea510] __vbaFreeStr
005cb5b2  ret  
005cb5b3  mov eax, dword ptr [ebp + 8] 
005cb5b6  mov ecx, dword ptr [eax] 
005cb5b8  push eax 
005cb5b9  call dword ptr [ecx + 8] 
005cb5bc  mov ecx, dword ptr [ebp - 0x14] 
005cb5bf  mov eax, dword ptr [ebp - 4] 
005cb5c2  pop edi 
005cb5c3  pop esi 
005cb5c4  mov dword ptr fs:[0], ecx 
005cb5cb  pop ebx 
005cb5cc  mov esp, ebp 
005cb5ce  pop ebp 
005cb5cf  ret 4 
005cb5d2  nop  
005cb5d3  nop  
005cb5d4  nop  
005cb5d5  nop  
005cb5d6  nop  
005cb5d7  nop  
005cb5d8  nop  
005cb5d9  nop  
005cb5da  nop  
005cb5db  nop  
005cb5dc  nop  
005cb5dd  nop  
005cb5de  nop  
005cb5df  nop  
