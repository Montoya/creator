10017a50  push ecx
10017a51  mov eax, dword ptr [0x1003d1f0]
10017a56  push ebx
10017a57  push esi
10017a58  xor edx, edx
10017a5a  mov ecx, dword ptr [eax + 0x194]
10017a60  xor esi, esi
10017a62  push edi
10017a63  mov dx, word ptr [ecx + 8]
10017a67  mov si, word ptr [ecx + 0xa]
10017a6b  lea ecx, [edx + esi + 1]
10017a6f  xor edx, edx
10017a71  mov dword ptr [esp + 0xc], ecx
10017a75  xor esi, esi
10017a77  fild dword ptr [esp + 0xc]
10017a7b  fmul dword ptr [0x1001a1d8]
10017a81  fstp dword ptr [0x1003ba28]
10017a87  mov ecx, dword ptr [eax + 0x194]
10017a8d  mov dx, word ptr [ecx + 0xc]
10017a91  mov si, word ptr [ecx + 0xe]
10017a95  lea ecx, [edx + esi + 1]
10017a99  xor edx, edx
10017a9b  mov dword ptr [esp + 0xc], ecx
10017a9f  xor esi, esi
10017aa1  fild dword ptr [esp + 0xc]
10017aa5  fmul dword ptr [0x1001a1d8]
10017aab  fstp dword ptr [0x1003ba30]
10017ab1  mov ecx, dword ptr [eax + 0x194]
10017ab7  mov dx, word ptr [ecx + 8]
10017abb  mov si, word ptr [ecx + 0xa]
10017abf  sub esi, edx
10017ac1  xor ecx, ecx
10017ac3  inc esi
10017ac4  xor edx, edx
10017ac6  mov dword ptr [esp + 0xc], esi
10017aca  fild dword ptr [esp + 0xc]
10017ace  fmul dword ptr [0x1001a1d8]
10017ad4  fstp dword ptr [0x1003ba10]
10017ada  mov eax, dword ptr [eax + 0x194]
10017ae0  mov cx, word ptr [eax + 0xc]
10017ae4  mov dx, word ptr [eax + 0xe]
10017ae8  sub edx, ecx
10017aea  mov eax, dword ptr [0x1003b9e0]
10017aef  inc edx
10017af0  mov dword ptr [esp + 0xc], edx
10017af4  fild dword ptr [esp + 0xc]
10017af8  test eax, eax
10017afa  fmul dword ptr [0x1001a1d8]
10017b00  fstp dword ptr [0x1003ba14]
10017b06  je 0x10017be8
10017b0c  test byte ptr [0x1003b9e4], 6
10017b13  je 0x10017be8
10017b19  mov eax, dword ptr [0x1001bc6c]
10017b1e  mov esi, dword ptr [0x1001bc5c]
10017b24  xor edi, edi
10017b26  test eax, eax
10017b28  jle 0x10017b4d
10017b2a  mov bl, 1
10017b2c  test byte ptr [esi + 0x84], bl
10017b32  je 0x10017b3d
10017b34  push esi
10017b35  call 0x10009170
10017b3a  add esp, 4
10017b3d  mov eax, dword ptr [0x1001bc6c]
10017b42  add esi, 0x98
10017b48  inc edi
10017b49  cmp edi, eax
10017b4b  jl 0x10017b2c
10017b4d  mov eax, dword ptr [0x1003b9dc]
10017b52  xor esi, esi
10017b54  test eax, eax
10017b56  jle 0x10017b82
10017b58  mov edi, 0x80000000
10017b5d  mov eax, dword ptr [0x1003b9d4]
10017b62  push 0
10017b64  mov cx, word ptr [eax + esi*2]
10017b68  push ecx
10017b69  call 0x10001370
10017b6e  add esp, 8
10017b71  test eax, eax
10017b73  je 0x10017b78
10017b75  or dword ptr [eax + 0x3e], edi
10017b78  mov eax, dword ptr [0x1003b9dc]
10017b7d  inc esi
10017b7e  cmp esi, eax
10017b80  jl 0x10017b5d
10017b82  push 0x1003ba24
10017b87  push 0x1003ba20
10017b8c  push 0x1003ba1c
10017b91  mov dword ptr [0x1003b9e8], 0
10017b9b  mov dword ptr [0x1003c9cc], 0
10017ba5  call 0x1000e6b0
10017baa  mov edx, dword ptr [0x1003d1f0]
10017bb0  add esp, 0xc
10017bb3  mov eax, dword ptr [edx + 0x1c8]
10017bb9  mov esi, dword ptr [eax]
10017bbb  mov eax, dword ptr [esi + 0x108]
10017bc1  add esi, 0x100
10017bc7  test eax, eax
10017bc9  je 0x10017bd6
10017bcb  add eax, esi
10017bcd  push eax
10017bce  call 0x10017bf0
10017bd3  add esp, 4
10017bd6  mov eax, dword ptr [esi + 0xc]
10017bd9  test eax, eax
10017bdb  je 0x10017be8
10017bdd  add eax, esi
10017bdf  push eax
10017be0  call 0x10017bf0
10017be5  add esp, 4
10017be8  pop edi
10017be9  pop esi
10017bea  pop ebx
10017beb  pop ecx
10017bec  ret 
