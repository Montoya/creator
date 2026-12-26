1000e920  push ecx
1000e921  mov eax, dword ptr [esp + 0xc]
1000e925  push ebx
1000e926  push ebp
1000e927  push esi
1000e928  push edi
1000e929  xor edi, edi
1000e92b  cmp eax, edi
1000e92d  je 0x1000ed50
1000e933  mov eax, dword ptr [esp + 0x20]
1000e937  cmp ax, di
1000e93a  je 0x1000ed50
1000e940  movsx esi, word ptr [esp + 0x28]
1000e945  mov edx, dword ptr [0x1003d1f0]
1000e94b  mov dword ptr [esp + 0x10], esi
1000e94f  lea ebp, [esi*4]
1000e956  movsx ebx, ax
1000e959  mov eax, dword ptr [ebp + 0x1001bd20]
1000e95f  lea ecx, [eax + ebx + 0x3e8]
1000e966  mov eax, dword ptr [edx + 0x2e0]
1000e96c  cmp ecx, dword ptr [eax]
1000e96e  jle 0x1000e9b7
1000e970  mov ecx, dword ptr [edx + 0x2dc]
1000e976  lea eax, [ecx + ebp]
1000e979  mov ecx, dword ptr [ecx + ebp]
1000e97c  add ecx, 2
1000e97f  mov dword ptr [eax], ecx
1000e981  mov edx, dword ptr [0x1003d1f0]
1000e987  mov eax, dword ptr [edx + 0x2d8]
1000e98d  mov ecx, dword ptr [eax + ebp]
1000e990  push ecx
1000e991  call 0x10001200
1000e996  mov edx, dword ptr [0x1003d1f0]
1000e99c  add esp, 4
1000e99f  mov dword ptr [ebp + 0x1001bcf0], edi
1000e9a5  mov dword ptr [ebp + 0x1001bd00], edi
1000e9ab  mov dword ptr [ebp + 0x1001bd10], edi
1000e9b1  mov dword ptr [ebp + 0x1001bd20], edi
1000e9b7  cmp dword ptr [ebp + 0x1001bcf0], edi
1000e9bd  jne 0x1000ea52
1000e9c3  mov edx, dword ptr [edx + 0x2d8]
1000e9c9  mov eax, dword ptr [edx + ebp]
1000e9cc  mov dword ptr [ebp + 0x1001bcf0], eax
1000e9d2  mov word ptr [eax], di
1000e9d5  mov eax, dword ptr [ebp + 0x1001bcf0]
1000e9db  mov word ptr [eax + 0x16], di
1000e9df  mov ecx, dword ptr [ebp + 0x1001bcf0]
1000e9e5  mov eax, 0x18
1000e9ea  mov word ptr [ecx + 4], di
1000e9ee  mov edx, dword ptr [ebp + 0x1001bcf0]
1000e9f4  mov word ptr [ebp + 0x1001bd20], ax
1000e9fb  mov word ptr [edx + 2], ax
1000e9ff  mov ecx, dword ptr [ebp + 0x1001bcf0]
1000ea05  mov dword ptr [ecx + 0xa], edi
1000ea08  mov edx, dword ptr [ebp + 0x1001bcf0]
1000ea0e  mov dword ptr [edx + 0x12], edi
1000ea11  mov ecx, dword ptr [ebp + 0x1001bcf0]
1000ea17  mov dword ptr [ecx + 6], edi
1000ea1a  mov edx, dword ptr [ebp + 0x1001bcf0]
1000ea20  add edx, eax
1000ea22  mov eax, dword ptr [0x1003d1f0]
1000ea27  mov ecx, dword ptr [eax + 0x2dc]
1000ea2d  mov dword ptr [ecx + ebp], edx
1000ea30  mov edx, dword ptr [0x1003d1f0]
1000ea36  mov eax, dword ptr [edx + 0x2dc]
1000ea3c  mov ecx, dword ptr [eax + ebp]
1000ea3f  mov word ptr [ecx], 0xffff
1000ea44  mov edx, dword ptr [0x1003d1f0]
1000ea4a  mov word ptr [esi*2 + 0x1001b970], di
1000ea52  mov ax, word ptr [esp + 0x18]
1000ea57  movsx ecx, ax
1000ea5a  dec ecx
1000ea5b  cmp ecx, 7
1000ea5e  ja 0x1000ed3a
1000ea64  jmp dword ptr [ecx*4 + 0x1000edc4]
1000ed3a  mov word ptr [esi*2 + 0x1001b970], ax
1000ed42  mov edx, dword ptr [edx + 0x2dc]
1000ed48  mov eax, dword ptr [edx + ebp]
1000ed4b  mov word ptr [eax], 0xffff
1000ed50  mov al, byte ptr [esp + 0x24]
1000ed54  test al, al
1000ed56  je 0x1000edbb
1000ed58  movsx esi, word ptr [esp + 0x28]
1000ed5d  shl esi, 2
1000ed60  cmp dword ptr [esi + 0x1001bcf0], edi
1000ed66  je 0x1000edbb
1000ed68  mov edx, dword ptr [0x1003d1f0]
1000ed6e  mov ecx, dword ptr [edx + 0x2dc]
1000ed74  mov edx, dword ptr [edx + 0x2d8]
1000ed7a  mov ebx, dword ptr [edx + esi]
1000ed7d  lea eax, [ecx + esi]
1000ed80  mov ecx, dword ptr [ecx + esi]
1000ed83  cmp ecx, ebx
1000ed85  je 0x1000edbb
1000ed87  add ecx, 2
1000ed8a  mov dword ptr [eax], ecx
1000ed8c  mov eax, dword ptr [0x1003d1f0]
1000ed91  mov ecx, dword ptr [eax + 0x2d8]
1000ed97  mov edx, dword ptr [ecx + esi]
1000ed9a  push edx
1000ed9b  call 0x10001200
1000eda0  add esp, 4
1000eda3  mov dword ptr [esi + 0x1001bcf0], edi
1000eda9  mov dword ptr [esi + 0x1001bd00], edi
1000edaf  mov dword ptr [esi + 0x1001bd10], edi
1000edb5  mov dword ptr [esi + 0x1001bd20], edi
1000edbb  pop edi
1000edbc  pop esi
1000edbd  pop ebp
1000edbe  pop ebx
1000edbf  pop ecx
1000edc0  ret 
