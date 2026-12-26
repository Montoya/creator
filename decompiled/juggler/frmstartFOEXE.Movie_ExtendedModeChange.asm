004b7f10  push ebp 
004b7f11  mov ebp, esp 
004b7f13  sub esp, 0xc 
004b7f16  push 0x401096 
004b7f1b  mov eax, dword ptr fs:[0] 
004b7f21  push eax 
004b7f22  mov dword ptr fs:[0], esp 
004b7f29  sub esp, 0x24 
004b7f2c  push ebx 
004b7f2d  push esi 
004b7f2e  mov esi, dword ptr [ebp + 8] 
004b7f31  push edi 
004b7f32  mov eax, esi 
004b7f34  and esi, 0xfffffffe 
004b7f37  mov ecx, dword ptr [esi] 
004b7f39  mov dword ptr [ebp - 0xc], esp 
004b7f3c  and eax, 1 
004b7f3f  mov dword ptr [ebp - 8], 0x401028 
004b7f46  push esi 
004b7f47  mov dword ptr [ebp - 4], eax 
004b7f4a  mov dword ptr [ebp + 8], esi 
004b7f4d  call dword ptr [ecx + 4] 
004b7f50  mov ecx, dword ptr [ebp + 0xc] 
004b7f53  xor eax, eax 
004b7f55  cmp ecx, 0x20d 
004b7f5b  mov dword ptr [ebp - 0x18], eax 
004b7f5e  mov dword ptr [ebp - 0x28], eax 
004b7f61  jne 0x4b807b 
004b7f67  cmp word ptr [esi + 0x3c], ax 
004b7f6b  jne 0x4b807b 
004b7f71  mov edi, dword ptr [ebp - 0x24] 
004b7f74  sub esp, 0x10 
004b7f77  mov edx, esp 
004b7f79  mov ecx, 8 
004b7f7e  mov dword ptr [edx], ecx 
004b7f80  mov ecx, dword ptr [esi] 
004b7f82  mov dword ptr [edx + 4], edi 
004b7f85  mov eax, 0x4022f0 
004b7f8a  mov dword ptr [edx + 8], eax 
004b7f8d  mov eax, dword ptr [ebp - 0x1c] 
004b7f90  push 0xe 
004b7f92  push esi 
004b7f93  mov word ptr [esi + 0x3c], 1 
004b7f99  mov dword ptr [edx + 0xc], eax 
004b7f9c  call dword ptr [ecx + 0x310] 
004b7fa2  mov ebx, dword ptr [0x4ba120] 
004b7fa8  push eax 
004b7fa9  lea edx, [ebp - 0x18] 
004b7fac  push edx 
004b7fad  call ebx 
004b7faf  push eax 
004b7fb0  call dword ptr [0x4ba19c] __vbaLateIdSt
004b7fb6  lea ecx, [ebp - 0x18] 
004b7fb9  call dword ptr [0x4ba1a8] __vbaFreeObj
004b7fbf  sub esp, 0x10 
004b7fc2  mov edx, esp 
004b7fc4  mov ecx, 0xb 
004b7fc9  mov dword ptr [edx], ecx 
004b7fcb  mov ecx, dword ptr [esi] 
004b7fcd  xor eax, eax 
004b7fcf  mov dword ptr [edx + 4], edi 
004b7fd2  mov dword ptr [edx + 8], eax 
004b7fd5  mov eax, dword ptr [ebp - 0x1c] 
004b7fd8  push 0x80010007 
004b7fdd  push esi 
004b7fde  mov dword ptr [edx + 0xc], eax 
004b7fe1  call dword ptr [ecx + 0x310] 
004b7fe7  push eax 
004b7fe8  lea edx, [ebp - 0x18] 
004b7feb  push edx 
004b7fec  call ebx 
004b7fee  push eax 
004b7fef  call dword ptr [0x4ba19c] __vbaLateIdSt
004b7ff5  lea ecx, [ebp - 0x18] 
004b7ff8  call dword ptr [0x4ba1a8] __vbaFreeObj
004b7ffe  mov eax, dword ptr [esi] 
004b8000  push esi 
004b8001  call dword ptr [eax + 0x2fc] 
004b8007  push eax 
004b8008  lea ecx, [ebp - 0x18] 
004b800b  push ecx 
004b800c  call ebx 
004b800e  mov edi, eax 
004b8010  mov edx, dword ptr [edi] 
004b8012  push -1 
004b8014  push edi 
004b8015  call dword ptr [edx + 0x9c] 
004b801b  test eax, eax 
004b801d  jge 0x4b8031 
004b801f  push 0x9c 
004b8024  push 0x4022dc 
004b8029  push edi 
004b802a  push eax 
004b802b  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b8031  mov edi, dword ptr [0x4ba1a8] 
004b8037  lea ecx, [ebp - 0x18] 
004b803a  call edi 
004b803c  mov eax, dword ptr [esi] 
004b803e  push esi 
004b803f  call dword ptr [eax + 0x300] 
004b8045  push eax 
004b8046  lea ecx, [ebp - 0x18] 
004b8049  push ecx 
004b804a  call ebx 
004b804c  mov esi, eax 
004b804e  mov edx, dword ptr [esi] 
004b8050  push -1 
004b8052  push esi 
004b8053  call dword ptr [edx + 0x9c] 
004b8059  test eax, eax 
004b805b  jge 0x4b806f 
004b805d  push 0x9c 
004b8062  push 0x4022dc 
004b8067  push esi 
004b8068  push eax 
004b8069  call dword ptr [0x4ba118] __vbaHresultCheckObj
004b806f  lea ecx, [ebp - 0x18] 
004b8072  call edi 
004b8074  call 0x4b8370 
004b8079  xor eax, eax 
004b807b  mov dword ptr [ebp - 4], eax 
004b807e  push 0x4b8090 
004b8083  jmp 0x4b808f 
004b8085  lea ecx, [ebp - 0x18] 
004b8088  call dword ptr [0x4ba1a8] __vbaFreeObj
004b808e  ret  
004b808f  ret  
004b8090  mov eax, dword ptr [ebp + 8] 
004b8093  mov ecx, dword ptr [eax] 
004b8095  push eax 
004b8096  call dword ptr [ecx + 8] 
004b8099  mov ecx, dword ptr [ebp - 0x14] 
004b809c  mov eax, dword ptr [ebp - 4] 
004b809f  pop edi 
004b80a0  pop esi 
004b80a1  mov dword ptr fs:[0], ecx 
004b80a8  pop ebx 
004b80a9  mov esp, ebp 
004b80ab  pop ebp 
004b80ac  ret 8 
004b80af  nop  
