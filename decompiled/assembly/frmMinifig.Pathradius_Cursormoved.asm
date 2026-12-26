0058bac0  push ebp 
0058bac1  mov ebp, esp 
0058bac3  sub esp, 0xc 
0058bac6  push 0x402376 
0058bacb  mov eax, dword ptr fs:[0] 
0058bad1  push eax 
0058bad2  mov dword ptr fs:[0], esp 
0058bad9  sub esp, 0x68 
0058badc  push ebx 
0058badd  push esi 
0058bade  mov esi, dword ptr [ebp + 8] 
0058bae1  push edi 
0058bae2  mov eax, esi 
0058bae4  and esi, 0xfffffffe 
0058bae7  mov ecx, dword ptr [esi] 
0058bae9  mov dword ptr [ebp - 0xc], esp 
0058baec  and eax, 1 
0058baef  mov dword ptr [ebp - 8], 0x401808 
0058baf6  push esi 
0058baf7  mov dword ptr [ebp - 4], eax 
0058bafa  mov dword ptr [ebp + 8], esi 
0058bafd  call dword ptr [ecx + 4] 
0058bb00  xor ebx, ebx 
0058bb02  push 0x5e017c 
0058bb07  lea edx, [ebp - 0x5c] 
0058bb0a  mov dword ptr [ebp - 0x5c], ebx 
0058bb0d  push edx 
0058bb0e  mov dword ptr [ebp - 0x18], ebx 
0058bb11  mov dword ptr [ebp - 0x1c], ebx 
0058bb14  mov dword ptr [ebp - 0x2c], ebx 
0058bb17  mov dword ptr [ebp - 0x3c], ebx 
0058bb1a  mov dword ptr [ebp - 0x4c], ebx 
0058bb1d  mov dword ptr [ebp - 0x6c], ebx 
0058bb20  mov dword ptr [ebp - 0x54], 1 
0058bb27  mov dword ptr [ebp - 0x5c], 0x8002 
0058bb2e  call dword ptr [0x5ea49c] __vbaVarTstNe
0058bb34  test ax, ax 
0058bb37  je 0x58bcf6 
0058bb3d  cmp word ptr [esi + 0xd0], bx 
0058bb44  jne 0x58bb9e 
0058bb46  cmp dword ptr [0x5e0574], ebx 
0058bb4c  jne 0x58bb5e 
0058bb4e  push 0x5e0574 
0058bb53  push 0x402f1c 
0058bb58  call dword ptr [0x5ea460] __vbaNew2
0058bb5e  mov edi, dword ptr [0x5e0574] 
0058bb64  mov edx, 0x5e0458 
0058bb69  lea ecx, [ebp - 0x2c] 
0058bb6c  call dword ptr [0x5ea4d0] __vbaVarCopy
0058bb72  mov eax, dword ptr [edi] 
0058bb74  lea ecx, [ebp - 0x2c] 
0058bb77  push ecx 
0058bb78  push edi 
0058bb79  call dword ptr [eax + 0x6fc] 
0058bb7f  cmp eax, ebx 
0058bb81  jge 0x58bb95 
0058bb83  push 0x6fc 
0058bb88  push 0x40cbb8 
0058bb8d  push edi 
0058bb8e  push eax 
0058bb8f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058bb95  lea ecx, [ebp - 0x2c] 
0058bb98  call dword ptr [0x5ea2d8] __vbaFreeVar
0058bb9e  mov word ptr [esi + 0xd0], 0xffff 
0058bba7  cmp dword ptr [0x5e0588], ebx 
0058bbad  jne 0x58bbbf 
0058bbaf  push 0x5e0588 
0058bbb4  push 0x4090f8 
0058bbb9  call dword ptr [0x5ea460] __vbaNew2
0058bbbf  mov edi, dword ptr [0x5e0588] 
0058bbc5  mov edx, dword ptr [edi] 
0058bbc7  lea eax, [ebp - 0x2c] 
0058bbca  push eax 
0058bbcb  push edi 
0058bbcc  call dword ptr [edx + 0x754] 
0058bbd2  cmp eax, ebx 
0058bbd4  jge 0x58bbe8 
0058bbd6  push 0x754 
0058bbdb  push 0x40cc9c 
0058bbe0  push edi 
0058bbe1  push eax 
0058bbe2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058bbe8  lea ecx, [ebp - 0x2c] 
0058bbeb  push ecx 
0058bbec  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058bbf2  mov edx, dword ptr [esi] 
0058bbf4  push ebx 
0058bbf5  mov dword ptr [ebp - 0x44], eax 
0058bbf8  mov eax, 8 
0058bbfd  push 0x68030000 
0058bc02  push esi 
0058bc03  mov dword ptr [ebp - 0x4c], eax 
0058bc06  mov dword ptr [ebp - 0x54], 0x410330 
0058bc0d  mov dword ptr [ebp - 0x5c], eax 
0058bc10  call dword ptr [edx + 0x334] 
0058bc16  mov esi, dword ptr [0x5ea358] 
0058bc1c  push eax 
0058bc1d  lea eax, [ebp - 0x18] 
0058bc20  push eax 
0058bc21  call esi 
0058bc23  push eax 
0058bc24  lea ecx, [ebp - 0x3c] 
0058bc27  push ecx 
0058bc28  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058bc2e  add esp, 0x10 
0058bc31  push eax 
0058bc32  call dword ptr [0x5ea450] __vbaI2Var
0058bc38  movsx edi, ax 
0058bc3b  mov eax, dword ptr [0x5e0588] 
0058bc40  test eax, eax 
0058bc42  mov ebx, 3 
0058bc47  jne 0x58bc5e 
0058bc49  push 0x5e0588 
0058bc4e  push 0x4090f8 
0058bc53  call dword ptr [0x5ea460] __vbaNew2
0058bc59  mov eax, dword ptr [0x5e0588] 
0058bc5e  mov ecx, dword ptr [ebp - 0x4c] 
0058bc61  sub esp, 0x10 
0058bc64  mov edx, esp 
0058bc66  mov dword ptr [edx], ecx 
0058bc68  mov ecx, dword ptr [ebp - 0x48] 
0058bc6b  mov dword ptr [edx + 4], ecx 
0058bc6e  mov ecx, dword ptr [ebp - 0x44] 
0058bc71  mov dword ptr [edx + 8], ecx 
0058bc74  mov ecx, dword ptr [ebp - 0x40] 
0058bc77  mov dword ptr [edx + 0xc], ecx 
0058bc7a  mov ecx, dword ptr [ebp - 0x5c] 
0058bc7d  sub esp, 0x10 
0058bc80  mov edx, esp 
0058bc82  mov dword ptr [edx], ecx 
0058bc84  mov ecx, dword ptr [ebp - 0x58] 
0058bc87  mov dword ptr [edx + 4], ecx 
0058bc8a  mov ecx, dword ptr [ebp - 0x54] 
0058bc8d  mov dword ptr [edx + 8], ecx 
0058bc90  mov ecx, dword ptr [ebp - 0x50] 
0058bc93  mov dword ptr [edx + 0xc], ecx 
0058bc96  mov ecx, dword ptr [ebp - 0x68] 
0058bc99  sub esp, 0x10 
0058bc9c  mov edx, esp 
0058bc9e  mov dword ptr [edx], ebx 
0058bca0  mov dword ptr [edx + 4], ecx 
0058bca3  mov ecx, dword ptr [ebp - 0x60] 
0058bca6  push 3 
0058bca8  mov dword ptr [edx + 8], edi 
0058bcab  push 0x1d 
0058bcad  mov dword ptr [edx + 0xc], ecx 
0058bcb0  mov edx, dword ptr [eax] 
0058bcb2  push eax 
0058bcb3  call dword ptr [edx + 0x34c] 
0058bcb9  push eax 
0058bcba  lea eax, [ebp - 0x1c] 
0058bcbd  push eax 
0058bcbe  call esi 
0058bcc0  push eax 
0058bcc1  call dword ptr [0x5ea2e4] __vbaLateIdCall
0058bcc7  add esp, 0x3c 
0058bcca  lea ecx, [ebp - 0x1c] 
0058bccd  push ecx 
0058bcce  lea edx, [ebp - 0x18] 
0058bcd1  push edx 
0058bcd2  push 2 
0058bcd4  call dword ptr [0x5ea300] __vbaFreeObjList
0058bcda  add esp, 0xc 
0058bcdd  lea eax, [ebp - 0x4c] 
0058bce0  push eax 
0058bce1  lea ecx, [ebp - 0x2c] 
0058bce4  push ecx 
0058bce5  lea edx, [ebp - 0x3c] 
0058bce8  push edx 
0058bce9  push 3 
0058bceb  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058bcf1  add esp, 0x10 
0058bcf4  xor ebx, ebx 
0058bcf6  mov dword ptr [ebp - 4], ebx 
0058bcf9  push 0x58bd2c 
0058bcfe  jmp 0x58bd2b 
0058bd00  lea eax, [ebp - 0x1c] 
0058bd03  push eax 
0058bd04  lea ecx, [ebp - 0x18] 
0058bd07  push ecx 
0058bd08  push 2 
0058bd0a  call dword ptr [0x5ea300] __vbaFreeObjList
0058bd10  add esp, 0xc 
0058bd13  lea edx, [ebp - 0x4c] 
0058bd16  push edx 
0058bd17  lea eax, [ebp - 0x3c] 
0058bd1a  push eax 
0058bd1b  lea ecx, [ebp - 0x2c] 
0058bd1e  push ecx 
0058bd1f  push 3 
0058bd21  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058bd27  add esp, 0x10 
0058bd2a  ret  
0058bd2b  ret  
0058bd2c  mov eax, dword ptr [ebp + 8] 
0058bd2f  mov edx, dword ptr [eax] 
0058bd31  push eax 
0058bd32  call dword ptr [edx + 8] 
0058bd35  mov ecx, dword ptr [ebp - 0x14] 
0058bd38  mov eax, dword ptr [ebp - 4] 
0058bd3b  pop edi 
0058bd3c  pop esi 
0058bd3d  mov dword ptr fs:[0], ecx 
0058bd44  pop ebx 
0058bd45  mov esp, ebp 
0058bd47  pop ebp 
0058bd48  ret 4 
0058bd4b  nop  
0058bd4c  nop  
0058bd4d  nop  
0058bd4e  nop  
0058bd4f  nop  
