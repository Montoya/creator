1000e450  mov edx, dword ptr [0x1003c9cc]
1000e456  cmp edx, 0x1f
1000e459  jge 0x1000e47e
1000e45b  mov eax, edx
1000e45d  push edi
1000e45e  shl eax, 6
1000e461  push esi
1000e462  mov ecx, 0x10
1000e467  lea esi, [eax + 0x1003c9e0]
1000e46d  lea edi, [eax + 0x1003ca20]
1000e473  rep movsd dword ptr es:[edi], dword ptr [esi]
1000e475  inc edx
1000e476  pop esi
1000e477  mov dword ptr [0x1003c9cc], edx
1000e47d  pop edi
1000e47e  ret 
