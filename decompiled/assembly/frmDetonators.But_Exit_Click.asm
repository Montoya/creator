005de870  push ebp 
005de871  mov ebp, esp 
005de873  sub esp, 0xc 
005de876  push 0x402376 
005de87b  mov eax, dword ptr fs:[0] 
005de881  push eax 
005de882  mov dword ptr fs:[0], esp 
005de889  sub esp, 0x3c 
005de88c  push ebx 
005de88d  push esi 
005de88e  push edi 
005de88f  mov edi, dword ptr [ebp + 8] 
005de892  mov eax, edi 
005de894  and edi, 0xfffffffe 
005de897  mov ecx, dword ptr [edi] 
005de899  mov dword ptr [ebp - 0xc], esp 
005de89c  and eax, 1 
005de89f  mov dword ptr [ebp - 8], 0x402348 
005de8a6  push edi 
005de8a7  mov dword ptr [ebp - 4], eax 
005de8aa  mov dword ptr [ebp + 8], edi 
005de8ad  call dword ptr [ecx + 4] 
005de8b0  xor ebx, ebx 
005de8b2  push 0x5e017c 
005de8b7  lea edx, [ebp - 0x3c] 
005de8ba  mov dword ptr [ebp - 0x3c], ebx 
005de8bd  push edx 
005de8be  mov dword ptr [ebp - 0x18], ebx 
005de8c1  mov dword ptr [ebp - 0x1c], ebx 
005de8c4  mov dword ptr [ebp - 0x2c], ebx 
005de8c7  mov dword ptr [ebp - 0x40], ebx 
005de8ca  mov dword ptr [ebp - 0x34], 1 
005de8d1  mov dword ptr [ebp - 0x3c], 0x8002 
005de8d8  call dword ptr [0x5ea3c0] __vbaVarTstEq
005de8de  test ax, ax 
005de8e1  je 0x5de908 
005de8e3  mov edx, 0x413444 
005de8e8  lea ecx, [ebp - 0x18] 
005de8eb  call dword ptr [0x5ea474] __vbaStrCopy
005de8f1  lea eax, [ebp - 0x18] 
005de8f4  push eax 
005de8f5  call 0x5b0550 
005de8fa  lea ecx, [ebp - 0x18] 
005de8fd  call dword ptr [0x5ea510] __vbaFreeStr
005de903  jmp 0x5de9f4 
005de908  mov eax, dword ptr [0x5e05d8] 
005de90d  cmp eax, ebx 
005de90f  jne 0x5de926 
005de911  push 0x5e05d8 
005de916  push 0x403f60 
005de91b  call dword ptr [0x5ea460] __vbaNew2
005de921  mov eax, dword ptr [0x5e05d8] 
005de926  mov ecx, dword ptr [eax] 
005de928  push eax 
005de929  call dword ptr [ecx + 0x304] 
005de92f  push eax 
005de930  lea edx, [ebp - 0x1c] 
005de933  push edx 
005de934  call dword ptr [0x5ea358] __vbaObjSet
005de93a  mov esi, eax 
005de93c  mov eax, dword ptr [esi] 
005de93e  push -1 
005de940  push esi 
005de941  call dword ptr [eax + 0x94] 
005de947  cmp eax, ebx 
005de949  jge 0x5de961 
005de94b  mov ebx, dword ptr [0x5ea324] 
005de951  push 0x94 
005de956  push 0x40d8e0 
005de95b  push esi 
005de95c  push eax 
005de95d  call ebx 
005de95f  jmp 0x5de967 
005de961  mov ebx, dword ptr [0x5ea324] 
005de967  lea ecx, [ebp - 0x1c] 
005de96a  call dword ptr [0x5ea514] __vbaFreeObj
005de970  mov eax, dword ptr [0x5e0574] 
005de975  test eax, eax 
005de977  jne 0x5de989 
005de979  push 0x5e0574 
005de97e  push 0x402f1c 
005de983  call dword ptr [0x5ea460] __vbaNew2
005de989  mov esi, dword ptr [0x5e0574] 
005de98f  mov edx, 0x5e0428 
005de994  lea ecx, [ebp - 0x2c] 
005de997  call dword ptr [0x5ea4d0] __vbaVarCopy
005de99d  mov ecx, dword ptr [esi] 
005de99f  lea edx, [ebp - 0x2c] 
005de9a2  push edx 
005de9a3  push esi 
005de9a4  call dword ptr [ecx + 0x6fc] 
005de9aa  test eax, eax 
005de9ac  jge 0x5de9bc 
005de9ae  push 0x6fc 
005de9b3  push 0x40cbb8 
005de9b8  push esi 
005de9b9  push eax 
005de9ba  call ebx 
005de9bc  lea ecx, [ebp - 0x2c] 
005de9bf  call dword ptr [0x5ea2d8] __vbaFreeVar
005de9c5  lea eax, [ebp - 0x40] 
005de9c8  push eax 
005de9c9  mov dword ptr [ebp - 0x40], 0 
005de9d0  call 0x5b20f0 
005de9d5  mov ecx, dword ptr [edi] 
005de9d7  push 0 
005de9d9  push edi 
005de9da  call dword ptr [ecx + 0x1bc] 
005de9e0  test eax, eax 
005de9e2  jge 0x5de9f2 
005de9e4  push 0x1bc 
005de9e9  push 0x40ecb4 
005de9ee  push edi 
005de9ef  push eax 
005de9f0  call ebx 
005de9f2  xor ebx, ebx 
005de9f4  mov dword ptr [ebp - 4], ebx 
005de9f7  push 0x5dea1b 
005de9fc  jmp 0x5dea1a 
005de9fe  lea ecx, [ebp - 0x18] 
005dea01  call dword ptr [0x5ea510] __vbaFreeStr
005dea07  lea ecx, [ebp - 0x1c] 
005dea0a  call dword ptr [0x5ea514] __vbaFreeObj
005dea10  lea ecx, [ebp - 0x2c] 
005dea13  call dword ptr [0x5ea2d8] __vbaFreeVar
005dea19  ret  
005dea1a  ret  
005dea1b  mov eax, dword ptr [ebp + 8] 
005dea1e  mov edx, dword ptr [eax] 
005dea20  push eax 
005dea21  call dword ptr [edx + 8] 
005dea24  mov ecx, dword ptr [ebp - 0x14] 
005dea27  mov eax, dword ptr [ebp - 4] 
005dea2a  pop edi 
005dea2b  pop esi 
005dea2c  mov dword ptr fs:[0], ecx 
005dea33  pop ebx 
005dea34  mov esp, ebp 
005dea36  pop ebp 
005dea37  ret 4 
005dea3a  nop  
005dea3b  nop  
005dea3c  nop  
005dea3d  nop  
005dea3e  nop  
005dea3f  nop  
