00566500  push ebp 
00566501  mov ebp, esp 
00566503  sub esp, 0xc 
00566506  push 0x402376 
0056650b  mov eax, dword ptr fs:[0] 
00566511  push eax 
00566512  mov dword ptr fs:[0], esp 
00566519  sub esp, 0x18 
0056651c  push ebx 
0056651d  push esi 
0056651e  mov esi, dword ptr [ebp + 8] 
00566521  push edi 
00566522  mov eax, esi 
00566524  and esi, 0xfffffffe 
00566527  mov ecx, dword ptr [esi] 
00566529  mov dword ptr [ebp - 0xc], esp 
0056652c  and eax, 1 
0056652f  mov dword ptr [ebp - 8], 0x4012c0 
00566536  push esi 
00566537  mov dword ptr [ebp - 4], eax 
0056653a  mov dword ptr [ebp + 8], esi 
0056653d  call dword ptr [ecx + 4] 
00566540  mov edx, dword ptr [0x5e0284] 
00566546  push edx 
00566547  xor ebx, ebx 
00566549  push 0x40ea1c 
0056654e  mov dword ptr [ebp - 0x18], ebx 
00566551  mov dword ptr [ebp - 0x1c], ebx 
00566554  call dword ptr [0x5ea3bc] __vbaStrCmp
0056655a  test eax, eax 
0056655c  je 0x566601 
00566562  mov eax, dword ptr [esi] 
00566564  push esi 
00566565  call dword ptr [eax + 0x324] 
0056656b  push eax 
0056656c  lea ecx, [ebp - 0x1c] 
0056656f  push ecx 
00566570  call dword ptr [0x5ea358] __vbaObjSet
00566576  mov edi, eax 
00566578  mov ebx, dword ptr [edi] 
0056657a  push 1 
0056657c  call dword ptr [0x5ea2b8] __vbaStrI2
00566582  mov edx, eax 
00566584  lea ecx, [ebp - 0x18] 
00566587  call dword ptr [0x5ea4e8] __vbaStrMove
0056658d  push eax 
0056658e  push edi 
0056658f  call dword ptr [ebx + 0x74] 
00566592  xor ebx, ebx 
00566594  cmp eax, ebx 
00566596  jge 0x5665a7 
00566598  push 0x74 
0056659a  push 0x40e0fc 
0056659f  push edi 
005665a0  push eax 
005665a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005665a7  lea ecx, [ebp - 0x18] 
005665aa  call dword ptr [0x5ea510] __vbaFreeStr
005665b0  mov edi, dword ptr [0x5ea514] 
005665b6  lea ecx, [ebp - 0x1c] 
005665b9  call edi 
005665bb  mov edx, dword ptr [esi] 
005665bd  push esi 
005665be  call dword ptr [edx + 0x324] 
005665c4  push eax 
005665c5  lea eax, [ebp - 0x1c] 
005665c8  push eax 
005665c9  call dword ptr [0x5ea358] __vbaObjSet
005665cf  mov esi, eax 
005665d1  mov ecx, dword ptr [esi] 
005665d3  push -1 
005665d5  push esi 
005665d6  call dword ptr [ecx + 0x5c] 
005665d9  cmp eax, ebx 
005665db  jge 0x5665ec 
005665dd  push 0x5c 
005665df  push 0x40e0fc 
005665e4  push esi 
005665e5  push eax 
005665e6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005665ec  lea ecx, [ebp - 0x1c] 
005665ef  call edi 
005665f1  mov edx, 0x40ea1c 
005665f6  mov ecx, 0x5e0284 
005665fb  call dword ptr [0x5ea474] __vbaStrCopy
00566601  mov dword ptr [ebp - 4], ebx 
00566604  push 0x56661f 
00566609  jmp 0x56661e 
0056660b  lea ecx, [ebp - 0x18] 
0056660e  call dword ptr [0x5ea510] __vbaFreeStr
00566614  lea ecx, [ebp - 0x1c] 
00566617  call dword ptr [0x5ea514] __vbaFreeObj
0056661d  ret  
0056661e  ret  
0056661f  mov eax, dword ptr [ebp + 8] 
00566622  mov edx, dword ptr [eax] 
00566624  push eax 
00566625  call dword ptr [edx + 8] 
00566628  mov ecx, dword ptr [ebp - 0x14] 
0056662b  mov eax, dword ptr [ebp - 4] 
0056662e  pop edi 
0056662f  pop esi 
00566630  mov dword ptr fs:[0], ecx 
00566637  pop ebx 
00566638  mov esp, ebp 
0056663a  pop ebp 
0056663b  ret 0x14 
0056663e  nop  
0056663f  nop  
