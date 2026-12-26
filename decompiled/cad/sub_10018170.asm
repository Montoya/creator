10018170  sub esp, 0x5c
10018173  push ebx
10018174  push ebp
10018175  push esi
10018176  push edi
10018177  mov edi, dword ptr [esp + 0x70]
1001817b  mov dword ptr [esp + 0x38], 0
10018183  test edi, edi
10018185  je 0x1001854c
1001818b  mov eax, dword ptr [edi + 8]
1001818e  test eax, eax
10018190  je 0x1001854c
10018196  cmp word ptr [edi + 6], 0
1001819b  je 0x1001854c
100181a1  lea ebp, [edi + eax]
100181a4  mov eax, dword ptr [ebp + 0x3e]
100181a7  mov dword ptr [esp + 0x30], ebp
100181ab  test eax, 0x80000000
100181b0  jne 0x10018403
100181b6  mov eax, dword ptr [ebp + 0x26]
100181b9  mov edx, dword ptr [ebp + 0x1a]
100181bc  mov ecx, dword ptr [ebp + 0x2a]
100181bf  mov dword ptr [esp + 0x10], eax
100181c3  mov edi, dword ptr [ebp + 0x2e]
100181c6  add eax, edx
100181c8  mov dword ptr [esp + 0x14], eax
100181cc  mov dword ptr [esp + 0x18], ecx
100181d0  mov eax, ecx
100181d2  mov ecx, dword ptr [ebp + 0x1e]
100181d5  add eax, ecx
100181d7  mov ebx, edi
100181d9  mov dword ptr [esp + 0x1c], eax
100181dd  mov eax, dword ptr [ebp + 0x22]
100181e0  add ebx, eax
100181e2  mov ax, word ptr [ebp + 6]
100181e6  push 3
100181e8  push eax
100181e9  mov dword ptr [esp + 0x34], edi
100181ed  mov dword ptr [esp + 0x44], ebx
100181f1  call 0x10001370
100181f6  mov esi, eax
100181f8  add esp, 8
100181fb  test esi, esi
100181fd  je 0x10018374
10018203  mov ax, word ptr [esi + 4]
10018207  test ax, ax
1001820a  jne 0x1001821c
1001820c  cmp word ptr [esi + 8], ax
10018210  jne 0x1001821c
10018212  cmp word ptr [esi + 6], ax
10018216  je 0x10018374
1001821c  mov dx, word ptr [esi + 8]
10018220  lea ecx, [esp + 0x58]
10018224  push ecx
10018225  mov cx, word ptr [esi + 6]
10018229  push edx
1001822a  push ecx
1001822b  push eax
1001822c  call 0x10001180
10018231  mov ebp, dword ptr [esi + 0x12]
10018234  mov edx, dword ptr [esi + 0x16]
10018237  add esp, 0x10
1001823a  xor ebx, ebx
1001823c  mov dword ptr [esp + 0x34], ebx
10018240  jmp 0x10018246
10018242  mov ebx, dword ptr [esp + 0x34]
10018246  xor eax, eax
10018248  xor ecx, ecx
1001824a  xor edi, edi
1001824c  test bl, 1
1001824f  je 0x10018258
10018251  mov eax, dword ptr [esp + 0x30]
10018255  mov eax, dword ptr [eax + 0x1a]
10018258  test bl, 2
1001825b  je 0x10018264
1001825d  mov ecx, dword ptr [esp + 0x30]
10018261  mov ecx, dword ptr [ecx + 0x1e]
10018264  test bl, 4
10018267  je 0x10018270
10018269  mov edi, dword ptr [esp + 0x30]
1001826d  mov edi, dword ptr [edi + 0x22]
10018270  sub eax, ebp
10018272  mov ebp, dword ptr [esi + 0x1a]
10018275  sub ecx, edx
10018277  mov dword ptr [esp + 0x4c], eax
1001827b  lea edx, [esp + 0x58]
1001827f  push -1
10018281  lea eax, [esp + 0x50]
10018285  sub edi, ebp
10018287  push edx
10018288  push eax
10018289  mov dword ptr [esp + 0x5c], ecx
1001828d  mov dword ptr [esp + 0x60], edi
10018291  call 0x100011e0
10018296  mov ebp, dword ptr [esi + 0x12]
10018299  mov eax, dword ptr [esp + 0x58]
1001829d  mov edx, dword ptr [esi + 0x16]
100182a0  mov ecx, dword ptr [esp + 0x5c]
100182a4  mov ebx, dword ptr [esi + 0x1a]
100182a7  mov edi, dword ptr [esp + 0x60]
100182ab  add esp, 0xc
100182ae  add eax, ebp
100182b0  add ecx, edx
100182b2  add edi, ebx
100182b4  cmp word ptr [esp + 0x34], 0
100182ba  mov dword ptr [esp + 0x4c], eax
100182be  mov dword ptr [esp + 0x50], ecx
100182c2  mov dword ptr [esp + 0x54], edi
100182c6  jne 0x100182e4
100182c8  mov ebx, edi
100182ca  mov dword ptr [esp + 0x14], eax
100182ce  mov dword ptr [esp + 0x10], eax
100182d2  mov dword ptr [esp + 0x1c], ecx
100182d6  mov dword ptr [esp + 0x18], ecx
100182da  mov dword ptr [esp + 0x3c], ebx
100182de  mov dword ptr [esp + 0x2c], edi
100182e2  jmp 0x10018328
100182e4  cmp eax, dword ptr [esp + 0x10]
100182e8  jge 0x100182ee
100182ea  mov dword ptr [esp + 0x10], eax
100182ee  cmp ecx, dword ptr [esp + 0x18]
100182f2  jge 0x100182f8
100182f4  mov dword ptr [esp + 0x18], ecx
100182f8  cmp edi, dword ptr [esp + 0x2c]
100182fc  jge 0x10018302
100182fe  mov dword ptr [esp + 0x2c], edi
10018302  cmp eax, dword ptr [esp + 0x14]
10018306  jle 0x1001830c
10018308  mov dword ptr [esp + 0x14], eax
1001830c  cmp ecx, dword ptr [esp + 0x1c]
10018310  jle 0x10018316
10018312  mov dword ptr [esp + 0x1c], ecx
10018316  mov ebx, dword ptr [esp + 0x3c]
1001831a  cmp edi, ebx
1001831c  jle 0x10018324
1001831e  mov ebx, edi
10018320  mov dword ptr [esp + 0x3c], ebx
10018324  mov edi, dword ptr [esp + 0x2c]
10018328  mov eax, dword ptr [esp + 0x34]
1001832c  inc eax
1001832d  cmp ax, 8
10018331  mov dword ptr [esp + 0x34], eax
10018335  jl 0x10018242
1001833b  mov ebp, dword ptr [esp + 0x30]
1001833f  mov esi, dword ptr [esp + 0x14]
10018343  mov edx, dword ptr [esp + 0x1c]
10018347  mov eax, dword ptr [ebp + 0x26]
1001834a  mov ecx, dword ptr [ebp + 0x2a]
1001834d  add esi, eax
1001834f  add edx, ecx
10018351  mov dword ptr [esp + 0x14], esi
10018355  mov esi, dword ptr [esp + 0x10]
10018359  add esi, eax
1001835b  mov dword ptr [esp + 0x1c], edx
1001835f  mov edx, dword ptr [ebp + 0x2e]
10018362  mov dword ptr [esp + 0x10], esi
10018366  mov esi, dword ptr [esp + 0x18]
1001836a  add ebx, edx
1001836c  add esi, ecx
1001836e  add edi, edx
10018370  mov dword ptr [esp + 0x18], esi
10018374  mov eax, dword ptr [esp + 0x38]
10018378  test eax, eax
1001837a  jne 0x100183a2
1001837c  mov ecx, dword ptr [esp + 0x10]
10018380  mov edx, dword ptr [esp + 0x14]
10018384  mov eax, dword ptr [esp + 0x18]
10018388  mov dword ptr [esp + 0x20], ecx
1001838c  mov ecx, dword ptr [esp + 0x1c]
10018390  mov dword ptr [esp + 0x40], edx
10018394  mov dword ptr [esp + 0x24], eax
10018398  mov dword ptr [esp + 0x44], ecx
1001839c  mov dword ptr [esp + 0x28], edi
100183a0  jmp 0x100183f2
100183a2  mov eax, dword ptr [esp + 0x10]
100183a6  mov ecx, dword ptr [esp + 0x20]
100183aa  cmp eax, ecx
100183ac  jge 0x100183b2
100183ae  mov dword ptr [esp + 0x20], eax
100183b2  mov eax, dword ptr [esp + 0x14]
100183b6  mov ecx, dword ptr [esp + 0x40]
100183ba  cmp eax, ecx
100183bc  jle 0x100183c2
100183be  mov dword ptr [esp + 0x40], eax
100183c2  mov eax, dword ptr [esp + 0x18]
100183c6  mov ecx, dword ptr [esp + 0x24]
100183ca  cmp eax, ecx
100183cc  jge 0x100183d2
100183ce  mov dword ptr [esp + 0x24], eax
100183d2  mov eax, dword ptr [esp + 0x1c]
100183d6  mov ecx, dword ptr [esp + 0x44]
100183da  cmp eax, ecx
100183dc  jle 0x100183e2
100183de  mov dword ptr [esp + 0x44], eax
100183e2  cmp edi, dword ptr [esp + 0x28]
100183e6  jge 0x100183ec
100183e8  mov dword ptr [esp + 0x28], edi
100183ec  cmp ebx, dword ptr [esp + 0x48]
100183f0  jle 0x100183f6
100183f2  mov dword ptr [esp + 0x48], ebx
100183f6  mov eax, dword ptr [esp + 0x38]
100183fa  mov edi, dword ptr [esp + 0x70]
100183fe  inc eax
100183ff  mov dword ptr [esp + 0x38], eax
10018403  mov eax, dword ptr [ebp + 0xc]
10018406  test eax, eax
10018408  je 0x10018411
1001840a  add ebp, eax
1001840c  jmp 0x100181a4
10018411  mov eax, dword ptr [esp + 0x38]
10018415  test eax, eax
10018417  jne 0x10018428
10018419  or dword ptr [edi + 0x3e], 0x80000000
10018420  pop edi
10018421  pop esi
10018422  pop ebp
10018423  pop ebx
10018424  add esp, 0x5c
10018427  ret 
10018428  mov eax, dword ptr [edi + 8]
1001842b  mov ebx, dword ptr [esp + 0x74]
1001842f  mov esi, edi
10018431  add esi, eax
10018433  mov edx, dword ptr [esp + 0x20]
10018437  mov eax, dword ptr [esi + 0x26]
1001843a  mov ebp, dword ptr [esi + 0x2a]
1001843d  mov ecx, dword ptr [esp + 0x28]
10018441  sub eax, edx
10018443  mov edx, dword ptr [esi + 0x2e]
10018446  mov dword ptr [esi + 0x26], eax
10018449  mov eax, dword ptr [esp + 0x24]
1001844d  sub ebp, eax
1001844f  sub edx, ecx
10018451  test ebx, ebx
10018453  mov dword ptr [esi + 0x2a], ebp
10018456  mov dword ptr [esi + 0x2e], edx
10018459  je 0x10018492
1001845b  mov dx, word ptr [esi + 6]
1001845f  push 0x15
10018461  push edx
10018462  call 0x10001370
10018467  add esp, 8
1001846a  test eax, eax
1001846c  je 0x10018492
1001846e  mov ecx, dword ptr [esp + 0x20]
10018472  mov edx, dword ptr [eax + 4]
10018475  mov ebp, dword ptr [eax + 8]
10018478  sub edx, ecx
1001847a  mov ecx, dword ptr [esp + 0x28]
1001847e  mov dword ptr [eax + 4], edx
10018481  mov edx, dword ptr [esp + 0x24]
10018485  sub ebp, edx
10018487  mov edx, dword ptr [eax + 0xc]
1001848a  sub edx, ecx
1001848c  mov dword ptr [eax + 8], ebp
1001848f  mov dword ptr [eax + 0xc], edx
10018492  mov eax, dword ptr [esi + 0xc]
10018495  test eax, eax
10018497  je 0x1001849d
10018499  add esi, eax
1001849b  jmp 0x10018433
1001849d  mov esi, dword ptr [esp + 0x20]
100184a1  mov edx, dword ptr [edi + 0x26]
100184a4  mov ecx, dword ptr [edi + 0x2a]
100184a7  add edx, esi
100184a9  mov eax, dword ptr [edi + 0x2e]
100184ac  mov dword ptr [edi + 0x26], edx
100184af  mov edx, dword ptr [esp + 0x24]
100184b3  add ecx, edx
100184b5  mov dword ptr [edi + 0x2a], ecx
100184b8  mov ecx, dword ptr [esp + 0x28]
100184bc  add eax, ecx
100184be  mov dword ptr [edi + 0x2e], eax
100184c1  mov eax, dword ptr [esp + 0x40]
100184c5  sub eax, esi
100184c7  mov dword ptr [edi + 0x1a], eax
100184ca  mov eax, dword ptr [esp + 0x44]
100184ce  sub eax, edx
100184d0  mov dword ptr [edi + 0x1e], eax
100184d3  mov eax, dword ptr [esp + 0x48]
100184d7  sub eax, ecx
100184d9  test ebx, ebx
100184db  mov dword ptr [edi + 0x22], eax
100184de  je 0x10018515
100184e0  mov dx, word ptr [edi + 6]
100184e4  push 0x15
100184e6  push edx
100184e7  call 0x10001370
100184ec  add esp, 8
100184ef  test eax, eax
100184f1  je 0x10018515
100184f3  mov ebx, dword ptr [eax + 4]
100184f6  mov edx, dword ptr [esp + 0x24]
100184fa  mov ecx, esi
100184fc  mov esi, dword ptr [eax + 8]
100184ff  add ebx, ecx
10018501  mov ecx, dword ptr [esp + 0x28]
10018505  add esi, edx
10018507  mov edx, dword ptr [eax + 0xc]
1001850a  add edx, ecx
1001850c  mov dword ptr [eax + 4], ebx
1001850f  mov dword ptr [eax + 8], esi
10018512  mov dword ptr [eax + 0xc], edx
10018515  mov dx, word ptr [edi + 6]
10018519  push 3
1001851b  push edx
1001851c  call 0x10001370
10018521  add esp, 8
10018524  test eax, eax
10018526  je 0x1001854c
10018528  mov ecx, dword ptr [esp + 0x20]
1001852c  mov edi, dword ptr [eax + 0x12]
1001852f  mov edx, dword ptr [esp + 0x24]
10018533  mov esi, dword ptr [eax + 0x16]
10018536  sub edi, ecx
10018538  mov ecx, dword ptr [esp + 0x28]
1001853c  sub esi, edx
1001853e  mov edx, dword ptr [eax + 0x1a]
10018541  sub edx, ecx
10018543  mov dword ptr [eax + 0x12], edi
10018546  mov dword ptr [eax + 0x16], esi
10018549  mov dword ptr [eax + 0x1a], edx
1001854c  pop edi
1001854d  pop esi
1001854e  pop ebp
1001854f  pop ebx
10018550  add esp, 0x5c
10018553  ret 
