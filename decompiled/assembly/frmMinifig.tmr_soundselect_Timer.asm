0058c800  push ebp 
0058c801  mov ebp, esp 
0058c803  sub esp, 0xc 
0058c806  push 0x402376 
0058c80b  mov eax, dword ptr fs:[0] 
0058c811  push eax 
0058c812  mov dword ptr fs:[0], esp 
0058c819  sub esp, 0x38 
0058c81c  push ebx 
0058c81d  push esi 
0058c81e  mov esi, dword ptr [ebp + 8] 
0058c821  push edi 
0058c822  mov eax, esi 
0058c824  and esi, 0xfffffffe 
0058c827  mov ecx, dword ptr [esi] 
0058c829  mov dword ptr [ebp - 0xc], esp 
0058c82c  and eax, 1 
0058c82f  mov dword ptr [ebp - 8], 0x401880 
0058c836  push esi 
0058c837  mov dword ptr [ebp - 4], eax 
0058c83a  mov dword ptr [ebp + 8], esi 
0058c83d  call dword ptr [ecx + 4] 
0058c840  mov edx, dword ptr [esi] 
0058c842  xor ebx, ebx 
0058c844  push esi 
0058c845  mov dword ptr [ebp - 0x18], ebx 
0058c848  mov dword ptr [ebp - 0x1c], ebx 
0058c84b  mov dword ptr [ebp - 0x20], ebx 
0058c84e  mov dword ptr [ebp - 0x24], ebx 
0058c851  call dword ptr [edx + 0x300] 
0058c857  push eax 
0058c858  lea eax, [ebp - 0x1c] 
0058c85b  push eax 
0058c85c  call dword ptr [0x5ea358] __vbaObjSet
0058c862  lea edx, [ebp - 0x18] 
0058c865  mov edi, eax 
0058c867  mov ecx, dword ptr [edi] 
0058c869  push edx 
0058c86a  push edi 
0058c86b  call dword ptr [ecx + 0x70] 
0058c86e  cmp eax, ebx 
0058c870  jge 0x58c881 
0058c872  push 0x70 
0058c874  push 0x40e0fc 
0058c879  push edi 
0058c87a  push eax 
0058c87b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c881  mov eax, dword ptr [ebp - 0x18] 
0058c884  push eax 
0058c885  call dword ptr [0x5ea518] rtcR8ValFromBstr
0058c88b  fstp qword ptr [ebp - 0x2c] 
0058c88e  mov ecx, dword ptr [esi] 
0058c890  push esi 
0058c891  call dword ptr [ecx + 0x310] 
0058c897  push eax 
0058c898  lea edx, [ebp - 0x20] 
0058c89b  push edx 
0058c89c  call dword ptr [0x5ea358] __vbaObjSet
0058c8a2  fld qword ptr [ebp - 0x2c] 
0058c8a5  mov edi, eax 
0058c8a7  mov ebx, dword ptr [edi] 
0058c8a9  lea eax, [ebp - 0x24] 
0058c8ac  push eax 
0058c8ad  call dword ptr [0x5ea4c0] __vbaFpI2
0058c8b3  push eax 
0058c8b4  push edi 
0058c8b5  call dword ptr [ebx + 0x40] 
0058c8b8  test eax, eax 
0058c8ba  jge 0x58c8cb 
0058c8bc  push 0x40 
0058c8be  push 0x40dadc 
0058c8c3  push edi 
0058c8c4  push eax 
0058c8c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c8cb  mov eax, dword ptr [ebp - 0x24] 
0058c8ce  mov ecx, dword ptr [eax] 
0058c8d0  push -1 
0058c8d2  push eax 
0058c8d3  mov edi, eax 
0058c8d5  call dword ptr [ecx + 0x8c] 
0058c8db  test eax, eax 
0058c8dd  jge 0x58c8f1 
0058c8df  push 0x8c 
0058c8e4  push 0x40c980 
0058c8e9  push edi 
0058c8ea  push eax 
0058c8eb  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c8f1  lea ecx, [ebp - 0x18] 
0058c8f4  call dword ptr [0x5ea510] __vbaFreeStr
0058c8fa  lea edx, [ebp - 0x24] 
0058c8fd  push edx 
0058c8fe  lea eax, [ebp - 0x20] 
0058c901  push eax 
0058c902  lea ecx, [ebp - 0x1c] 
0058c905  push ecx 
0058c906  push 3 
0058c908  call dword ptr [0x5ea300] __vbaFreeObjList
0058c90e  mov edx, dword ptr [esi] 
0058c910  add esp, 0x10 
0058c913  push esi 
0058c914  call dword ptr [edx + 0x300] 
0058c91a  mov ebx, dword ptr [0x5ea358] 
0058c920  push eax 
0058c921  lea eax, [ebp - 0x1c] 
0058c924  push eax 
0058c925  call ebx 
0058c927  mov edi, eax 
0058c929  mov ecx, dword ptr [edi] 
0058c92b  push 0x40e250 
0058c930  push edi 
0058c931  call dword ptr [ecx + 0x74] 
0058c934  test eax, eax 
0058c936  jge 0x58c947 
0058c938  push 0x74 
0058c93a  push 0x40e0fc 
0058c93f  push edi 
0058c940  push eax 
0058c941  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c947  mov edi, dword ptr [0x5ea514] 
0058c94d  lea ecx, [ebp - 0x1c] 
0058c950  call edi 
0058c952  mov edx, dword ptr [esi] 
0058c954  push esi 
0058c955  call dword ptr [edx + 0x300] 
0058c95b  push eax 
0058c95c  lea eax, [ebp - 0x1c] 
0058c95f  push eax 
0058c960  call ebx 
0058c962  mov esi, eax 
0058c964  mov ecx, dword ptr [esi] 
0058c966  push 0 
0058c968  push esi 
0058c969  call dword ptr [ecx + 0x5c] 
0058c96c  test eax, eax 
0058c96e  jge 0x58c97f 
0058c970  push 0x5c 
0058c972  push 0x40e0fc 
0058c977  push esi 
0058c978  push eax 
0058c979  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058c97f  lea ecx, [ebp - 0x1c] 
0058c982  call edi 
0058c984  mov dword ptr [ebp - 4], 0 
0058c98b  wait  
0058c98c  push 0x58c9b5 
0058c991  jmp 0x58c9b4 
0058c993  lea ecx, [ebp - 0x18] 
0058c996  call dword ptr [0x5ea510] __vbaFreeStr
0058c99c  lea edx, [ebp - 0x24] 
0058c99f  push edx 
0058c9a0  lea eax, [ebp - 0x20] 
0058c9a3  push eax 
0058c9a4  lea ecx, [ebp - 0x1c] 
0058c9a7  push ecx 
0058c9a8  push 3 
0058c9aa  call dword ptr [0x5ea300] __vbaFreeObjList
0058c9b0  add esp, 0x10 
0058c9b3  ret  
0058c9b4  ret  
0058c9b5  mov eax, dword ptr [ebp + 8] 
0058c9b8  mov edx, dword ptr [eax] 
0058c9ba  push eax 
0058c9bb  call dword ptr [edx + 8] 
0058c9be  mov ecx, dword ptr [ebp - 0x14] 
0058c9c1  mov eax, dword ptr [ebp - 4] 
0058c9c4  pop edi 
0058c9c5  pop esi 
0058c9c6  mov dword ptr fs:[0], ecx 
0058c9cd  pop ebx 
0058c9ce  mov esp, ebp 
0058c9d0  pop ebp 
0058c9d1  ret 4 
0058c9d4  nop  
0058c9d5  nop  
0058c9d6  nop  
0058c9d7  nop  
0058c9d8  nop  
0058c9d9  nop  
0058c9da  nop  
0058c9db  nop  
0058c9dc  nop  
0058c9dd  nop  
0058c9de  nop  
0058c9df  nop  
