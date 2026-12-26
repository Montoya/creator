005a6f50  push ebp 
005a6f51  mov ebp, esp 
005a6f53  sub esp, 0xc 
005a6f56  push 0x402376 
005a6f5b  mov eax, dword ptr fs:[0] 
005a6f61  push eax 
005a6f62  mov dword ptr fs:[0], esp 
005a6f69  sub esp, 0xc4 
005a6f6f  push ebx 
005a6f70  push esi 
005a6f71  mov esi, dword ptr [ebp + 8] 
005a6f74  push edi 
005a6f75  mov eax, esi 
005a6f77  and esi, 0xfffffffe 
005a6f7a  mov ecx, dword ptr [esi] 
005a6f7c  mov dword ptr [ebp - 0xc], esp 
005a6f7f  and eax, 1 
005a6f82  mov dword ptr [ebp - 8], 0x401cd8 
005a6f89  push esi 
005a6f8a  mov dword ptr [ebp - 4], eax 
005a6f8d  mov dword ptr [ebp + 8], esi 
005a6f90  call dword ptr [ecx + 4] 
005a6f93  mov eax, dword ptr [0x5e05d8] 
005a6f98  xor ecx, ecx 
005a6f9a  cmp eax, ecx 
005a6f9c  mov dword ptr [ebp - 0x18], ecx 
005a6f9f  mov dword ptr [ebp - 0x1c], ecx 
005a6fa2  mov dword ptr [ebp - 0x2c], ecx 
005a6fa5  mov dword ptr [ebp - 0x3c], ecx 
005a6fa8  mov dword ptr [ebp - 0x4c], ecx 
005a6fab  jne 0x5a6fc2 
005a6fad  push 0x5e05d8 
005a6fb2  push 0x403f60 
005a6fb7  call dword ptr [0x5ea460] __vbaNew2
005a6fbd  mov eax, dword ptr [0x5e05d8] 
005a6fc2  mov edx, dword ptr [eax] 
005a6fc4  push eax 
005a6fc5  call dword ptr [edx + 0x304] 
005a6fcb  mov edi, dword ptr [0x5ea358] 
005a6fd1  push eax 
005a6fd2  lea eax, [ebp - 0x1c] 
005a6fd5  push eax 
005a6fd6  call edi 
005a6fd8  lea edx, [ebp - 0x18] 
005a6fdb  mov ebx, eax 
005a6fdd  mov ecx, dword ptr [ebx] 
005a6fdf  push edx 
005a6fe0  push ebx 
005a6fe1  call dword ptr [ecx + 0x1b8] 
005a6fe7  test eax, eax 
005a6fe9  jge 0x5a6ffd 
005a6feb  push 0x1b8 
005a6ff0  push 0x40d8e0 
005a6ff5  push ebx 
005a6ff6  push eax 
005a6ff7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6ffd  mov eax, dword ptr [ebp - 0x18] 
005a7000  push eax 
005a7001  push 0x411004 
005a7006  call dword ptr [0x5ea3bc] __vbaStrCmp
005a700c  mov ebx, eax 
005a700e  neg ebx 
005a7010  sbb ebx, ebx 
005a7012  neg ebx 
005a7014  lea ecx, [ebp - 0x18] 
005a7017  neg ebx 
005a7019  call dword ptr [0x5ea510] __vbaFreeStr
005a701f  lea ecx, [ebp - 0x1c] 
005a7022  call dword ptr [0x5ea514] __vbaFreeObj
005a7028  test bx, bx 
005a702b  je 0x5a7063 
005a702d  mov ecx, dword ptr [esi] 
005a702f  push esi 
005a7030  call dword ptr [ecx + 0x31c] 
005a7036  push eax 
005a7037  lea edx, [ebp - 0x1c] 
005a703a  push edx 
005a703b  call edi 
005a703d  mov ebx, eax 
005a703f  mov eax, dword ptr [ebx] 
005a7041  push 0 
005a7043  push ebx 
005a7044  call dword ptr [eax + 0x5c] 
005a7047  test eax, eax 
005a7049  jge 0x5a705a 
005a704b  push 0x5c 
005a704d  push 0x40e0fc 
005a7052  push ebx 
005a7053  push eax 
005a7054  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a705a  lea ecx, [ebp - 0x1c] 
005a705d  call dword ptr [0x5ea514] __vbaFreeObj
005a7063  mov eax, dword ptr [0x5e0588] 
005a7068  test eax, eax 
005a706a  jne 0x5a707c 
005a706c  push 0x5e0588 
005a7071  push 0x4090f8 
005a7076  call dword ptr [0x5ea460] __vbaNew2
005a707c  mov ebx, dword ptr [0x5e0588] 
005a7082  mov ecx, dword ptr [ebx] 
005a7084  lea edx, [ebp - 0x2c] 
005a7087  push edx 
005a7088  push ebx 
005a7089  call dword ptr [ecx + 0x754] 
005a708f  test eax, eax 
005a7091  jge 0x5a70a5 
005a7093  push 0x754 
005a7098  push 0x40cc9c 
005a709d  push ebx 
005a709e  push eax 
005a709f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a70a5  lea eax, [ebp - 0x2c] 
005a70a8  push eax 
005a70a9  call dword ptr [0x5ea2e8] __vbaStrVarMove
005a70af  mov dword ptr [ebp - 0x34], eax 
005a70b2  mov eax, 8 
005a70b7  mov dword ptr [ebp - 0x3c], eax 
005a70ba  mov dword ptr [ebp - 0x5c], eax 
005a70bd  mov eax, dword ptr [0x5e0588] 
005a70c2  test eax, eax 
005a70c4  mov ebx, 0x411568 
005a70c9  jne 0x5a70e0 
005a70cb  push 0x5e0588 
005a70d0  push 0x4090f8 
005a70d5  call dword ptr [0x5ea460] __vbaNew2
005a70db  mov eax, dword ptr [0x5e0588] 
005a70e0  mov edx, dword ptr [ebp - 0x3c] 
005a70e3  sub esp, 0x10 
005a70e6  mov ecx, esp 
005a70e8  mov dword ptr [ecx], edx 
005a70ea  mov edx, dword ptr [ebp - 0x38] 
005a70ed  mov dword ptr [ecx + 4], edx 
005a70f0  mov edx, dword ptr [ebp - 0x34] 
005a70f3  mov dword ptr [ecx + 8], edx 
005a70f6  mov edx, dword ptr [ebp - 0x30] 
005a70f9  mov dword ptr [ecx + 0xc], edx 
005a70fc  mov edx, dword ptr [ebp - 0x5c] 
005a70ff  sub esp, 0x10 
005a7102  mov ecx, esp 
005a7104  mov dword ptr [ecx], edx 
005a7106  mov edx, dword ptr [ebp - 0x58] 
005a7109  mov dword ptr [ecx + 4], edx 
005a710c  mov edx, dword ptr [ebp - 0x50] 
005a710f  push 2 
005a7111  mov dword ptr [ecx + 8], ebx 
005a7114  push 0x1e 
005a7116  mov dword ptr [ecx + 0xc], edx 
005a7119  mov ecx, dword ptr [eax] 
005a711b  push eax 
005a711c  call dword ptr [ecx + 0x34c] 
005a7122  push eax 
005a7123  lea edx, [ebp - 0x1c] 
005a7126  push edx 
005a7127  call edi 
005a7129  push eax 
005a712a  lea eax, [ebp - 0x4c] 
005a712d  push eax 
005a712e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a7134  add esp, 0x30 
005a7137  push eax 
005a7138  call dword ptr [0x5ea3e0] __vbaR4Var
005a713e  call dword ptr [0x5ea2d4] __vbaFpCDblR4
005a7144  fstp qword ptr [esi + 0xd0] 
005a714a  lea ecx, [ebp - 0x1c] 
005a714d  call dword ptr [0x5ea514] __vbaFreeObj
005a7153  lea ecx, [ebp - 0x4c] 
005a7156  push ecx 
005a7157  lea edx, [ebp - 0x3c] 
005a715a  push edx 
005a715b  lea eax, [ebp - 0x2c] 
005a715e  push eax 
005a715f  push 3 
005a7161  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a7167  fld qword ptr [esi + 0xd0] 
005a716d  fmul qword ptr [0x401c20] 
005a7173  add esp, 0x10 
005a7176  cmp dword ptr [0x5e0000], 0 
005a717d  jne 0x5a7187 
005a717f  fdiv qword ptr [0x401c28] 
005a7185  jmp 0x5a7198 
005a7187  push dword ptr [0x401c2c] 
005a718d  push dword ptr [0x401c28] 
005a7193  call 0x402394 
005a7198  fnstsw ax 
005a719a  test al, 0xd 
005a719c  jne 0x5a768c 
005a71a2  call dword ptr [0x5ea2f8] __vbaFpCDblR8
005a71a8  fstp qword ptr [ebp - 0x80] 
005a71ab  mov eax, dword ptr [ebp - 0x80] 
005a71ae  mov ecx, dword ptr [ebp - 0x7c] 
005a71b1  mov dword ptr [esi + 0xd0], eax 
005a71b7  mov dword ptr [esi + 0xd4], ecx 
005a71bd  cmp word ptr [0x5e0088], 0x400 
005a71c6  push ecx 
005a71c7  push eax 
005a71c8  jne 0x5a73fb 
005a71ce  call dword ptr [0x5ea2b4] rtcCos
005a71d4  fstp qword ptr [ebp - 0x64] 
005a71d7  mov ecx, dword ptr [esi] 
005a71d9  push esi 
005a71da  call dword ptr [ecx + 0x320] 
005a71e0  push eax 
005a71e1  lea edx, [ebp - 0x1c] 
005a71e4  push edx 
005a71e5  call edi 
005a71e7  fld qword ptr [ebp - 0x64] 
005a71ea  fmul qword ptr [0x401c10] 
005a71f0  mov ebx, dword ptr [eax] 
005a71f2  mov dword ptr [ebp - 0x68], eax 
005a71f5  fsubr qword ptr [0x401c30] 
005a71fb  fnstsw ax 
005a71fd  test al, 0xd 
005a71ff  jne 0x5a768c 
005a7205  call dword ptr [0x5ea4c0] __vbaFpI2
005a720b  movsx eax, ax 
005a720e  mov dword ptr [ebp - 0x84], eax 
005a7214  mov dword ptr [ebp - 0x8c], ebx 
005a721a  mov ebx, dword ptr [ebp - 0x68] 
005a721d  fild dword ptr [ebp - 0x84] 
005a7223  mov edx, dword ptr [ebp - 0x8c] 
005a7229  fstp dword ptr [ebp - 0x88] 
005a722f  mov ecx, dword ptr [ebp - 0x88] 
005a7235  push ecx 
005a7236  push ebx 
005a7237  call dword ptr [edx + 0x64] 
005a723a  test eax, eax 
005a723c  jge 0x5a724d 
005a723e  push 0x64 
005a7240  push 0x4113c0 
005a7245  push ebx 
005a7246  push eax 
005a7247  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a724d  lea ecx, [ebp - 0x1c] 
005a7250  call dword ptr [0x5ea514] __vbaFreeObj
005a7256  mov eax, dword ptr [esi + 0xd4] 
005a725c  mov ecx, dword ptr [esi + 0xd0] 
005a7262  push eax 
005a7263  push ecx 
005a7264  call dword ptr [0x5ea2a4] rtcSin
005a726a  fstp qword ptr [ebp - 0x64] 
005a726d  mov edx, dword ptr [esi] 
005a726f  push esi 
005a7270  call dword ptr [edx + 0x320] 
005a7276  push eax 
005a7277  lea eax, [ebp - 0x1c] 
005a727a  push eax 
005a727b  call edi 
005a727d  fld qword ptr [ebp - 0x64] 
005a7280  fmul qword ptr [0x401c10] 
005a7286  mov ebx, dword ptr [eax] 
005a7288  mov dword ptr [ebp - 0x68], eax 
005a728b  fsubr qword ptr [0x401c38] 
005a7291  fnstsw ax 
005a7293  test al, 0xd 
005a7295  jne 0x5a768c 
005a729b  call dword ptr [0x5ea4c0] __vbaFpI2
005a72a1  movsx ecx, ax 
005a72a4  mov dword ptr [ebp - 0x90], ecx 
005a72aa  mov dword ptr [ebp - 0x98], ebx 
005a72b0  mov ebx, dword ptr [ebp - 0x68] 
005a72b3  fild dword ptr [ebp - 0x90] 
005a72b9  mov eax, dword ptr [ebp - 0x98] 
005a72bf  fstp dword ptr [ebp - 0x94] 
005a72c5  mov edx, dword ptr [ebp - 0x94] 
005a72cb  push edx 
005a72cc  push ebx 
005a72cd  call dword ptr [eax + 0x6c] 
005a72d0  test eax, eax 
005a72d2  jge 0x5a72e3 
005a72d4  push 0x6c 
005a72d6  push 0x4113c0 
005a72db  push ebx 
005a72dc  push eax 
005a72dd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a72e3  lea ecx, [ebp - 0x1c] 
005a72e6  call dword ptr [0x5ea514] __vbaFreeObj
005a72ec  mov ecx, dword ptr [esi + 0xd4] 
005a72f2  mov edx, dword ptr [esi + 0xd0] 
005a72f8  push ecx 
005a72f9  push edx 
005a72fa  call dword ptr [0x5ea2b4] rtcCos
005a7300  fstp qword ptr [ebp - 0x64] 
005a7303  mov eax, dword ptr [esi] 
005a7305  push esi 
005a7306  call dword ptr [eax + 0x320] 
005a730c  push eax 
005a730d  lea ecx, [ebp - 0x1c] 
005a7310  push ecx 
005a7311  call edi 
005a7313  fld qword ptr [ebp - 0x64] 
005a7316  fmul qword ptr [0x401c40] 
005a731c  mov ebx, dword ptr [eax] 
005a731e  mov dword ptr [ebp - 0x68], eax 
005a7321  fsubr qword ptr [0x401c30] 
005a7327  fnstsw ax 
005a7329  test al, 0xd 
005a732b  jne 0x5a768c 
005a7331  call dword ptr [0x5ea4c0] __vbaFpI2
005a7337  movsx edx, ax 
005a733a  mov dword ptr [ebp - 0x9c], edx 
005a7340  mov dword ptr [ebp - 0xa4], ebx 
005a7346  mov ebx, dword ptr [ebp - 0x68] 
005a7349  fild dword ptr [ebp - 0x9c] 
005a734f  mov ecx, dword ptr [ebp - 0xa4] 
005a7355  fstp dword ptr [ebp - 0xa0] 
005a735b  mov eax, dword ptr [ebp - 0xa0] 
005a7361  push eax 
005a7362  push ebx 
005a7363  call dword ptr [ecx + 0x74] 
005a7366  test eax, eax 
005a7368  jge 0x5a7379 
005a736a  push 0x74 
005a736c  push 0x4113c0 
005a7371  push ebx 
005a7372  push eax 
005a7373  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7379  mov ebx, dword ptr [0x5ea514] 
005a737f  lea ecx, [ebp - 0x1c] 
005a7382  call ebx 
005a7384  mov edx, dword ptr [esi + 0xd4] 
005a738a  mov eax, dword ptr [esi + 0xd0] 
005a7390  push edx 
005a7391  push eax 
005a7392  call dword ptr [0x5ea2a4] rtcSin
005a7398  fstp qword ptr [ebp - 0x64] 
005a739b  mov ecx, dword ptr [esi] 
005a739d  push esi 
005a739e  call dword ptr [ecx + 0x320] 
005a73a4  push eax 
005a73a5  lea edx, [ebp - 0x1c] 
005a73a8  push edx 
005a73a9  call edi 
005a73ab  fld qword ptr [ebp - 0x64] 
005a73ae  fmul qword ptr [0x401c40] 
005a73b4  mov esi, eax 
005a73b6  mov edi, dword ptr [esi] 
005a73b8  fsubr qword ptr [0x401c38] 
005a73be  fnstsw ax 
005a73c0  test al, 0xd 
005a73c2  jne 0x5a768c 
005a73c8  call dword ptr [0x5ea4c0] __vbaFpI2
005a73ce  movsx eax, ax 
005a73d1  mov dword ptr [ebp - 0xa8], eax 
005a73d7  fild dword ptr [ebp - 0xa8] 
005a73dd  fstp dword ptr [ebp - 0xac] 
005a73e3  mov ecx, dword ptr [ebp - 0xac] 
005a73e9  push ecx 
005a73ea  push esi 
005a73eb  call dword ptr [edi + 0x7c] 
005a73ee  test eax, eax 
005a73f0  jge 0x5a762e 
005a73f6  jmp 0x5a761f 
005a73fb  call dword ptr [0x5ea2b4] rtcCos
005a7401  fstp qword ptr [ebp - 0x64] 
005a7404  mov edx, dword ptr [esi] 
005a7406  push esi 
005a7407  call dword ptr [edx + 0x320] 
005a740d  push eax 
005a740e  lea eax, [ebp - 0x1c] 
005a7411  push eax 
005a7412  call edi 
005a7414  fld qword ptr [ebp - 0x64] 
005a7417  fmul qword ptr [0x401c48] 
005a741d  mov ebx, dword ptr [eax] 
005a741f  mov dword ptr [ebp - 0x68], eax 
005a7422  fsubr qword ptr [0x401c50] 
005a7428  fnstsw ax 
005a742a  test al, 0xd 
005a742c  jne 0x5a768c 
005a7432  call dword ptr [0x5ea4c0] __vbaFpI2
005a7438  movsx ecx, ax 
005a743b  mov dword ptr [ebp - 0xb0], ecx 
005a7441  mov dword ptr [ebp - 0xb8], ebx 
005a7447  mov ebx, dword ptr [ebp - 0x68] 
005a744a  fild dword ptr [ebp - 0xb0] 
005a7450  mov eax, dword ptr [ebp - 0xb8] 
005a7456  fstp dword ptr [ebp - 0xb4] 
005a745c  mov edx, dword ptr [ebp - 0xb4] 
005a7462  push edx 
005a7463  push ebx 
005a7464  call dword ptr [eax + 0x64] 
005a7467  test eax, eax 
005a7469  jge 0x5a747a 
005a746b  push 0x64 
005a746d  push 0x4113c0 
005a7472  push ebx 
005a7473  push eax 
005a7474  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a747a  lea ecx, [ebp - 0x1c] 
005a747d  call dword ptr [0x5ea514] __vbaFreeObj
005a7483  mov ecx, dword ptr [esi + 0xd4] 
005a7489  mov edx, dword ptr [esi + 0xd0] 
005a748f  push ecx 
005a7490  push edx 
005a7491  call dword ptr [0x5ea2a4] rtcSin
005a7497  fstp qword ptr [ebp - 0x64] 
005a749a  mov eax, dword ptr [esi] 
005a749c  push esi 
005a749d  call dword ptr [eax + 0x320] 
005a74a3  push eax 
005a74a4  lea ecx, [ebp - 0x1c] 
005a74a7  push ecx 
005a74a8  call edi 
005a74aa  fld qword ptr [ebp - 0x64] 
005a74ad  fmul qword ptr [0x401c48] 
005a74b3  mov ebx, dword ptr [eax] 
005a74b5  mov dword ptr [ebp - 0x68], eax 
005a74b8  fsubr qword ptr [0x401c58] 
005a74be  fnstsw ax 
005a74c0  test al, 0xd 
005a74c2  jne 0x5a768c 
005a74c8  call dword ptr [0x5ea4c0] __vbaFpI2
005a74ce  movsx edx, ax 
005a74d1  mov dword ptr [ebp - 0xbc], edx 
005a74d7  mov dword ptr [ebp - 0xc4], ebx 
005a74dd  mov ebx, dword ptr [ebp - 0x68] 
005a74e0  fild dword ptr [ebp - 0xbc] 
005a74e6  mov ecx, dword ptr [ebp - 0xc4] 
005a74ec  fstp dword ptr [ebp - 0xc0] 
005a74f2  mov eax, dword ptr [ebp - 0xc0] 
005a74f8  push eax 
005a74f9  push ebx 
005a74fa  call dword ptr [ecx + 0x6c] 
005a74fd  test eax, eax 
005a74ff  jge 0x5a7510 
005a7501  push 0x6c 
005a7503  push 0x4113c0 
005a7508  push ebx 
005a7509  push eax 
005a750a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a7510  lea ecx, [ebp - 0x1c] 
005a7513  call dword ptr [0x5ea514] __vbaFreeObj
005a7519  mov edx, dword ptr [esi + 0xd4] 
005a751f  mov eax, dword ptr [esi + 0xd0] 
005a7525  push edx 
005a7526  push eax 
005a7527  call dword ptr [0x5ea2b4] rtcCos
005a752d  fstp qword ptr [ebp - 0x64] 
005a7530  mov ecx, dword ptr [esi] 
005a7532  push esi 
005a7533  call dword ptr [ecx + 0x320] 
005a7539  push eax 
005a753a  lea edx, [ebp - 0x1c] 
005a753d  push edx 
005a753e  call edi 
005a7540  fld qword ptr [ebp - 0x64] 
005a7543  fmul qword ptr [0x401c60] 
005a7549  mov ebx, dword ptr [eax] 
005a754b  mov dword ptr [ebp - 0x68], eax 
005a754e  fsubr qword ptr [0x401c50] 
005a7554  fnstsw ax 
005a7556  test al, 0xd 
005a7558  jne 0x5a768c 
005a755e  call dword ptr [0x5ea4c0] __vbaFpI2
005a7564  movsx eax, ax 
005a7567  mov dword ptr [ebp - 0xc8], eax 
005a756d  mov dword ptr [ebp - 0xd0], ebx 
005a7573  mov ebx, dword ptr [ebp - 0x68] 
005a7576  fild dword ptr [ebp - 0xc8] 
005a757c  mov edx, dword ptr [ebp - 0xd0] 
005a7582  fstp dword ptr [ebp - 0xcc] 
005a7588  mov ecx, dword ptr [ebp - 0xcc] 
005a758e  push ecx 
005a758f  push ebx 
005a7590  call dword ptr [edx + 0x74] 
005a7593  test eax, eax 
005a7595  jge 0x5a75a6 
005a7597  push 0x74 
005a7599  push 0x4113c0 
005a759e  push ebx 
005a759f  push eax 
005a75a0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a75a6  mov ebx, dword ptr [0x5ea514] 
005a75ac  lea ecx, [ebp - 0x1c] 
005a75af  call ebx 
005a75b1  mov eax, dword ptr [esi + 0xd4] 
005a75b7  mov ecx, dword ptr [esi + 0xd0] 
005a75bd  push eax 
005a75be  push ecx 
005a75bf  call dword ptr [0x5ea2a4] rtcSin
005a75c5  fstp qword ptr [ebp - 0x64] 
005a75c8  mov edx, dword ptr [esi] 
005a75ca  push esi 
005a75cb  call dword ptr [edx + 0x320] 
005a75d1  push eax 
005a75d2  lea eax, [ebp - 0x1c] 
005a75d5  push eax 
005a75d6  call edi 
005a75d8  fld qword ptr [ebp - 0x64] 
005a75db  fmul qword ptr [0x401c60] 
005a75e1  mov esi, eax 
005a75e3  mov edi, dword ptr [esi] 
005a75e5  fsubr qword ptr [0x401c58] 
005a75eb  fnstsw ax 
005a75ed  test al, 0xd 
005a75ef  jne 0x5a768c 
005a75f5  call dword ptr [0x5ea4c0] __vbaFpI2
005a75fb  movsx ecx, ax 
005a75fe  mov dword ptr [ebp - 0xd4], ecx 
005a7604  fild dword ptr [ebp - 0xd4] 
005a760a  fstp dword ptr [ebp - 0xd8] 
005a7610  mov edx, dword ptr [ebp - 0xd8] 
005a7616  push edx 
005a7617  push esi 
005a7618  call dword ptr [edi + 0x7c] 
005a761b  test eax, eax 
005a761d  jge 0x5a762e 
005a761f  push 0x7c 
005a7621  push 0x4113c0 
005a7626  push esi 
005a7627  push eax 
005a7628  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a762e  lea ecx, [ebp - 0x1c] 
005a7631  call ebx 
005a7633  mov dword ptr [ebp - 4], 0 
005a763a  wait  
005a763b  push 0x5a766d 
005a7640  jmp 0x5a766c 
005a7642  lea ecx, [ebp - 0x18] 
005a7645  call dword ptr [0x5ea510] __vbaFreeStr
005a764b  lea ecx, [ebp - 0x1c] 
005a764e  call dword ptr [0x5ea514] __vbaFreeObj
005a7654  lea eax, [ebp - 0x4c] 
005a7657  push eax 
005a7658  lea ecx, [ebp - 0x3c] 
005a765b  push ecx 
005a765c  lea edx, [ebp - 0x2c] 
005a765f  push edx 
005a7660  push 3 
005a7662  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a7668  add esp, 0x10 
005a766b  ret  
005a766c  ret  
005a766d  mov eax, dword ptr [ebp + 8] 
005a7670  mov ecx, dword ptr [eax] 
005a7672  push eax 
005a7673  call dword ptr [ecx + 8] 
005a7676  mov ecx, dword ptr [ebp - 0x14] 
005a7679  mov eax, dword ptr [ebp - 4] 
005a767c  pop edi 
005a767d  pop esi 
005a767e  mov dword ptr fs:[0], ecx 
005a7685  pop ebx 
005a7686  mov esp, ebp 
005a7688  pop ebp 
005a7689  ret 4 
005a768c  jmp 0x40237c 
005a7691  nop  
005a7692  nop  
005a7693  nop  
005a7694  nop  
005a7695  nop  
005a7696  nop  
005a7697  nop  
005a7698  nop  
005a7699  nop  
005a769a  nop  
005a769b  nop  
005a769c  nop  
005a769d  nop  
005a769e  nop  
005a769f  nop  
