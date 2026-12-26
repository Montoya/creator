00575480  push ebp 
00575481  mov ebp, esp 
00575483  sub esp, 0xc 
00575486  push 0x402376 
0057548b  mov eax, dword ptr fs:[0] 
00575491  push eax 
00575492  mov dword ptr fs:[0], esp 
00575499  sub esp, 8 
0057549c  mov eax, dword ptr [ebp + 8] 
0057549f  push ebx 
005754a0  push esi 
005754a1  push edi 
005754a2  mov ecx, eax 
005754a4  and eax, 0xfffffffe 
005754a7  mov edx, dword ptr [eax] 
005754a9  mov dword ptr [ebp - 0xc], esp 
005754ac  and ecx, 1 
005754af  mov dword ptr [ebp - 8], 0x4015a8 
005754b6  mov dword ptr [ebp - 4], ecx 
005754b9  push eax 
005754ba  mov dword ptr [ebp + 8], eax 
005754bd  call dword ptr [edx + 4] 
005754c0  call 0x5b0a20 
005754c5  mov dword ptr [ebp - 4], 0 
005754cc  mov eax, dword ptr [ebp + 8] 
005754cf  mov ecx, dword ptr [eax] 
005754d1  push eax 
005754d2  call dword ptr [ecx + 8] 
005754d5  mov ecx, dword ptr [ebp - 0x14] 
005754d8  mov eax, dword ptr [ebp - 4] 
005754db  pop edi 
005754dc  pop esi 
005754dd  mov dword ptr fs:[0], ecx 
005754e4  pop ebx 
005754e5  mov esp, ebp 
005754e7  pop ebp 
005754e8  ret 4 
005754eb  nop  
005754ec  nop  
005754ed  nop  
005754ee  nop  
005754ef  nop  
