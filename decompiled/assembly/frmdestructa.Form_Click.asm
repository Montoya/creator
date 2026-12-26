00553dd0  push ebp 
00553dd1  mov ebp, esp 
00553dd3  sub esp, 0xc 
00553dd6  push 0x402376 
00553ddb  mov eax, dword ptr fs:[0] 
00553de1  push eax 
00553de2  mov dword ptr fs:[0], esp 
00553de9  sub esp, 8 
00553dec  mov eax, dword ptr [ebp + 8] 
00553def  push ebx 
00553df0  push esi 
00553df1  push edi 
00553df2  mov ecx, eax 
00553df4  and eax, 0xfffffffe 
00553df7  mov edx, dword ptr [eax] 
00553df9  mov dword ptr [ebp - 0xc], esp 
00553dfc  and ecx, 1 
00553dff  mov dword ptr [ebp - 8], 0x401018 
00553e06  mov dword ptr [ebp - 4], ecx 
00553e09  push eax 
00553e0a  mov dword ptr [ebp + 8], eax 
00553e0d  call dword ptr [edx + 4] 
00553e10  call 0x5b0a20 
00553e15  mov dword ptr [ebp - 4], 0 
00553e1c  mov eax, dword ptr [ebp + 8] 
00553e1f  mov ecx, dword ptr [eax] 
00553e21  push eax 
00553e22  call dword ptr [ecx + 8] 
00553e25  mov ecx, dword ptr [ebp - 0x14] 
00553e28  mov eax, dword ptr [ebp - 4] 
00553e2b  pop edi 
00553e2c  pop esi 
00553e2d  mov dword ptr fs:[0], ecx 
00553e34  pop ebx 
00553e35  mov esp, ebp 
00553e37  pop ebp 
00553e38  ret 4 
00553e3b  nop  
00553e3c  nop  
00553e3d  nop  
00553e3e  nop  
00553e3f  nop  
