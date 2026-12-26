10003fc0  push ebx
10003fc1  push ebp
10003fc2  push esi
10003fc3  push edi
10003fc4  mov esi, 1
10003fc9  push 0
10003fcb  mov dword ptr [0x1001bbf0], esi
10003fd1  call 0x10001240
10003fd6  mov ecx, dword ptr [0x1001bc88]
10003fdc  mov ebx, eax
10003fde  add esp, 4
10003fe1  xor edi, edi
10003fe3  cmp ebx, -1
10003fe6  jne 0x10003fea
10003fe8  mov ebx, ecx
10003fea  mov eax, dword ptr [0x1001bc84]
10003fef  test eax, eax
10003ff1  je 0x10004065
10003ff3  test ecx, ecx
10003ff5  jle 0x10004065
10003ff7  test ebx, ebx
10003ff9  jl 0x10004065
10003ffb  cmp ebx, ecx
10003ffd  jg 0x10004065
10003fff  cmp ecx, esi
10004001  mov edi, esi
10004003  jl 0x10004065
10004005  mov ebp, 0x80000000
1000400a  mov edx, ecx
1000400c  sub edx, esi
1000400e  mov eax, dword ptr [eax + edx*4]
10004011  mov edx, dword ptr [0x1001bc58]
10004017  and eax, 0x7fff
1000401c  mov eax, dword ptr [edx + eax*4]
1000401f  test eax, eax
10004021  je 0x1000404f
10004023  mov ax, word ptr [eax]
10004026  push 0
10004028  push eax
10004029  call 0x10001370
1000402e  add esp, 8
10004031  test eax, eax
10004033  je 0x10004049
10004035  mov ecx, dword ptr [eax + 0x3e]
10004038  cmp edi, ebx
1000403a  jg 0x10004044
1000403c  and ecx, 0x7fffffff
10004042  jmp 0x10004046
10004044  or ecx, ebp
10004046  mov dword ptr [eax + 0x3e], ecx
10004049  mov ecx, dword ptr [0x1001bc88]
1000404f  mov eax, dword ptr [0x1001bc84]
10004054  mov edx, ecx
10004056  sub edx, esi
10004058  test byte ptr [eax + edx*4 + 1], 0x80
1000405d  jne 0x10004060
1000405f  inc edi
10004060  inc esi
10004061  cmp esi, ecx
10004063  jle 0x1000400a
10004065  dec edi
10004066  push edi
10004067  push 0
10004069  call 0x10001220
1000406e  add esp, 8
10004071  mov dword ptr [0x1001bbf0], 0
1000407b  pop edi
1000407c  pop esi
1000407d  pop ebp
1000407e  pop ebx
1000407f  ret 
