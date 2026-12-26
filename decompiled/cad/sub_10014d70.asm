10014d70  mov al, byte ptr [0x1001bce8]
10014d75  sub esp, 0x28
10014d78  test al, 2
10014d7a  push ebx
10014d7b  push ebp
10014d7c  push esi
10014d7d  push edi
10014d7e  je 0x10015244
10014d84  test byte ptr [0x1001bbb8], 3
10014d8b  je 0x10015244
10014d91  mov eax, dword ptr [0x1003b998]
10014d96  xor ebp, ebp
10014d98  cmp eax, ebp
10014d9a  jle 0x10015244
10014da0  mov eax, dword ptr [0x1003d1f0]
10014da5  mov ecx, dword ptr [eax + 0x2d4]
10014dab  mov eax, dword ptr [ecx]
10014dad  cmp eax, ebp
10014daf  mov dword ptr [esp + 0x28], eax
10014db3  je 0x10015244
10014db9  cmp dword ptr [0x1001bc8c], 1
10014dc0  jne 0x1001501e
10014dc6  mov ecx, dword ptr [0x1003b9b0]
10014dcc  mov dword ptr [esp + 0x1c], ebp
10014dd0  cmp ecx, ebp
10014dd2  jle 0x10014ff6
10014dd8  mov ebx, 0x1003ba64
10014ddd  mov dword ptr [esp + 0x20], ebx
10014de1  mov ax, word ptr [ebx - 4]
10014de5  mov esi, dword ptr [ebx]
10014de7  mov edi, dword ptr [ebx + 4]
10014dea  push 3
10014dec  push eax
10014ded  mov word ptr [0x1003ba34], ax
10014df3  call 0x10001370
10014df8  mov ecx, dword ptr [0x1003b9ac]
10014dfe  mov edx, esi
10014e00  shl edx, 4
10014e03  add edx, esi
10014e05  add esp, 8
10014e08  cmp esi, edi
10014e0a  mov dword ptr [esp + 0x14], eax
10014e0e  lea ebp, [ecx + edx*4]
10014e11  jge 0x10014fd8
10014e17  add ebp, 4
10014e1a  sub edi, esi
10014e1c  mov dword ptr [esp + 0x18], edi
10014e20  test byte ptr [ebp - 2], 2
10014e24  jne 0x10014fc6
10014e2a  mov ecx, dword ptr [ebp]
10014e2d  mov ebx, dword ptr [ebp + 8]
10014e30  mov edi, ebx
10014e32  lea ecx, [ecx + ecx*2]
10014e35  shl ecx, 2
10014e38  lea esi, [ebx + ecx]
10014e3b  mov edx, ecx
10014e3d  shr ecx, 2
10014e40  rep movsd dword ptr es:[edi], dword ptr [esi]
10014e42  mov ecx, edx
10014e44  and ecx, 3
10014e47  rep movsb byte ptr es:[edi], byte ptr [esi]
10014e49  mov ecx, dword ptr [ebp]
10014e4c  xor edi, edi
10014e4e  test ecx, ecx
10014e50  jle 0x10014eac
10014e52  lea esi, [ebx + 4]
10014e55  jmp 0x10014e5b
10014e57  mov eax, dword ptr [esp + 0x14]
10014e5b  test eax, eax
10014e5d  je 0x10014e77
10014e5f  mov ecx, dword ptr [eax + 0x12]
10014e62  mov edx, dword ptr [ebx]
10014e64  add edx, ecx
10014e66  mov ecx, dword ptr [esi]
10014e68  mov dword ptr [ebx], edx
10014e6a  mov edx, dword ptr [eax + 0x16]
10014e6d  add ecx, edx
10014e6f  mov dword ptr [esi], ecx
10014e71  mov eax, dword ptr [eax + 0x1a]
10014e74  add dword ptr [esi + 4], eax
10014e77  lea ecx, [esp + 0x12]
10014e7b  lea edx, [esp + 0x12]
10014e7f  push ecx
10014e80  mov cx, word ptr [0x1003ba34]
10014e87  lea eax, [esp + 0x16]
10014e8b  push edx
10014e8c  push eax
10014e8d  push 0
10014e8f  lea edx, [esi + 4]
10014e92  push ecx
10014e93  push edx
10014e94  push esi
10014e95  push ebx
10014e96  call 0x10001260
10014e9b  mov eax, dword ptr [ebp]
10014e9e  add esp, 0x20
10014ea1  add ebx, 0xc
10014ea4  add esi, 0xc
10014ea7  inc edi
10014ea8  cmp edi, eax
10014eaa  jl 0x10014e57
10014eac  mov esi, dword ptr [ebp]
10014eaf  cmp esi, 2
10014eb2  jle 0x10014f3f
10014eb8  mov eax, dword ptr [ebp + 8]
10014ebb  mov ecx, dword ptr [eax + 0x14]
10014ebe  mov edx, dword ptr [eax + 0xc]
10014ec1  mov edi, dword ptr [eax + 0x18]
10014ec4  mov ebx, dword ptr [eax + 8]
10014ec7  sub edi, edx
10014ec9  sub ebx, ecx
10014ecb  imul edi, ebx
10014ece  mov ebx, dword ptr [eax]
10014ed0  sub ebx, edx
10014ed2  mov edx, dword ptr [eax + 0x20]
10014ed5  sub edx, ecx
10014ed7  imul ebx, edx
10014eda  sub edi, ebx
10014edc  jns 0x10014f3f
10014ede  lea ecx, [esi + esi*2]
10014ee1  xor edx, edx
10014ee3  test esi, 0xfffffffe
10014ee9  lea ecx, [eax + ecx*4 - 0xc]
10014eed  jle 0x10014f3f
10014eef  mov esi, eax
10014ef1  mov edi, dword ptr [esi]
10014ef3  mov dword ptr [esp + 0x2c], edi
10014ef7  mov edi, dword ptr [esi + 4]
10014efa  mov dword ptr [esp + 0x30], edi
10014efe  mov edi, eax
10014f00  mov esi, dword ptr [esi + 8]
10014f03  add eax, 0xc
10014f06  mov dword ptr [esp + 0x34], esi
10014f0a  mov esi, ecx
10014f0c  mov ebx, dword ptr [esi]
10014f0e  mov dword ptr [edi], ebx
10014f10  mov ebx, dword ptr [esi + 4]
10014f13  mov dword ptr [edi + 4], ebx
10014f16  mov esi, dword ptr [esi + 8]
10014f19  mov dword ptr [edi + 8], esi
10014f1c  mov edi, dword ptr [esp + 0x2c]
10014f20  mov esi, ecx
10014f22  sub ecx, 0xc
10014f25  inc edx
10014f26  mov dword ptr [esi], edi
10014f28  mov edi, dword ptr [esp + 0x30]
10014f2c  mov dword ptr [esi + 4], edi
10014f2f  mov edi, dword ptr [esp + 0x34]
10014f33  mov dword ptr [esi + 8], edi
10014f36  mov esi, dword ptr [ebp]
10014f39  sar esi, 1
10014f3b  cmp edx, esi
10014f3d  jl 0x10014eef
10014f3f  mov edx, dword ptr [ebp]
10014f42  xor esi, esi
10014f44  test edx, edx
10014f46  jle 0x10014f9f
10014f48  xor eax, eax
10014f4a  mov ecx, dword ptr [ebp + 8]
10014f4d  dec edx
10014f4e  cmp esi, edx
10014f50  mov edx, ecx
10014f52  je 0x10014f58
10014f54  lea edx, [ecx + eax + 0xc]
10014f58  mov edi, dword ptr [edx + 8]
10014f5b  mov ebx, dword ptr [ecx + eax + 8]
10014f5f  sub edi, ebx
10014f61  add eax, 0xc
10014f64  mov dword ptr [esp + 0x24], edi
10014f68  mov edi, dword ptr [ebp + 0xc]
10014f6b  fild dword ptr [esp + 0x24]
10014f6f  fstp dword ptr [eax + edi - 0xc]
10014f73  mov edi, dword ptr [ebp + 0xc]
10014f76  mov dword ptr [eax + edi - 8], 0
10014f7e  mov edx, dword ptr [edx]
10014f80  mov ebx, dword ptr [ecx + eax - 0xc]
10014f84  mov ecx, dword ptr [ebp + 0xc]
10014f87  sub edx, ebx
10014f89  inc esi
10014f8a  mov dword ptr [esp + 0x24], edx
10014f8e  fild dword ptr [esp + 0x24]
10014f92  fchs 
10014f94  fstp dword ptr [eax + ecx - 4]
10014f98  mov edx, dword ptr [ebp]
10014f9b  cmp esi, edx
10014f9d  jl 0x10014f4a
10014f9f  mov ecx, dword ptr [ebp + 8]
10014fa2  lea edx, [ebp + 0x1c]
10014fa5  lea eax, [ebp + 0x10]
10014fa8  push edx
10014fa9  mov edx, dword ptr [ebp]
10014fac  push eax
10014fad  push ecx
10014fae  push edx
10014faf  call 0x10015970
10014fb4  mov ebx, dword ptr [esp + 0x30]
10014fb8  mov eax, dword ptr [esp + 0x24]
10014fbc  add esp, 0x10
10014fbf  mov dword ptr [ebp + 0x20], 0xfffffff6
10014fc6  mov ecx, dword ptr [esp + 0x18]
10014fca  add ebp, 0x44
10014fcd  dec ecx
10014fce  mov dword ptr [esp + 0x18], ecx
10014fd2  jne 0x10014e20
10014fd8  mov eax, dword ptr [esp + 0x1c]
10014fdc  mov ecx, dword ptr [0x1003b9b0]
10014fe2  inc eax
10014fe3  add ebx, 0x24
10014fe6  cmp eax, ecx
10014fe8  mov dword ptr [esp + 0x1c], eax
10014fec  mov dword ptr [esp + 0x20], ebx
10014ff0  jl 0x10014de1
10014ff6  mov dword ptr [0x1003ba48], 0
10015000  mov dword ptr [0x1003ba44], 0
1001500a  mov dword ptr [0x1003ba40], 0
10015014  mov eax, 0x1003ba60
10015019  jmp 0x1001511d
1001501e  mov ax, word ptr [0x1003ba34]
10015024  cmp ax, bp
10015027  jle 0x10015244
1001502d  push ebp
1001502e  push eax
1001502f  call 0x10001370
10015034  add esp, 8
10015037  cmp eax, ebp
10015039  je 0x10015244
1001503f  fild dword ptr [eax + 0x26]
10015042  mov edx, dword ptr [0x1003b998]
10015048  mov ebx, ebp
1001504a  cmp edx, ebp
1001504c  fstp dword ptr [0x1003ba40]
10015052  fild dword ptr [eax + 0x2a]
10015055  fstp dword ptr [0x1003ba44]
1001505b  fild dword ptr [eax + 0x2e]
1001505e  fstp dword ptr [0x1003ba48]
10015064  jle 0x10015107
1001506a  mov eax, dword ptr [0x1003b9ac]
1001506f  lea esi, [eax + 0x2c]
10015072  test byte ptr [esi - 0x2a], 2
10015076  jne 0x100150f5
10015078  fld dword ptr [0x1003ba40]
1001507e  call 0x10019e30
10015083  add eax, dword ptr [esi]
10015085  mov dword ptr [esi - 0x18], eax
10015088  fld dword ptr [0x1003ba40]
1001508e  call 0x10019e30
10015093  mov ecx, dword ptr [esi + 0xc]
10015096  add ecx, eax
10015098  mov dword ptr [esi - 0xc], ecx
1001509b  fld dword ptr [0x1003ba48]
100150a1  call 0x10019e30
100150a6  mov edx, dword ptr [esi + 8]
100150a9  add edx, eax
100150ab  mov dword ptr [esi - 0x10], edx
100150ae  fld dword ptr [0x1003ba48]
100150b4  call 0x10019e30
100150b9  mov ecx, dword ptr [esi + 0x14]
100150bc  mov edi, dword ptr [esi + 4]
100150bf  add ecx, eax
100150c1  mov dword ptr [esi - 4], ecx
100150c4  fld dword ptr [0x1003ba44]
100150ca  call 0x10019e30
100150cf  add eax, edi
100150d1  mov dword ptr [esi - 0x14], eax
100150d4  mov eax, dword ptr [esi + 0x10]
100150d7  cmp edi, eax
100150d9  je 0x100150ee
100150db  fld dword ptr [0x1003ba44]
100150e1  call 0x10019e30
100150e6  add eax, dword ptr [esi + 0x10]
100150e9  mov dword ptr [esi - 8], eax
100150ec  jmp 0x100150f5
100150ee  mov dword ptr [esi - 8], 0xfffffff6
100150f5  mov edx, dword ptr [0x1003b998]
100150fb  add esi, 0x44
100150fe  inc ebx
100150ff  cmp ebx, edx
10015101  jl 0x10015072
10015107  mov ecx, 1
1001510c  mov dword ptr [0x1003bd44], ebp
10015112  mov dword ptr [0x1003bd48], edx
10015118  mov eax, 0x1003bd40
1001511d  test byte ptr [0x1001bbb8], 1
10015124  je 0x10015244
1001512a  test ecx, ecx
1001512c  jle 0x100151f6
10015132  add eax, 0x18
10015135  mov ebx, ecx
10015137  mov edx, dword ptr [eax - 0x14]
1001513a  mov edi, dword ptr [0x1003b9ac]
10015140  mov esi, dword ptr [eax - 0x10]
10015143  mov ecx, edx
10015145  shl ecx, 4
10015148  add ecx, edx
1001514a  cmp edx, esi
1001514c  lea ecx, [edi + ecx*4]
1001514f  mov edi, 1
10015154  jge 0x100151ec
1001515a  add ecx, 0x20
1001515d  sub esi, edx
1001515f  test byte ptr [ecx - 0x1e], 2
10015163  jne 0x100151e2
10015165  test edi, edi
10015167  je 0x10015197
10015169  lea edx, [ecx - 0xc]
1001516c  lea edi, [eax - 0xc]
1001516f  mov ebp, dword ptr [edx]
10015171  mov dword ptr [edi], ebp
10015173  mov ebp, dword ptr [edx + 4]
10015176  mov dword ptr [edi + 4], ebp
10015179  mov edx, dword ptr [edx + 8]
1001517c  mov dword ptr [edi + 8], edx
1001517f  mov edx, ecx
10015181  mov edi, eax
10015183  mov ebp, dword ptr [edx]
10015185  mov dword ptr [edi], ebp
10015187  mov ebp, dword ptr [edx + 4]
1001518a  mov dword ptr [edi + 4], ebp
1001518d  mov edx, dword ptr [edx + 8]
10015190  mov dword ptr [edi + 8], edx
10015193  xor edi, edi
10015195  jmp 0x100151e2
10015197  mov edx, dword ptr [ecx]
10015199  mov ebp, dword ptr [eax]
1001519b  cmp edx, ebp
1001519d  jge 0x100151a1
1001519f  mov dword ptr [eax], edx
100151a1  mov edx, dword ptr [ecx - 0xc]
100151a4  mov ebp, dword ptr [eax - 0xc]
100151a7  cmp edx, ebp
100151a9  jle 0x100151ae
100151ab  mov dword ptr [eax - 0xc], edx
100151ae  mov edx, dword ptr [ecx + 4]
100151b1  mov ebp, dword ptr [eax + 4]
100151b4  cmp edx, ebp
100151b6  jge 0x100151bb
100151b8  mov dword ptr [eax + 4], edx
100151bb  mov edx, dword ptr [ecx - 8]
100151be  mov ebp, dword ptr [eax - 8]
100151c1  cmp edx, ebp
100151c3  jle 0x100151c8
100151c5  mov dword ptr [eax - 8], edx
100151c8  mov edx, dword ptr [ecx + 8]
100151cb  mov ebp, dword ptr [eax + 8]
100151ce  cmp edx, ebp
100151d0  jge 0x100151d5
100151d2  mov dword ptr [eax + 8], edx
100151d5  mov edx, dword ptr [ecx - 4]
100151d8  mov ebp, dword ptr [eax - 4]
100151db  cmp edx, ebp
100151dd  jle 0x100151e2
100151df  mov dword ptr [eax - 4], edx
100151e2  add ecx, 0x44
100151e5  dec esi
100151e6  jne 0x1001515f
100151ec  add eax, 0x24
100151ef  dec ebx
100151f0  jne 0x10015137
100151f6  mov eax, dword ptr [0x1003d1f0]
100151fb  mov ecx, dword ptr [eax + 0x5b4]
10015201  mov eax, dword ptr [eax + 0x330]
10015207  movsx edx, word ptr [ecx]
1001520a  mov eax, dword ptr [eax + edx*4]
1001520d  movsx ecx, word ptr [eax + 0x1a]
10015211  mov edx, dword ptr [eax + 0x1c]
10015214  mov eax, dword ptr [edx + ecx*4]
10015217  mov dword ptr [0x1003c9cc], 0
10015221  mov dword ptr [0x1003ba4c], eax
10015226  call 0x1000e520
1001522b  call 0x1000e490
10015230  mov ecx, dword ptr [esp + 0x28]
10015234  push 0
10015236  push ecx
10015237  mov dword ptr [0x1003bd30], eax
1001523c  call 0x10015250
10015241  add esp, 8
10015244  pop edi
10015245  pop esi
10015246  pop ebp
10015247  pop ebx
10015248  add esp, 0x28
1001524b  ret 
