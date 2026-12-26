004b7e10  push ebp 
004b7e11  mov ebp, esp 
004b7e13  sub esp, 0xc 
004b7e16  push 0x401096 
004b7e1b  mov eax, dword ptr fs:[0] 
004b7e21  push eax 
004b7e22  mov dword ptr fs:[0], esp 
004b7e29  sub esp, 0x14 
004b7e2c  push ebx 
004b7e2d  push esi 
004b7e2e  mov esi, dword ptr [ebp + 8] 
004b7e31  push edi 
004b7e32  mov eax, esi 
004b7e34  and esi, 0xfffffffe 
004b7e37  mov ecx, dword ptr [esi] 
004b7e39  mov dword ptr [ebp - 0xc], esp 
004b7e3c  and eax, 1 
004b7e3f  mov dword ptr [ebp - 8], 0x401018 
004b7e46  push esi 
004b7e47  mov dword ptr [ebp - 4], eax 
004b7e4a  mov dword ptr [ebp + 8], esi 
004b7e4d  call dword ptr [ecx + 4] 
004b7e50  mov edx, dword ptr [esi] 
004b7e52  push esi 
004b7e53  mov dword ptr [ebp - 0x18], 0 
004b7e5a  call dword ptr [edx + 0x300] 
004b7e60  mov ebx, dword ptr [0x4ba120] 
004b7e66  push eax 
004b7e67  lea eax, [ebp - 0x18] 
004b7e6a  push eax 
004b7e6b  call ebx 
004b7e6d  mov edi, eax 
004b7e6f  mov ecx, dword ptr [edi] 
004b7e71  push 0 
004b7e73  push edi 
004b7e74  call dword ptr [ecx + 0x9c] 
004b7e7a  test eax, eax 
004b7e7c  jge 0x4b7e90 
004b7e7e  push 0x9c 
004b7e83  push 0x4022dc 
004b7e88  push edi 
004b7e89  push eax 
004b7e8a  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7e90  mov edi, dword ptr [0x4ba1a8] 
004b7e96  lea ecx, [ebp - 0x18] 
004b7e99  call edi 
004b7e9b  mov edx, dword ptr [esi] 
004b7e9d  push esi 
004b7e9e  call dword ptr [edx + 0x2fc] 
004b7ea4  push eax 
004b7ea5  lea eax, [ebp - 0x18] 
004b7ea8  push eax 
004b7ea9  call ebx 
004b7eab  mov esi, eax 
004b7ead  mov ecx, dword ptr [esi] 
004b7eaf  push 0 
004b7eb1  push esi 
004b7eb2  call dword ptr [ecx + 0x9c] 
004b7eb8  test eax, eax 
004b7eba  jge 0x4b7ece 
004b7ebc  push 0x9c 
004b7ec1  push 0x4022dc 
004b7ec6  push esi 
004b7ec7  push eax 
004b7ec8  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b7ece  lea ecx, [ebp - 0x18] 
004b7ed1  call edi 
004b7ed3  mov dword ptr [ebp - 4], 0 
004b7eda  push 0x4b7eec 
004b7edf  jmp 0x4b7eeb 
004b7ee1  lea ecx, [ebp - 0x18] 
004b7ee4  call dword ptr [0x4ba1a8] __vbaFreeObj
004b7eea  ret  
004b7eeb  ret  
004b7eec  mov eax, dword ptr [ebp + 8] 
004b7eef  mov edx, dword ptr [eax] 
004b7ef1  push eax 
004b7ef2  call dword ptr [edx + 8] 
004b7ef5  mov ecx, dword ptr [ebp - 0x14] 
004b7ef8  mov eax, dword ptr [ebp - 4] 
004b7efb  pop edi 
004b7efc  pop esi 
004b7efd  mov dword ptr fs:[0], ecx 
004b7f04  pop ebx 
004b7f05  mov esp, ebp 
004b7f07  pop ebp 
004b7f08  ret 4 
004b7f0b  nop  
004b7f0c  nop  
004b7f0d  nop  
004b7f0e  nop  
004b7f0f  nop  
