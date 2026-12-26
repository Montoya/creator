005c2a80  push ebp 
005c2a81  mov ebp, esp 
005c2a83  sub esp, 0xc 
005c2a86  push 0x402376 
005c2a8b  mov eax, dword ptr fs:[0] 
005c2a91  push eax 
005c2a92  mov dword ptr fs:[0], esp 
005c2a99  sub esp, 0x30 
005c2a9c  push ebx 
005c2a9d  push esi 
005c2a9e  mov esi, dword ptr [ebp + 8] 
005c2aa1  push edi 
005c2aa2  mov eax, esi 
005c2aa4  and esi, 0xfffffffe 
005c2aa7  mov ecx, dword ptr [esi] 
005c2aa9  mov dword ptr [ebp - 0xc], esp 
005c2aac  and eax, 1 
005c2aaf  mov dword ptr [ebp - 8], 0x401fc8 
005c2ab6  push esi 
005c2ab7  mov dword ptr [ebp - 4], eax 
005c2aba  mov dword ptr [ebp + 8], esi 
005c2abd  call dword ptr [ecx + 4] 
005c2ac0  xor edi, edi 
005c2ac2  push 0x5e017c 
005c2ac7  lea edx, [ebp - 0x38] 
005c2aca  mov dword ptr [ebp - 0x38], edi 
005c2acd  push edx 
005c2ace  mov dword ptr [ebp - 0x18], edi 
005c2ad1  mov dword ptr [ebp - 0x28], edi 
005c2ad4  mov dword ptr [ebp - 0x30], 1 
005c2adb  mov dword ptr [ebp - 0x38], 0x8002 
005c2ae2  call dword ptr [0x5ea3c0] __vbaVarTstEq
005c2ae8  test ax, ax 
005c2aeb  je 0x5c2b0f 
005c2aed  mov edx, 0x412b58 
005c2af2  lea ecx, [ebp - 0x18] 
005c2af5  call dword ptr [0x5ea474] __vbaStrCopy
005c2afb  lea eax, [ebp - 0x18] 
005c2afe  push eax 
005c2aff  call 0x5b0550 
005c2b04  lea ecx, [ebp - 0x18] 
005c2b07  call dword ptr [0x5ea510] __vbaFreeStr
005c2b0d  jmp 0x5c2b2e 
005c2b0f  mov ecx, dword ptr [esi] 
005c2b11  push esi 
005c2b12  call dword ptr [ecx + 0x774] 
005c2b18  cmp eax, edi 
005c2b1a  jge 0x5c2b2e 
005c2b1c  push 0x774 
005c2b21  push 0x40cc9c 
005c2b26  push esi 
005c2b27  push eax 
005c2b28  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c2b2e  mov dword ptr [ebp - 4], edi 
005c2b31  push 0x5c2b4c 
005c2b36  jmp 0x5c2b4b 
005c2b38  lea ecx, [ebp - 0x18] 
005c2b3b  call dword ptr [0x5ea510] __vbaFreeStr
005c2b41  lea ecx, [ebp - 0x28] 
005c2b44  call dword ptr [0x5ea2d8] __vbaFreeVar
005c2b4a  ret  
005c2b4b  ret  
005c2b4c  mov eax, dword ptr [ebp + 8] 
005c2b4f  mov edx, dword ptr [eax] 
005c2b51  push eax 
005c2b52  call dword ptr [edx + 8] 
005c2b55  mov ecx, dword ptr [ebp - 0x14] 
005c2b58  mov eax, dword ptr [ebp - 4] 
005c2b5b  pop edi 
005c2b5c  pop esi 
005c2b5d  mov dword ptr fs:[0], ecx 
005c2b64  pop ebx 
005c2b65  mov esp, ebp 
005c2b67  pop ebp 
005c2b68  ret 4 
005c2b6b  nop  
005c2b6c  nop  
005c2b6d  nop  
005c2b6e  nop  
005c2b6f  nop  
