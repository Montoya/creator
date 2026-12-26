10003610  push ebx
10003611  push esi
10003612  push edi
10003613  push 1
10003615  mov dword ptr [0x1001bbf0], 1
1000361f  call 0x10001240
10003624  add esp, 4
10003627  mov word ptr [0x1001bca0], ax
1000362d  push 1
1000362f  call 0x10001240
10003634  add esp, 4
10003637  xor ebx, ebx
10003639  mov word ptr [0x1001bc9c], ax
1000363f  push ebx
10003640  call 0x10001240
10003645  add esp, 4
10003648  mov dword ptr [0x1001b6dc], eax
1000364d  push ebx
1000364e  call 0x10001240
10003653  add esp, 4
10003656  mov dword ptr [0x1001b6d4], eax
1000365b  push ebx
1000365c  call 0x10001240
10003661  mov dword ptr [0x1001b6d0], eax
10003666  add eax, eax
10003668  mov dword ptr [0x1001b6d8], eax
1000366d  add esp, 4
10003670  fild dword ptr [0x1001b6d8]
10003676  mov dword ptr [0x1001bc8c], ebx
1000367c  mov dword ptr [0x1003b998], ebx
10003682  mov dword ptr [0x1003b9b0], ebx
10003688  mov word ptr [0x1001bce8], bx
1000368f  fstp dword ptr [0x1001b6e0]
10003695  fild dword ptr [0x1001b6dc]
1000369b  mov word ptr [0x1001bce4], bx
100036a2  mov dword ptr [0x1001bc88], ebx
100036a8  fstp dword ptr [0x1001b6e4]
100036ae  call 0x10004570
100036b3  call 0x10004a00
100036b8  mov eax, dword ptr [0x1001bc6c]
100036bd  mov esi, dword ptr [0x1001bc5c]
100036c3  xor edi, edi
100036c5  cmp eax, ebx
100036c7  jl 0x100036f4
100036c9  push ebp
100036ca  mov ebp, 0x7fffffff
100036cf  mov cx, word ptr [esi]
100036d2  push ebx
100036d3  push ecx
100036d4  call 0x10001370
100036d9  add esp, 8
100036dc  cmp eax, ebx
100036de  je 0x100036e3
100036e0  and dword ptr [eax + 0x3e], ebp
100036e3  mov eax, dword ptr [0x1001bc6c]
100036e8  add esi, 0x98
100036ee  inc edi
100036ef  cmp edi, eax
100036f1  jle 0x100036cf
100036f3  pop ebp
100036f4  push 2
100036f6  mov dword ptr [0x1001bc78], ebx
100036fc  call 0x100193a0
10003701  add esp, 4
10003704  push ebx
10003705  push ebx
10003706  call 0x10001220
1000370b  add esp, 8
1000370e  mov dword ptr [0x1001bbf0], ebx
10003714  pop edi
10003715  pop esi
10003716  pop ebx
10003717  ret 
