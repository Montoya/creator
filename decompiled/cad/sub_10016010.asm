10016010  sub esp, 0x1c
10016013  push ebx
10016014  push ebp
10016015  push esi
10016016  mov esi, dword ptr [esp + 0x2c]
1001601a  push edi
1001601b  xor edi, edi
1001601d  mov ax, word ptr [esi + 6]
10016021  push edi
10016022  push eax
10016023  mov dword ptr [esp + 0x1c], edi
10016027  call 0x10001370
1001602c  mov ecx, dword ptr [eax + 0x3a]
1001602f  add esp, 8
10016032  and ecx, 7
10016035  cmp cl, 2
10016038  jne 0x10016222
1001603e  mov cx, word ptr [esi + 6]
10016042  mov eax, dword ptr [0x1001bc58]
10016047  mov edx, ecx
10016049  and edx, 0xffff
1001604f  mov eax, dword ptr [eax + edx*4]
10016052  cmp eax, edi
10016054  je 0x10016078
10016056  mov edx, dword ptr [eax + 0x7c]
10016059  cmp edx, edi
1001605b  jle 0x10016078
1001605d  mov eax, dword ptr [eax + 0x80]
10016063  cmp eax, edi
10016065  je 0x10016078
10016067  add eax, 4
1001606a  mov dword ptr [esp + 0x18], edx
1001606e  mov dword ptr [esp + 0x14], eax
10016072  mov eax, dword ptr [esp + 0x1c]
10016076  jmp 0x1001609f
10016078  push 0x14
1001607a  push ecx
1001607b  call 0x10001370
10016080  add esp, 8
10016083  cmp eax, edi
10016085  mov dword ptr [esp + 0x1c], eax
10016089  je 0x10016097
1001608b  xor ecx, ecx
1001608d  mov cx, word ptr [eax + 4]
10016091  mov dword ptr [esp + 0x18], ecx
10016095  jmp 0x1001609f
10016097  mov dword ptr [esp + 0x18], 1
1001609f  mov ecx, dword ptr [esp + 0x18]
100160a3  mov dword ptr [esp + 0x24], edi
100160a7  cmp ecx, edi
100160a9  jle 0x1001623b
100160af  lea ebx, [eax + 0x12]
100160b2  mov dword ptr [esp + 0x28], ebx
100160b6  jmp 0x100160be
100160b8  mov esi, dword ptr [esp + 0x30]
100160bc  xor edi, edi
100160be  mov cx, word ptr [esi + 6]
100160c2  push edi
100160c3  push edi
100160c4  push 4
100160c6  push ecx
100160c7  call 0x100163a0
100160cc  mov ebp, eax
100160ce  add esp, 0x10
100160d1  cmp ebp, edi
100160d3  je 0x1001623b
100160d9  mov eax, dword ptr [esp + 0x14]
100160dd  mov esi, dword ptr [ebp + 0xc]
100160e0  cmp eax, edi
100160e2  mov word ptr [ebp + 2], di
100160e6  je 0x10016199
100160ec  add eax, 0x10
100160ef  lea ecx, [esi + 0x18]
100160f2  mov edx, eax
100160f4  mov edi, dword ptr [edx]
100160f6  mov dword ptr [ecx], edi
100160f8  mov edi, dword ptr [edx + 4]
100160fb  mov dword ptr [ecx + 4], edi
100160fe  mov edx, dword ptr [edx + 8]
10016101  mov dword ptr [ecx + 8], edx
10016104  mov ecx, eax
10016106  mov edx, esi
10016108  mov edi, dword ptr [ecx]
1001610a  mov dword ptr [edx], edi
1001610c  mov edi, dword ptr [ecx + 4]
1001610f  mov dword ptr [edx + 4], edi
10016112  mov edi, 1
10016117  mov ecx, dword ptr [ecx + 8]
1001611a  mov dword ptr [edx + 8], ecx
1001611d  mov edx, dword ptr [esp + 0x14]
10016121  cmp dword ptr [edx + 4], edi
10016124  jle 0x10016167
10016126  add eax, 0x14
10016129  mov ecx, dword ptr [eax - 8]
1001612c  cmp ecx, dword ptr [esi]
1001612e  jge 0x10016132
10016130  mov dword ptr [esi], ecx
10016132  mov ecx, dword ptr [eax - 8]
10016135  cmp ecx, dword ptr [esi + 0x18]
10016138  jle 0x1001613d
1001613a  mov dword ptr [esi + 0x18], ecx
1001613d  mov ecx, dword ptr [eax]
1001613f  cmp ecx, dword ptr [esi + 8]
10016142  jge 0x10016147
10016144  mov dword ptr [esi + 8], ecx
10016147  mov ecx, dword ptr [eax]
10016149  cmp ecx, dword ptr [esi + 0x20]
1001614c  jle 0x10016151
1001614e  mov dword ptr [esi + 0x20], ecx
10016151  mov ecx, dword ptr [eax - 4]
10016154  cmp ecx, dword ptr [esi + 4]
10016157  jge 0x1001615c
10016159  mov dword ptr [esi + 4], ecx
1001615c  mov ecx, dword ptr [edx + 4]
1001615f  inc edi
10016160  add eax, 0xc
10016163  cmp edi, ecx
10016165  jl 0x10016129
10016167  mov eax, dword ptr [esi + 4]
1001616a  mov ecx, dword ptr [esi]
1001616c  mov dword ptr [esi + 0x28], eax
1001616f  mov dword ptr [esi + 0x1c], eax
10016172  mov dword ptr [esi + 0x10], eax
10016175  mov eax, dword ptr [esi + 0x18]
10016178  lea edi, [esi + 8]
1001617b  mov dword ptr [esi + 0xc], eax
1001617e  mov dword ptr [esi + 0x24], ecx
10016181  mov ecx, dword ptr [esi + 0x20]
10016184  mov eax, dword ptr [edi]
10016186  mov dword ptr [esi + 0x2c], ecx
10016189  mov dword ptr [esi + 0x14], eax
1001618c  mov eax, dword ptr [edx]
1001618e  add edx, eax
10016190  mov dword ptr [esp + 0x14], edx
10016194  jmp 0x100162a2
10016199  cmp dword ptr [esp + 0x1c], edi
1001619d  jne 0x10016243
100161a3  mov ecx, dword ptr [esp + 0x30]
100161a7  mov dword ptr [esi + 0x28], edi
100161aa  mov dword ptr [esi + 0x24], edi
100161ad  mov dword ptr [esi + 0x1c], edi
100161b0  mov dword ptr [esi + 0x14], edi
100161b3  mov dword ptr [esi + 0x10], edi
100161b6  lea edi, [esi + 8]
100161b9  mov dword ptr [esi + 4], 0
100161c0  mov dword ptr [esi], 0
100161c6  mov dword ptr [edi], 0
100161cc  mov eax, dword ptr [ecx + 0x1a]
100161cf  mov dword ptr [esi + 0x18], eax
100161d2  mov dword ptr [esi + 0xc], eax
100161d5  mov eax, dword ptr [ecx + 0x22]
100161d8  mov dword ptr [esi + 0x2c], eax
100161db  mov dword ptr [esi + 0x20], eax
100161de  mov edx, dword ptr [ecx + 0x1a]
100161e1  mov eax, 1
100161e6  cmp edx, eax
100161e8  jle 0x100161f8
100161ea  cmp dword ptr [ecx + 0x1e], eax
100161ed  jle 0x100161f8
100161ef  cmp dword ptr [ecx + 0x22], eax
100161f2  jg 0x100162a2
100161f8  dec dword ptr [0x1003b998]
100161fe  mov eax, dword ptr [esp + 0x24]
10016202  mov ecx, dword ptr [esp + 0x18]
10016206  inc eax
10016207  add ebx, 0x30
1001620a  cmp eax, ecx
1001620c  mov dword ptr [esp + 0x24], eax
10016210  mov dword ptr [esp + 0x28], ebx
10016214  jl 0x100160b8
1001621a  pop edi
1001621b  pop esi
1001621c  pop ebp
1001621d  pop ebx
1001621e  add esp, 0x1c
10016221  ret 
10016222  mov eax, dword ptr [esi + 8]
10016225  cmp eax, edi
10016227  je 0x1001623b
10016229  add esi, eax
1001622b  push esi
1001622c  call 0x10016010
10016231  mov eax, dword ptr [esi + 0xc]
10016234  add esp, 4
10016237  cmp eax, edi
10016239  jne 0x10016229
1001623b  pop edi
1001623c  pop esi
1001623d  pop ebp
1001623e  pop ebx
1001623f  add esp, 0x1c
10016242  ret 
10016243  mov eax, dword ptr [ebx]
10016245  lea edi, [esi + 8]
10016248  mov dword ptr [esi + 0x24], eax
1001624b  mov dword ptr [esi], eax
1001624d  mov edx, dword ptr [ebx - 0xc]
10016250  mov eax, dword ptr [ebx]
10016252  add eax, edx
10016254  mov dword ptr [esi + 0x18], eax
10016257  mov dword ptr [esi + 0xc], eax
1001625a  mov eax, dword ptr [ebx + 4]
1001625d  mov dword ptr [esi + 0x28], eax
10016260  mov dword ptr [esi + 0x1c], eax
10016263  mov dword ptr [esi + 0x10], eax
10016266  mov dword ptr [esi + 4], eax
10016269  mov eax, dword ptr [ebx + 8]
1001626c  mov dword ptr [esi + 0x14], eax
1001626f  mov dword ptr [edi], eax
10016271  mov ecx, dword ptr [ebx + 8]
10016274  mov edx, dword ptr [ebx - 4]
10016277  lea eax, [ecx + edx]
1001627a  mov dword ptr [esi + 0x2c], eax
1001627d  mov dword ptr [esi + 0x20], eax
10016280  mov ecx, dword ptr [ebx - 0xc]
10016283  mov eax, 1
10016288  cmp ecx, eax
1001628a  jle 0x100161f8
10016290  cmp dword ptr [ebx - 8], eax
10016293  jle 0x100161f8
10016299  cmp dword ptr [ebx - 4], eax
1001629c  jle 0x100161f8
100162a2  mov eax, dword ptr [ebp + 4]
100162a5  mov dword ptr [esp + 0x20], 0
100162ad  test eax, eax
100162af  jle 0x1001631e
100162b1  lea eax, [esp + 0x12]
100162b5  lea ecx, [esp + 0x12]
100162b9  push eax
100162ba  mov eax, dword ptr [esp + 0x34]
100162be  lea edx, [esp + 0x16]
100162c2  push ecx
100162c3  mov cx, word ptr [eax + 6]
100162c7  push edx
100162c8  push 0
100162ca  lea ebx, [edi - 4]
100162cd  push ecx
100162ce  push edi
100162cf  push ebx
100162d0  push esi
100162d1  call 0x10001260
100162d6  fld dword ptr [0x1003ba40]
100162dc  add esp, 0x20
100162df  call 0x10019e30
100162e4  sub dword ptr [esi], eax
100162e6  fld dword ptr [0x1003ba44]
100162ec  call 0x10019e30
100162f1  sub dword ptr [ebx], eax
100162f3  fld dword ptr [0x1003ba48]
100162f9  call 0x10019e30
100162fe  mov ecx, dword ptr [edi]
10016300  add esi, 0xc
10016303  sub ecx, eax
10016305  mov eax, dword ptr [esp + 0x20]
10016309  mov dword ptr [edi], ecx
1001630b  mov ecx, dword ptr [ebp + 4]
1001630e  add edi, 0xc
10016311  inc eax
10016312  cmp eax, ecx
10016314  mov dword ptr [esp + 0x20], eax
10016318  jl 0x100162b1
1001631a  mov ebx, dword ptr [esp + 0x28]
1001631e  mov edx, dword ptr [ebp + 4]
10016321  xor esi, esi
10016323  test edx, edx
10016325  jle 0x1001637b
10016327  xor eax, eax
10016329  mov ecx, dword ptr [ebp + 0xc]
1001632c  dec edx
1001632d  cmp esi, edx
1001632f  mov edx, ecx
10016331  je 0x10016337
10016333  lea edx, [eax + ecx + 0xc]
10016337  mov edi, dword ptr [edx]
10016339  mov edx, dword ptr [edx + 8]
1001633c  sub edi, dword ptr [eax + ecx]
1001633f  add eax, 0xc
10016342  mov dword ptr [esp + 0x28], edi
10016346  mov edi, dword ptr [eax + ecx - 4]
1001634a  fild dword ptr [esp + 0x28]
1001634e  mov ecx, dword ptr [ebp + 0x10]
10016351  sub edx, edi
10016353  mov dword ptr [esp + 0x28], edx
10016357  inc esi
10016358  fild dword ptr [esp + 0x28]
1001635c  fstp dword ptr [eax + ecx - 0xc]
10016360  mov edx, dword ptr [ebp + 0x10]
10016363  fchs 
10016365  mov dword ptr [eax + edx - 8], 0
1001636d  mov ecx, dword ptr [ebp + 0x10]
10016370  fstp dword ptr [eax + ecx - 4]
10016374  mov edx, dword ptr [ebp + 4]
10016377  cmp esi, edx
10016379  jl 0x10016329
1001637b  mov ecx, dword ptr [ebp + 0xc]
1001637e  lea edx, [ebp + 0x38]
10016381  lea eax, [ebp + 0x2c]
10016384  push edx
10016385  mov edx, dword ptr [ebp + 4]
10016388  push eax
10016389  push ecx
1001638a  push edx
1001638b  call 0x10015970
10016390  add esp, 0x10
10016393  jmp 0x100161fe
