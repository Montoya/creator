0058b980  push ebp 
0058b981  mov ebp, esp 
0058b983  sub esp, 0xc 
0058b986  push 0x402376 
0058b98b  mov eax, dword ptr fs:[0] 
0058b991  push eax 
0058b992  mov dword ptr fs:[0], esp 
0058b999  sub esp, 8 
0058b99c  push ebx 
0058b99d  push esi 
0058b99e  mov esi, dword ptr [ebp + 8] 
0058b9a1  push edi 
0058b9a2  mov eax, esi 
0058b9a4  and esi, 0xfffffffe 
0058b9a7  mov ecx, dword ptr [esi] 
0058b9a9  mov dword ptr [ebp - 0xc], esp 
0058b9ac  and eax, 1 
0058b9af  mov dword ptr [ebp - 8], 0x4017f0 
0058b9b6  mov dword ptr [ebp - 4], eax 
0058b9b9  push esi 
0058b9ba  mov dword ptr [ebp + 8], esi 
0058b9bd  call dword ptr [ecx + 4] 
0058b9c0  xor eax, eax 
0058b9c2  mov word ptr [esi + 0xd0], ax 
0058b9c9  mov dword ptr [ebp - 4], eax 
0058b9cc  mov eax, dword ptr [ebp + 8] 
0058b9cf  mov edx, dword ptr [eax] 
0058b9d1  push eax 
0058b9d2  call dword ptr [edx + 8] 
0058b9d5  mov ecx, dword ptr [ebp - 0x14] 
0058b9d8  mov eax, dword ptr [ebp - 4] 
0058b9db  pop edi 
0058b9dc  pop esi 
0058b9dd  mov dword ptr fs:[0], ecx 
0058b9e4  pop ebx 
0058b9e5  mov esp, ebp 
0058b9e7  pop ebp 
0058b9e8  ret 4 
0058b9eb  nop  
0058b9ec  nop  
0058b9ed  nop  
0058b9ee  nop  
0058b9ef  nop  
