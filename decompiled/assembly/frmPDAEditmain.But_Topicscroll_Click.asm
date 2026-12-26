00596b10  push ebp 
00596b11  mov ebp, esp 
00596b13  sub esp, 0xc 
00596b16  push 0x402376 
00596b1b  mov eax, dword ptr fs:[0] 
00596b21  push eax 
00596b22  mov dword ptr fs:[0], esp 
00596b29  sub esp, 0x38 
00596b2c  mov eax, dword ptr [ebp + 8] 
00596b2f  push ebx 
00596b30  push esi 
00596b31  push edi 
00596b32  mov ecx, eax 
00596b34  and eax, 0xfffffffe 
00596b37  mov edx, dword ptr [eax] 
00596b39  mov dword ptr [ebp - 0xc], esp 
00596b3c  and ecx, 1 
00596b3f  mov dword ptr [ebp - 8], 0x401930 
00596b46  push eax 
00596b47  mov dword ptr [ebp - 4], ecx 
00596b4a  mov dword ptr [ebp + 8], eax 
00596b4d  call dword ptr [edx + 4] 
00596b50  xor ebx, ebx 
00596b52  push 0x5e017c 
00596b57  lea eax, [ebp - 0x38] 
00596b5a  mov dword ptr [ebp - 0x38], ebx 
00596b5d  push eax 
00596b5e  mov dword ptr [ebp - 0x18], ebx 
00596b61  mov dword ptr [ebp - 0x28], ebx 
00596b64  mov byte ptr [ebp - 0x3c], bl 
00596b67  mov dword ptr [ebp - 0x30], 1 
00596b6e  mov dword ptr [ebp - 0x38], 0x8002 
00596b75  call dword ptr [0x5ea3c0] __vbaVarTstEq
00596b7b  test ax, ax 
00596b7e  je 0x596ba5 
00596b80  mov edx, 0x410988 
00596b85  lea ecx, [ebp - 0x18] 
00596b88  call dword ptr [0x5ea474] __vbaStrCopy
00596b8e  lea ecx, [ebp - 0x18] 
00596b91  push ecx 
00596b92  call 0x5b0550 
00596b97  lea ecx, [ebp - 0x18] 
00596b9a  call dword ptr [0x5ea510] __vbaFreeStr
00596ba0  jmp 0x596c4b 
00596ba5  cmp dword ptr [0x5e0574], ebx 
00596bab  jne 0x596bbd 
00596bad  push 0x5e0574 
00596bb2  push 0x402f1c 
00596bb7  call dword ptr [0x5ea460] __vbaNew2
00596bbd  mov esi, dword ptr [0x5e0574] 
00596bc3  mov edx, 0x5e0368 
00596bc8  lea ecx, [ebp - 0x28] 
00596bcb  call dword ptr [0x5ea4d0] __vbaVarCopy
00596bd1  mov edx, dword ptr [esi] 
00596bd3  lea eax, [ebp - 0x28] 
00596bd6  push eax 
00596bd7  push esi 
00596bd8  call dword ptr [edx + 0x6fc] 
00596bde  cmp eax, ebx 
00596be0  jge 0x596bf4 
00596be2  push 0x6fc 
00596be7  push 0x40cbb8 
00596bec  push esi 
00596bed  push eax 
00596bee  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596bf4  mov esi, dword ptr [0x5ea2d8] 
00596bfa  lea ecx, [ebp - 0x28] 
00596bfd  call esi 
00596bff  xor eax, eax 
00596c01  cmp word ptr [0x5e072c], 1 
00596c09  lea ecx, [ebp - 0x3c] 
00596c0c  sete al 
00596c0f  push ecx 
00596c10  lea edx, [ebp - 0x28] 
00596c13  push edx 
00596c14  inc eax 
00596c15  mov word ptr [0x5e072c], ax 
00596c1b  mov word ptr [ebp - 0x3c], ax 
00596c1f  call 0x5bc4d0 
00596c24  lea ecx, [ebp - 0x28] 
00596c27  call esi 
00596c29  mov cx, word ptr [0x5e072c] 
00596c30  call dword ptr [0x5ea3fc] __vbaUI1I2
00596c36  mov byte ptr [ebp - 0x3c], al 
00596c39  lea eax, [ebp - 0x3c] 
00596c3c  push eax 
00596c3d  lea ecx, [ebp - 0x28] 
00596c40  push ecx 
00596c41  call 0x5bebd0 
00596c46  lea ecx, [ebp - 0x28] 
00596c49  call esi 
00596c4b  mov dword ptr [ebp - 4], ebx 
00596c4e  push 0x596c69 
00596c53  jmp 0x596c68 
00596c55  lea ecx, [ebp - 0x18] 
00596c58  call dword ptr [0x5ea510] __vbaFreeStr
00596c5e  lea ecx, [ebp - 0x28] 
00596c61  call dword ptr [0x5ea2d8] __vbaFreeVar
00596c67  ret  
00596c68  ret  
00596c69  mov eax, dword ptr [ebp + 8] 
00596c6c  mov edx, dword ptr [eax] 
00596c6e  push eax 
00596c6f  call dword ptr [edx + 8] 
00596c72  mov ecx, dword ptr [ebp - 0x14] 
00596c75  mov eax, dword ptr [ebp - 4] 
00596c78  pop edi 
00596c79  pop esi 
00596c7a  mov dword ptr fs:[0], ecx 
00596c81  pop ebx 
00596c82  mov esp, ebp 
00596c84  pop ebp 
00596c85  ret 8 
00596c88  nop  
00596c89  nop  
00596c8a  nop  
00596c8b  nop  
00596c8c  nop  
00596c8d  nop  
00596c8e  nop  
00596c8f  nop  
