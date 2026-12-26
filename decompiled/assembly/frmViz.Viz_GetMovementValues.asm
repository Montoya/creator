005d24f0  push ebp 
005d24f1  mov ebp, esp 
005d24f3  sub esp, 0xc 
005d24f6  push 0x402376 
005d24fb  mov eax, dword ptr fs:[0] 
005d2501  push eax 
005d2502  mov dword ptr fs:[0], esp 
005d2509  sub esp, 0x68 
005d250c  push ebx 
005d250d  push esi 
005d250e  mov esi, dword ptr [ebp + 8] 
005d2511  push edi 
005d2512  mov eax, esi 
005d2514  and esi, 0xfffffffe 
005d2517  mov ecx, dword ptr [esi] 
005d2519  mov dword ptr [ebp - 0xc], esp 
005d251c  and eax, 1 
005d251f  mov dword ptr [ebp - 8], 0x402128 
005d2526  push esi 
005d2527  mov dword ptr [ebp - 4], eax 
005d252a  mov dword ptr [ebp + 8], esi 
005d252d  call dword ptr [ecx + 4] 
005d2530  xor edi, edi 
005d2532  push 0x5e011c 
005d2537  lea edx, [ebp - 0x54] 
005d253a  mov dword ptr [ebp - 0x54], edi 
005d253d  push edx 
005d253e  mov dword ptr [ebp - 0x24], edi 
005d2541  mov dword ptr [ebp - 0x34], edi 
005d2544  mov dword ptr [ebp - 0x44], edi 
005d2547  mov dword ptr [ebp - 0x64], edi 
005d254a  mov dword ptr [ebp - 0x74], edi 
005d254d  mov dword ptr [ebp - 0x4c], 1 
005d2554  mov dword ptr [ebp - 0x54], 0x8002 
005d255b  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d2561  test ax, ax 
005d2564  je 0x5d258c 
005d2566  mov ebx, dword ptr [0x5ea450] 
005d256c  lea eax, [esi + 0x148] 
005d2572  push eax 
005d2573  call ebx 
005d2575  mov ecx, dword ptr [ebp + 0x1c] 
005d2578  lea edx, [esi + 0x178] 
005d257e  push edx 
005d257f  mov word ptr [ecx], ax 
005d2582  call ebx 
005d2584  mov ecx, dword ptr [ebp + 0x14] 
005d2587  mov word ptr [ecx], ax 
005d258a  jmp 0x5d2592 
005d258c  mov ebx, dword ptr [0x5ea450] 
005d2592  push 0x5e011c 
005d2597  lea edx, [ebp - 0x54] 
005d259a  push edx 
005d259b  mov dword ptr [ebp - 0x4c], 2 
005d25a2  mov dword ptr [ebp - 0x54], 0x8002 
005d25a9  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d25af  test ax, ax 
005d25b2  je 0x5d25d2 
005d25b4  lea eax, [esi + 0x158] 
005d25ba  push eax 
005d25bb  call ebx 
005d25bd  mov ecx, dword ptr [ebp + 0xc] 
005d25c0  lea edx, [esi + 0x168] 
005d25c6  push edx 
005d25c7  mov word ptr [ecx], ax 
005d25ca  call ebx 
005d25cc  mov ecx, dword ptr [ebp + 0x10] 
005d25cf  mov word ptr [ecx], ax 
005d25d2  mov edx, dword ptr [esi + 0x188] 
005d25d8  mov eax, 2 
005d25dd  mov dword ptr [ebp - 0x54], eax 
005d25e0  mov dword ptr [ebp - 0x74], eax 
005d25e3  lea eax, [ebp - 0x64] 
005d25e6  push eax 
005d25e7  push 0x5e00bc 
005d25ec  lea ecx, [ebp - 0x54] 
005d25ef  mov dword ptr [ebp - 0x5c], edx 
005d25f2  push ecx 
005d25f3  lea edx, [ebp - 0x24] 
005d25f6  push edx 
005d25f7  mov dword ptr [ebp - 0x64], 4 
005d25fe  mov dword ptr [ebp - 0x4c], 0xc8 
005d2605  mov dword ptr [ebp - 0x6c], 0xffffffff 
005d260c  call dword ptr [0x5ea4b0] __vbaVarAdd
005d2612  mov esi, dword ptr [0x5ea414] 
005d2618  push eax 
005d2619  lea eax, [ebp - 0x34] 
005d261c  push eax 
005d261d  call esi 
005d261f  push eax 
005d2620  lea ecx, [ebp - 0x74] 
005d2623  push ecx 
005d2624  lea edx, [ebp - 0x44] 
005d2627  push edx 
005d2628  call esi 
005d262a  push eax 
005d262b  call ebx 
005d262d  mov ecx, dword ptr [ebp + 0x18] 
005d2630  mov word ptr [ecx], ax 
005d2633  lea ecx, [ebp - 0x24] 
005d2636  call dword ptr [0x5ea2d8] __vbaFreeVar
005d263c  mov dword ptr [ebp - 4], edi 
005d263f  wait  
005d2640  push 0x5d2660 
005d2645  jmp 0x5d265f 
005d2647  lea edx, [ebp - 0x44] 
005d264a  push edx 
005d264b  lea eax, [ebp - 0x34] 
005d264e  push eax 
005d264f  lea ecx, [ebp - 0x24] 
005d2652  push ecx 
005d2653  push 3 
005d2655  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d265b  add esp, 0x10 
005d265e  ret  
005d265f  ret  
005d2660  mov eax, dword ptr [ebp + 8] 
005d2663  mov edx, dword ptr [eax] 
005d2665  push eax 
005d2666  call dword ptr [edx + 8] 
005d2669  mov ecx, dword ptr [ebp - 0x14] 
005d266c  mov eax, dword ptr [ebp - 4] 
005d266f  pop edi 
005d2670  pop esi 
005d2671  mov dword ptr fs:[0], ecx 
005d2678  pop ebx 
005d2679  mov esp, ebp 
005d267b  pop ebp 
005d267c  ret 0x1c 
005d267f  nop  
