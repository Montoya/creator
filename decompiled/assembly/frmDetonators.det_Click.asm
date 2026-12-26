005dc330  push ebp 
005dc331  mov ebp, esp 
005dc333  sub esp, 0xc 
005dc336  push 0x402376 
005dc33b  mov eax, dword ptr fs:[0] 
005dc341  push eax 
005dc342  mov dword ptr fs:[0], esp 
005dc349  sub esp, 0x54 
005dc34c  push ebx 
005dc34d  push esi 
005dc34e  mov esi, dword ptr [ebp + 8] 
005dc351  push edi 
005dc352  mov eax, esi 
005dc354  and esi, 0xfffffffe 
005dc357  mov ecx, dword ptr [esi] 
005dc359  mov dword ptr [ebp - 0xc], esp 
005dc35c  and eax, 1 
005dc35f  mov dword ptr [ebp - 8], 0x402300 
005dc366  push esi 
005dc367  mov dword ptr [ebp - 4], eax 
005dc36a  mov dword ptr [ebp + 8], esi 
005dc36d  call dword ptr [ecx + 4] 
005dc370  xor ebx, ebx 
005dc372  push 0x5e017c 
005dc377  lea edx, [ebp - 0x40] 
005dc37a  mov dword ptr [ebp - 0x40], ebx 
005dc37d  push edx 
005dc37e  mov dword ptr [ebp - 0x18], ebx 
005dc381  mov dword ptr [ebp - 0x1c], ebx 
005dc384  mov dword ptr [ebp - 0x20], ebx 
005dc387  mov dword ptr [ebp - 0x30], ebx 
005dc38a  mov dword ptr [ebp - 0x50], ebx 
005dc38d  mov dword ptr [ebp - 0x38], 1 
005dc394  mov dword ptr [ebp - 0x40], 0x8002 
005dc39b  call dword ptr [0x5ea3c0] __vbaVarTstEq
005dc3a1  test ax, ax 
005dc3a4  je 0x5dc3cb 
005dc3a6  mov edx, 0x413400 
005dc3ab  lea ecx, [ebp - 0x18] 
005dc3ae  call dword ptr [0x5ea474] __vbaStrCopy
005dc3b4  lea eax, [ebp - 0x18] 
005dc3b7  push eax 
005dc3b8  call 0x5b0550 
005dc3bd  lea ecx, [ebp - 0x18] 
005dc3c0  call dword ptr [0x5ea510] __vbaFreeStr
005dc3c6  jmp 0x5dc5b6 
005dc3cb  cmp dword ptr [0x5e0574], ebx 
005dc3d1  jne 0x5dc3e3 
005dc3d3  push 0x5e0574 
005dc3d8  push 0x402f1c 
005dc3dd  call dword ptr [0x5ea460] __vbaNew2
005dc3e3  mov edi, dword ptr [0x5e0574] 
005dc3e9  mov edx, 0x5e0528 
005dc3ee  lea ecx, [ebp - 0x30] 
005dc3f1  call dword ptr [0x5ea4d0] __vbaVarCopy
005dc3f7  mov ecx, dword ptr [edi] 
005dc3f9  lea edx, [ebp - 0x30] 
005dc3fc  push edx 
005dc3fd  push edi 
005dc3fe  call dword ptr [ecx + 0x6fc] 
005dc404  cmp eax, ebx 
005dc406  jge 0x5dc41a 
005dc408  push 0x6fc 
005dc40d  push 0x40cbb8 
005dc412  push edi 
005dc413  push eax 
005dc414  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc41a  lea ecx, [ebp - 0x30] 
005dc41d  call dword ptr [0x5ea2d8] __vbaFreeVar
005dc423  mov eax, dword ptr [esi] 
005dc425  push esi 
005dc426  call dword ptr [eax + 0x2fc] 
005dc42c  mov ebx, dword ptr [0x5ea358] 
005dc432  push eax 
005dc433  lea ecx, [ebp - 0x1c] 
005dc436  push ecx 
005dc437  call ebx 
005dc439  mov edi, dword ptr [ebp + 0xc] 
005dc43c  xor ecx, ecx 
005dc43e  mov cx, word ptr [edi] 
005dc441  mov esi, eax 
005dc443  mov edx, dword ptr [esi] 
005dc445  lea eax, [ebp - 0x20] 
005dc448  push eax 
005dc449  push ecx 
005dc44a  push esi 
005dc44b  call dword ptr [edx + 0x40] 
005dc44e  test eax, eax 
005dc450  jge 0x5dc461 
005dc452  push 0x40 
005dc454  push 0x40dadc 
005dc459  push esi 
005dc45a  push eax 
005dc45b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc461  mov eax, dword ptr [ebp - 0x20] 
005dc464  mov edx, dword ptr [eax] 
005dc466  push 0 
005dc468  push eax 
005dc469  mov esi, eax 
005dc46b  call dword ptr [edx + 0x9c] 
005dc471  test eax, eax 
005dc473  jge 0x5dc487 
005dc475  push 0x9c 
005dc47a  push 0x40d8e0 
005dc47f  push esi 
005dc480  push eax 
005dc481  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dc487  lea eax, [ebp - 0x20] 
005dc48a  push eax 
005dc48b  lea ecx, [ebp - 0x1c] 
005dc48e  push ecx 
005dc48f  push 2 
005dc491  call dword ptr [0x5ea300] __vbaFreeObjList
005dc497  mov eax, dword ptr [0x5e0588] 
005dc49c  add esp, 0xc 
005dc49f  test eax, eax 
005dc4a1  mov dword ptr [ebp - 0x38], 4 
005dc4a8  mov dword ptr [ebp - 0x40], 2 
005dc4af  mov esi, 0x4002 
005dc4b4  jne 0x5dc4cb 
005dc4b6  push 0x5e0588 
005dc4bb  push 0x4090f8 
005dc4c0  call dword ptr [0x5ea460] __vbaNew2
005dc4c6  mov eax, dword ptr [0x5e0588] 
005dc4cb  mov ecx, dword ptr [ebp - 0x40] 
005dc4ce  sub esp, 0x10 
005dc4d1  mov edx, esp 
005dc4d3  mov dword ptr [edx], ecx 
005dc4d5  mov ecx, dword ptr [ebp - 0x3c] 
005dc4d8  mov dword ptr [edx + 4], ecx 
005dc4db  mov ecx, dword ptr [ebp - 0x38] 
005dc4de  mov dword ptr [edx + 8], ecx 
005dc4e1  mov ecx, dword ptr [ebp - 0x34] 
005dc4e4  mov dword ptr [edx + 0xc], ecx 
005dc4e7  mov ecx, dword ptr [eax] 
005dc4e9  sub esp, 0x10 
005dc4ec  mov edx, esp 
005dc4ee  mov dword ptr [edx], esi 
005dc4f0  mov esi, dword ptr [ebp - 0x4c] 
005dc4f3  mov dword ptr [edx + 4], esi 
005dc4f6  push 2 
005dc4f8  mov dword ptr [edx + 8], edi 
005dc4fb  mov edi, dword ptr [ebp - 0x44] 
005dc4fe  push 5 
005dc500  push eax 
005dc501  mov dword ptr [edx + 0xc], edi 
005dc504  call dword ptr [ecx + 0x34c] 
005dc50a  push eax 
005dc50b  lea edx, [ebp - 0x1c] 
005dc50e  push edx 
005dc50f  call ebx 
005dc511  mov ebx, dword ptr [0x5ea2e4] 
005dc517  push eax 
005dc518  call ebx 
005dc51a  add esp, 0x2c 
005dc51d  lea ecx, [ebp - 0x1c] 
005dc520  call dword ptr [0x5ea514] __vbaFreeObj
005dc526  mov eax, dword ptr [0x5e0588] 
005dc52b  test eax, eax 
005dc52d  mov dword ptr [ebp - 0x38], 5 
005dc534  mov dword ptr [ebp - 0x40], 2 
005dc53b  mov dword ptr [ebp - 0x48], 1 
005dc542  jne 0x5dc559 
005dc544  push 0x5e0588 
005dc549  push 0x4090f8 
005dc54e  call dword ptr [0x5ea460] __vbaNew2
005dc554  mov eax, dword ptr [0x5e0588] 
005dc559  mov edx, dword ptr [ebp - 0x40] 
005dc55c  sub esp, 0x10 
005dc55f  mov ecx, esp 
005dc561  mov dword ptr [ecx], edx 
005dc563  mov edx, dword ptr [ebp - 0x3c] 
005dc566  mov dword ptr [ecx + 4], edx 
005dc569  mov edx, dword ptr [ebp - 0x38] 
005dc56c  mov dword ptr [ecx + 8], edx 
005dc56f  mov edx, dword ptr [ebp - 0x34] 
005dc572  mov dword ptr [ecx + 0xc], edx 
005dc575  sub esp, 0x10 
005dc578  mov edx, esp 
005dc57a  mov ecx, 2 
005dc57f  mov dword ptr [edx], ecx 
005dc581  mov ecx, dword ptr [ebp - 0x48] 
005dc584  mov dword ptr [edx + 4], esi 
005dc587  push 2 
005dc589  mov dword ptr [edx + 8], ecx 
005dc58c  push 5 
005dc58e  mov dword ptr [edx + 0xc], edi 
005dc591  mov edx, dword ptr [eax] 
005dc593  push eax 
005dc594  call dword ptr [edx + 0x34c] 
005dc59a  push eax 
005dc59b  lea eax, [ebp - 0x1c] 
005dc59e  push eax 
005dc59f  call dword ptr [0x5ea358] __vbaObjSet
005dc5a5  push eax 
005dc5a6  call ebx 
005dc5a8  add esp, 0x2c 
005dc5ab  lea ecx, [ebp - 0x1c] 
005dc5ae  call dword ptr [0x5ea514] __vbaFreeObj
005dc5b4  xor ebx, ebx 
005dc5b6  mov dword ptr [ebp - 4], ebx 
005dc5b9  push 0x5dc5e7 
005dc5be  jmp 0x5dc5e6 
005dc5c0  lea ecx, [ebp - 0x18] 
005dc5c3  call dword ptr [0x5ea510] __vbaFreeStr
005dc5c9  lea ecx, [ebp - 0x20] 
005dc5cc  push ecx 
005dc5cd  lea edx, [ebp - 0x1c] 
005dc5d0  push edx 
005dc5d1  push 2 
005dc5d3  call dword ptr [0x5ea300] __vbaFreeObjList
005dc5d9  add esp, 0xc 
005dc5dc  lea ecx, [ebp - 0x30] 
005dc5df  call dword ptr [0x5ea2d8] __vbaFreeVar
005dc5e5  ret  
005dc5e6  ret  
005dc5e7  mov eax, dword ptr [ebp + 8] 
005dc5ea  mov ecx, dword ptr [eax] 
005dc5ec  push eax 
005dc5ed  call dword ptr [ecx + 8] 
005dc5f0  mov ecx, dword ptr [ebp - 0x14] 
005dc5f3  mov eax, dword ptr [ebp - 4] 
005dc5f6  pop edi 
005dc5f7  pop esi 
005dc5f8  mov dword ptr fs:[0], ecx 
005dc5ff  pop ebx 
005dc600  mov esp, ebp 
005dc602  pop ebp 
005dc603  ret 8 
005dc606  nop  
005dc607  nop  
005dc608  nop  
005dc609  nop  
005dc60a  nop  
005dc60b  nop  
005dc60c  nop  
005dc60d  nop  
005dc60e  nop  
005dc60f  nop  
