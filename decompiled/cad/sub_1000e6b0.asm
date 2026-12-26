1000e6b0  push ecx
1000e6b1  mov eax, dword ptr [0x1003d1f0]
1000e6b6  mov eax, dword ptr [eax + 0x194]
1000e6bc  mov ecx, dword ptr [eax + 0x42]
1000e6bf  mov dword ptr [eax + 0x36], ecx
1000e6c2  mov edx, dword ptr [0x1003d1f0]
1000e6c8  mov eax, dword ptr [edx + 0x194]
1000e6ce  mov ecx, dword ptr [eax + 0x46]
1000e6d1  mov dword ptr [eax + 0x3a], ecx
1000e6d4  mov edx, dword ptr [0x1003d1f0]
1000e6da  mov eax, dword ptr [edx + 0x194]
1000e6e0  mov ecx, dword ptr [eax + 0x4a]
1000e6e3  mov dword ptr [eax + 0x3e], ecx
1000e6e6  mov edx, dword ptr [0x1003d1f0]
1000e6ec  mov eax, dword ptr [edx + 0x194]
1000e6f2  mov edx, dword ptr [esp + 8]
1000e6f6  movsx ecx, word ptr [eax + 0x30]
1000e6fa  mov dword ptr [esp], ecx
1000e6fe  fild dword ptr [esp]
1000e702  fmul dword ptr [0x1001a168]
1000e708  fstp dword ptr [edx]
1000e70a  mov eax, dword ptr [0x1003d1f0]
1000e70f  mov ecx, dword ptr [eax + 0x194]
1000e715  mov eax, dword ptr [esp + 0xc]
1000e719  movsx edx, word ptr [ecx + 0x32]
1000e71d  mov dword ptr [esp + 8], edx
1000e721  fild dword ptr [esp + 8]
1000e725  fmul dword ptr [0x1001a168]
1000e72b  fstp dword ptr [eax]
1000e72d  mov ecx, dword ptr [0x1003d1f0]
1000e733  mov edx, dword ptr [ecx + 0x194]
1000e739  mov ecx, dword ptr [esp + 0x10]
1000e73d  movsx eax, word ptr [edx + 0x34]
1000e741  mov dword ptr [esp + 8], eax
1000e745  fild dword ptr [esp + 8]
1000e749  fmul dword ptr [0x1001a168]
1000e74f  fstp dword ptr [ecx]
1000e751  mov eax, dword ptr [0x1001bbf0]
1000e756  test eax, eax
1000e758  jne 0x1000e76b
1000e75a  mov edx, dword ptr [0x1003d1f0]
1000e760  mov eax, dword ptr [edx + 0x360]
1000e766  mov word ptr [eax], 0
1000e76b  mov ecx, dword ptr [0x1003d1f0]
1000e771  mov edx, dword ptr [ecx + 0x6a0]
1000e777  call dword ptr [edx + 0x2c8]
1000e77d  push 0x41
1000e77f  call 0x100013d0
1000e784  mov ecx, dword ptr [0x1003d1f0]
1000e78a  add esp, 4
1000e78d  mov ax, word ptr [eax]
1000e790  mov ecx, dword ptr [ecx + 0x194]
1000e796  lea edx, [ecx + 0x52]
1000e799  push edx
1000e79a  lea edx, [ecx + 0x50]
1000e79d  push edx
1000e79e  lea edx, [ecx + 0x4e]
1000e7a1  push edx
1000e7a2  mov dl, byte ptr [ecx + 0x5a]
1000e7a5  push edx
1000e7a6  push eax
1000e7a7  lea edx, [ecx + 0x3e]
1000e7aa  lea eax, [ecx + 0x3a]
1000e7ad  push edx
1000e7ae  add ecx, 0x36
1000e7b1  push eax
1000e7b2  push ecx
1000e7b3  call 0x10001260
1000e7b8  add esp, 0x20
1000e7bb  call 0x1000db90
1000e7c0  mov ecx, dword ptr [0x1003d1f0]
1000e7c6  mov eax, dword ptr [ecx + 0x194]
1000e7cc  mov dx, word ptr [eax + 0x58]
1000e7d0  mov cx, word ptr [eax + 0x56]
1000e7d4  neg dx
1000e7d7  push edx
1000e7d8  mov dx, word ptr [eax + 0x54]
1000e7dc  neg dx
1000e7df  push ecx
1000e7e0  push edx
1000e7e1  call 0x1000dbe0
1000e7e6  mov eax, dword ptr [0x1003d1f0]
1000e7eb  add esp, 0xc
1000e7ee  mov eax, dword ptr [eax + 0x194]
1000e7f4  mov cx, word ptr [eax + 0x52]
1000e7f8  mov dx, word ptr [eax + 0x50]
1000e7fc  mov ax, word ptr [eax + 0x4e]
1000e800  neg cx
1000e803  push ecx
1000e804  push edx
1000e805  neg ax
1000e808  push eax
1000e809  call 0x1000dbe0
1000e80e  mov ecx, dword ptr [0x1003d1f0]
1000e814  add esp, 0xc
1000e817  mov eax, dword ptr [ecx + 0x194]
1000e81d  push ecx
1000e81e  fild dword ptr [eax + 0x3e]
1000e821  fchs 
1000e823  fstp dword ptr [esp]
1000e826  fild dword ptr [eax + 0x3a]
1000e829  push ecx
1000e82a  fchs 
1000e82c  fstp dword ptr [esp]
1000e82f  fild dword ptr [eax + 0x36]
1000e832  push ecx
1000e833  fchs 
1000e835  fstp dword ptr [esp]
1000e838  call 0x1000e2a0
1000e83d  add esp, 0xc
1000e840  pop ecx
1000e841  ret 
