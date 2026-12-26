00564ec0  push ebp 
00564ec1  mov ebp, esp 
00564ec3  sub esp, 0xc 
00564ec6  push 0x402376 
00564ecb  mov eax, dword ptr fs:[0] 
00564ed1  push eax 
00564ed2  mov dword ptr fs:[0], esp 
00564ed9  sub esp, 0x18 
00564edc  push ebx 
00564edd  push esi 
00564ede  mov esi, dword ptr [ebp + 8] 
00564ee1  push edi 
00564ee2  mov eax, esi 
00564ee4  and esi, 0xfffffffe 
00564ee7  mov ecx, dword ptr [esi] 
00564ee9  mov dword ptr [ebp - 0xc], esp 
00564eec  and eax, 1 
00564eef  mov dword ptr [ebp - 8], 0x4011e8 
00564ef6  push esi 
00564ef7  mov dword ptr [ebp - 4], eax 
00564efa  mov dword ptr [ebp + 8], esi 
00564efd  call dword ptr [ecx + 4] 
00564f00  mov edx, dword ptr [0x5e0284] 
00564f06  push edx 
00564f07  xor ebx, ebx 
00564f09  push 0x40e9c8 
00564f0e  mov dword ptr [ebp - 0x18], ebx 
00564f11  mov dword ptr [ebp - 0x1c], ebx 
00564f14  call dword ptr [0x5ea3bc] __vbaStrCmp
00564f1a  test eax, eax 
00564f1c  je 0x564fc1 
00564f22  mov eax, dword ptr [esi] 
00564f24  push esi 
00564f25  call dword ptr [eax + 0x320] 
00564f2b  push eax 
00564f2c  lea ecx, [ebp - 0x1c] 
00564f2f  push ecx 
00564f30  call dword ptr [0x5ea358] __vbaObjSet
00564f36  mov edi, eax 
00564f38  mov ebx, dword ptr [edi] 
00564f3a  push 1 
00564f3c  call dword ptr [0x5ea2b8] __vbaStrI2
00564f42  mov edx, eax 
00564f44  lea ecx, [ebp - 0x18] 
00564f47  call dword ptr [0x5ea4e8] __vbaStrMove
00564f4d  push eax 
00564f4e  push edi 
00564f4f  call dword ptr [ebx + 0x74] 
00564f52  xor ebx, ebx 
00564f54  cmp eax, ebx 
00564f56  jge 0x564f67 
00564f58  push 0x74 
00564f5a  push 0x40e0fc 
00564f5f  push edi 
00564f60  push eax 
00564f61  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564f67  lea ecx, [ebp - 0x18] 
00564f6a  call dword ptr [0x5ea510] __vbaFreeStr
00564f70  mov edi, dword ptr [0x5ea514] 
00564f76  lea ecx, [ebp - 0x1c] 
00564f79  call edi 
00564f7b  mov edx, dword ptr [esi] 
00564f7d  push esi 
00564f7e  call dword ptr [edx + 0x320] 
00564f84  push eax 
00564f85  lea eax, [ebp - 0x1c] 
00564f88  push eax 
00564f89  call dword ptr [0x5ea358] __vbaObjSet
00564f8f  mov esi, eax 
00564f91  mov ecx, dword ptr [esi] 
00564f93  push -1 
00564f95  push esi 
00564f96  call dword ptr [ecx + 0x5c] 
00564f99  cmp eax, ebx 
00564f9b  jge 0x564fac 
00564f9d  push 0x5c 
00564f9f  push 0x40e0fc 
00564fa4  push esi 
00564fa5  push eax 
00564fa6  call dword ptr [0x5ea324] __vbaHresultCheckObj
00564fac  lea ecx, [ebp - 0x1c] 
00564faf  call edi 
00564fb1  mov edx, 0x40e9c8 
00564fb6  mov ecx, 0x5e0284 
00564fbb  call dword ptr [0x5ea474] __vbaStrCopy
00564fc1  mov dword ptr [ebp - 4], ebx 
00564fc4  push 0x564fdf 
00564fc9  jmp 0x564fde 
00564fcb  lea ecx, [ebp - 0x18] 
00564fce  call dword ptr [0x5ea510] __vbaFreeStr
00564fd4  lea ecx, [ebp - 0x1c] 
00564fd7  call dword ptr [0x5ea514] __vbaFreeObj
00564fdd  ret  
00564fde  ret  
00564fdf  mov eax, dword ptr [ebp + 8] 
00564fe2  mov edx, dword ptr [eax] 
00564fe4  push eax 
00564fe5  call dword ptr [edx + 8] 
00564fe8  mov ecx, dword ptr [ebp - 0x14] 
00564feb  mov eax, dword ptr [ebp - 4] 
00564fee  pop edi 
00564fef  pop esi 
00564ff0  mov dword ptr fs:[0], ecx 
00564ff7  pop ebx 
00564ff8  mov esp, ebp 
00564ffa  pop ebp 
00564ffb  ret 0x14 
00564ffe  nop  
00564fff  nop  
