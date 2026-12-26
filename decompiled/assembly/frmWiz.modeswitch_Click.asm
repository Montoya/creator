005a8ed0  push ebp 
005a8ed1  mov ebp, esp 
005a8ed3  sub esp, 0xc 
005a8ed6  push 0x402376 
005a8edb  mov eax, dword ptr fs:[0] 
005a8ee1  push eax 
005a8ee2  mov dword ptr fs:[0], esp 
005a8ee9  sub esp, 0x5c 
005a8eec  push ebx 
005a8eed  push esi 
005a8eee  push edi 
005a8eef  mov edi, dword ptr [ebp + 8] 
005a8ef2  mov eax, edi 
005a8ef4  and edi, 0xfffffffe 
005a8ef7  mov ecx, dword ptr [edi] 
005a8ef9  mov esi, 1 
005a8efe  mov dword ptr [ebp - 0xc], esp 
005a8f01  and eax, esi 
005a8f03  mov dword ptr [ebp - 8], 0x401d28 
005a8f0a  push edi 
005a8f0b  mov dword ptr [ebp - 4], eax 
005a8f0e  mov dword ptr [ebp + 8], edi 
005a8f11  call dword ptr [ecx + 4] 
005a8f14  xor ebx, ebx 
005a8f16  push 0x5e017c 
005a8f1b  lea edx, [ebp - 0x4c] 
005a8f1e  mov dword ptr [ebp - 0x4c], ebx 
005a8f21  push edx 
005a8f22  mov dword ptr [ebp - 0x18], ebx 
005a8f25  mov dword ptr [ebp - 0x1c], ebx 
005a8f28  mov dword ptr [ebp - 0x2c], ebx 
005a8f2b  mov dword ptr [ebp - 0x3c], ebx 
005a8f2e  mov dword ptr [ebp - 0x5c], ebx 
005a8f31  mov dword ptr [ebp - 0x44], esi 
005a8f34  mov dword ptr [ebp - 0x4c], 0x8002 
005a8f3b  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a8f41  test ax, ax 
005a8f44  je 0x5a904a 
005a8f4a  mov ebx, dword ptr [0x5ea4a8] 
005a8f50  xor eax, eax 
005a8f52  cmp word ptr [edi + 0x34], si 
005a8f56  lea ecx, [ebp - 0x5c] 
005a8f59  sete al 
005a8f5c  push ecx 
005a8f5d  push 0x5e017c 
005a8f62  lea edx, [ebp - 0x4c] 
005a8f65  push edx 
005a8f66  mov dword ptr [ebp - 0x5c], 0xb 
005a8f6d  mov dword ptr [ebp - 0x44], esi 
005a8f70  neg eax 
005a8f72  mov word ptr [ebp - 0x54], ax 
005a8f76  lea eax, [ebp - 0x2c] 
005a8f79  push eax 
005a8f7a  mov dword ptr [ebp - 0x4c], 0x8002 
005a8f81  call ebx 
005a8f83  push eax 
005a8f84  lea ecx, [ebp - 0x3c] 
005a8f87  push ecx 
005a8f88  call dword ptr [0x5ea408] __vbaVarAnd
005a8f8e  push eax 
005a8f8f  call dword ptr [0x5ea38c] __vbaBoolVarNull
005a8f95  lea ecx, [ebp - 0x5c] 
005a8f98  mov si, ax 
005a8f9b  call dword ptr [0x5ea2d8] __vbaFreeVar
005a8fa1  test si, si 
005a8fa4  je 0x5a8fc6 
005a8fa6  mov edx, 0x4116c8 
005a8fab  lea ecx, [ebp - 0x18] 
005a8fae  call dword ptr [0x5ea474] __vbaStrCopy
005a8fb4  lea edx, [ebp - 0x18] 
005a8fb7  push edx 
005a8fb8  call 0x5b0550 
005a8fbd  lea ecx, [ebp - 0x18] 
005a8fc0  call dword ptr [0x5ea510] __vbaFreeStr
005a8fc6  xor eax, eax 
005a8fc8  cmp word ptr [edi + 0x34], 2 
005a8fcd  lea ecx, [ebp - 0x5c] 
005a8fd0  sete al 
005a8fd3  push ecx 
005a8fd4  push 0x5e017c 
005a8fd9  lea edx, [ebp - 0x4c] 
005a8fdc  push edx 
005a8fdd  mov dword ptr [ebp - 0x5c], 0xb 
005a8fe4  mov dword ptr [ebp - 0x44], 1 
005a8feb  neg eax 
005a8fed  mov word ptr [ebp - 0x54], ax 
005a8ff1  lea eax, [ebp - 0x2c] 
005a8ff4  push eax 
005a8ff5  mov dword ptr [ebp - 0x4c], 0x8002 
005a8ffc  call ebx 
005a8ffe  push eax 
005a8fff  lea ecx, [ebp - 0x3c] 
005a9002  push ecx 
005a9003  call dword ptr [0x5ea408] __vbaVarAnd
005a9009  push eax 
005a900a  call dword ptr [0x5ea38c] __vbaBoolVarNull
005a9010  lea ecx, [ebp - 0x5c] 
005a9013  mov si, ax 
005a9016  call dword ptr [0x5ea2d8] __vbaFreeVar
005a901c  test si, si 
005a901f  je 0x5a91cb 
005a9025  mov edx, 0x4116d8 
005a902a  lea ecx, [ebp - 0x18] 
005a902d  call dword ptr [0x5ea474] __vbaStrCopy
005a9033  lea edx, [ebp - 0x18] 
005a9036  push edx 
005a9037  call 0x5b0550 
005a903c  lea ecx, [ebp - 0x18] 
005a903f  call dword ptr [0x5ea510] __vbaFreeStr
005a9045  jmp 0x5a91cb 
005a904a  mov eax, dword ptr [edi] 
005a904c  push edi 
005a904d  call dword ptr [eax + 0x304] 
005a9053  push eax 
005a9054  lea ecx, [ebp - 0x1c] 
005a9057  push ecx 
005a9058  call dword ptr [0x5ea358] __vbaObjSet
005a905e  mov esi, eax 
005a9060  mov edx, dword ptr [esi] 
005a9062  lea eax, [ebp - 0x18] 
005a9065  push eax 
005a9066  push esi 
005a9067  call dword ptr [edx + 0x1b8] 
005a906d  cmp eax, ebx 
005a906f  jge 0x5a9083 
005a9071  push 0x1b8 
005a9076  push 0x40d8e0 
005a907b  push esi 
005a907c  push eax 
005a907d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9083  mov ecx, dword ptr [ebp - 0x18] 
005a9086  push ecx 
005a9087  push 0x411004 
005a908c  call dword ptr [0x5ea3bc] __vbaStrCmp
005a9092  mov ebx, dword ptr [0x5ea510] 
005a9098  mov esi, eax 
005a909a  neg esi 
005a909c  sbb esi, esi 
005a909e  inc esi 
005a909f  xor edx, edx 
005a90a1  neg esi 
005a90a3  cmp word ptr [edi + 0x34], 1 
005a90a8  lea ecx, [ebp - 0x18] 
005a90ab  sete dl 
005a90ae  neg edx 
005a90b0  and esi, edx 
005a90b2  call ebx 
005a90b4  lea ecx, [ebp - 0x1c] 
005a90b7  call dword ptr [0x5ea514] __vbaFreeObj
005a90bd  test si, si 
005a90c0  je 0x5a90de 
005a90c2  mov edx, 0x410dec 
005a90c7  lea ecx, [ebp - 0x18] 
005a90ca  call dword ptr [0x5ea474] __vbaStrCopy
005a90d0  lea eax, [ebp - 0x18] 
005a90d3  push eax 
005a90d4  call 0x5b6940 
005a90d9  lea ecx, [ebp - 0x18] 
005a90dc  call ebx 
005a90de  mov ecx, dword ptr [edi] 
005a90e0  push edi 
005a90e1  call dword ptr [ecx + 0x304] 
005a90e7  push eax 
005a90e8  lea edx, [ebp - 0x1c] 
005a90eb  push edx 
005a90ec  call dword ptr [0x5ea358] __vbaObjSet
005a90f2  lea ecx, [ebp - 0x18] 
005a90f5  mov esi, eax 
005a90f7  mov eax, dword ptr [esi] 
005a90f9  push ecx 
005a90fa  push esi 
005a90fb  call dword ptr [eax + 0x1b8] 
005a9101  test eax, eax 
005a9103  jge 0x5a9117 
005a9105  push 0x1b8 
005a910a  push 0x40d8e0 
005a910f  push esi 
005a9110  push eax 
005a9111  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a9117  mov edx, dword ptr [ebp - 0x18] 
005a911a  push edx 
005a911b  push 0x410dec 
005a9120  call dword ptr [0x5ea3bc] __vbaStrCmp
005a9126  mov esi, eax 
005a9128  neg esi 
005a912a  sbb esi, esi 
005a912c  inc esi 
005a912d  xor eax, eax 
005a912f  neg esi 
005a9131  cmp word ptr [edi + 0x34], 2 
005a9136  lea ecx, [ebp - 0x18] 
005a9139  sete al 
005a913c  neg eax 
005a913e  and esi, eax 
005a9140  call ebx 
005a9142  lea ecx, [ebp - 0x1c] 
005a9145  call dword ptr [0x5ea514] __vbaFreeObj
005a914b  test si, si 
005a914e  je 0x5a916c 
005a9150  mov edx, 0x411004 
005a9155  lea ecx, [ebp - 0x18] 
005a9158  call dword ptr [0x5ea474] __vbaStrCopy
005a915e  lea ecx, [ebp - 0x18] 
005a9161  push ecx 
005a9162  call 0x5b6940 
005a9167  lea ecx, [ebp - 0x18] 
005a916a  call ebx 
005a916c  mov eax, dword ptr [0x5e0574] 
005a9171  test eax, eax 
005a9173  jne 0x5a9185 
005a9175  push 0x5e0574 
005a917a  push 0x402f1c 
005a917f  call dword ptr [0x5ea460] __vbaNew2
005a9185  mov esi, dword ptr [0x5e0574] 
005a918b  mov edx, 0x5e0348 
005a9190  lea ecx, [ebp - 0x2c] 
005a9193  call dword ptr [0x5ea4d0] __vbaVarCopy
005a9199  mov edx, dword ptr [esi] 
005a919b  lea eax, [ebp - 0x2c] 
005a919e  push eax 
005a919f  push esi 
005a91a0  call dword ptr [edx + 0x6fc] 
005a91a6  test eax, eax 
005a91a8  jge 0x5a91bc 
005a91aa  push 0x6fc 
005a91af  push 0x40cbb8 
005a91b4  push esi 
005a91b5  push eax 
005a91b6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a91bc  lea ecx, [ebp - 0x2c] 
005a91bf  call dword ptr [0x5ea2d8] __vbaFreeVar
005a91c5  mov word ptr [edi + 0x34], 0 
005a91cb  mov dword ptr [ebp - 4], 0 
005a91d2  push 0x5a9200 
005a91d7  jmp 0x5a91ff 
005a91d9  lea ecx, [ebp - 0x18] 
005a91dc  call dword ptr [0x5ea510] __vbaFreeStr
005a91e2  lea ecx, [ebp - 0x1c] 
005a91e5  call dword ptr [0x5ea514] __vbaFreeObj
005a91eb  lea ecx, [ebp - 0x3c] 
005a91ee  push ecx 
005a91ef  lea edx, [ebp - 0x2c] 
005a91f2  push edx 
005a91f3  push 2 
005a91f5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a91fb  add esp, 0xc 
005a91fe  ret  
005a91ff  ret  
005a9200  mov eax, dword ptr [ebp + 8] 
005a9203  mov ecx, dword ptr [eax] 
005a9205  push eax 
005a9206  call dword ptr [ecx + 8] 
005a9209  mov ecx, dword ptr [ebp - 0x14] 
005a920c  mov eax, dword ptr [ebp - 4] 
005a920f  pop edi 
005a9210  pop esi 
005a9211  mov dword ptr fs:[0], ecx 
005a9218  pop ebx 
005a9219  mov esp, ebp 
005a921b  pop ebp 
005a921c  ret 4 
005a921f  nop  
