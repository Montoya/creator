10008810  sub esp, 0x5c
10008813  push ebx
10008814  push ebp
10008815  mov ebp, dword ptr [esp + 0x68]
10008819  xor eax, eax
1000881b  push esi
1000881c  push edi
1000881d  mov ecx, dword ptr [ebp + 0x50]
10008820  mov dword ptr [esp + 0x38], eax
10008824  cmp ecx, eax
10008826  jle 0x10008ba9
1000882c  mov edi, dword ptr [esp + 0x74]
10008830  mov dword ptr [esp + 0x1c], eax
10008834  add eax, dword ptr [ebp + 0x68]
10008837  mov dword ptr [esp + 0x2c], eax
1000883b  mov ecx, dword ptr [eax + 8]
1000883e  test ch, 8
10008841  je 0x10008b75
10008847  mov edx, dword ptr [eax + 4]
1000884a  mov ebx, dword ptr [ebp + 0x44]
1000884d  mov ecx, dword ptr [eax + 0xc]
10008850  mov esi, dword ptr [ebp + 0x40]
10008853  add edx, ebx
10008855  mov ebx, dword ptr [ebp + 0x48]
10008858  add ecx, esi
1000885a  mov esi, dword ptr [eax + 0x10]
1000885d  add esi, ebx
1000885f  mov ebx, dword ptr [eax + 0x14]
10008862  mov eax, dword ptr [eax + 0x18]
10008865  mov dword ptr [esp + 0x40], edx
10008869  lea ebx, [ebx + ecx - 1]
1000886d  mov dword ptr [esp + 0x3c], ecx
10008871  lea eax, [eax + esi - 1]
10008875  mov dword ptr [esp + 0x44], esi
10008879  mov dword ptr [esp + 0x48], eax
1000887d  mov eax, dword ptr [edi + 0x4c]
10008880  test eax, eax
10008882  mov dword ptr [esp + 0x20], ebx
10008886  mov dword ptr [esp + 0x30], 0
1000888e  jle 0x10008b75
10008894  xor eax, eax
10008896  mov dword ptr [esp + 0x34], eax
1000889a  jmp 0x100088a8
1000889c  mov ecx, dword ptr [esp + 0x3c]
100088a0  mov edx, dword ptr [esp + 0x40]
100088a4  mov esi, dword ptr [esp + 0x44]
100088a8  add eax, dword ptr [edi + 0x64]
100088ab  mov dword ptr [esp + 0x24], eax
100088af  mov ebx, dword ptr [eax + 8]
100088b2  test bh, 8
100088b5  je 0x10008b56
100088bb  mov ebx, dword ptr [edi + 0x44]
100088be  add ebx, dword ptr [eax + 4]
100088c1  cmp ebx, edx
100088c3  jne 0x10008b56
100088c9  mov edx, dword ptr [eax + 0xc]
100088cc  mov ebx, dword ptr [edi + 0x40]
100088cf  add edx, ebx
100088d1  cmp ecx, edx
100088d3  mov dword ptr [esp + 0x18], edx
100088d7  jl 0x100088dd
100088d9  mov dword ptr [esp + 0x18], ecx
100088dd  mov ecx, dword ptr [eax + 0x10]
100088e0  mov ebx, dword ptr [edi + 0x48]
100088e3  add ecx, ebx
100088e5  cmp esi, ecx
100088e7  jge 0x100088f1
100088e9  mov ebx, ecx
100088eb  mov dword ptr [esp + 0x14], ebx
100088ef  jmp 0x100088f7
100088f1  mov dword ptr [esp + 0x14], esi
100088f5  mov ebx, esi
100088f7  mov esi, dword ptr [eax + 0x14]
100088fa  lea edx, [esi + edx - 1]
100088fe  mov esi, dword ptr [esp + 0x20]
10008902  cmp esi, edx
10008904  jg 0x10008908
10008906  mov edx, esi
10008908  mov dword ptr [esp + 0x70], edx
1000890c  mov edx, dword ptr [eax + 0x18]
1000890f  lea ecx, [edx + ecx - 1]
10008913  mov edx, dword ptr [esp + 0x48]
10008917  cmp edx, ecx
10008919  mov dword ptr [esp + 0x74], ecx
1000891d  jg 0x10008923
1000891f  mov dword ptr [esp + 0x74], edx
10008923  mov ecx, dword ptr [esp + 0x18]
10008927  mov edx, dword ptr [esp + 0x70]
1000892b  cmp ecx, edx
1000892d  mov dword ptr [esp + 0x28], 0
10008935  mov dword ptr [esp + 0x10], ecx
10008939  jg 0x10008a01
1000893f  cmp ebx, dword ptr [esp + 0x74]
10008943  jg 0x100089ec
10008949  jmp 0x1000894f
1000894b  mov eax, dword ptr [esp + 0x24]
1000894f  mov edx, dword ptr [esp + 0x10]
10008953  mov dword ptr [0x1003d1e8], edi
10008959  mov esi, dword ptr [edi + 0x48]
1000895c  mov ecx, ebx
1000895e  sub ecx, esi
10008960  push 1
10008962  push ecx
10008963  mov ecx, dword ptr [edi + 0x40]
10008966  sub edx, ecx
10008968  push edx
10008969  push eax
1000896a  call 0x10007570
1000896f  mov esi, eax
10008971  add esp, 0x10
10008974  cmp esi, 5
10008977  je 0x10008986
10008979  cmp esi, 4
1000897c  je 0x10008986
1000897e  cmp esi, 0xff
10008984  jne 0x100089d7
10008986  mov ecx, dword ptr [esp + 0x10]
1000898a  mov dword ptr [0x1003d1e8], ebp
10008990  mov edx, dword ptr [ebp + 0x48]
10008993  mov eax, ebx
10008995  sub eax, edx
10008997  mov edx, dword ptr [esp + 0x2c]
1000899b  push 1
1000899d  push eax
1000899e  sub ecx, dword ptr [ebp + 0x40]
100089a1  push ecx
100089a2  push edx
100089a3  call 0x10007570
100089a8  add esp, 0x10
100089ab  cmp esi, 5
100089ae  jne 0x100089b9
100089b0  cmp eax, 4
100089b3  jg 0x10008b9e
100089b9  cmp esi, 0xff
100089bf  jne 0x100089ca
100089c1  cmp eax, 4
100089c4  je 0x10008b9e
100089ca  cmp eax, 4
100089cd  jne 0x100089d7
100089cf  mov dword ptr [esp + 0x28], 1
100089d7  mov eax, dword ptr [esp + 0x74]
100089db  inc ebx
100089dc  cmp ebx, eax
100089de  jle 0x1000894b
100089e4  mov ebx, dword ptr [esp + 0x14]
100089e8  mov eax, dword ptr [esp + 0x24]
100089ec  mov ecx, dword ptr [esp + 0x10]
100089f0  mov edx, dword ptr [esp + 0x70]
100089f4  inc ecx
100089f5  cmp ecx, edx
100089f7  mov dword ptr [esp + 0x10], ecx
100089fb  jle 0x1000893f
10008a01  test byte ptr [esp + 0x78], 2
10008a06  je 0x10008b56
10008a0c  mov eax, dword ptr [eax + 4]
10008a0f  mov edx, dword ptr [esp + 0x1c]
10008a13  xor ecx, ecx
10008a15  mov dword ptr [esp + 0x50], eax
10008a19  mov cx, word ptr [ebp]
10008a1d  mov dword ptr [esp + 0x10], edx
10008a21  mov dword ptr [esp + 0x4c], ecx
10008a25  mov eax, dword ptr [ebp + 0x68]
10008a28  mov ecx, dword ptr [esp + 0x10]
10008a2c  mov ebx, dword ptr [ebp + 0x40]
10008a2f  mov esi, dword ptr [ebp + 0x48]
10008a32  mov edx, dword ptr [eax + ecx + 0x10]
10008a36  add eax, ecx
10008a38  add edx, esi
10008a3a  mov ecx, dword ptr [eax + 0xc]
10008a3d  mov esi, dword ptr [eax + 0x14]
10008a40  add ecx, ebx
10008a42  mov ebx, dword ptr [eax + 0x18]
10008a45  lea ebx, [ebx + edx - 1]
10008a49  lea esi, [esi + ecx - 1]
10008a4d  mov dword ptr [esp + 0x2c], ebx
10008a51  mov ebx, dword ptr [esp + 0x70]
10008a55  cmp ecx, ebx
10008a57  mov dword ptr [esp + 0x24], esi
10008a5b  jg 0x10008b0b
10008a61  cmp edx, dword ptr [esp + 0x74]
10008a65  jg 0x10008b0b
10008a6b  cmp esi, dword ptr [esp + 0x18]
10008a6f  jl 0x10008b0b
10008a75  mov ebx, dword ptr [esp + 0x2c]
10008a79  mov esi, dword ptr [esp + 0x14]
10008a7d  cmp ebx, esi
10008a7f  jl 0x10008b0b
10008a85  mov eax, dword ptr [eax + 8]
10008a88  test al, al
10008a8a  mov dword ptr [esp + 0x54], eax
10008a8e  je 0x10008a96
10008a90  or al, 0xff
10008a92  mov dword ptr [esp + 0x54], eax
10008a96  mov eax, dword ptr [esp + 0x18]
10008a9a  cmp ecx, eax
10008a9c  jg 0x10008aa0
10008a9e  mov ecx, eax
10008aa0  cmp edx, esi
10008aa2  jg 0x10008aa6
10008aa4  mov edx, esi
10008aa6  mov eax, dword ptr [esp + 0x24]
10008aaa  mov esi, dword ptr [esp + 0x70]
10008aae  cmp eax, esi
10008ab0  jl 0x10008ab4
10008ab2  mov eax, esi
10008ab4  sub eax, ecx
10008ab6  inc eax
10008ab7  mov dword ptr [esp + 0x60], eax
10008abb  mov eax, dword ptr [esp + 0x74]
10008abf  cmp ebx, eax
10008ac1  jge 0x10008ac5
10008ac3  mov eax, ebx
10008ac5  sub eax, edx
10008ac7  mov esi, dword ptr [edi + 0x40]
10008aca  inc eax
10008acb  push 0x80
10008ad0  mov dword ptr [esp + 0x68], eax
10008ad4  mov eax, dword ptr [edi + 0x48]
10008ad7  sub edx, eax
10008ad9  sub ecx, esi
10008adb  mov dword ptr [esp + 0x60], edx
10008adf  lea edx, [esp + 0x50]
10008ae3  push edx
10008ae4  push edi
10008ae5  mov dword ptr [esp + 0x64], ecx
10008ae9  call 0x100070e0
10008aee  mov eax, dword ptr [edi + 0x84]
10008af4  mov ecx, dword ptr [esp + 0x1c]
10008af8  or eax, 0x2000000
10008afd  add esp, 0xc
10008b00  mov dword ptr [edi + 0x84], eax
10008b06  mov eax, dword ptr [ebp + 0x68]
10008b09  add eax, ecx
10008b0b  mov edx, dword ptr [esp + 0x10]
10008b0f  mov ecx, dword ptr [eax + 8]
10008b12  add edx, 0x20
10008b15  test ch, 0x10
10008b18  mov dword ptr [esp + 0x10], edx
10008b1c  je 0x10008a25
10008b22  mov eax, dword ptr [esp + 0x28]
10008b26  test eax, eax
10008b28  je 0x10008b49
10008b2a  mov dx, word ptr [ebp]
10008b2e  push 4
10008b30  push edx
10008b31  push edi
10008b32  call 0x100072a0
10008b37  mov ax, word ptr [edi]
10008b3a  add esp, 0xc
10008b3d  push 8
10008b3f  push eax
10008b40  push ebp
10008b41  call 0x100072a0
10008b46  add esp, 0xc
10008b49  mov eax, dword ptr [esp + 0x1c]
10008b4d  mov ecx, dword ptr [ebp + 0x68]
10008b50  add eax, ecx
10008b52  mov dword ptr [esp + 0x2c], eax
10008b56  mov ecx, dword ptr [esp + 0x30]
10008b5a  mov eax, dword ptr [esp + 0x34]
10008b5e  mov edx, dword ptr [edi + 0x4c]
10008b61  inc ecx
10008b62  add eax, 0x20
10008b65  cmp ecx, edx
10008b67  mov dword ptr [esp + 0x30], ecx
10008b6b  mov dword ptr [esp + 0x34], eax
10008b6f  jl 0x1000889c
10008b75  mov ecx, dword ptr [esp + 0x38]
10008b79  mov eax, dword ptr [esp + 0x1c]
10008b7d  mov edx, dword ptr [ebp + 0x50]
10008b80  inc ecx
10008b81  add eax, 0x20
10008b84  cmp ecx, edx
10008b86  mov dword ptr [esp + 0x38], ecx
10008b8a  mov dword ptr [esp + 0x1c], eax
10008b8e  jl 0x10008834
10008b94  xor eax, eax
10008b96  pop edi
10008b97  pop esi
10008b98  pop ebp
10008b99  pop ebx
10008b9a  add esp, 0x5c
10008b9d  ret 
10008b9e  or eax, 0xffffffff
10008ba1  pop edi
10008ba2  pop esi
10008ba3  pop ebp
10008ba4  pop ebx
10008ba5  add esp, 0x5c
10008ba8  ret 
10008ba9  pop edi
10008baa  pop esi
10008bab  pop ebp
10008bac  xor eax, eax
10008bae  pop ebx
10008baf  add esp, 0x5c
10008bb2  ret 
