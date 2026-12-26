10015cc0  mov eax, dword ptr [0x1003d1f0]
10015cc5  push ebx
10015cc6  push ebp
10015cc7  push esi
10015cc8  mov ecx, dword ptr [eax + 0x2dc]
10015cce  mov esi, dword ptr [eax + 0x2d4]
10015cd4  push edi
10015cd5  mov edx, dword ptr [ecx]
10015cd7  mov ecx, dword ptr [eax + 0x2e0]
10015cdd  mov ebx, dword ptr [esi]
10015cdf  mov ecx, dword ptr [ecx]
10015ce1  add ecx, ebx
10015ce3  sub ecx, edx
10015ce5  cmp ecx, 0x1388
10015ceb  jl 0x10015fff
10015cf1  mov ecx, dword ptr [esp + 0x24]
10015cf5  cmp ecx, 2
10015cf8  jne 0x10015db5
10015cfe  mov eax, dword ptr [0x1003b98c]
10015d03  mov esi, dword ptr [0x1003b988]
10015d09  mov ebx, eax
10015d0b  sub ebx, esi
10015d0d  test ebx, ebx
10015d0f  jle 0x10015d2a
10015d11  mov ecx, ebx
10015d13  mov edi, edx
10015d15  mov eax, ecx
10015d17  shr ecx, 2
10015d1a  rep movsd dword ptr es:[edi], dword ptr [esi]
10015d1c  mov ecx, eax
10015d1e  and ecx, 3
10015d21  add edx, ebx
10015d23  rep movsb byte ptr es:[edi], byte ptr [esi]
10015d25  mov eax, dword ptr [0x1003b98c]
10015d2a  cmp word ptr [eax], 0xffff
10015d2f  je 0x10015d64
10015d31  xor ecx, ecx
10015d33  mov esi, eax
10015d35  mov cx, word ptr [eax + 2]
10015d39  mov edi, edx
10015d3b  mov eax, ecx
10015d3d  shr ecx, 2
10015d40  rep movsd dword ptr es:[edi], dword ptr [esi]
10015d42  mov ecx, eax
10015d44  and ecx, 3
10015d47  rep movsb byte ptr es:[edi], byte ptr [esi]
10015d49  mov eax, dword ptr [0x1003b98c]
10015d4e  xor ecx, ecx
10015d50  mov cx, word ptr [eax + 2]
10015d54  add eax, ecx
10015d56  add edx, ecx
10015d58  mov dword ptr [0x1003b98c], eax
10015d5d  cmp word ptr [eax], 0xffff
10015d62  jne 0x10015d31
10015d64  mov ecx, dword ptr [esp + 0x1c]
10015d68  mov eax, dword ptr [ecx + 0xe]
10015d6b  test eax, eax
10015d6d  je 0x10015d7a
10015d6f  mov esi, dword ptr [0x1003b984]
10015d75  mov dword ptr [eax + 0xa], esi
10015d78  jmp 0x10015d8b
10015d7a  mov eax, dword ptr [esp + 0x28]
10015d7e  test eax, eax
10015d80  je 0x10015d8b
10015d82  mov esi, dword ptr [0x1003b984]
10015d88  mov dword ptr [eax + 0x12], esi
10015d8b  mov eax, dword ptr [ecx + 0xa]
10015d8e  test eax, eax
10015d90  je 0x10015d9b
10015d92  mov ecx, dword ptr [0x1003b984]
10015d98  mov dword ptr [eax + 0xe], ecx
10015d9b  mov byte ptr [edx], 0xff
10015d9e  inc edx
10015d9f  mov byte ptr [edx], 0xff
10015da2  mov eax, dword ptr [0x1003d1f0]
10015da7  inc edx
10015da8  mov ecx, dword ptr [eax + 0x2dc]
10015dae  mov dword ptr [ecx], edx
10015db0  pop edi
10015db1  pop esi
10015db2  pop ebp
10015db3  pop ebx
10015db4  ret 
10015db5  test ecx, ecx
10015db7  jne 0x10015e78
10015dbd  mov ebx, dword ptr [esp + 0x1c]
10015dc1  mov dword ptr [0x1003b984], edx
10015dc7  mov esi, ebx
10015dc9  mov edi, edx
10015dcb  mov cx, word ptr [ebx + 2]
10015dcf  mov eax, ecx
10015dd1  shr ecx, 2
10015dd4  rep movsd dword ptr es:[edi], dword ptr [esi]
10015dd6  mov ecx, eax
10015dd8  xor eax, eax
10015dda  and ecx, 3
10015ddd  rep movsb byte ptr es:[edi], byte ptr [esi]
10015ddf  mov ax, word ptr [ebx + 2]
10015de3  add edx, eax
10015de5  lea esi, [ebx + eax]
10015de8  mov dword ptr [0x1003b98c], esi
10015dee  mov ax, word ptr [esi]
10015df1  cmp ax, 0xffff
10015df5  je 0x10015e66
10015df7  cmp ax, 8
10015dfb  je 0x10015e34
10015dfd  xor ecx, ecx
10015dff  mov edi, edx
10015e01  mov cx, word ptr [esi + 2]
10015e05  mov eax, ecx
10015e07  shr ecx, 2
10015e0a  rep movsd dword ptr es:[edi], dword ptr [esi]
10015e0c  mov ecx, eax
10015e0e  xor eax, eax
10015e10  and ecx, 3
10015e13  rep movsb byte ptr es:[edi], byte ptr [esi]
10015e15  mov esi, dword ptr [0x1003b98c]
10015e1b  mov ax, word ptr [esi + 2]
10015e1f  add esi, eax
10015e21  add edx, eax
10015e23  mov dword ptr [0x1003b98c], esi
10015e29  mov ax, word ptr [esi]
10015e2c  cmp ax, 0xffff
10015e30  jne 0x10015df7
10015e32  jmp 0x10015e66
10015e34  mov eax, dword ptr [esi]
10015e36  mov ecx, edx
10015e38  mov dword ptr [ecx], eax
10015e3a  mov ax, word ptr [esi + 4]
10015e3e  mov word ptr [ecx + 4], ax
10015e42  mov eax, dword ptr [0x1003b98c]
10015e47  mov dword ptr [0x1003b990], edx
10015e4d  add edx, 6
10015e50  lea ecx, [eax + 6]
10015e53  mov dword ptr [0x1003b988], ecx
10015e59  xor ecx, ecx
10015e5b  mov cx, word ptr [eax + 2]
10015e5f  add eax, ecx
10015e61  mov dword ptr [0x1003b98c], eax
10015e66  mov eax, dword ptr [0x1003d1f0]
10015e6b  mov ecx, dword ptr [eax + 0x2dc]
10015e71  mov dword ptr [ecx], edx
10015e73  mov eax, dword ptr [0x1003d1f0]
10015e78  mov edx, dword ptr [eax + 0x2dc]
10015e7e  mov esi, dword ptr [0x1003b988]
10015e84  mov ebx, dword ptr [edx]
10015e86  mov edx, dword ptr [esp + 0x20]
10015e8a  cmp edx, esi
10015e8c  jb 0x10015ec4
10015e8e  xor eax, eax
10015e90  mov edi, ebx
10015e92  mov ax, word ptr [esi + 4]
10015e96  lea eax, [eax + eax*4]
10015e99  lea eax, [eax*4 + 6]
10015ea0  mov ecx, eax
10015ea2  add ebx, eax
10015ea4  mov ebp, ecx
10015ea6  shr ecx, 2
10015ea9  rep movsd dword ptr es:[edi], dword ptr [esi]
10015eab  mov ecx, ebp
10015ead  and ecx, 3
10015eb0  rep movsb byte ptr es:[edi], byte ptr [esi]
10015eb2  mov esi, dword ptr [0x1003b988]
10015eb8  add esi, eax
10015eba  cmp edx, esi
10015ebc  mov dword ptr [0x1003b988], esi
10015ec2  jae 0x10015e8e
10015ec4  mov eax, dword ptr [esp + 0x14]
10015ec8  lea ecx, [eax + eax*4]
10015ecb  lea esi, [ecx*4 + 6]
10015ed2  mov ecx, dword ptr [0x1003b990]
10015ed8  mov dword ptr [esp + 0x24], esi
10015edc  inc word ptr [ecx + 4]
10015ee0  mov ecx, dword ptr [0x1003b990]
10015ee6  add word ptr [ecx + 2], si
10015eea  mov cx, word ptr [edx]
10015eed  mov word ptr [ebx], cx
10015ef0  mov dl, byte ptr [edx + 2]
10015ef3  and dl, 0x7f
10015ef6  mov byte ptr [ebx + 3], 0xe2
10015efa  mov byte ptr [ebx + 2], dl
10015efd  mov word ptr [ebx + 4], ax
10015f01  mov ecx, dword ptr [0x1003d1f0]
10015f07  test eax, eax
10015f09  mov edx, dword ptr [ecx + 0x194]
10015f0f  movsx ecx, word ptr [edx + 0x34]
10015f13  mov dword ptr [esp + 0x1c], ecx
10015f17  fild dword ptr [esp + 0x1c]
10015f1b  fmul dword ptr [0x1001a1d0]
10015f21  fstp dword ptr [esp + 0x1c]
10015f25  jle 0x10015fef
10015f2b  mov edx, dword ptr [esp + 0x18]
10015f2f  lea esi, [ebx + 0xa]
10015f32  mov ebp, eax
10015f34  lea edi, [edx + 8]
10015f37  fld dword ptr [edi]
10015f39  fcomp dword ptr [0x1001a1cc]
10015f3f  fnstsw ax
10015f41  test ah, 0x41
10015f44  jne 0x10015f67
10015f46  fld dword ptr [edi - 8]
10015f49  fmul dword ptr [0x1003ba10]
10015f4f  fdiv dword ptr [edi]
10015f51  fadd dword ptr [0x1003ba28]
10015f57  fsub dword ptr [0x1001a1d4]
10015f5d  call 0x10019e30
10015f62  movsx eax, ax
10015f65  jmp 0x10015f78
10015f67  mov eax, dword ptr [0x1003d1f0]
10015f6c  mov ecx, dword ptr [eax + 0x194]
10015f72  xor eax, eax
10015f74  mov ax, word ptr [ecx + 4]
10015f78  mov word ptr [esi - 4], ax
10015f7c  fld dword ptr [edi]
10015f7e  fcomp dword ptr [0x1001a1cc]
10015f84  fnstsw ax
10015f86  test ah, 0x41
10015f89  jne 0x10015fb0
10015f8b  fld dword ptr [edi - 4]
10015f8e  fmul dword ptr [0x1003ba14]
10015f94  fld dword ptr [0x1003ba30]
10015f9a  fsub dword ptr [0x1001a1d4]
10015fa0  fxch st(1)
10015fa2  fdiv dword ptr [edi]
10015fa4  fsubp st(1)
10015fa6  call 0x10019e30
10015fab  movsx eax, ax
10015fae  jmp 0x10015fc2
10015fb0  mov edx, dword ptr [0x1003d1f0]
10015fb6  xor eax, eax
10015fb8  mov ecx, dword ptr [edx + 0x194]
10015fbe  mov ax, word ptr [ecx + 6]
10015fc2  mov word ptr [esi - 2], ax
10015fc6  xor eax, eax
10015fc8  fld dword ptr [edi]
10015fca  fdiv dword ptr [esp + 0x1c]
10015fce  add edi, 0xc
10015fd1  add esi, 0x14
10015fd4  dec ebp
10015fd5  fstp dword ptr [esi - 0x14]
10015fd8  mov dword ptr [esi - 0xc], eax
10015fdb  mov dword ptr [esi - 0x10], eax
10015fde  mov dword ptr [esi - 8], 0x80000000
10015fe5  jne 0x10015f37
10015feb  mov esi, dword ptr [esp + 0x24]
10015fef  mov edx, dword ptr [0x1003d1f0]
10015ff5  add esi, ebx
10015ff7  mov eax, dword ptr [edx + 0x2dc]
10015ffd  mov dword ptr [eax], esi
10015fff  pop edi
10016000  pop esi
10016001  pop ebp
10016002  pop ebx
10016003  ret 
