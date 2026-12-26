00553c90  push ebp 
00553c91  mov ebp, esp 
00553c93  sub esp, 0xc 
00553c96  push 0x402376 
00553c9b  mov eax, dword ptr fs:[0] 
00553ca1  push eax 
00553ca2  mov dword ptr fs:[0], esp 
00553ca9  sub esp, 0x2c 
00553cac  mov eax, dword ptr [ebp + 8] 
00553caf  push ebx 
00553cb0  push esi 
00553cb1  push edi 
00553cb2  mov ecx, eax 
00553cb4  and eax, 0xfffffffe 
00553cb7  mov edx, dword ptr [eax] 
00553cb9  mov dword ptr [ebp - 0xc], esp 
00553cbc  and ecx, 1 
00553cbf  mov dword ptr [ebp - 8], 0x401000 
00553cc6  push eax 
00553cc7  mov dword ptr [ebp - 4], ecx 
00553cca  mov dword ptr [ebp + 8], eax 
00553ccd  call dword ptr [edx + 4] 
00553cd0  xor esi, esi 
00553cd2  push 0x5e017c 
00553cd7  lea eax, [ebp - 0x38] 
00553cda  mov dword ptr [ebp - 0x38], esi 
00553cdd  push eax 
00553cde  mov dword ptr [ebp - 0x18], esi 
00553ce1  mov dword ptr [ebp - 0x28], esi 
00553ce4  mov dword ptr [ebp - 0x30], 1 
00553ceb  mov dword ptr [ebp - 0x38], 0x8002 
00553cf2  call dword ptr [0x5ea3c0] __vbaVarTstEq
00553cf8  test ax, ax 
00553cfb  je 0x553d1d 
00553cfd  mov edx, 0x40cb5c 
00553d02  lea ecx, [ebp - 0x18] 
00553d05  call dword ptr [0x5ea474] __vbaStrCopy
00553d0b  lea ecx, [ebp - 0x18] 
00553d0e  push ecx 
00553d0f  call 0x5b0550 
00553d14  lea ecx, [ebp - 0x18] 
00553d17  call dword ptr [0x5ea510] __vbaFreeStr
00553d1d  mov dword ptr [ebp - 4], esi 
00553d20  push 0x553d3b 
00553d25  jmp 0x553d3a 
00553d27  lea ecx, [ebp - 0x18] 
00553d2a  call dword ptr [0x5ea510] __vbaFreeStr
00553d30  lea ecx, [ebp - 0x28] 
00553d33  call dword ptr [0x5ea2d8] __vbaFreeVar
00553d39  ret  
00553d3a  ret  
00553d3b  mov eax, dword ptr [ebp + 8] 
00553d3e  mov edx, dword ptr [eax] 
00553d40  push eax 
00553d41  call dword ptr [edx + 8] 
00553d44  mov ecx, dword ptr [ebp - 0x14] 
00553d47  mov eax, dword ptr [ebp - 4] 
00553d4a  pop edi 
00553d4b  pop esi 
00553d4c  mov dword ptr fs:[0], ecx 
00553d53  pop ebx 
00553d54  mov esp, ebp 
00553d56  pop ebp 
00553d57  ret 4 
00553d5a  nop  
00553d5b  nop  
00553d5c  nop  
00553d5d  nop  
00553d5e  nop  
00553d5f  nop  
