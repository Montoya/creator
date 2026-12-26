00559a50  push ebp 
00559a51  mov ebp, esp 
00559a53  sub esp, 0xc 
00559a56  push 0x402376 
00559a5b  mov eax, dword ptr fs:[0] 
00559a61  push eax 
00559a62  mov dword ptr fs:[0], esp 
00559a69  sub esp, 0x2c 
00559a6c  mov eax, dword ptr [ebp + 8] 
00559a6f  push ebx 
00559a70  push esi 
00559a71  push edi 
00559a72  mov ecx, eax 
00559a74  and eax, 0xfffffffe 
00559a77  mov edx, dword ptr [eax] 
00559a79  mov dword ptr [ebp - 0xc], esp 
00559a7c  and ecx, 1 
00559a7f  mov dword ptr [ebp - 8], 0x401130 
00559a86  push eax 
00559a87  mov dword ptr [ebp - 4], ecx 
00559a8a  mov dword ptr [ebp + 8], eax 
00559a8d  call dword ptr [edx + 4] 
00559a90  mov eax, dword ptr [0x5e0588] 
00559a95  xor esi, esi 
00559a97  cmp eax, esi 
00559a99  mov dword ptr [ebp - 0x18], esi 
00559a9c  mov edi, 2 
00559aa1  mov ebx, 0x11 
00559aa6  jne 0x559abd 
00559aa8  push 0x5e0588 
00559aad  push 0x4090f8 
00559ab2  call dword ptr [0x5ea460] __vbaNew2
00559ab8  mov eax, dword ptr [0x5e0588] 
00559abd  mov edx, dword ptr [ebp - 0x24] 
00559ac0  sub esp, 0x10 
00559ac3  mov ecx, esp 
00559ac5  mov dword ptr [ecx], edi 
00559ac7  mov dword ptr [ecx + 4], edx 
00559aca  mov edx, dword ptr [ebp - 0x1c] 
00559acd  mov dword ptr [ecx + 8], esi 
00559ad0  mov dword ptr [ecx + 0xc], edx 
00559ad3  sub esp, 0x10 
00559ad6  mov edx, esp 
00559ad8  mov ecx, 2 
00559add  mov dword ptr [edx], ecx 
00559adf  mov ecx, dword ptr [ebp - 0x34] 
00559ae2  mov dword ptr [edx + 4], ecx 
00559ae5  mov ecx, dword ptr [ebp - 0x2c] 
00559ae8  push 2 
00559aea  mov dword ptr [edx + 8], ebx 
00559aed  push 5 
00559aef  mov dword ptr [edx + 0xc], ecx 
00559af2  mov edx, dword ptr [eax] 
00559af4  push eax 
00559af5  call dword ptr [edx + 0x34c] 
00559afb  push eax 
00559afc  lea eax, [ebp - 0x18] 
00559aff  push eax 
00559b00  call dword ptr [0x5ea358] __vbaObjSet
00559b06  push eax 
00559b07  call dword ptr [0x5ea2e4] __vbaLateIdCall
00559b0d  add esp, 0x2c 
00559b10  lea ecx, [ebp - 0x18] 
00559b13  call dword ptr [0x5ea514] __vbaFreeObj
00559b19  mov dword ptr [ebp - 4], 0 
00559b20  push 0x559b32 
00559b25  jmp 0x559b31 
00559b27  lea ecx, [ebp - 0x18] 
00559b2a  call dword ptr [0x5ea514] __vbaFreeObj
00559b30  ret  
00559b31  ret  
00559b32  mov eax, dword ptr [ebp + 8] 
00559b35  mov ecx, dword ptr [eax] 
00559b37  push eax 
00559b38  call dword ptr [ecx + 8] 
00559b3b  mov ecx, dword ptr [ebp - 0x14] 
00559b3e  mov eax, dword ptr [ebp - 4] 
00559b41  pop edi 
00559b42  pop esi 
00559b43  mov dword ptr fs:[0], ecx 
00559b4a  pop ebx 
00559b4b  mov esp, ebp 
00559b4d  pop ebp 
00559b4e  ret 4 
00559b51  nop  
00559b52  nop  
00559b53  nop  
00559b54  nop  
00559b55  nop  
00559b56  nop  
00559b57  nop  
00559b58  nop  
00559b59  nop  
00559b5a  nop  
00559b5b  nop  
00559b5c  nop  
00559b5d  nop  
00559b5e  nop  
00559b5f  nop  
