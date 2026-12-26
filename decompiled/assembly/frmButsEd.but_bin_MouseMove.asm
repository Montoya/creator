00564b50  push ebp 
00564b51  mov ebp, esp 
00564b53  sub esp, 0xc 
00564b56  push 0x402376 
00564b5b  mov eax, dword ptr fs:[0] 
00564b61  push eax 
00564b62  mov dword ptr fs:[0], esp 
00564b69  sub esp, 0x18 
00564b6c  push ebx 
00564b6d  push esi 
00564b6e  mov esi, dword ptr [ebp + 8] 
00564b71  push edi 
00564b72  mov eax, esi 
00564b74  and esi, 0xfffffffe 
00564b77  mov ecx, dword ptr [esi] 
00564b79  mov dword ptr [ebp - 0xc], esp 
00564b7c  and eax, 1 
00564b7f  mov dword ptr [ebp - 8], 0x4011c8 
00564b86  push esi 
00564b87  mov dword ptr [ebp - 4], eax 
00564b8a  mov dword ptr [ebp + 8], esi 
00564b8d  call dword ptr [ecx + 4] 
00564b90  mov edx, dword ptr [0x5e0284] 
00564b96  push edx 
00564b97  xor ebx, ebx 
00564b99  push 0x40e920 
00564b9e  mov dword ptr [ebp - 0x18], ebx 
00564ba1  mov dword ptr [ebp - 0x1c], ebx 
00564ba4  call dword ptr [0x5ea3bc] __vbaStrCmp
00564baa  test eax, eax 
00564bac  je 0x564c51 
00564bb2  mov eax, dword ptr [esi] 
00564bb4  push esi 
00564bb5  call dword ptr [eax + 0x314] 
00564bbb  push eax 
00564bbc  lea ecx, [ebp - 0x1c] 
00564bbf  push ecx 
00564bc0  call dword ptr [0x5ea358] __vbaObjSet
00564bc6  mov edi, eax 
00564bc8  mov ebx, dword ptr [edi] 
00564bca  push 1 
00564bcc  call dword ptr [0x5ea2b8] __vbaStrI2
00564bd2  mov edx, eax 
00564bd4  lea ecx, [ebp - 0x18] 
00564bd7  call dword ptr [0x5ea4e8] __vbaStrMove
00564bdd  push eax 
00564bde  push edi 
00564bdf  call dword ptr [ebx + 0x74] 
00564be2  xor ebx, ebx 
00564be4  cmp eax, ebx 
00564be6  jge 0x564bf7 
00564be8  push 0x74 
00564bea  push 0x40e0fc 
00564bef  push edi 
00564bf0  push eax 
00564bf1  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564bf7  lea ecx, [ebp - 0x18] 
00564bfa  call dword ptr [0x5ea510] __vbaFreeStr
00564c00  mov edi, dword ptr [0x5ea514] 
00564c06  lea ecx, [ebp - 0x1c] 
00564c09  call edi 
00564c0b  mov edx, dword ptr [esi] 
00564c0d  push esi 
00564c0e  call dword ptr [edx + 0x314] 
00564c14  push eax 
00564c15  lea eax, [ebp - 0x1c] 
00564c18  push eax 
00564c19  call dword ptr [0x5ea358] __vbaObjSet
00564c1f  mov esi, eax 
00564c21  mov ecx, dword ptr [esi] 
00564c23  push -1 
00564c25  push esi 
00564c26  call dword ptr [ecx + 0x5c] 
00564c29  cmp eax, ebx 
00564c2b  jge 0x564c3c 
00564c2d  push 0x5c 
00564c2f  push 0x40e0fc 
00564c34  push esi 
00564c35  push eax 
00564c36  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564c3c  lea ecx, [ebp - 0x1c] 
00564c3f  call edi 
00564c41  mov edx, 0x40e920 
00564c46  mov ecx, 0x5e0284 
00564c4b  call dword ptr [0x5ea474] __vbaStrCopy
00564c51  mov dword ptr [ebp - 4], ebx 
00564c54  push 0x564c6f 
00564c59  jmp 0x564c6e 
00564c5b  lea ecx, [ebp - 0x18] 
00564c5e  call dword ptr [0x5ea510] __vbaFreeStr
00564c64  lea ecx, [ebp - 0x1c] 
00564c67  call dword ptr [0x5ea514] __vbaFreeObj
00564c6d  ret  
00564c6e  ret  
00564c6f  mov eax, dword ptr [ebp + 8] 
00564c72  mov edx, dword ptr [eax] 
00564c74  push eax 
00564c75  call dword ptr [edx + 8] 
00564c78  mov ecx, dword ptr [ebp - 0x14] 
00564c7b  mov eax, dword ptr [ebp - 4] 
00564c7e  pop edi 
00564c7f  pop esi 
00564c80  mov dword ptr fs:[0], ecx 
00564c87  pop ebx 
00564c88  mov esp, ebp 
00564c8a  pop ebp 
00564c8b  ret 0x14 
00564c8e  nop  
00564c8f  nop  
