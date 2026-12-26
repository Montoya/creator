0056ef40  push ebp 
0056ef41  mov ebp, esp 
0056ef43  sub esp, 0xc 
0056ef46  push 0x402376 
0056ef4b  mov eax, dword ptr fs:[0] 
0056ef51  push eax 
0056ef52  mov dword ptr fs:[0], esp 
0056ef59  sub esp, 0x18 
0056ef5c  push ebx 
0056ef5d  push esi 
0056ef5e  mov esi, dword ptr [ebp + 8] 
0056ef61  push edi 
0056ef62  mov eax, esi 
0056ef64  and esi, 0xfffffffe 
0056ef67  mov ecx, dword ptr [esi] 
0056ef69  mov dword ptr [ebp - 0xc], esp 
0056ef6c  and eax, 1 
0056ef6f  mov dword ptr [ebp - 8], 0x401458 
0056ef76  push esi 
0056ef77  mov dword ptr [ebp - 4], eax 
0056ef7a  mov dword ptr [ebp + 8], esi 
0056ef7d  call dword ptr [ecx + 4] 
0056ef80  mov edx, dword ptr [0x5e0284] 
0056ef86  push edx 
0056ef87  xor ebx, ebx 
0056ef89  push 0x40e54c 
0056ef8e  mov dword ptr [ebp - 0x18], ebx 
0056ef91  mov dword ptr [ebp - 0x1c], ebx 
0056ef94  call dword ptr [0x5ea3bc] __vbaStrCmp
0056ef9a  test eax, eax 
0056ef9c  je 0x56f041 
0056efa2  mov eax, dword ptr [esi] 
0056efa4  push esi 
0056efa5  call dword ptr [eax + 0x37c] 
0056efab  push eax 
0056efac  lea ecx, [ebp - 0x1c] 
0056efaf  push ecx 
0056efb0  call dword ptr [0x5ea358] __vbaObjSet
0056efb6  mov edi, eax 
0056efb8  mov ebx, dword ptr [edi] 
0056efba  push 1 
0056efbc  call dword ptr [0x5ea2b8] __vbaStrI2
0056efc2  mov edx, eax 
0056efc4  lea ecx, [ebp - 0x18] 
0056efc7  call dword ptr [0x5ea4e8] __vbaStrMove
0056efcd  push eax 
0056efce  push edi 
0056efcf  call dword ptr [ebx + 0x74] 
0056efd2  xor ebx, ebx 
0056efd4  cmp eax, ebx 
0056efd6  jge 0x56efe7 
0056efd8  push 0x74 
0056efda  push 0x40e0fc 
0056efdf  push edi 
0056efe0  push eax 
0056efe1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056efe7  lea ecx, [ebp - 0x18] 
0056efea  call dword ptr [0x5ea510] __vbaFreeStr
0056eff0  mov edi, dword ptr [0x5ea514] 
0056eff6  lea ecx, [ebp - 0x1c] 
0056eff9  call edi 
0056effb  mov edx, dword ptr [esi] 
0056effd  push esi 
0056effe  call dword ptr [edx + 0x37c] 
0056f004  push eax 
0056f005  lea eax, [ebp - 0x1c] 
0056f008  push eax 
0056f009  call dword ptr [0x5ea358] __vbaObjSet
0056f00f  mov esi, eax 
0056f011  mov ecx, dword ptr [esi] 
0056f013  push -1 
0056f015  push esi 
0056f016  call dword ptr [ecx + 0x5c] 
0056f019  cmp eax, ebx 
0056f01b  jge 0x56f02c 
0056f01d  push 0x5c 
0056f01f  push 0x40e0fc 
0056f024  push esi 
0056f025  push eax 
0056f026  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056f02c  lea ecx, [ebp - 0x1c] 
0056f02f  call edi 
0056f031  mov edx, 0x40e54c 
0056f036  mov ecx, 0x5e0284 
0056f03b  call dword ptr [0x5ea474] __vbaStrCopy
0056f041  mov dword ptr [ebp - 4], ebx 
0056f044  push 0x56f05f 
0056f049  jmp 0x56f05e 
0056f04b  lea ecx, [ebp - 0x18] 
0056f04e  call dword ptr [0x5ea510] __vbaFreeStr
0056f054  lea ecx, [ebp - 0x1c] 
0056f057  call dword ptr [0x5ea514] __vbaFreeObj
0056f05d  ret  
0056f05e  ret  
0056f05f  mov eax, dword ptr [ebp + 8] 
0056f062  mov edx, dword ptr [eax] 
0056f064  push eax 
0056f065  call dword ptr [edx + 8] 
0056f068  mov ecx, dword ptr [ebp - 0x14] 
0056f06b  mov eax, dword ptr [ebp - 4] 
0056f06e  pop edi 
0056f06f  pop esi 
0056f070  mov dword ptr fs:[0], ecx 
0056f077  pop ebx 
0056f078  mov esp, ebp 
0056f07a  pop ebp 
0056f07b  ret 0x14 
0056f07e  nop  
0056f07f  nop  
