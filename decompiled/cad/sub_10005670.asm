10005670  mov edx, dword ptr [0x1001bc5c]
10005676  push edi
10005677  mov edi, dword ptr [0x1001bc58]
1000567d  mov ecx, 0x7fbc
10005682  xor eax, eax
10005684  rep stosd dword ptr es:[edi], eax
10005686  mov ecx, dword ptr [0x1001bc6c]
1000568c  test ecx, ecx
1000568e  jle 0x100056b1
10005690  push esi
10005691  mov esi, dword ptr [0x1001bc58]
10005697  xor ecx, ecx
10005699  mov cx, word ptr [edx]
1000569c  mov dword ptr [esi + ecx*4], edx
1000569f  mov ecx, dword ptr [0x1001bc6c]
100056a5  add edx, 0x98
100056ab  inc eax
100056ac  cmp eax, ecx
100056ae  jl 0x10005691
100056b0  pop esi
100056b1  pop edi
100056b2  ret 
