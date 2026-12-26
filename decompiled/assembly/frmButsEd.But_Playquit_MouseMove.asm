0055a820  push ebp 
0055a821  mov ebp, esp 
0055a823  sub esp, 0xc 
0055a826  push 0x402376 
0055a82b  mov eax, dword ptr fs:[0] 
0055a831  push eax 
0055a832  mov dword ptr fs:[0], esp 
0055a839  sub esp, 0x18 
0055a83c  push ebx 
0055a83d  push esi 
0055a83e  mov esi, dword ptr [ebp + 8] 
0055a841  push edi 
0055a842  mov eax, esi 
0055a844  and esi, 0xfffffffe 
0055a847  mov ecx, dword ptr [esi] 
0055a849  mov dword ptr [ebp - 0xc], esp 
0055a84c  and eax, 1 
0055a84f  mov dword ptr [ebp - 8], 0x401170 
0055a856  push esi 
0055a857  mov dword ptr [ebp - 4], eax 
0055a85a  mov dword ptr [ebp + 8], esi 
0055a85d  call dword ptr [ecx + 4] 
0055a860  mov edx, dword ptr [0x5e0284] 
0055a866  push edx 
0055a867  xor ebx, ebx 
0055a869  push 0x40e150 
0055a86e  mov dword ptr [ebp - 0x18], ebx 
0055a871  mov dword ptr [ebp - 0x1c], ebx 
0055a874  call dword ptr [0x5ea3bc] __vbaStrCmp
0055a87a  test eax, eax 
0055a87c  je 0x55a921 
0055a882  mov eax, dword ptr [esi] 
0055a884  push esi 
0055a885  call dword ptr [eax + 0x370] 
0055a88b  push eax 
0055a88c  lea ecx, [ebp - 0x1c] 
0055a88f  push ecx 
0055a890  call dword ptr [0x5ea358] __vbaObjSet
0055a896  mov edi, eax 
0055a898  mov ebx, dword ptr [edi] 
0055a89a  push 1 
0055a89c  call dword ptr [0x5ea2b8] __vbaStrI2
0055a8a2  mov edx, eax 
0055a8a4  lea ecx, [ebp - 0x18] 
0055a8a7  call dword ptr [0x5ea4e8] __vbaStrMove
0055a8ad  push eax 
0055a8ae  push edi 
0055a8af  call dword ptr [ebx + 0x74] 
0055a8b2  xor ebx, ebx 
0055a8b4  cmp eax, ebx 
0055a8b6  jge 0x55a8c7 
0055a8b8  push 0x74 
0055a8ba  push 0x40e0fc 
0055a8bf  push edi 
0055a8c0  push eax 
0055a8c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a8c7  lea ecx, [ebp - 0x18] 
0055a8ca  call dword ptr [0x5ea510] __vbaFreeStr
0055a8d0  mov edi, dword ptr [0x5ea514] 
0055a8d6  lea ecx, [ebp - 0x1c] 
0055a8d9  call edi 
0055a8db  mov edx, dword ptr [esi] 
0055a8dd  push esi 
0055a8de  call dword ptr [edx + 0x370] 
0055a8e4  push eax 
0055a8e5  lea eax, [ebp - 0x1c] 
0055a8e8  push eax 
0055a8e9  call dword ptr [0x5ea358] __vbaObjSet
0055a8ef  mov esi, eax 
0055a8f1  mov ecx, dword ptr [esi] 
0055a8f3  push -1 
0055a8f5  push esi 
0055a8f6  call dword ptr [ecx + 0x5c] 
0055a8f9  cmp eax, ebx 
0055a8fb  jge 0x55a90c 
0055a8fd  push 0x5c 
0055a8ff  push 0x40e0fc 
0055a904  push esi 
0055a905  push eax 
0055a906  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055a90c  lea ecx, [ebp - 0x1c] 
0055a90f  call edi 
0055a911  mov edx, 0x40e150 
0055a916  mov ecx, 0x5e0284 
0055a91b  call dword ptr [0x5ea474] __vbaStrCopy
0055a921  mov dword ptr [ebp - 4], ebx 
0055a924  push 0x55a93f 
0055a929  jmp 0x55a93e 
0055a92b  lea ecx, [ebp - 0x18] 
0055a92e  call dword ptr [0x5ea510] __vbaFreeStr
0055a934  lea ecx, [ebp - 0x1c] 
0055a937  call dword ptr [0x5ea514] __vbaFreeObj
0055a93d  ret  
0055a93e  ret  
0055a93f  mov eax, dword ptr [ebp + 8] 
0055a942  mov edx, dword ptr [eax] 
0055a944  push eax 
0055a945  call dword ptr [edx + 8] 
0055a948  mov ecx, dword ptr [ebp - 0x14] 
0055a94b  mov eax, dword ptr [ebp - 4] 
0055a94e  pop edi 
0055a94f  pop esi 
0055a950  mov dword ptr fs:[0], ecx 
0055a957  pop ebx 
0055a958  mov esp, ebp 
0055a95a  pop ebp 
0055a95b  ret 0x14 
0055a95e  nop  
0055a95f  nop  
