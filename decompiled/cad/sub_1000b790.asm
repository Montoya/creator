1000b790  sub esp, 0x24
1000b793  push ebx
1000b794  push ebp
1000b795  push esi
1000b796  push edi
1000b797  mov edi, dword ptr [esp + 0x38]
1000b79b  xor esi, esi
1000b79d  push esi
1000b79e  push edi
1000b79f  mov dword ptr [esp + 0x18], esi
1000b7a3  call 0x10001370
1000b7a8  mov ebx, eax
1000b7aa  add esp, 8
1000b7ad  cmp ebx, esi
1000b7af  mov dword ptr [esp + 0x1c], ebx
1000b7b3  je 0x1000b7be
1000b7b5  mov ecx, dword ptr [ebx + 0x10]
1000b7b8  mov dword ptr [esp + 0x1c], ecx
1000b7bc  mov ebx, ecx
1000b7be  cmp eax, esi
1000b7c0  je 0x1000bb33
1000b7c6  mov edx, dword ptr [eax + 0x3a]
1000b7c9  and edx, 0x100
1000b7cf  cmp edx, 0x100
1000b7d5  jne 0x1000bb33
1000b7db  mov ecx, dword ptr [ebx + 0x3a]
1000b7de  test ch, 8
1000b7e1  je 0x1000bb33
1000b7e7  lea ecx, [esp + 0x14]
1000b7eb  lea edx, [esp + 0x18]
1000b7ef  push ecx
1000b7f0  push edx
1000b7f1  push eax
1000b7f2  mov dword ptr [esp + 0x20], esi
1000b7f6  mov dword ptr [esp + 0x24], esi
1000b7fa  call 0x1000a500
1000b7ff  mov eax, dword ptr [esp + 0x24]
1000b803  add esp, 0xc
1000b806  cmp ax, si
1000b809  je 0x1000bb28
1000b80f  cmp word ptr [esp + 0x14], si
1000b814  je 0x1000bb28
1000b81a  mov edx, dword ptr [0x1001bc58]
1000b820  push esi
1000b821  movsx ecx, di
1000b824  push eax
1000b825  mov ecx, dword ptr [edx + ecx*4]
1000b828  mov dword ptr [esp + 0x30], ecx
1000b82c  call 0x10001370
1000b831  mov edx, dword ptr [esp + 0x1c]
1000b835  add esp, 8
1000b838  mov ebp, eax
1000b83a  push 0
1000b83c  push edx
1000b83d  mov dword ptr [esp + 0x38], ebp
1000b841  call 0x10001370
1000b846  mov ecx, dword ptr [0x1001bc58]
1000b84c  mov edi, dword ptr [ebp + 0x3a]
1000b84f  mov esi, eax
1000b851  add esp, 8
1000b854  movsx eax, word ptr [esp + 0x18]
1000b859  mov edx, dword ptr [esi + 0x3a]
1000b85c  mov eax, dword ptr [ecx + eax*4]
1000b85f  xor edx, edi
1000b861  test dh, 8
1000b864  mov dword ptr [esp + 0x2c], eax
1000b868  je 0x1000bb33
1000b86e  mov eax, dword ptr [eax + 0xc]
1000b871  dec eax
1000b872  je 0x1000b8b3
1000b874  dec eax
1000b875  je 0x1000b89c
1000b877  dec eax
1000b878  jne 0x1000b8da
1000b87a  mov eax, dword ptr [esp + 0x3c]
1000b87e  mov edi, dword ptr [esp + 0x40]
1000b882  test ax, ax
1000b885  jne 0x1000b889
1000b887  neg edi
1000b889  cmp ax, 1
1000b88d  je 0x1000b8de
1000b88f  mov ecx, 2
1000b894  sub ecx, eax
1000b896  mov dword ptr [esp + 0x3c], ecx
1000b89a  jmp 0x1000b8de
1000b89c  mov eax, dword ptr [esp + 0x3c]
1000b8a0  test ax, ax
1000b8a3  je 0x1000b8ab
1000b8a5  cmp ax, 2
1000b8a9  jne 0x1000b8da
1000b8ab  mov edi, dword ptr [esp + 0x40]
1000b8af  neg edi
1000b8b1  jmp 0x1000b8de
1000b8b3  mov eax, dword ptr [esp + 0x3c]
1000b8b7  mov edi, dword ptr [esp + 0x40]
1000b8bb  cmp ax, 2
1000b8bf  jne 0x1000b8c3
1000b8c1  neg edi
1000b8c3  cmp ax, 1
1000b8c7  je 0x1000b8de
1000b8c9  mov eax, dword ptr [esp + 0x3c]
1000b8cd  mov edx, 2
1000b8d2  sub edx, eax
1000b8d4  mov dword ptr [esp + 0x3c], edx
1000b8d8  jmp 0x1000b8de
1000b8da  mov edi, dword ptr [esp + 0x40]
1000b8de  mov ax, word ptr [ebx + 6]
1000b8e2  push 3
1000b8e4  push eax
1000b8e5  call 0x10001370
1000b8ea  mov ebx, eax
1000b8ec  mov eax, dword ptr [ebp + 0x3a]
1000b8ef  add esp, 8
1000b8f2  test ah, 8
1000b8f5  je 0x1000b8fc
1000b8f7  mov eax, dword ptr [esi + 0x10]
1000b8fa  jmp 0x1000b901
1000b8fc  mov eax, dword ptr [ebp + 0x10]
1000b8ff  neg edi
1000b901  mov cx, word ptr [eax + 6]
1000b905  push 3
1000b907  push ecx
1000b908  call 0x10001370
1000b90d  add esp, 8
1000b910  mov esi, eax
1000b912  test ebx, ebx
1000b914  mov dword ptr [esp + 0x20], esi
1000b918  je 0x1000bb33
1000b91e  test esi, esi
1000b920  je 0x1000bb33
1000b926  movsx ebp, word ptr [esp + 0x3c]
1000b92b  mov eax, ebp
1000b92d  mov dword ptr [esp + 0x24], ebp
1000b931  sub eax, 0
1000b934  je 0x1000b952
1000b936  dec eax
1000b937  je 0x1000b947
1000b939  dec eax
1000b93a  jne 0x1000b95b
1000b93c  mov dx, word ptr [ebx + 8]
1000b940  mov word ptr [esp + 0x10], dx
1000b945  jmp 0x1000b95b
1000b947  mov ax, word ptr [ebx + 6]
1000b94b  mov word ptr [esp + 0x10], ax
1000b950  jmp 0x1000b95b
1000b952  mov cx, word ptr [ebx + 4]
1000b956  mov word ptr [esp + 0x10], cx
1000b95b  movsx edx, di
1000b95e  mov dword ptr [esp + 0x40], edx
1000b962  fild dword ptr [esp + 0x40]
1000b966  fcomp qword ptr [0x1001a110]
1000b96c  fnstsw ax
1000b96e  test ah, 1
1000b971  jne 0x1000b97b
1000b973  fld dword ptr [0x1001a118]
1000b979  jmp 0x1000b981
1000b97b  fld dword ptr [0x1001a11c]
1000b981  fild dword ptr [esp + 0x40]
1000b985  fmul dword ptr [0x1001a120]
1000b98b  fsubr st(1)
1000b98d  call 0x10019e30
1000b992  fstp st(0)
1000b994  mov dword ptr [esp + 0x40], 0
1000b99c  jmp 0x1000b9a6
1000b99e  mov esi, dword ptr [esp + 0x20]
1000b9a2  mov ebp, dword ptr [esp + 0x24]
1000b9a6  mov ecx, ebp
1000b9a8  sub ecx, 0
1000b9ab  je 0x1000b9cf
1000b9ad  dec ecx
1000b9ae  je 0x1000b9c1
1000b9b0  dec ecx
1000b9b1  jne 0x1000b9db
1000b9b3  mov ecx, eax
1000b9b5  mov word ptr [ebx + 8], ax
1000b9b9  neg ecx
1000b9bb  mov word ptr [esi + 8], cx
1000b9bf  jmp 0x1000b9db
1000b9c1  mov edx, eax
1000b9c3  mov word ptr [ebx + 6], ax
1000b9c7  neg edx
1000b9c9  mov word ptr [esi + 6], dx
1000b9cd  jmp 0x1000b9db
1000b9cf  mov ecx, eax
1000b9d1  mov word ptr [ebx + 4], ax
1000b9d5  neg ecx
1000b9d7  mov word ptr [esi + 4], cx
1000b9db  mov edx, dword ptr [esp + 0x38]
1000b9df  push 0
1000b9e1  push edx
1000b9e2  mov ebp, eax
1000b9e4  call 0x10001370
1000b9e9  mov esi, eax
1000b9eb  add esp, 8
1000b9ee  cmp word ptr [esi + 6], 0
1000b9f3  je 0x1000ba3b
1000b9f5  push 1
1000b9f7  push esi
1000b9f8  call 0x10018170
1000b9fd  mov eax, dword ptr [esp + 0x30]
1000ba01  mov edi, dword ptr [esi + 0x10]
1000ba04  add esp, 8
1000ba07  test dword ptr [eax + 0x84], 0x1000000
1000ba11  je 0x1000ba2b
1000ba13  mov ecx, dword ptr [edi + 0x3a]
1000ba16  and ecx, 7
1000ba19  cmp cl, 6
1000ba1c  jne 0x1000ba2b
1000ba1e  push esi
1000ba1f  call 0x1000b580
1000ba24  add esp, 4
1000ba27  test eax, eax
1000ba29  jne 0x1000ba34
1000ba2b  cmp word ptr [edi + 6], 0
1000ba30  mov esi, edi
1000ba32  jne 0x1000b9f5
1000ba34  cmp word ptr [esi + 6], 0
1000ba39  jne 0x1000ba61
1000ba3b  mov edx, dword ptr [esp + 0x1c]
1000ba3f  mov ax, word ptr [edx + 6]
1000ba43  push eax
1000ba44  call 0x10013390
1000ba49  add esp, 4
1000ba4c  test eax, eax
1000ba4e  jne 0x1000ba61
1000ba50  mov ecx, dword ptr [esp + 0x38]
1000ba54  push ecx
1000ba55  call 0x10013390
1000ba5a  add esp, 4
1000ba5d  test eax, eax
1000ba5f  je 0x1000ba78
1000ba61  mov ecx, dword ptr [esp + 0x40]
1000ba65  mov eax, dword ptr [esp + 0x10]
1000ba69  inc ecx
1000ba6a  cmp cx, 2
1000ba6e  mov dword ptr [esp + 0x40], ecx
1000ba72  jl 0x1000b99e
1000ba78  movsx edx, bp
1000ba7b  mov dword ptr [esp + 0x40], edx
1000ba7f  fild dword ptr [esp + 0x40]
1000ba83  fcomp qword ptr [0x1001a110]
1000ba89  fnstsw ax
1000ba8b  test ah, 1
1000ba8e  jne 0x1000ba98
1000ba90  fld dword ptr [0x1001a118]
1000ba96  jmp 0x1000ba9e
1000ba98  fld dword ptr [0x1001a11c]
1000ba9e  fild dword ptr [esp + 0x40]
1000baa2  fmul dword ptr [0x1001a124]
1000baa8  fsubr st(1)
1000baaa  call 0x10019e30
1000baaf  mov ecx, dword ptr [esp + 0x3c]
1000bab3  mov esi, eax
1000bab5  mov eax, dword ptr [esp + 0x2c]
1000bab9  fstp st(0)
1000babb  mov eax, dword ptr [eax + 0xc]
1000babe  cmp eax, 2
1000bac1  jne 0x1000bace
1000bac3  test cx, cx
1000bac6  je 0x1000bae3
1000bac8  cmp cx, 2
1000bacc  je 0x1000bae3
1000bace  cmp eax, 3
1000bad1  jne 0x1000bad9
1000bad3  cmp cx, 2
1000bad7  je 0x1000bae3
1000bad9  cmp eax, 1
1000badc  jne 0x1000bae5
1000bade  test cx, cx
1000bae1  jne 0x1000bae5
1000bae3  neg esi
1000bae5  mov ecx, dword ptr [esp + 0x30]
1000bae9  mov eax, dword ptr [ecx + 0x3a]
1000baec  test ah, 8
1000baef  jne 0x1000baf3
1000baf1  neg esi
1000baf3  test si, si
1000baf6  jge 0x1000bb1b
1000baf8  movsx edx, si
1000bafb  mov ecx, 0x167
1000bb00  mov eax, 0x6c16c16d
1000bb05  sub ecx, edx
1000bb07  mul ecx
1000bb09  sub ecx, edx
1000bb0b  shr ecx, 1
1000bb0d  add ecx, edx
1000bb0f  shr ecx, 8
1000bb12  lea eax, [ecx + ecx*4]
1000bb15  lea eax, [eax + eax*8]
1000bb18  lea esi, [esi + eax*8]
1000bb1b  movsx eax, si
1000bb1e  cdq 
1000bb1f  mov ecx, 0x168
1000bb24  idiv ecx
1000bb26  mov esi, edx
1000bb28  mov ax, si
1000bb2b  pop edi
1000bb2c  pop esi
1000bb2d  pop ebp
1000bb2e  pop ebx
1000bb2f  add esp, 0x24
1000bb32  ret 
1000bb33  pop edi
1000bb34  pop esi
1000bb35  pop ebp
1000bb36  xor ax, ax
1000bb39  pop ebx
1000bb3a  add esp, 0x24
1000bb3d  ret 
