0057d310  push ebp 
0057d311  mov ebp, esp 
0057d313  sub esp, 0xc 
0057d316  push 0x402376 
0057d31b  mov eax, dword ptr fs:[0] 
0057d321  push eax 
0057d322  mov dword ptr fs:[0], esp 
0057d329  sub esp, 0x78 
0057d32c  push ebx 
0057d32d  push esi 
0057d32e  mov esi, dword ptr [ebp + 8] 
0057d331  push edi 
0057d332  mov eax, esi 
0057d334  and esi, 0xfffffffe 
0057d337  mov ecx, dword ptr [esi] 
0057d339  mov dword ptr [ebp - 0xc], esp 
0057d33c  and eax, 1 
0057d33f  mov dword ptr [ebp - 8], 0x4016f0 
0057d346  push esi 
0057d347  mov dword ptr [ebp - 4], eax 
0057d34a  mov dword ptr [ebp + 8], esi 
0057d34d  call dword ptr [ecx + 4] 
0057d350  mov edx, dword ptr [ebp + 0xc] 
0057d353  xor eax, eax 
0057d355  cmp word ptr [edx], 2 
0057d359  mov dword ptr [ebp - 0x18], eax 
0057d35c  mov dword ptr [ebp - 0x1c], eax 
0057d35f  mov dword ptr [ebp - 0x20], eax 
0057d362  mov dword ptr [ebp - 0x24], eax 
0057d365  mov dword ptr [ebp - 0x28], eax 
0057d368  mov dword ptr [ebp - 0x2c], eax 
0057d36b  mov dword ptr [ebp - 0x30], eax 
0057d36e  mov dword ptr [ebp - 0x40], eax 
0057d371  mov dword ptr [ebp - 0x50], eax 
0057d374  jle 0x57d4ae 
0057d37a  mov eax, dword ptr [esi] 
0057d37c  push esi 
0057d37d  call dword ptr [eax + 0x310] 
0057d383  mov edi, dword ptr [0x5ea358] 
0057d389  push eax 
0057d38a  lea ecx, [ebp - 0x28] 
0057d38d  push ecx 
0057d38e  call edi 
0057d390  mov ecx, dword ptr [ebp + 0xc] 
0057d393  mov ebx, eax 
0057d395  mov edx, dword ptr [ebx] 
0057d397  lea eax, [ebp - 0x2c] 
0057d39a  push eax 
0057d39b  mov ax, word ptr [ecx] 
0057d39e  sub ax, 3 
0057d3a2  jo 0x57d513 
0057d3a8  push eax 
0057d3a9  push ebx 
0057d3aa  call dword ptr [edx + 0x40] 
0057d3ad  test eax, eax 
0057d3af  jge 0x57d3c0 
0057d3b1  push 0x40 
0057d3b3  push 0x40dadc 
0057d3b8  push ebx 
0057d3b9  push eax 
0057d3ba  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d3c0  mov ecx, dword ptr [esi] 
0057d3c2  mov ebx, dword ptr [ebp - 0x2c] 
0057d3c5  push 0x40c928 
0057d3ca  push 0 
0057d3cc  push 4 
0057d3ce  push esi 
0057d3cf  call dword ptr [ecx + 0x340] 
0057d3d5  push eax 
0057d3d6  lea edx, [ebp - 0x18] 
0057d3d9  push edx 
0057d3da  call edi 
0057d3dc  push eax 
0057d3dd  lea eax, [ebp - 0x40] 
0057d3e0  push eax 
0057d3e1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057d3e7  add esp, 0x10 
0057d3ea  push eax 
0057d3eb  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057d3f1  push eax 
0057d3f2  lea ecx, [ebp - 0x1c] 
0057d3f5  push ecx 
0057d3f6  call edi 
0057d3f8  mov esi, eax 
0057d3fa  lea eax, [ebp - 0x20] 
0057d3fd  push eax 
0057d3fe  lea ecx, [ebp - 0x50] 
0057d401  push ecx 
0057d402  mov dword ptr [ebp - 0x48], 1 
0057d409  mov dword ptr [ebp - 0x50], 2 
0057d410  mov edx, dword ptr [esi] 
0057d412  push esi 
0057d413  call dword ptr [edx + 0x24] 
0057d416  test eax, eax 
0057d418  jge 0x57d429 
0057d41a  push 0x24 
0057d41c  push 0x40c928 
0057d421  push esi 
0057d422  push eax 
0057d423  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d429  mov eax, dword ptr [ebp - 0x20] 
0057d42c  mov edx, dword ptr [eax] 
0057d42e  lea ecx, [ebp - 0x24] 
0057d431  push ecx 
0057d432  push eax 
0057d433  mov esi, eax 
0057d435  call dword ptr [edx + 0x34] 
0057d438  test eax, eax 
0057d43a  jge 0x57d44b 
0057d43c  push 0x34 
0057d43e  push 0x40c970 
0057d443  push esi 
0057d444  push eax 
0057d445  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d44b  mov eax, dword ptr [ebp - 0x24] 
0057d44e  push eax 
0057d44f  lea edx, [ebp - 0x30] 
0057d452  mov dword ptr [ebp - 0x24], 0 
0057d459  mov esi, dword ptr [ebx] 
0057d45b  push edx 
0057d45c  call edi 
0057d45e  push eax 
0057d45f  push ebx 
0057d460  call dword ptr [esi + 0x5c] 
0057d463  test eax, eax 
0057d465  jge 0x57d476 
0057d467  push 0x5c 
0057d469  push 0x40c980 
0057d46e  push ebx 
0057d46f  push eax 
0057d470  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d476  lea eax, [ebp - 0x2c] 
0057d479  push eax 
0057d47a  lea ecx, [ebp - 0x30] 
0057d47d  push ecx 
0057d47e  lea edx, [ebp - 0x28] 
0057d481  push edx 
0057d482  lea eax, [ebp - 0x20] 
0057d485  push eax 
0057d486  lea ecx, [ebp - 0x1c] 
0057d489  push ecx 
0057d48a  lea edx, [ebp - 0x18] 
0057d48d  push edx 
0057d48e  push 6 
0057d490  call dword ptr [0x5ea300] __vbaFreeObjList
0057d496  add esp, 0x1c 
0057d499  lea eax, [ebp - 0x50] 
0057d49c  push eax 
0057d49d  lea ecx, [ebp - 0x40] 
0057d4a0  push ecx 
0057d4a1  push 2 
0057d4a3  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057d4a9  add esp, 0xc 
0057d4ac  xor eax, eax 
0057d4ae  mov dword ptr [ebp - 4], eax 
0057d4b1  push 0x57d4f4 
0057d4b6  jmp 0x57d4f3 
0057d4b8  lea edx, [ebp - 0x30] 
0057d4bb  push edx 
0057d4bc  lea eax, [ebp - 0x2c] 
0057d4bf  push eax 
0057d4c0  lea ecx, [ebp - 0x28] 
0057d4c3  push ecx 
0057d4c4  lea edx, [ebp - 0x24] 
0057d4c7  push edx 
0057d4c8  lea eax, [ebp - 0x20] 
0057d4cb  push eax 
0057d4cc  lea ecx, [ebp - 0x1c] 
0057d4cf  push ecx 
0057d4d0  lea edx, [ebp - 0x18] 
0057d4d3  push edx 
0057d4d4  push 7 
0057d4d6  call dword ptr [0x5ea300] __vbaFreeObjList
0057d4dc  add esp, 0x20 
0057d4df  lea eax, [ebp - 0x50] 
0057d4e2  push eax 
0057d4e3  lea ecx, [ebp - 0x40] 
0057d4e6  push ecx 
0057d4e7  push 2 
0057d4e9  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057d4ef  add esp, 0xc 
0057d4f2  ret  
0057d4f3  ret  
0057d4f4  mov eax, dword ptr [ebp + 8] 
0057d4f7  mov edx, dword ptr [eax] 
0057d4f9  push eax 
0057d4fa  call dword ptr [edx + 8] 
0057d4fd  mov ecx, dword ptr [ebp - 0x14] 
0057d500  mov eax, dword ptr [ebp - 4] 
0057d503  pop edi 
0057d504  pop esi 
0057d505  mov dword ptr fs:[0], ecx 
0057d50c  pop ebx 
0057d50d  mov esp, ebp 
0057d50f  pop ebp 
0057d510  ret 0x18 
0057d513  call dword ptr [0x5ea458] __vbaErrorOverflow
0057d519  nop  
0057d51a  nop  
0057d51b  nop  
0057d51c  nop  
0057d51d  nop  
0057d51e  nop  
0057d51f  nop  
