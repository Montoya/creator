00559940  push ebp 
00559941  mov ebp, esp 
00559943  sub esp, 0xc 
00559946  push 0x402376 
0055994b  mov eax, dword ptr fs:[0] 
00559951  push eax 
00559952  mov dword ptr fs:[0], esp 
00559959  sub esp, 0x2c 
0055995c  mov eax, dword ptr [ebp + 8] 
0055995f  push ebx 
00559960  push esi 
00559961  push edi 
00559962  mov ecx, eax 
00559964  and eax, 0xfffffffe 
00559967  mov edx, dword ptr [eax] 
00559969  mov dword ptr [ebp - 0xc], esp 
0055996c  and ecx, 1 
0055996f  mov dword ptr [ebp - 8], 0x401120 
00559976  push eax 
00559977  mov dword ptr [ebp - 4], ecx 
0055997a  mov dword ptr [ebp + 8], eax 
0055997d  call dword ptr [edx + 4] 
00559980  mov eax, dword ptr [0x5e0588] 
00559985  xor esi, esi 
00559987  cmp eax, esi 
00559989  mov dword ptr [ebp - 0x18], esi 
0055998c  mov edi, 2 
00559991  mov ebx, 0x12 
00559996  jne 0x5599ad 
00559998  push 0x5e0588 
0055999d  push 0x4090f8 
005599a2  call dword ptr [0x5ea460] __vbaNew2
005599a8  mov eax, dword ptr [0x5e0588] 
005599ad  mov edx, dword ptr [ebp - 0x24] 
005599b0  sub esp, 0x10 
005599b3  mov ecx, esp 
005599b5  mov dword ptr [ecx], edi 
005599b7  mov dword ptr [ecx + 4], edx 
005599ba  mov edx, dword ptr [ebp - 0x1c] 
005599bd  mov dword ptr [ecx + 8], esi 
005599c0  mov dword ptr [ecx + 0xc], edx 
005599c3  sub esp, 0x10 
005599c6  mov edx, esp 
005599c8  mov ecx, 2 
005599cd  mov dword ptr [edx], ecx 
005599cf  mov ecx, dword ptr [ebp - 0x34] 
005599d2  mov dword ptr [edx + 4], ecx 
005599d5  mov ecx, dword ptr [ebp - 0x2c] 
005599d8  push 2 
005599da  mov dword ptr [edx + 8], ebx 
005599dd  push 5 
005599df  mov dword ptr [edx + 0xc], ecx 
005599e2  mov edx, dword ptr [eax] 
005599e4  push eax 
005599e5  call dword ptr [edx + 0x34c] 
005599eb  push eax 
005599ec  lea eax, [ebp - 0x18] 
005599ef  push eax 
005599f0  call dword ptr [0x5ea358] __vbaObjSet
005599f6  push eax 
005599f7  call dword ptr [0x5ea2e4] __vbaLateIdCall
005599fd  add esp, 0x2c 
00559a00  lea ecx, [ebp - 0x18] 
00559a03  call dword ptr [0x5ea514] __vbaFreeObj
00559a09  mov dword ptr [ebp - 4], 0 
00559a10  push 0x559a22 
00559a15  jmp 0x559a21 
00559a17  lea ecx, [ebp - 0x18] 
00559a1a  call dword ptr [0x5ea514] __vbaFreeObj
00559a20  ret  
00559a21  ret  
00559a22  mov eax, dword ptr [ebp + 8] 
00559a25  mov ecx, dword ptr [eax] 
00559a27  push eax 
00559a28  call dword ptr [ecx + 8] 
00559a2b  mov ecx, dword ptr [ebp - 0x14] 
00559a2e  mov eax, dword ptr [ebp - 4] 
00559a31  pop edi 
00559a32  pop esi 
00559a33  mov dword ptr fs:[0], ecx 
00559a3a  pop ebx 
00559a3b  mov esp, ebp 
00559a3d  pop ebp 
00559a3e  ret 4 
00559a41  nop  
00559a42  nop  
00559a43  nop  
00559a44  nop  
00559a45  nop  
00559a46  nop  
00559a47  nop  
00559a48  nop  
00559a49  nop  
00559a4a  nop  
00559a4b  nop  
00559a4c  nop  
00559a4d  nop  
00559a4e  nop  
00559a4f  nop  
