00575270  push ebp 
00575271  mov ebp, esp 
00575273  sub esp, 0xc 
00575276  push 0x402376 
0057527b  mov eax, dword ptr fs:[0] 
00575281  push eax 
00575282  mov dword ptr fs:[0], esp 
00575289  sub esp, 0x60 
0057528c  push ebx 
0057528d  push esi 
0057528e  mov esi, dword ptr [ebp + 8] 
00575291  push edi 
00575292  mov eax, esi 
00575294  and esi, 0xfffffffe 
00575297  mov ecx, dword ptr [esi] 
00575299  mov dword ptr [ebp - 0xc], esp 
0057529c  and eax, 1 
0057529f  mov dword ptr [ebp - 8], 0x401598 
005752a6  push esi 
005752a7  mov dword ptr [ebp - 4], eax 
005752aa  mov dword ptr [ebp + 8], esi 
005752ad  call dword ptr [ecx + 4] 
005752b0  xor ebx, ebx 
005752b2  push 0x5e017c 
005752b7  lea edx, [ebp - 0x58] 
005752ba  mov dword ptr [ebp - 0x58], ebx 
005752bd  push edx 
005752be  mov dword ptr [ebp - 0x24], ebx 
005752c1  mov dword ptr [ebp - 0x28], ebx 
005752c4  mov dword ptr [ebp - 0x2c], ebx 
005752c7  mov dword ptr [ebp - 0x30], ebx 
005752ca  mov dword ptr [ebp - 0x34], ebx 
005752cd  mov dword ptr [ebp - 0x38], ebx 
005752d0  mov dword ptr [ebp - 0x48], ebx 
005752d3  mov dword ptr [ebp - 0x50], 1 
005752da  mov dword ptr [ebp - 0x58], 0x8002 
005752e1  call dword ptr [0x5ea49c] __vbaVarTstNe
005752e7  test ax, ax 
005752ea  je 0x57540a 
005752f0  mov eax, dword ptr [esi] 
005752f2  push esi 
005752f3  call dword ptr [eax + 0x330] 
005752f9  push eax 
005752fa  lea ecx, [ebp - 0x38] 
005752fd  push ecx 
005752fe  call dword ptr [0x5ea358] __vbaObjSet
00575304  mov edi, eax 
00575306  cmp dword ptr [0x5e136c], ebx 
0057530c  jne 0x57531e 
0057530e  push 0x5e136c 
00575313  push 0x40c8e8 
00575318  call dword ptr [0x5ea460] __vbaNew2
0057531e  mov esi, dword ptr [0x5e136c] 
00575324  xor edx, edx 
00575326  mov dx, word ptr [0x5e0088] 
0057532d  push 0x40f384 
00575332  push edx 
00575333  call dword ptr [0x5ea2b8] __vbaStrI2
00575339  mov ebx, dword ptr [0x5ea4e8] 
0057533f  mov edx, eax 
00575341  lea ecx, [ebp - 0x28] 
00575344  call ebx 
00575346  push eax 
00575347  call dword ptr [0x5ea318] __vbaStrCat
0057534d  mov edx, eax 
0057534f  lea ecx, [ebp - 0x2c] 
00575352  call ebx 
00575354  push eax 
00575355  push 0x40c94c 
0057535a  call dword ptr [0x5ea318] __vbaStrCat
00575360  mov dword ptr [ebp - 0x40], eax 
00575363  lea eax, [ebp - 0x30] 
00575366  push eax 
00575367  lea ecx, [ebp - 0x24] 
0057536a  mov dword ptr [ebp - 0x48], 8 
00575371  mov ebx, dword ptr [esi] 
00575373  push ecx 
00575374  call dword ptr [0x5ea450] __vbaI2Var
0057537a  mov ecx, dword ptr [ebp - 0x44] 
0057537d  push eax 
0057537e  mov eax, dword ptr [ebp - 0x48] 
00575381  sub esp, 0x10 
00575384  mov edx, esp 
00575386  mov dword ptr [edx], eax 
00575388  mov eax, dword ptr [ebp - 0x40] 
0057538b  mov dword ptr [edx + 4], ecx 
0057538e  mov ecx, dword ptr [ebp - 0x3c] 
00575391  mov dword ptr [edx + 8], eax 
00575394  push esi 
00575395  mov dword ptr [edx + 0xc], ecx 
00575398  call dword ptr [ebx + 0x34] 
0057539b  xor ebx, ebx 
0057539d  cmp eax, ebx 
0057539f  jge 0x5753b0 
005753a1  push 0x34 
005753a3  push 0x40c8d8 
005753a8  push esi 
005753a9  push eax 
005753aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005753b0  mov eax, dword ptr [ebp - 0x30] 
005753b3  push eax 
005753b4  lea edx, [ebp - 0x34] 
005753b7  mov dword ptr [ebp - 0x30], ebx 
005753ba  mov esi, dword ptr [edi] 
005753bc  push edx 
005753bd  call dword ptr [0x5ea358] __vbaObjSet
005753c3  push eax 
005753c4  push edi 
005753c5  call dword ptr [esi + 0x5c] 
005753c8  cmp eax, ebx 
005753ca  jge 0x5753db 
005753cc  push 0x5c 
005753ce  push 0x40c980 
005753d3  push edi 
005753d4  push eax 
005753d5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005753db  lea eax, [ebp - 0x2c] 
005753de  push eax 
005753df  lea ecx, [ebp - 0x28] 
005753e2  push ecx 
005753e3  push 2 
005753e5  call dword ptr [0x5ea484] __vbaFreeStrList
005753eb  add esp, 0xc 
005753ee  lea edx, [ebp - 0x38] 
005753f1  push edx 
005753f2  lea eax, [ebp - 0x34] 
005753f5  push eax 
005753f6  push 2 
005753f8  call dword ptr [0x5ea300] __vbaFreeObjList
005753fe  add esp, 0xc 
00575401  lea ecx, [ebp - 0x48] 
00575404  call dword ptr [0x5ea2d8] __vbaFreeVar
0057540a  mov dword ptr [ebp - 4], ebx 
0057540d  push 0x575452 
00575412  jmp 0x575448 
00575414  lea ecx, [ebp - 0x2c] 
00575417  push ecx 
00575418  lea edx, [ebp - 0x28] 
0057541b  push edx 
0057541c  push 2 
0057541e  call dword ptr [0x5ea484] __vbaFreeStrList
00575424  add esp, 0xc 
00575427  lea eax, [ebp - 0x38] 
0057542a  push eax 
0057542b  lea ecx, [ebp - 0x34] 
0057542e  push ecx 
0057542f  lea edx, [ebp - 0x30] 
00575432  push edx 
00575433  push 3 
00575435  call dword ptr [0x5ea300] __vbaFreeObjList
0057543b  add esp, 0x10 
0057543e  lea ecx, [ebp - 0x48] 
00575441  call dword ptr [0x5ea2d8] __vbaFreeVar
00575447  ret  
00575448  lea ecx, [ebp - 0x24] 
0057544b  jmp dword ptr [0x5ea2d8] __vbaFreeVar
00575451  ret  
00575452  mov eax, dword ptr [ebp + 8] 
00575455  mov ecx, dword ptr [eax] 
00575457  push eax 
00575458  call dword ptr [ecx + 8] 
0057545b  mov ecx, dword ptr [ebp - 0x14] 
0057545e  mov eax, dword ptr [ebp - 4] 
00575461  pop edi 
00575462  pop esi 
00575463  mov dword ptr fs:[0], ecx 
0057546a  pop ebx 
0057546b  mov esp, ebp 
0057546d  pop ebp 
0057546e  ret 0x14 
00575471  nop  
00575472  nop  
00575473  nop  
00575474  nop  
00575475  nop  
00575476  nop  
00575477  nop  
00575478  nop  
00575479  nop  
0057547a  nop  
0057547b  nop  
0057547c  nop  
0057547d  nop  
0057547e  nop  
0057547f  nop  
