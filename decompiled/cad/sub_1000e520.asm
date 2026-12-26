1000e520  sub esp, 0xc
1000e523  mov eax, dword ptr [0x1003d1f0]
1000e528  mov eax, dword ptr [eax + 0x194]
1000e52e  mov ecx, dword ptr [eax + 0x42]
1000e531  mov dword ptr [eax + 0x36], ecx
1000e534  mov edx, dword ptr [0x1003d1f0]
1000e53a  mov eax, dword ptr [edx + 0x194]
1000e540  mov ecx, dword ptr [eax + 0x46]
1000e543  mov dword ptr [eax + 0x3a], ecx
1000e546  mov edx, dword ptr [0x1003d1f0]
1000e54c  mov eax, dword ptr [edx + 0x194]
1000e552  mov ecx, dword ptr [eax + 0x4a]
1000e555  mov dword ptr [eax + 0x3e], ecx
1000e558  mov ecx, dword ptr [0x1003d1f0]
1000e55e  mov eax, dword ptr [ecx + 0x194]
1000e564  movsx edx, word ptr [eax + 0x30]
1000e568  mov dword ptr [esp], edx
1000e56c  fild dword ptr [esp]
1000e570  movsx edx, word ptr [eax + 0x32]
1000e574  fmul dword ptr [0x1001a168]
1000e57a  movsx eax, word ptr [eax + 0x34]
1000e57e  fstp dword ptr [esp + 8]
1000e582  mov dword ptr [esp], edx
1000e586  fild dword ptr [esp]
1000e58a  mov dword ptr [esp], eax
1000e58e  mov eax, dword ptr [0x1001bbf0]
1000e593  test eax, eax
1000e595  fmul dword ptr [0x1001a168]
1000e59b  fstp dword ptr [esp + 4]
1000e59f  fild dword ptr [esp]
1000e5a3  fmul dword ptr [0x1001a168]
1000e5a9  fstp dword ptr [esp]
1000e5ad  jne 0x1000e5c0
1000e5af  mov ecx, dword ptr [ecx + 0x360]
1000e5b5  mov word ptr [ecx], 0
1000e5ba  mov ecx, dword ptr [0x1003d1f0]
1000e5c0  mov edx, dword ptr [ecx + 0x6a0]
1000e5c6  call dword ptr [edx + 0x2c8]
1000e5cc  push 0x41
1000e5ce  call 0x100013d0
1000e5d3  mov ecx, dword ptr [0x1003d1f0]
1000e5d9  add esp, 4
1000e5dc  mov ax, word ptr [eax]
1000e5df  mov ecx, dword ptr [ecx + 0x194]
1000e5e5  lea edx, [ecx + 0x52]
1000e5e8  push edx
1000e5e9  lea edx, [ecx + 0x50]
1000e5ec  push edx
1000e5ed  lea edx, [ecx + 0x4e]
1000e5f0  push edx
1000e5f1  mov dl, byte ptr [ecx + 0x5a]
1000e5f4  push edx
1000e5f5  push eax
1000e5f6  lea edx, [ecx + 0x3e]
1000e5f9  lea eax, [ecx + 0x3a]
1000e5fc  push edx
1000e5fd  add ecx, 0x36
1000e600  push eax
1000e601  push ecx
1000e602  call 0x10001260
1000e607  add esp, 0x20
1000e60a  call 0x1000db90
1000e60f  mov ecx, dword ptr [esp]
1000e613  mov edx, dword ptr [esp + 4]
1000e617  mov eax, dword ptr [esp + 8]
1000e61b  push ecx
1000e61c  push edx
1000e61d  push eax
1000e61e  call 0x1000e380
1000e623  mov ecx, dword ptr [0x1003d1f0]
1000e629  add esp, 0xc
1000e62c  mov eax, dword ptr [ecx + 0x194]
1000e632  mov dx, word ptr [eax + 0x58]
1000e636  mov cx, word ptr [eax + 0x56]
1000e63a  neg dx
1000e63d  push edx
1000e63e  mov dx, word ptr [eax + 0x54]
1000e642  neg dx
1000e645  push ecx
1000e646  push edx
1000e647  call 0x1000dbe0
1000e64c  mov eax, dword ptr [0x1003d1f0]
1000e651  add esp, 0xc
1000e654  mov eax, dword ptr [eax + 0x194]
1000e65a  mov cx, word ptr [eax + 0x52]
1000e65e  mov dx, word ptr [eax + 0x50]
1000e662  mov ax, word ptr [eax + 0x4e]
1000e666  neg cx
1000e669  push ecx
1000e66a  push edx
1000e66b  neg ax
1000e66e  push eax
1000e66f  call 0x1000dbe0
1000e674  mov ecx, dword ptr [0x1003d1f0]
1000e67a  add esp, 0xc
1000e67d  mov eax, dword ptr [ecx + 0x194]
1000e683  push ecx
1000e684  fild dword ptr [eax + 0x3e]
1000e687  fchs 
1000e689  fstp dword ptr [esp]
1000e68c  fild dword ptr [eax + 0x3a]
1000e68f  push ecx
1000e690  fchs 
1000e692  fstp dword ptr [esp]
1000e695  fild dword ptr [eax + 0x36]
1000e698  push ecx
1000e699  fchs 
1000e69b  fstp dword ptr [esp]
1000e69e  call 0x1000e2a0
1000e6a3  add esp, 0xc
1000e6a6  add esp, 0xc
1000e6a9  ret 
