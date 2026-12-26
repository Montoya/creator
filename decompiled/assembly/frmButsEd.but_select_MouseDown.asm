00565f70  push ebp 
00565f71  mov ebp, esp 
00565f73  sub esp, 0xc 
00565f76  push 0x402376 
00565f7b  mov eax, dword ptr fs:[0] 
00565f81  push eax 
00565f82  mov dword ptr fs:[0], esp 
00565f89  sub esp, 0x58 
00565f8c  push ebx 
00565f8d  push esi 
00565f8e  mov esi, dword ptr [ebp + 8] 
00565f91  push edi 
00565f92  mov eax, esi 
00565f94  and esi, 0xfffffffe 
00565f97  mov ecx, dword ptr [esi] 
00565f99  mov dword ptr [ebp - 0xc], esp 
00565f9c  and eax, 1 
00565f9f  mov dword ptr [ebp - 8], 0x4012b0 
00565fa6  push esi 
00565fa7  mov dword ptr [ebp - 4], eax 
00565faa  mov dword ptr [ebp + 8], esi 
00565fad  call dword ptr [ecx + 4] 
00565fb0  mov edi, dword ptr [0x5ea3c0] 
00565fb6  xor ebx, ebx 
00565fb8  push 0x5e017c 
00565fbd  lea edx, [ebp - 0x4c] 
00565fc0  mov dword ptr [ebp - 0x4c], ebx 
00565fc3  push edx 
00565fc4  mov dword ptr [ebp - 0x24], ebx 
00565fc7  mov dword ptr [ebp - 0x28], ebx 
00565fca  mov dword ptr [ebp - 0x2c], ebx 
00565fcd  mov dword ptr [ebp - 0x3c], ebx 
00565fd0  mov dword ptr [ebp - 0x50], ebx 
00565fd3  mov dword ptr [ebp - 0x44], 1 
00565fda  mov dword ptr [ebp - 0x4c], 0x8002 
00565fe1  call edi 
00565fe3  test ax, ax 
00565fe6  jne 0x5664ac 
00565fec  mov eax, dword ptr [ebp + 0xc] 
00565fef  cmp word ptr [eax], 1 
00565ff3  jne 0x565ffe 
00565ff5  mov word ptr [esi + 0x3e], bx 
00565ff9  jmp 0x5664ac 
00565ffe  lea ecx, [ebp - 0x24] 
00566001  push ecx 
00566002  lea edx, [ebp - 0x4c] 
00566005  push edx 
00566006  mov word ptr [esi + 0x3e], 0xffff 
0056600c  mov dword ptr [ebp - 0x44], ebx 
0056600f  mov dword ptr [ebp - 0x4c], 0x800b 
00566016  call edi 
00566018  test ax, ax 
0056601b  je 0x5664ac 
00566021  mov eax, dword ptr [esi] 
00566023  push esi 
00566024  call dword ptr [eax + 0x308] 
0056602a  push eax 
0056602b  lea ecx, [ebp - 0x28] 
0056602e  push ecx 
0056602f  call dword ptr [0x5ea358] __vbaObjSet
00566035  mov edi, eax 
00566037  mov edx, dword ptr [edi] 
00566039  lea eax, [ebp - 0x2c] 
0056603c  push eax 
0056603d  push 1 
0056603f  push edi 
00566040  call dword ptr [edx + 0x40] 
00566043  cmp eax, ebx 
00566045  jge 0x56605a 
00566047  push 0x40 
00566049  push 0x40dadc 
0056604e  push edi 
0056604f  mov edi, dword ptr [0x5ea324] 
00566055  push eax 
00566056  call edi 
00566058  jmp 0x566060 
0056605a  mov edi, dword ptr [0x5ea324] 
00566060  mov eax, dword ptr [ebp - 0x2c] 
00566063  mov ecx, dword ptr [eax] 
00566065  lea edx, [ebp - 0x50] 
00566068  push edx 
00566069  push eax 
0056606a  mov dword ptr [ebp - 0x5c], eax 
0056606d  call dword ptr [ecx + 0x98] 
00566073  cmp eax, ebx 
00566075  jge 0x566088 
00566077  mov ecx, dword ptr [ebp - 0x5c] 
0056607a  push 0x98 
0056607f  push 0x40d8e0 
00566084  push ecx 
00566085  push eax 
00566086  call edi 
00566088  xor edx, edx 
0056608a  cmp word ptr [ebp - 0x50], -1 
0056608f  lea eax, [ebp - 0x2c] 
00566092  sete dl 
00566095  push eax 
00566096  lea ecx, [ebp - 0x28] 
00566099  push ecx 
0056609a  push 2 
0056609c  neg edx 
0056609e  mov dword ptr [ebp - 0x64], edx 
005660a1  call dword ptr [0x5ea300] __vbaFreeObjList
005660a7  add esp, 0xc 
005660aa  cmp word ptr [ebp - 0x64], bx 
005660ae  je 0x5662ae 
005660b4  mov edx, dword ptr [esi] 
005660b6  push esi 
005660b7  call dword ptr [edx + 0x308] 
005660bd  push eax 
005660be  lea eax, [ebp - 0x28] 
005660c1  push eax 
005660c2  call dword ptr [0x5ea358] __vbaObjSet
005660c8  lea edx, [ebp - 0x2c] 
005660cb  push edx 
005660cc  mov ebx, eax 
005660ce  mov ecx, dword ptr [ebx] 
005660d0  push 1 
005660d2  push ebx 
005660d3  call dword ptr [ecx + 0x40] 
005660d6  test eax, eax 
005660d8  jge 0x5660e5 
005660da  push 0x40 
005660dc  push 0x40dadc 
005660e1  push ebx 
005660e2  push eax 
005660e3  call edi 
005660e5  mov eax, dword ptr [ebp - 0x2c] 
005660e8  mov ecx, dword ptr [eax] 
005660ea  push 0 
005660ec  push eax 
005660ed  mov ebx, eax 
005660ef  call dword ptr [ecx + 0x9c] 
005660f5  test eax, eax 
005660f7  jge 0x566107 
005660f9  push 0x9c 
005660fe  push 0x40d8e0 
00566103  push ebx 
00566104  push eax 
00566105  call edi 
00566107  lea edx, [ebp - 0x2c] 
0056610a  push edx 
0056610b  lea eax, [ebp - 0x28] 
0056610e  push eax 
0056610f  push 2 
00566111  call dword ptr [0x5ea300] __vbaFreeObjList
00566117  mov ecx, dword ptr [esi] 
00566119  add esp, 0xc 
0056611c  push esi 
0056611d  call dword ptr [ecx + 0x308] 
00566123  push eax 
00566124  lea edx, [ebp - 0x28] 
00566127  push edx 
00566128  call dword ptr [0x5ea358] __vbaObjSet
0056612e  lea ecx, [ebp - 0x2c] 
00566131  push ecx 
00566132  mov ebx, eax 
00566134  mov eax, dword ptr [ebx] 
00566136  push 2 
00566138  push ebx 
00566139  call dword ptr [eax + 0x40] 
0056613c  test eax, eax 
0056613e  jge 0x56614b 
00566140  push 0x40 
00566142  push 0x40dadc 
00566147  push ebx 
00566148  push eax 
00566149  call edi 
0056614b  mov eax, dword ptr [ebp - 0x2c] 
0056614e  mov edx, dword ptr [eax] 
00566150  push 0 
00566152  push eax 
00566153  mov ebx, eax 
00566155  call dword ptr [edx + 0x9c] 
0056615b  test eax, eax 
0056615d  jge 0x56616d 
0056615f  push 0x9c 
00566164  push 0x40d8e0 
00566169  push ebx 
0056616a  push eax 
0056616b  call edi 
0056616d  lea eax, [ebp - 0x2c] 
00566170  push eax 
00566171  lea ecx, [ebp - 0x28] 
00566174  push ecx 
00566175  push 2 
00566177  call dword ptr [0x5ea300] __vbaFreeObjList
0056617d  mov edx, dword ptr [esi] 
0056617f  add esp, 0xc 
00566182  push esi 
00566183  call dword ptr [edx + 0x308] 
00566189  push eax 
0056618a  lea eax, [ebp - 0x28] 
0056618d  push eax 
0056618e  call dword ptr [0x5ea358] __vbaObjSet
00566194  lea edx, [ebp - 0x2c] 
00566197  push edx 
00566198  mov ebx, eax 
0056619a  mov ecx, dword ptr [ebx] 
0056619c  push 3 
0056619e  push ebx 
0056619f  call dword ptr [ecx + 0x40] 
005661a2  test eax, eax 
005661a4  jge 0x5661b1 
005661a6  push 0x40 
005661a8  push 0x40dadc 
005661ad  push ebx 
005661ae  push eax 
005661af  call edi 
005661b1  mov eax, dword ptr [ebp - 0x2c] 
005661b4  mov ecx, dword ptr [eax] 
005661b6  push 0 
005661b8  push eax 
005661b9  mov ebx, eax 
005661bb  call dword ptr [ecx + 0x9c] 
005661c1  test eax, eax 
005661c3  jge 0x5661d3 
005661c5  push 0x9c 
005661ca  push 0x40d8e0 
005661cf  push ebx 
005661d0  push eax 
005661d1  call edi 
005661d3  lea edx, [ebp - 0x2c] 
005661d6  push edx 
005661d7  lea eax, [ebp - 0x28] 
005661da  push eax 
005661db  push 2 
005661dd  call dword ptr [0x5ea300] __vbaFreeObjList
005661e3  mov ecx, dword ptr [esi] 
005661e5  add esp, 0xc 
005661e8  push esi 
005661e9  call dword ptr [ecx + 0x308] 
005661ef  push eax 
005661f0  lea edx, [ebp - 0x28] 
005661f3  push edx 
005661f4  call dword ptr [0x5ea358] __vbaObjSet
005661fa  lea ecx, [ebp - 0x2c] 
005661fd  push ecx 
005661fe  mov ebx, eax 
00566200  mov eax, dword ptr [ebx] 
00566202  push 4 
00566204  push ebx 
00566205  call dword ptr [eax + 0x40] 
00566208  test eax, eax 
0056620a  jge 0x566217 
0056620c  push 0x40 
0056620e  push 0x40dadc 
00566213  push ebx 
00566214  push eax 
00566215  call edi 
00566217  mov eax, dword ptr [ebp - 0x2c] 
0056621a  mov edx, dword ptr [eax] 
0056621c  push 0 
0056621e  push eax 
0056621f  mov ebx, eax 
00566221  call dword ptr [edx + 0x9c] 
00566227  test eax, eax 
00566229  jge 0x566239 
0056622b  push 0x9c 
00566230  push 0x40d8e0 
00566235  push ebx 
00566236  push eax 
00566237  call edi 
00566239  mov ebx, dword ptr [0x5ea300] 
0056623f  lea eax, [ebp - 0x2c] 
00566242  push eax 
00566243  lea ecx, [ebp - 0x28] 
00566246  push ecx 
00566247  push 2 
00566249  call ebx 
0056624b  mov edx, dword ptr [esi] 
0056624d  add esp, 0xc 
00566250  push esi 
00566251  call dword ptr [edx + 0x308] 
00566257  push eax 
00566258  lea eax, [ebp - 0x28] 
0056625b  push eax 
0056625c  call dword ptr [0x5ea358] __vbaObjSet
00566262  lea edx, [ebp - 0x2c] 
00566265  push edx 
00566266  mov esi, eax 
00566268  mov ecx, dword ptr [esi] 
0056626a  push 6 
0056626c  push esi 
0056626d  call dword ptr [ecx + 0x40] 
00566270  test eax, eax 
00566272  jge 0x56627f 
00566274  push 0x40 
00566276  push 0x40dadc 
0056627b  push esi 
0056627c  push eax 
0056627d  call edi 
0056627f  mov eax, dword ptr [ebp - 0x2c] 
00566282  mov ecx, dword ptr [eax] 
00566284  push 0 
00566286  push eax 
00566287  mov esi, eax 
00566289  call dword ptr [ecx + 0x9c] 
0056628f  test eax, eax 
00566291  jge 0x5662a1 
00566293  push 0x9c 
00566298  push 0x40d8e0 
0056629d  push esi 
0056629e  push eax 
0056629f  call edi 
005662a1  lea edx, [ebp - 0x2c] 
005662a4  push edx 
005662a5  lea eax, [ebp - 0x28] 
005662a8  push eax 
005662a9  jmp 0x5664a3 
005662ae  mov ecx, dword ptr [esi] 
005662b0  push esi 
005662b1  call dword ptr [ecx + 0x308] 
005662b7  push eax 
005662b8  lea edx, [ebp - 0x28] 
005662bb  push edx 
005662bc  call dword ptr [0x5ea358] __vbaObjSet
005662c2  lea ecx, [ebp - 0x2c] 
005662c5  push ecx 
005662c6  mov ebx, eax 
005662c8  mov eax, dword ptr [ebx] 
005662ca  push 1 
005662cc  push ebx 
005662cd  call dword ptr [eax + 0x40] 
005662d0  test eax, eax 
005662d2  jge 0x5662df 
005662d4  push 0x40 
005662d6  push 0x40dadc 
005662db  push ebx 
005662dc  push eax 
005662dd  call edi 
005662df  mov eax, dword ptr [ebp - 0x2c] 
005662e2  mov edx, dword ptr [eax] 
005662e4  push -1 
005662e6  push eax 
005662e7  mov ebx, eax 
005662e9  call dword ptr [edx + 0x9c] 
005662ef  test eax, eax 
005662f1  jge 0x566301 
005662f3  push 0x9c 
005662f8  push 0x40d8e0 
005662fd  push ebx 
005662fe  push eax 
005662ff  call edi 
00566301  lea eax, [ebp - 0x2c] 
00566304  push eax 
00566305  lea ecx, [ebp - 0x28] 
00566308  push ecx 
00566309  push 2 
0056630b  call dword ptr [0x5ea300] __vbaFreeObjList
00566311  mov edx, dword ptr [esi] 
00566313  add esp, 0xc 
00566316  push esi 
00566317  call dword ptr [edx + 0x308] 
0056631d  push eax 
0056631e  lea eax, [ebp - 0x28] 
00566321  push eax 
00566322  call dword ptr [0x5ea358] __vbaObjSet
00566328  lea edx, [ebp - 0x2c] 
0056632b  push edx 
0056632c  mov ebx, eax 
0056632e  mov ecx, dword ptr [ebx] 
00566330  push 2 
00566332  push ebx 
00566333  call dword ptr [ecx + 0x40] 
00566336  test eax, eax 
00566338  jge 0x566345 
0056633a  push 0x40 
0056633c  push 0x40dadc 
00566341  push ebx 
00566342  push eax 
00566343  call edi 
00566345  mov eax, dword ptr [ebp - 0x2c] 
00566348  mov ecx, dword ptr [eax] 
0056634a  push -1 
0056634c  push eax 
0056634d  mov ebx, eax 
0056634f  call dword ptr [ecx + 0x9c] 
00566355  test eax, eax 
00566357  jge 0x566367 
00566359  push 0x9c 
0056635e  push 0x40d8e0 
00566363  push ebx 
00566364  push eax 
00566365  call edi 
00566367  lea edx, [ebp - 0x2c] 
0056636a  push edx 
0056636b  lea eax, [ebp - 0x28] 
0056636e  push eax 
0056636f  push 2 
00566371  call dword ptr [0x5ea300] __vbaFreeObjList
00566377  mov ecx, dword ptr [esi] 
00566379  add esp, 0xc 
0056637c  push esi 
0056637d  call dword ptr [ecx + 0x308] 
00566383  push eax 
00566384  lea edx, [ebp - 0x28] 
00566387  push edx 
00566388  call dword ptr [0x5ea358] __vbaObjSet
0056638e  lea ecx, [ebp - 0x2c] 
00566391  push ecx 
00566392  mov ebx, eax 
00566394  mov eax, dword ptr [ebx] 
00566396  push 3 
00566398  push ebx 
00566399  call dword ptr [eax + 0x40] 
0056639c  test eax, eax 
0056639e  jge 0x5663ab 
005663a0  push 0x40 
005663a2  push 0x40dadc 
005663a7  push ebx 
005663a8  push eax 
005663a9  call edi 
005663ab  mov eax, dword ptr [ebp - 0x2c] 
005663ae  mov edx, dword ptr [eax] 
005663b0  push -1 
005663b2  push eax 
005663b3  mov ebx, eax 
005663b5  call dword ptr [edx + 0x9c] 
005663bb  test eax, eax 
005663bd  jge 0x5663cd 
005663bf  push 0x9c 
005663c4  push 0x40d8e0 
005663c9  push ebx 
005663ca  push eax 
005663cb  call edi 
005663cd  lea eax, [ebp - 0x2c] 
005663d0  push eax 
005663d1  lea ecx, [ebp - 0x28] 
005663d4  push ecx 
005663d5  push 2 
005663d7  call dword ptr [0x5ea300] __vbaFreeObjList
005663dd  mov edx, dword ptr [esi] 
005663df  add esp, 0xc 
005663e2  push esi 
005663e3  call dword ptr [edx + 0x308] 
005663e9  push eax 
005663ea  lea eax, [ebp - 0x28] 
005663ed  push eax 
005663ee  call dword ptr [0x5ea358] __vbaObjSet
005663f4  lea edx, [ebp - 0x2c] 
005663f7  push edx 
005663f8  mov ebx, eax 
005663fa  mov ecx, dword ptr [ebx] 
005663fc  push 4 
005663fe  push ebx 
005663ff  call dword ptr [ecx + 0x40] 
00566402  test eax, eax 
00566404  jge 0x566411 
00566406  push 0x40 
00566408  push 0x40dadc 
0056640d  push ebx 
0056640e  push eax 
0056640f  call edi 
00566411  mov eax, dword ptr [ebp - 0x2c] 
00566414  mov ecx, dword ptr [eax] 
00566416  push -1 
00566418  push eax 
00566419  mov ebx, eax 
0056641b  call dword ptr [ecx + 0x9c] 
00566421  test eax, eax 
00566423  jge 0x566433 
00566425  push 0x9c 
0056642a  push 0x40d8e0 
0056642f  push ebx 
00566430  push eax 
00566431  call edi 
00566433  mov ebx, dword ptr [0x5ea300] 
00566439  lea edx, [ebp - 0x2c] 
0056643c  push edx 
0056643d  lea eax, [ebp - 0x28] 
00566440  push eax 
00566441  push 2 
00566443  call ebx 
00566445  mov ecx, dword ptr [esi] 
00566447  add esp, 0xc 
0056644a  push esi 
0056644b  call dword ptr [ecx + 0x308] 
00566451  push eax 
00566452  lea edx, [ebp - 0x28] 
00566455  push edx 
00566456  call dword ptr [0x5ea358] __vbaObjSet
0056645c  lea ecx, [ebp - 0x2c] 
0056645f  push ecx 
00566460  mov esi, eax 
00566462  mov eax, dword ptr [esi] 
00566464  push 6 
00566466  push esi 
00566467  call dword ptr [eax + 0x40] 
0056646a  test eax, eax 
0056646c  jge 0x566479 
0056646e  push 0x40 
00566470  push 0x40dadc 
00566475  push esi 
00566476  push eax 
00566477  call edi 
00566479  mov eax, dword ptr [ebp - 0x2c] 
0056647c  mov edx, dword ptr [eax] 
0056647e  push -1 
00566480  push eax 
00566481  mov esi, eax 
00566483  call dword ptr [edx + 0x9c] 
00566489  test eax, eax 
0056648b  jge 0x56649b 
0056648d  push 0x9c 
00566492  push 0x40d8e0 
00566497  push esi 
00566498  push eax 
00566499  call edi 
0056649b  lea eax, [ebp - 0x2c] 
0056649e  push eax 
0056649f  lea ecx, [ebp - 0x28] 
005664a2  push ecx 
005664a3  push 2 
005664a5  call ebx 
005664a7  add esp, 0xc 
005664aa  xor ebx, ebx 
005664ac  mov dword ptr [ebp - 4], ebx 
005664af  push 0x5664dd 
005664b4  jmp 0x5664d3 
005664b6  lea edx, [ebp - 0x2c] 
005664b9  push edx 
005664ba  lea eax, [ebp - 0x28] 
005664bd  push eax 
005664be  push 2 
005664c0  call dword ptr [0x5ea300] __vbaFreeObjList
005664c6  add esp, 0xc 
005664c9  lea ecx, [ebp - 0x3c] 
005664cc  call dword ptr [0x5ea2d8] __vbaFreeVar
005664d2  ret  
005664d3  lea ecx, [ebp - 0x24] 
005664d6  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005664dc  ret  
005664dd  mov eax, dword ptr [ebp + 8] 
005664e0  mov ecx, dword ptr [eax] 
005664e2  push eax 
005664e3  call dword ptr [ecx + 8] 
005664e6  mov ecx, dword ptr [ebp - 0x14] 
005664e9  mov eax, dword ptr [ebp - 4] 
005664ec  pop edi 
005664ed  pop esi 
005664ee  mov dword ptr fs:[0], ecx 
005664f5  pop ebx 
005664f6  mov esp, ebp 
005664f8  pop ebp 
005664f9  ret 0x14 
005664fc  nop  
005664fd  nop  
005664fe  nop  
005664ff  nop  
