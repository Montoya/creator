10013b60  mov eax, dword ptr [esp + 4]
10013b64  mov ecx, dword ptr [esp + 8]
10013b68  sub esp, 0x10
10013b6b  lea edx, [esp]
10013b6f  push ebx
10013b70  push ebp
10013b71  push esi
10013b72  push edi
10013b73  xor ebx, ebx
10013b75  push edx
10013b76  mov dword ptr [eax], ebx
10013b78  push 1
10013b7a  mov dword ptr [ecx], ebx
10013b7c  call 0x10013ad0
10013b81  mov eax, dword ptr [esp + 0x18]
10013b85  add esp, 8
10013b88  cmp eax, ebx
10013b8a  jne 0x10013b96
10013b8c  xor eax, eax
10013b8e  pop edi
10013b8f  pop esi
10013b90  pop ebp
10013b91  pop ebx
10013b92  add esp, 0x10
10013b95  ret 
10013b96  mov eax, dword ptr [0x1003d1f0]
10013b9b  xor ecx, ecx
10013b9d  xor esi, esi
10013b9f  xor edx, edx
10013ba1  mov eax, dword ptr [eax + 0x194]
10013ba7  xor edi, edi
10013ba9  mov cx, word ptr [eax + 8]
10013bad  mov si, word ptr [eax + 0xa]
10013bb1  mov dx, word ptr [eax + 0xc]
10013bb5  mov di, word ptr [eax + 0xe]
10013bb9  sub esi, ecx
10013bbb  sub edi, edx
10013bbd  inc esi
10013bbe  inc edi
10013bbf  mov dword ptr [esp + 0x18], ecx
10013bc3  mov dword ptr [esp + 0x14], edx
10013bc7  lea eax, [esi + 3]
10013bca  and al, 0xfc
10013bcc  imul eax, edi
10013bcf  mov dword ptr [esp + 0x1c], eax
10013bd3  add eax, 0x428
10013bd8  push eax
10013bd9  call dword ptr [0x1001a088]
10013bdf  mov ebp, eax
10013be1  add esp, 4
10013be4  cmp ebp, ebx
10013be6  jne 0x10013c00
10013be8  lea ecx, [esp + 0x10]
10013bec  push ecx
10013bed  push ebx
10013bee  call 0x10013ad0
10013bf3  add esp, 8
10013bf6  xor eax, eax
10013bf8  pop edi
10013bf9  pop esi
10013bfa  pop ebp
10013bfb  pop ebx
10013bfc  add esp, 0x10
10013bff  ret 
10013c00  mov edx, dword ptr [0x1003d1f0]
10013c06  mov eax, dword ptr [edx + 0x290]
10013c0c  mov edx, edi
10013c0e  neg edx
10013c10  mov ecx, dword ptr [eax]
10013c12  mov eax, edi
10013c14  imul eax, esi
10013c17  mov dword ptr [ebp + 8], edx
10013c1a  mov dword ptr [ebp + 0x14], eax
10013c1d  mov dword ptr [ebp], 0x28
10013c24  mov dword ptr [ebp + 4], esi
10013c27  mov word ptr [ebp + 0xc], 1
10013c2d  mov word ptr [ebp + 0xe], 8
10013c33  mov dword ptr [ebp + 0x10], ebx
10013c36  mov dword ptr [ebp + 0x18], ebx
10013c39  mov dword ptr [ebp + 0x1c], ebx
10013c3c  mov dword ptr [ebp + 0x20], ebx
10013c3f  mov dword ptr [ebp + 0x24], ebx
10013c42  lea eax, [ebp + 0x29]
10013c45  mov edx, 0x100
10013c4a  mov bl, byte ptr [ecx]
10013c4c  add ecx, 3
10013c4f  mov byte ptr [eax + 1], bl
10013c52  mov bl, byte ptr [ecx - 2]
10013c55  mov byte ptr [eax], bl
10013c57  mov bl, byte ptr [ecx - 1]
10013c5a  mov byte ptr [eax - 1], bl
10013c5d  mov byte ptr [eax + 2], 0
10013c61  add eax, 4
10013c64  dec edx
10013c65  jne 0x10013c4a
10013c67  mov ecx, dword ptr [esp + 0x10]
10013c6b  push ecx
10013c6c  call dword ptr [0x1001a038]
10013c72  mov edx, dword ptr [esp + 0x28]
10013c76  push 0
10013c78  push 0
10013c7a  push edx
10013c7b  push 0
10013c7d  push ebp
10013c7e  push 0
10013c80  mov ebx, eax
10013c82  call dword ptr [0x1001a024]
10013c88  mov ecx, dword ptr [esp + 0x24]
10013c8c  push eax
10013c8d  push ebx
10013c8e  mov dword ptr [ecx], eax
10013c90  call dword ptr [0x1001a028]
10013c96  mov edx, dword ptr [esp + 0x14]
10013c9a  mov ecx, dword ptr [esp + 0x10]
10013c9e  mov dword ptr [esp + 0x24], eax
10013ca2  mov eax, dword ptr [esp + 0x18]
10013ca6  push 0xcc0020
10013cab  push edx
10013cac  push eax
10013cad  push ecx
10013cae  push edi
10013caf  push esi
10013cb0  push 0
10013cb2  push 0
10013cb4  push ebx
10013cb5  call dword ptr [0x1001a044]
10013cbb  mov ecx, dword ptr [esp + 0x1c]
10013cbf  mov edx, dword ptr [esp + 0x28]
10013cc3  mov eax, ecx
10013cc5  lea edi, [ebp + 0x428]
10013ccb  mov esi, dword ptr [edx]
10013ccd  shr ecx, 2
10013cd0  rep movsd dword ptr es:[edi], dword ptr [esi]
10013cd2  mov ecx, eax
10013cd4  and ecx, 3
10013cd7  rep movsb byte ptr es:[edi], byte ptr [esi]
10013cd9  lea ecx, [esp + 0x10]
10013cdd  push ecx
10013cde  push 0
10013ce0  call 0x10013ad0
10013ce5  mov edx, dword ptr [esp + 0x2c]
10013ce9  add esp, 8
10013cec  push edx
10013ced  push ebx
10013cee  call dword ptr [0x1001a028]
10013cf4  push ebx
10013cf5  call dword ptr [0x1001a040]
10013cfb  pop edi
10013cfc  mov eax, ebp
10013cfe  pop esi
10013cff  pop ebp
10013d00  pop ebx
10013d01  add esp, 0x10
10013d04  ret 
