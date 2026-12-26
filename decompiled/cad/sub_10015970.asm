10015970  push ebx
10015971  push ebp
10015972  push esi
10015973  push edi
10015974  mov edi, dword ptr [esp + 0x14]
10015978  test edi, edi
1001597a  jle 0x10015a08
10015980  mov eax, dword ptr [esp + 0x18]
10015984  mov esi, dword ptr [esp + 0x1c]
10015988  mov ecx, eax
1001598a  mov edx, esi
1001598c  cmp edi, 1
1001598f  mov ebx, dword ptr [ecx]
10015991  mov dword ptr [edx], ebx
10015993  mov ebx, dword ptr [ecx + 4]
10015996  mov dword ptr [edx + 4], ebx
10015999  mov ecx, dword ptr [ecx + 8]
1001599c  mov dword ptr [edx + 8], ecx
1001599f  mov ecx, dword ptr [esp + 0x20]
100159a3  mov edx, eax
100159a5  mov ebx, ecx
100159a7  mov ebp, dword ptr [edx]
100159a9  mov dword ptr [ebx], ebp
100159ab  mov ebp, dword ptr [edx + 4]
100159ae  mov dword ptr [ebx + 4], ebp
100159b1  mov edx, dword ptr [edx + 8]
100159b4  mov dword ptr [ebx + 8], edx
100159b7  je 0x10015a08
100159b9  cmp edi, 1
100159bc  lea edx, [eax + 0xc]
100159bf  jle 0x10015a08
100159c1  dec edi
100159c2  mov eax, dword ptr [edx]
100159c4  mov ebx, dword ptr [ecx]
100159c6  cmp eax, ebx
100159c8  jge 0x100159ce
100159ca  mov dword ptr [ecx], eax
100159cc  jmp 0x100159d4
100159ce  cmp eax, dword ptr [esi]
100159d0  jle 0x100159d4
100159d2  mov dword ptr [esi], eax
100159d4  mov eax, dword ptr [edx + 4]
100159d7  mov ebx, dword ptr [ecx + 4]
100159da  cmp eax, ebx
100159dc  jge 0x100159e3
100159de  mov dword ptr [ecx + 4], eax
100159e1  jmp 0x100159eb
100159e3  cmp eax, dword ptr [esi + 4]
100159e6  jle 0x100159eb
100159e8  mov dword ptr [esi + 4], eax
100159eb  mov eax, dword ptr [edx + 8]
100159ee  mov ebx, dword ptr [ecx + 8]
100159f1  cmp eax, ebx
100159f3  jge 0x100159fa
100159f5  mov dword ptr [ecx + 8], eax
100159f8  jmp 0x10015a02
100159fa  cmp eax, dword ptr [esi + 8]
100159fd  jle 0x10015a02
100159ff  mov dword ptr [esi + 8], eax
10015a02  add edx, 0xc
10015a05  dec edi
10015a06  jne 0x100159c2
10015a08  pop edi
10015a09  pop esi
10015a0a  pop ebp
10015a0b  pop ebx
10015a0c  ret 
