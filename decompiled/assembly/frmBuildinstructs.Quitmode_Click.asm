00558930  push ebp 
00558931  mov ebp, esp 
00558933  sub esp, 0xc 
00558936  push 0x402376 
0055893b  mov eax, dword ptr fs:[0] 
00558941  push eax 
00558942  mov dword ptr fs:[0], esp 
00558949  sub esp, 0x4c 
0055894c  mov eax, dword ptr [ebp + 8] 
0055894f  push ebx 
00558950  push esi 
00558951  push edi 
00558952  mov ecx, eax 
00558954  and eax, 0xfffffffe 
00558957  mov edx, dword ptr [eax] 
00558959  mov edi, 1 
0055895e  mov dword ptr [ebp - 0xc], esp 
00558961  and ecx, edi 
00558963  mov dword ptr [ebp - 8], 0x4010d0 
0055896a  push eax 
0055896b  mov dword ptr [ebp - 4], ecx 
0055896e  mov dword ptr [ebp + 8], eax 
00558971  call dword ptr [edx + 4] 
00558974  xor ebx, ebx 
00558976  push 0x5e017c 
0055897b  lea eax, [ebp - 0x3c] 
0055897e  mov dword ptr [ebp - 0x3c], ebx 
00558981  push eax 
00558982  mov dword ptr [ebp - 0x18], ebx 
00558985  mov dword ptr [ebp - 0x1c], ebx 
00558988  mov dword ptr [ebp - 0x2c], ebx 
0055898b  mov dword ptr [ebp - 0x4c], ebx 
0055898e  mov dword ptr [ebp - 0x50], ebx 
00558991  mov dword ptr [ebp - 0x34], edi 
00558994  mov dword ptr [ebp - 0x3c], 0x8002 
0055899b  call dword ptr [0x5ea3c0] __vbaVarTstEq
005589a1  test ax, ax 
005589a4  je 0x5589cb 
005589a6  mov edx, 0x40d1b4 
005589ab  lea ecx, [ebp - 0x18] 
005589ae  call dword ptr [0x5ea474] __vbaStrCopy
005589b4  lea ecx, [ebp - 0x18] 
005589b7  push ecx 
005589b8  call 0x5b0550 
005589bd  lea ecx, [ebp - 0x18] 
005589c0  call dword ptr [0x5ea510] __vbaFreeStr
005589c6  jmp 0x558c61 
005589cb  cmp dword ptr [0x5e0574], ebx 
005589d1  jne 0x5589e3 
005589d3  push 0x5e0574 
005589d8  push 0x402f1c 
005589dd  call dword ptr [0x5ea460] __vbaNew2
005589e3  mov esi, dword ptr [0x5e0574] 
005589e9  mov edx, 0x5e0428 
005589ee  lea ecx, [ebp - 0x2c] 
005589f1  call dword ptr [0x5ea4d0] __vbaVarCopy
005589f7  mov edx, dword ptr [esi] 
005589f9  lea eax, [ebp - 0x2c] 
005589fc  push eax 
005589fd  push esi 
005589fe  call dword ptr [edx + 0x6fc] 
00558a04  cmp eax, ebx 
00558a06  jge 0x558a1a 
00558a08  push 0x6fc 
00558a0d  push 0x40cbb8 
00558a12  push esi 
00558a13  push eax 
00558a14  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558a1a  lea ecx, [ebp - 0x2c] 
00558a1d  call dword ptr [0x5ea2d8] __vbaFreeVar
00558a23  mov eax, dword ptr [0x5e0588] 
00558a28  cmp eax, ebx 
00558a2a  mov dword ptr [ebp - 0x34], edi 
00558a2d  mov edi, 2 
00558a32  mov dword ptr [ebp - 0x3c], edi 
00558a35  mov esi, 0x64 
00558a3a  jne 0x558a51 
00558a3c  push 0x5e0588 
00558a41  push 0x4090f8 
00558a46  call dword ptr [0x5ea460] __vbaNew2
00558a4c  mov eax, dword ptr [0x5e0588] 
00558a51  mov edx, dword ptr [ebp - 0x3c] 
00558a54  sub esp, 0x10 
00558a57  mov ecx, esp 
00558a59  mov dword ptr [ecx], edx 
00558a5b  mov edx, dword ptr [ebp - 0x38] 
00558a5e  mov dword ptr [ecx + 4], edx 
00558a61  mov edx, dword ptr [ebp - 0x34] 
00558a64  mov dword ptr [ecx + 8], edx 
00558a67  mov edx, dword ptr [ebp - 0x30] 
00558a6a  mov dword ptr [ecx + 0xc], edx 
00558a6d  mov edx, dword ptr [ebp - 0x48] 
00558a70  sub esp, 0x10 
00558a73  mov ecx, esp 
00558a75  mov dword ptr [ecx], edi 
00558a77  mov dword ptr [ecx + 4], edx 
00558a7a  mov edx, dword ptr [ebp - 0x40] 
00558a7d  push edi 
00558a7e  mov dword ptr [ecx + 8], esi 
00558a81  push 5 
00558a83  mov dword ptr [ecx + 0xc], edx 
00558a86  mov ecx, dword ptr [eax] 
00558a88  push eax 
00558a89  call dword ptr [ecx + 0x34c] 
00558a8f  mov edi, dword ptr [0x5ea358] 
00558a95  push eax 
00558a96  lea edx, [ebp - 0x1c] 
00558a99  push edx 
00558a9a  call edi 
00558a9c  push eax 
00558a9d  call dword ptr [0x5ea2e4] __vbaLateIdCall
00558aa3  mov ebx, dword ptr [0x5ea514] 
00558aa9  add esp, 0x2c 
00558aac  lea ecx, [ebp - 0x1c] 
00558aaf  call ebx 
00558ab1  mov eax, dword ptr [0x5e0600] 
00558ab6  test eax, eax 
00558ab8  jne 0x558aca 
00558aba  push 0x5e0600 
00558abf  push 0x40a204 
00558ac4  call dword ptr [0x5ea460] __vbaNew2
00558aca  mov esi, dword ptr [0x5e0600] 
00558ad0  mov eax, dword ptr [esi] 
00558ad2  push -1 
00558ad4  push esi 
00558ad5  call dword ptr [eax + 0x94] 
00558adb  test eax, eax 
00558add  jge 0x558af1 
00558adf  push 0x94 
00558ae4  push 0x40dafc 
00558ae9  push esi 
00558aea  push eax 
00558aeb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558af1  mov eax, dword ptr [0x5e0600] 
00558af6  test eax, eax 
00558af8  jne 0x558b0f 
00558afa  push 0x5e0600 
00558aff  push 0x40a204 
00558b04  call dword ptr [0x5ea460] __vbaNew2
00558b0a  mov eax, dword ptr [0x5e0600] 
00558b0f  mov ecx, dword ptr [eax] 
00558b11  push eax 
00558b12  call dword ptr [ecx + 0x330] 
00558b18  push eax 
00558b19  lea edx, [ebp - 0x1c] 
00558b1c  push edx 
00558b1d  call edi 
00558b1f  mov esi, eax 
00558b21  mov eax, dword ptr [esi] 
00558b23  push -1 
00558b25  push esi 
00558b26  call dword ptr [eax + 0x84] 
00558b2c  test eax, eax 
00558b2e  jge 0x558b42 
00558b30  push 0x84 
00558b35  push 0x40c980 
00558b3a  push esi 
00558b3b  push eax 
00558b3c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558b42  lea ecx, [ebp - 0x1c] 
00558b45  call ebx 
00558b47  mov eax, dword ptr [0x5e05b0] 
00558b4c  test eax, eax 
00558b4e  mov word ptr [0x5e019c], 0 
00558b57  jne 0x558b69 
00558b59  push 0x5e05b0 
00558b5e  push 0x40802c 
00558b63  call dword ptr [0x5ea460] __vbaNew2
00558b69  mov esi, dword ptr [0x5e05b0] 
00558b6f  sub esp, 0x10 
00558b72  mov ebx, esp 
00558b74  mov ecx, 0xa 
00558b79  mov dword ptr [ebx], ecx 
00558b7b  mov dword ptr [ebp - 0x3c], ecx 
00558b7e  mov ecx, dword ptr [ebp - 0x48] 
00558b81  mov dword ptr [ebx + 4], ecx 
00558b84  mov eax, 0x80020004 
00558b89  mov dword ptr [ebx + 8], eax 
00558b8c  mov edx, eax 
00558b8e  mov eax, dword ptr [ebp - 0x40] 
00558b91  mov dword ptr [ebx + 0xc], eax 
00558b94  mov eax, dword ptr [ebp - 0x3c] 
00558b97  sub esp, 0x10 
00558b9a  mov ecx, esp 
00558b9c  mov dword ptr [ecx], eax 
00558b9e  mov eax, dword ptr [ebp - 0x38] 
00558ba1  mov dword ptr [ecx + 4], eax 
00558ba4  mov dword ptr [ebp - 0x34], edx 
00558ba7  mov edi, dword ptr [esi] 
00558ba9  mov dword ptr [ecx + 8], edx 
00558bac  mov edx, dword ptr [ebp - 0x30] 
00558baf  push esi 
00558bb0  mov dword ptr [ecx + 0xc], edx 
00558bb3  call dword ptr [edi + 0x2b0] 
00558bb9  test eax, eax 
00558bbb  jge 0x558bd3 
00558bbd  mov edi, dword ptr [0x5ea324] 
00558bc3  push 0x2b0 
00558bc8  push 0x40d1d0 
00558bcd  push esi 
00558bce  push eax 
00558bcf  call edi 
00558bd1  jmp 0x558bd9 
00558bd3  mov edi, dword ptr [0x5ea324] 
00558bd9  mov eax, dword ptr [0x5e05ec] 
00558bde  test eax, eax 
00558be0  jne 0x558bf2 
00558be2  push 0x5e05ec 
00558be7  push 0x404364 
00558bec  call dword ptr [0x5ea460] __vbaNew2
00558bf2  mov esi, dword ptr [0x5e05ec] 
00558bf8  mov eax, dword ptr [esi] 
00558bfa  push esi 
00558bfb  call dword ptr [eax + 0x2b4] 
00558c01  test eax, eax 
00558c03  jge 0x558c13 
00558c05  push 0x2b4 
00558c0a  push 0x40d91c 
00558c0f  push esi 
00558c10  push eax 
00558c11  call edi 
00558c13  mov eax, dword ptr [0x5e05ec] 
00558c18  test eax, eax 
00558c1a  jne 0x558c2c 
00558c1c  push 0x5e05ec 
00558c21  push 0x404364 
00558c26  call dword ptr [0x5ea460] __vbaNew2
00558c2c  mov esi, dword ptr [0x5e05ec] 
00558c32  mov ecx, dword ptr [esi] 
00558c34  push 0 
00558c36  push esi 
00558c37  call dword ptr [ecx + 0x1bc] 
00558c3d  test eax, eax 
00558c3f  jge 0x558c4f 
00558c41  push 0x1bc 
00558c46  push 0x40d91c 
00558c4b  push esi 
00558c4c  push eax 
00558c4d  call edi 
00558c4f  lea edx, [ebp - 0x50] 
00558c52  push edx 
00558c53  mov dword ptr [ebp - 0x50], 0 
00558c5a  call 0x5b20f0 
00558c5f  xor ebx, ebx 
00558c61  mov dword ptr [ebp - 4], ebx 
00558c64  push 0x558c88 
00558c69  jmp 0x558c87 
00558c6b  lea ecx, [ebp - 0x18] 
00558c6e  call dword ptr [0x5ea510] __vbaFreeStr
00558c74  lea ecx, [ebp - 0x1c] 
00558c77  call dword ptr [0x5ea514] __vbaFreeObj
00558c7d  lea ecx, [ebp - 0x2c] 
00558c80  call dword ptr [0x5ea2d8] __vbaFreeVar
00558c86  ret  
00558c87  ret  
00558c88  mov eax, dword ptr [ebp + 8] 
00558c8b  mov ecx, dword ptr [eax] 
00558c8d  push eax 
00558c8e  call dword ptr [ecx + 8] 
00558c91  mov ecx, dword ptr [ebp - 0x14] 
00558c94  mov eax, dword ptr [ebp - 4] 
00558c97  pop edi 
00558c98  pop esi 
00558c99  mov dword ptr fs:[0], ecx 
00558ca0  pop ebx 
00558ca1  mov esp, ebp 
00558ca3  pop ebp 
00558ca4  ret 4 
00558ca7  nop  
00558ca8  nop  
00558ca9  nop  
00558caa  nop  
00558cab  nop  
00558cac  nop  
00558cad  nop  
00558cae  nop  
00558caf  nop  
