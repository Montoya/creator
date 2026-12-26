00566860  push ebp 
00566861  mov ebp, esp 
00566863  sub esp, 0xc 
00566866  push 0x402376 
0056686b  mov eax, dword ptr fs:[0] 
00566871  push eax 
00566872  mov dword ptr fs:[0], esp 
00566879  sub esp, 0x18 
0056687c  push ebx 
0056687d  push esi 
0056687e  mov esi, dword ptr [ebp + 8] 
00566881  push edi 
00566882  mov eax, esi 
00566884  and esi, 0xfffffffe 
00566887  mov ecx, dword ptr [esi] 
00566889  mov dword ptr [ebp - 0xc], esp 
0056688c  and eax, 1 
0056688f  mov dword ptr [ebp - 8], 0x4012e0 
00566896  push esi 
00566897  mov dword ptr [ebp - 4], eax 
0056689a  mov dword ptr [ebp + 8], esi 
0056689d  call dword ptr [ecx + 4] 
005668a0  mov edx, dword ptr [0x5e0284] 
005668a6  push edx 
005668a7  xor ebx, ebx 
005668a9  push 0x40ea40 
005668ae  mov dword ptr [ebp - 0x18], ebx 
005668b1  mov dword ptr [ebp - 0x1c], ebx 
005668b4  call dword ptr [0x5ea3bc] __vbaStrCmp
005668ba  test eax, eax 
005668bc  je 0x566961 
005668c2  mov eax, dword ptr [esi] 
005668c4  push esi 
005668c5  call dword ptr [eax + 0x31c] 
005668cb  push eax 
005668cc  lea ecx, [ebp - 0x1c] 
005668cf  push ecx 
005668d0  call dword ptr [0x5ea358] __vbaObjSet
005668d6  mov edi, eax 
005668d8  mov ebx, dword ptr [edi] 
005668da  push 1 
005668dc  call dword ptr [0x5ea2b8] __vbaStrI2
005668e2  mov edx, eax 
005668e4  lea ecx, [ebp - 0x18] 
005668e7  call dword ptr [0x5ea4e8] __vbaStrMove
005668ed  push eax 
005668ee  push edi 
005668ef  call dword ptr [ebx + 0x74] 
005668f2  xor ebx, ebx 
005668f4  cmp eax, ebx 
005668f6  jge 0x566907 
005668f8  push 0x74 
005668fa  push 0x40e0fc 
005668ff  push edi 
00566900  push eax 
00566901  call dword ptr [0x5ea324] __vbaHresultCheckObj
00566907  lea ecx, [ebp - 0x18] 
0056690a  call dword ptr [0x5ea510] __vbaFreeStr
00566910  mov edi, dword ptr [0x5ea514] 
00566916  lea ecx, [ebp - 0x1c] 
00566919  call edi 
0056691b  mov edx, dword ptr [esi] 
0056691d  push esi 
0056691e  call dword ptr [edx + 0x31c] 
00566924  push eax 
00566925  lea eax, [ebp - 0x1c] 
00566928  push eax 
00566929  call dword ptr [0x5ea358] __vbaObjSet
0056692f  mov esi, eax 
00566931  mov ecx, dword ptr [esi] 
00566933  push -1 
00566935  push esi 
00566936  call dword ptr [ecx + 0x5c] 
00566939  cmp eax, ebx 
0056693b  jge 0x56694c 
0056693d  push 0x5c 
0056693f  push 0x40e0fc 
00566944  push esi 
00566945  push eax 
00566946  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056694c  lea ecx, [ebp - 0x1c] 
0056694f  call edi 
00566951  mov edx, 0x40ea40 
00566956  mov ecx, 0x5e0284 
0056695b  call dword ptr [0x5ea474] __vbaStrCopy
00566961  mov dword ptr [ebp - 4], ebx 
00566964  push 0x56697f 
00566969  jmp 0x56697e 
0056696b  lea ecx, [ebp - 0x18] 
0056696e  call dword ptr [0x5ea510] __vbaFreeStr
00566974  lea ecx, [ebp - 0x1c] 
00566977  call dword ptr [0x5ea514] __vbaFreeObj
0056697d  ret  
0056697e  ret  
0056697f  mov eax, dword ptr [ebp + 8] 
00566982  mov edx, dword ptr [eax] 
00566984  push eax 
00566985  call dword ptr [edx + 8] 
00566988  mov ecx, dword ptr [ebp - 0x14] 
0056698b  mov eax, dword ptr [ebp - 4] 
0056698e  pop edi 
0056698f  pop esi 
00566990  mov dword ptr fs:[0], ecx 
00566997  pop ebx 
00566998  mov esp, ebp 
0056699a  pop ebp 
0056699b  ret 0x14 
0056699e  nop  
0056699f  nop  
