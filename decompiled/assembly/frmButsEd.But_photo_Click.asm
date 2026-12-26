0056ed30  push ebp 
0056ed31  mov ebp, esp 
0056ed33  sub esp, 0xc 
0056ed36  push 0x402376 
0056ed3b  mov eax, dword ptr fs:[0] 
0056ed41  push eax 
0056ed42  mov dword ptr fs:[0], esp 
0056ed49  sub esp, 0x38 
0056ed4c  push ebx 
0056ed4d  push esi 
0056ed4e  push edi 
0056ed4f  mov edi, dword ptr [ebp + 8] 
0056ed52  mov eax, edi 
0056ed54  and edi, 0xfffffffe 
0056ed57  mov ecx, dword ptr [edi] 
0056ed59  mov dword ptr [ebp - 0xc], esp 
0056ed5c  and eax, 1 
0056ed5f  mov dword ptr [ebp - 8], 0x401448 
0056ed66  push edi 
0056ed67  mov dword ptr [ebp - 4], eax 
0056ed6a  mov dword ptr [ebp + 8], edi 
0056ed6d  call dword ptr [ecx + 4] 
0056ed70  xor esi, esi 
0056ed72  push 0x5e017c 
0056ed77  lea edx, [ebp - 0x3c] 
0056ed7a  mov dword ptr [ebp - 0x3c], esi 
0056ed7d  push edx 
0056ed7e  mov dword ptr [ebp - 0x18], esi 
0056ed81  mov dword ptr [ebp - 0x1c], esi 
0056ed84  mov dword ptr [ebp - 0x2c], esi 
0056ed87  mov dword ptr [ebp - 0x34], 1 
0056ed8e  mov dword ptr [ebp - 0x3c], 0x8002 
0056ed95  call dword ptr [0x5ea3c0] __vbaVarTstEq
0056ed9b  test ax, ax 
0056ed9e  je 0x56edc5 
0056eda0  mov edx, 0x40ea70 
0056eda5  lea ecx, [ebp - 0x18] 
0056eda8  call dword ptr [0x5ea474] __vbaStrCopy
0056edae  lea eax, [ebp - 0x18] 
0056edb1  push eax 
0056edb2  call 0x5b0550 
0056edb7  lea ecx, [ebp - 0x18] 
0056edba  call dword ptr [0x5ea510] __vbaFreeStr
0056edc0  jmp 0x56eef2 
0056edc5  mov eax, dword ptr [0x5e0574] 
0056edca  cmp eax, esi 
0056edcc  jne 0x56ede3 
0056edce  push 0x5e0574 
0056edd3  push 0x402f1c 
0056edd8  call dword ptr [0x5ea460] __vbaNew2
0056edde  mov eax, dword ptr [0x5e0574] 
0056ede3  mov ecx, dword ptr [eax] 
0056ede5  push esi 
0056ede6  push 8 
0056ede8  push eax 
0056ede9  call dword ptr [ecx + 0x2fc] 
0056edef  mov ebx, dword ptr [0x5ea358] 
0056edf5  push eax 
0056edf6  lea edx, [ebp - 0x1c] 
0056edf9  push edx 
0056edfa  call ebx 
0056edfc  push eax 
0056edfd  call dword ptr [0x5ea2e4] __vbaLateIdCall
0056ee03  add esp, 0xc 
0056ee06  lea ecx, [ebp - 0x1c] 
0056ee09  call dword ptr [0x5ea514] __vbaFreeObj
0056ee0f  cmp dword ptr [0x5e0574], esi 
0056ee15  jne 0x56ee27 
0056ee17  push 0x5e0574 
0056ee1c  push 0x402f1c 
0056ee21  call dword ptr [0x5ea460] __vbaNew2
0056ee27  mov esi, dword ptr [0x5e0574] 
0056ee2d  mov edx, 0x5e0538 
0056ee32  lea ecx, [ebp - 0x2c] 
0056ee35  call dword ptr [0x5ea4d0] __vbaVarCopy
0056ee3b  mov eax, dword ptr [esi] 
0056ee3d  lea ecx, [ebp - 0x2c] 
0056ee40  push ecx 
0056ee41  push esi 
0056ee42  call dword ptr [eax + 0x6fc] 
0056ee48  test eax, eax 
0056ee4a  jge 0x56ee5e 
0056ee4c  push 0x6fc 
0056ee51  push 0x40cbb8 
0056ee56  push esi 
0056ee57  push eax 
0056ee58  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056ee5e  lea ecx, [ebp - 0x2c] 
0056ee61  call dword ptr [0x5ea2d8] __vbaFreeVar
0056ee67  mov edx, dword ptr [edi] 
0056ee69  push edi 
0056ee6a  call dword ptr [edx + 0x37c] 
0056ee70  push eax 
0056ee71  lea eax, [ebp - 0x1c] 
0056ee74  push eax 
0056ee75  call ebx 
0056ee77  mov esi, eax 
0056ee79  mov ebx, dword ptr [esi] 
0056ee7b  push 0 
0056ee7d  call dword ptr [0x5ea2b8] __vbaStrI2
0056ee83  mov edx, eax 
0056ee85  lea ecx, [ebp - 0x18] 
0056ee88  call dword ptr [0x5ea4e8] __vbaStrMove
0056ee8e  push eax 
0056ee8f  push esi 
0056ee90  call dword ptr [ebx + 0x74] 
0056ee93  test eax, eax 
0056ee95  jge 0x56eea6 
0056ee97  push 0x74 
0056ee99  push 0x40e0fc 
0056ee9e  push esi 
0056ee9f  push eax 
0056eea0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056eea6  lea ecx, [ebp - 0x18] 
0056eea9  call dword ptr [0x5ea510] __vbaFreeStr
0056eeaf  mov ebx, dword ptr [0x5ea514] 
0056eeb5  lea ecx, [ebp - 0x1c] 
0056eeb8  call ebx 
0056eeba  mov ecx, dword ptr [edi] 
0056eebc  push edi 
0056eebd  call dword ptr [ecx + 0x37c] 
0056eec3  push eax 
0056eec4  lea edx, [ebp - 0x1c] 
0056eec7  push edx 
0056eec8  call dword ptr [0x5ea358] __vbaObjSet
0056eece  mov esi, eax 
0056eed0  mov eax, dword ptr [esi] 
0056eed2  push -1 
0056eed4  push esi 
0056eed5  call dword ptr [eax + 0x5c] 
0056eed8  test eax, eax 
0056eeda  jge 0x56eeeb 
0056eedc  push 0x5c 
0056eede  push 0x40e0fc 
0056eee3  push esi 
0056eee4  push eax 
0056eee5  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056eeeb  lea ecx, [ebp - 0x1c] 
0056eeee  call ebx 
0056eef0  xor esi, esi 
0056eef2  mov dword ptr [ebp - 4], esi 
0056eef5  push 0x56ef19 
0056eefa  jmp 0x56ef18 
0056eefc  lea ecx, [ebp - 0x18] 
0056eeff  call dword ptr [0x5ea510] __vbaFreeStr
0056ef05  lea ecx, [ebp - 0x1c] 
0056ef08  call dword ptr [0x5ea514] __vbaFreeObj
0056ef0e  lea ecx, [ebp - 0x2c] 
0056ef11  call dword ptr [0x5ea2d8] __vbaFreeVar
0056ef17  ret  
0056ef18  ret  
0056ef19  mov eax, dword ptr [ebp + 8] 
0056ef1c  mov ecx, dword ptr [eax] 
0056ef1e  push eax 
0056ef1f  call dword ptr [ecx + 8] 
0056ef22  mov ecx, dword ptr [ebp - 0x14] 
0056ef25  mov eax, dword ptr [ebp - 4] 
0056ef28  pop edi 
0056ef29  pop esi 
0056ef2a  mov dword ptr fs:[0], ecx 
0056ef31  pop ebx 
0056ef32  mov esp, ebp 
0056ef34  pop ebp 
0056ef35  ret 4 
0056ef38  nop  
0056ef39  nop  
0056ef3a  nop  
0056ef3b  nop  
0056ef3c  nop  
0056ef3d  nop  
0056ef3e  nop  
0056ef3f  nop  
