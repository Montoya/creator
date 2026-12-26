1000bf20  mov ecx, dword ptr [esp + 8]
1000bf24  xor eax, eax
1000bf26  push ebx
1000bf27  mov al, byte ptr [ecx + 6]
1000bf2a  shr eax, 3
1000bf2d  sub eax, 2
1000bf30  cmp eax, 0xf
1000bf33  jge 0x1000bfda
1000bf39  mov ebx, dword ptr [esp + 8]
1000bf3d  mov eax, dword ptr [ebx + 8]
1000bf40  test eax, eax
1000bf42  je 0x1000bfda
1000bf48  push edi
1000bf49  push esi
1000bf4a  push ebp
1000bf4b  mov ebp, dword ptr [esp + 0x1c]
1000bf4f  mov dx, word ptr [ebx + eax + 6]
1000bf54  add ebx, eax
1000bf56  push 0x20
1000bf58  push edx
1000bf59  call 0x10001370
1000bf5e  add esp, 8
1000bf61  test eax, eax
1000bf63  je 0x1000bfcc
1000bf65  xor edi, edi
1000bf67  lea esi, [eax + 8]
1000bf6a  cmp word ptr [eax + 4], di
1000bf6e  jbe 0x1000bfcc
1000bf70  mov cx, word ptr [esi + 4]
1000bf74  mov edx, ecx
1000bf76  and edx, 0xfff
1000bf7c  cmp edx, 0x79
1000bf7f  jg 0x1000bfb7
1000bf81  cmp edx, 0x15
1000bf84  jl 0x1000bf8b
1000bf86  cmp edx, 0x3d
1000bf89  jl 0x1000bfb7
1000bf8b  test ebp, ebp
1000bf8d  jne 0x1000bfab
1000bf8f  mov edx, ecx
1000bf91  and edx, 0xf000
1000bf97  cmp edx, 0x6000
1000bf9d  jne 0x1000bfa7
1000bf9f  and ecx, 0xfff
1000bfa5  jmp 0x1000bfb3
1000bfa7  test ebp, ebp
1000bfa9  je 0x1000bfb7
1000bfab  test ch, 0xf0
1000bfae  jne 0x1000bfb7
1000bfb0  or ch, 0x60
1000bfb3  mov word ptr [esi + 4], cx
1000bfb7  xor ecx, ecx
1000bfb9  xor edx, edx
1000bfbb  mov cx, word ptr [esi + 2]
1000bfbf  mov dx, word ptr [eax + 4]
1000bfc3  inc edi
1000bfc4  cmp edi, edx
1000bfc6  lea esi, [esi + ecx*8 + 0x14]
1000bfca  jl 0x1000bf70
1000bfcc  mov eax, dword ptr [ebx + 0xc]
1000bfcf  test eax, eax
1000bfd1  jne 0x1000bf4f
1000bfd7  pop ebp
1000bfd8  pop esi
1000bfd9  pop edi
1000bfda  pop ebx
1000bfdb  ret 
