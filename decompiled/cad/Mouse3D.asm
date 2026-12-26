1000d460  sub esp, 0x14
1000d463  push ebx
1000d464  push ebp
1000d465  push esi
1000d466  push edi
1000d467  push 0x43
1000d469  mov dword ptr [0x1001bbf0], 1
1000d473  call 0x100013d0
1000d478  add esp, 4
1000d47b  mov edi, eax
1000d47d  push 0x43
1000d47f  call 0x100013d0
1000d484  add esp, 4
1000d487  mov ebx, eax
1000d489  push 0x43
1000d48b  call 0x100013d0
1000d490  add esp, 4
1000d493  mov ebp, eax
1000d495  push 0x46
1000d497  call 0x100013d0
1000d49c  add esp, 4
1000d49f  mov esi, eax
1000d4a1  push 0
1000d4a3  call 0x10001240
1000d4a8  mov dword ptr [esp + 0x24], eax
1000d4ac  mov eax, dword ptr [0x1003d1f0]
1000d4b1  add esp, 4
1000d4b4  mov ecx, dword ptr [eax + 0x1a4]
1000d4ba  test esi, esi
1000d4bc  mov eax, dword ptr [ecx]
1000d4be  mov dx, word ptr [eax]
1000d4c1  mov ax, word ptr [eax + 2]
1000d4c5  mov word ptr [esp + 0x18], dx
1000d4ca  mov word ptr [esp + 0x14], ax
1000d4cf  jne 0x1000d4d5
1000d4d1  lea esi, [esp + 0x12]
1000d4d5  test ebp, ebp
1000d4d7  jne 0x1000d4dd
1000d4d9  lea ebp, [esp + 0x1c]
1000d4dd  test ebx, ebx
1000d4df  jne 0x1000d4e5
1000d4e1  lea ebx, [esp + 0x1c]
1000d4e5  test edi, edi
1000d4e7  jne 0x1000d4ed
1000d4e9  lea edi, [esp + 0x1c]
1000d4ed  push 0x1001bcc0
1000d4f2  push 0x1001bcbc
1000d4f7  push 0x1001bcb8
1000d4fc  call 0x1000e850
1000d501  movsx eax, word ptr [esp + 0x2c]
1000d506  add esp, 0xc
1000d509  cmp eax, 3
1000d50c  ja 0x1000d58c
1000d50e  jmp dword ptr [eax*4 + 0x1000d5b0] ; 0=1000d515, 1=1000d531, 2=1000d54b, 3=1000d56b
1000d515  mov ecx, dword ptr [esp + 0x14]
1000d519  mov edx, dword ptr [esp + 0x18]
1000d51d  push 0
1000d51f  push edi
1000d520  push ebx
1000d521  push ebp
1000d522  push ecx
1000d523  push edx
1000d524  call 0x1000c6a0
1000d529  add esp, 0x18
1000d52c  movsx eax, ax
1000d52f  jmp 0x1000d590
1000d531  mov eax, dword ptr [esp + 0x14]
1000d535  mov ecx, dword ptr [esp + 0x18]
1000d539  push edi
1000d53a  push ebx
1000d53b  push ebp
1000d53c  push eax
1000d53d  push ecx
1000d53e  call 0x1000c7e0
1000d543  add esp, 0x14
1000d546  movsx eax, ax
1000d549  jmp 0x1000d590
1000d54b  mov dx, word ptr [esi]
1000d54e  mov eax, dword ptr [esp + 0x14]
1000d552  mov ecx, dword ptr [esp + 0x18]
1000d556  push 0
1000d558  push edx
1000d559  push edi
1000d55a  push ebx
1000d55b  push ebp
1000d55c  push eax
1000d55d  push ecx
1000d55e  call 0x1000c8f0
1000d563  add esp, 0x1c
1000d566  movsx eax, ax
1000d569  jmp 0x1000d590
1000d56b  mov dx, word ptr [esi]
1000d56e  mov eax, dword ptr [esp + 0x14]
1000d572  mov ecx, dword ptr [esp + 0x18]
1000d576  push esi
1000d577  push edx
1000d578  push 0
1000d57a  push edi
1000d57b  push ebx
1000d57c  push ebp
1000d57d  push eax
1000d57e  push ecx
1000d57f  call 0x1000d280
1000d584  add esp, 0x20
1000d587  movsx eax, ax
1000d58a  jmp 0x1000d590
1000d58c  mov eax, dword ptr [esp + 0x20]
1000d590  push eax
1000d591  push 0
1000d593  call 0x10001220
1000d598  add esp, 8
1000d59b  mov dword ptr [0x1001bbf0], 0
1000d5a5  pop edi
1000d5a6  pop esi
1000d5a7  pop ebp
1000d5a8  pop ebx
1000d5a9  add esp, 0x14
1000d5ac  ret 
