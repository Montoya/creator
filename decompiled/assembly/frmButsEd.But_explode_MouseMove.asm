0056ebf0  push ebp 
0056ebf1  mov ebp, esp 
0056ebf3  sub esp, 0xc 
0056ebf6  push 0x402376 
0056ebfb  mov eax, dword ptr fs:[0] 
0056ec01  push eax 
0056ec02  mov dword ptr fs:[0], esp 
0056ec09  sub esp, 0x18 
0056ec0c  push ebx 
0056ec0d  push esi 
0056ec0e  mov esi, dword ptr [ebp + 8] 
0056ec11  push edi 
0056ec12  mov eax, esi 
0056ec14  and esi, 0xfffffffe 
0056ec17  mov ecx, dword ptr [esi] 
0056ec19  mov dword ptr [ebp - 0xc], esp 
0056ec1c  and eax, 1 
0056ec1f  mov dword ptr [ebp - 8], 0x401438 
0056ec26  push esi 
0056ec27  mov dword ptr [ebp - 4], eax 
0056ec2a  mov dword ptr [ebp + 8], esi 
0056ec2d  call dword ptr [ecx + 4] 
0056ec30  mov edx, dword ptr [0x5e0284] 
0056ec36  push edx 
0056ec37  xor ebx, ebx 
0056ec39  push 0x40e380 
0056ec3e  mov dword ptr [ebp - 0x18], ebx 
0056ec41  mov dword ptr [ebp - 0x1c], ebx 
0056ec44  call dword ptr [0x5ea3bc] __vbaStrCmp
0056ec4a  test eax, eax 
0056ec4c  je 0x56ecf1 
0056ec52  mov eax, dword ptr [esi] 
0056ec54  push esi 
0056ec55  call dword ptr [eax + 0x378] 
0056ec5b  push eax 
0056ec5c  lea ecx, [ebp - 0x1c] 
0056ec5f  push ecx 
0056ec60  call dword ptr [0x5ea358] __vbaObjSet
0056ec66  mov edi, eax 
0056ec68  mov ebx, dword ptr [edi] 
0056ec6a  push 1 
0056ec6c  call dword ptr [0x5ea2b8] __vbaStrI2
0056ec72  mov edx, eax 
0056ec74  lea ecx, [ebp - 0x18] 
0056ec77  call dword ptr [0x5ea4e8] __vbaStrMove
0056ec7d  push eax 
0056ec7e  push edi 
0056ec7f  call dword ptr [ebx + 0x74] 
0056ec82  xor ebx, ebx 
0056ec84  cmp eax, ebx 
0056ec86  jge 0x56ec97 
0056ec88  push 0x74 
0056ec8a  push 0x40e0fc 
0056ec8f  push edi 
0056ec90  push eax 
0056ec91  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ec97  lea ecx, [ebp - 0x18] 
0056ec9a  call dword ptr [0x5ea510] __vbaFreeStr
0056eca0  mov edi, dword ptr [0x5ea514] 
0056eca6  lea ecx, [ebp - 0x1c] 
0056eca9  call edi 
0056ecab  mov edx, dword ptr [esi] 
0056ecad  push esi 
0056ecae  call dword ptr [edx + 0x378] 
0056ecb4  push eax 
0056ecb5  lea eax, [ebp - 0x1c] 
0056ecb8  push eax 
0056ecb9  call dword ptr [0x5ea358] __vbaObjSet
0056ecbf  mov esi, eax 
0056ecc1  mov ecx, dword ptr [esi] 
0056ecc3  push -1 
0056ecc5  push esi 
0056ecc6  call dword ptr [ecx + 0x5c] 
0056ecc9  cmp eax, ebx 
0056eccb  jge 0x56ecdc 
0056eccd  push 0x5c 
0056eccf  push 0x40e0fc 
0056ecd4  push esi 
0056ecd5  push eax 
0056ecd6  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ecdc  lea ecx, [ebp - 0x1c] 
0056ecdf  call edi 
0056ece1  mov edx, 0x40e380 
0056ece6  mov ecx, 0x5e0284 
0056eceb  call dword ptr [0x5ea474] __vbaStrCopy
0056ecf1  mov dword ptr [ebp - 4], ebx 
0056ecf4  push 0x56ed0f 
0056ecf9  jmp 0x56ed0e 
0056ecfb  lea ecx, [ebp - 0x18] 
0056ecfe  call dword ptr [0x5ea510] __vbaFreeStr
0056ed04  lea ecx, [ebp - 0x1c] 
0056ed07  call dword ptr [0x5ea514] __vbaFreeObj
0056ed0d  ret  
0056ed0e  ret  
0056ed0f  mov eax, dword ptr [ebp + 8] 
0056ed12  mov edx, dword ptr [eax] 
0056ed14  push eax 
0056ed15  call dword ptr [edx + 8] 
0056ed18  mov ecx, dword ptr [ebp - 0x14] 
0056ed1b  mov eax, dword ptr [ebp - 4] 
0056ed1e  pop edi 
0056ed1f  pop esi 
0056ed20  mov dword ptr fs:[0], ecx 
0056ed27  pop ebx 
0056ed28  mov esp, ebp 
0056ed2a  pop ebp 
0056ed2b  ret 0x14 
0056ed2e  nop  
0056ed2f  nop  
