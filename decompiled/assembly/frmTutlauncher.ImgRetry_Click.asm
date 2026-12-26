0059b340  push ebp 
0059b341  mov ebp, esp 
0059b343  sub esp, 0xc 
0059b346  push 0x402376 
0059b34b  mov eax, dword ptr fs:[0] 
0059b351  push eax 
0059b352  mov dword ptr fs:[0], esp 
0059b359  sub esp, 0x28 
0059b35c  push ebx 
0059b35d  mov ebx, dword ptr [ebp + 8] 
0059b360  push esi 
0059b361  push edi 
0059b362  mov eax, ebx 
0059b364  and ebx, 0xfffffffe 
0059b367  mov ecx, dword ptr [ebx] 
0059b369  mov dword ptr [ebp - 0xc], esp 
0059b36c  and eax, 1 
0059b36f  mov dword ptr [ebp - 8], 0x401a90 
0059b376  push ebx 
0059b377  mov dword ptr [ebp - 4], eax 
0059b37a  mov dword ptr [ebp + 8], ebx 
0059b37d  call dword ptr [ecx + 4] 
0059b380  mov edx, dword ptr [ebp + 0xc] 
0059b383  movsx eax, word ptr [edx] 
0059b386  xor esi, esi 
0059b388  sub eax, esi 
0059b38a  mov dword ptr [ebp - 0x18], esi 
0059b38d  mov dword ptr [ebp - 0x1c], esi 
0059b390  je 0x59b45f 
0059b396  dec eax 
0059b397  jne 0x59b541 
0059b39d  mov eax, dword ptr [ebx] 
0059b39f  push ebx 
0059b3a0  call dword ptr [eax + 0x2b4] 
0059b3a6  cmp eax, esi 
0059b3a8  jge 0x59b3c0 
0059b3aa  mov edi, dword ptr [0x5ea324] 
0059b3b0  push 0x2b4 
0059b3b5  push 0x4109a4 
0059b3ba  push ebx 
0059b3bb  push eax 
0059b3bc  call edi 
0059b3be  jmp 0x59b3c6 
0059b3c0  mov edi, dword ptr [0x5ea324] 
0059b3c6  cmp dword ptr [0x5e0574], esi 
0059b3cc  jne 0x59b3de 
0059b3ce  push 0x5e0574 
0059b3d3  push 0x402f1c 
0059b3d8  call dword ptr [0x5ea460] __vbaNew2
0059b3de  mov esi, dword ptr [0x5e0574] 
0059b3e4  mov ecx, dword ptr [esi] 
0059b3e6  push esi 
0059b3e7  call dword ptr [ecx + 0x6f8] 
0059b3ed  test eax, eax 
0059b3ef  jge 0x59b3ff 
0059b3f1  push 0x6f8 
0059b3f6  push 0x40cbb8 
0059b3fb  push esi 
0059b3fc  push eax 
0059b3fd  call edi 
0059b3ff  lea edx, [ebp - 0x1c] 
0059b402  push edx 
0059b403  mov dword ptr [ebp - 0x1c], 0 
0059b40a  call 0x5b6500 
0059b40f  call 0x5abc20 
0059b414  mov eax, dword ptr [0x5e136c] 
0059b419  test eax, eax 
0059b41b  jne 0x59b42d 
0059b41d  push 0x5e136c 
0059b422  push 0x40c8e8 
0059b427  call dword ptr [0x5ea460] __vbaNew2
0059b42d  mov esi, dword ptr [0x5e136c] 
0059b433  mov edx, dword ptr [esi] 
0059b435  push ebx 
0059b436  lea eax, [ebp - 0x18] 
0059b439  push eax 
0059b43a  mov dword ptr [ebp - 0x3c], edx 
0059b43d  call dword ptr [0x5ea364] __vbaObjSetAddref
0059b443  mov ecx, dword ptr [ebp - 0x3c] 
0059b446  push eax 
0059b447  push esi 
0059b448  call dword ptr [ecx + 0x10] 
0059b44b  test eax, eax 
0059b44d  jge 0x59b538 
0059b453  push 0x10 
0059b455  push 0x40c8d8 
0059b45a  jmp 0x59b534 
0059b45f  cmp dword ptr [0x5e136c], esi 
0059b465  jne 0x59b477 
0059b467  push 0x5e136c 
0059b46c  push 0x40c8e8 
0059b471  call dword ptr [0x5ea460] __vbaNew2
0059b477  mov esi, dword ptr [0x5e136c] 
0059b47d  mov edx, dword ptr [esi] 
0059b47f  lea eax, [ebp - 0x18] 
0059b482  push eax 
0059b483  push esi 
0059b484  call dword ptr [edx + 0x18] 
0059b487  test eax, eax 
0059b489  jge 0x59b49e 
0059b48b  mov edi, dword ptr [0x5ea324] 
0059b491  push 0x18 
0059b493  push 0x40c8d8 
0059b498  push esi 
0059b499  push eax 
0059b49a  call edi 
0059b49c  jmp 0x59b4a4 
0059b49e  mov edi, dword ptr [0x5ea324] 
0059b4a4  mov eax, dword ptr [ebp - 0x18] 
0059b4a7  mov ecx, dword ptr [eax] 
0059b4a9  push 0xb 
0059b4ab  push eax 
0059b4ac  mov esi, eax 
0059b4ae  call dword ptr [ecx + 0x7c] 
0059b4b1  test eax, eax 
0059b4b3  jge 0x59b4c0 
0059b4b5  push 0x7c 
0059b4b7  push 0x40d900 
0059b4bc  push esi 
0059b4bd  push eax 
0059b4be  call edi 
0059b4c0  lea ecx, [ebp - 0x18] 
0059b4c3  call dword ptr [0x5ea514] __vbaFreeObj
0059b4c9  mov edx, dword ptr [ebx] 
0059b4cb  push ebx 
0059b4cc  call dword ptr [edx + 0x6fc] 
0059b4d2  test eax, eax 
0059b4d4  jge 0x59b4e4 
0059b4d6  push 0x6fc 
0059b4db  push 0x4109d4 
0059b4e0  push ebx 
0059b4e1  push eax 
0059b4e2  call edi 
0059b4e4  mov eax, dword ptr [0x5e136c] 
0059b4e9  test eax, eax 
0059b4eb  jne 0x59b4fd 
0059b4ed  push 0x5e136c 
0059b4f2  push 0x40c8e8 
0059b4f7  call dword ptr [0x5ea460] __vbaNew2
0059b4fd  mov esi, dword ptr [0x5e136c] 
0059b503  mov eax, dword ptr [esi] 
0059b505  lea ecx, [ebp - 0x18] 
0059b508  push ecx 
0059b509  push esi 
0059b50a  call dword ptr [eax + 0x18] 
0059b50d  test eax, eax 
0059b50f  jge 0x59b51c 
0059b511  push 0x18 
0059b513  push 0x40c8d8 
0059b518  push esi 
0059b519  push eax 
0059b51a  call edi 
0059b51c  mov eax, dword ptr [ebp - 0x18] 
0059b51f  mov edx, dword ptr [eax] 
0059b521  push 0 
0059b523  push eax 
0059b524  mov esi, eax 
0059b526  call dword ptr [edx + 0x7c] 
0059b529  test eax, eax 
0059b52b  jge 0x59b538 
0059b52d  push 0x7c 
0059b52f  push 0x40d900 
0059b534  push esi 
0059b535  push eax 
0059b536  call edi 
0059b538  lea ecx, [ebp - 0x18] 
0059b53b  call dword ptr [0x5ea514] __vbaFreeObj
0059b541  mov dword ptr [ebp - 4], 0 
0059b548  push 0x59b55a 
0059b54d  jmp 0x59b559 
0059b54f  lea ecx, [ebp - 0x18] 
0059b552  call dword ptr [0x5ea514] __vbaFreeObj
0059b558  ret  
0059b559  ret  
0059b55a  mov eax, dword ptr [ebp + 8] 
0059b55d  mov ecx, dword ptr [eax] 
0059b55f  push eax 
0059b560  call dword ptr [ecx + 8] 
0059b563  mov ecx, dword ptr [ebp - 0x14] 
0059b566  mov eax, dword ptr [ebp - 4] 
0059b569  pop edi 
0059b56a  pop esi 
0059b56b  mov dword ptr fs:[0], ecx 
0059b572  pop ebx 
0059b573  mov esp, ebp 
0059b575  pop ebp 
0059b576  ret 8 
0059b579  nop  
0059b57a  nop  
0059b57b  nop  
0059b57c  nop  
0059b57d  nop  
0059b57e  nop  
0059b57f  nop  
