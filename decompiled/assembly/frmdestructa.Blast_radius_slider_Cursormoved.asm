00554e70  push ebp 
00554e71  mov ebp, esp 
00554e73  sub esp, 0xc 
00554e76  push 0x402376 
00554e7b  mov eax, dword ptr fs:[0] 
00554e81  push eax 
00554e82  mov dword ptr fs:[0], esp 
00554e89  sub esp, 0xac 
00554e8f  push ebx 
00554e90  push esi 
00554e91  mov esi, dword ptr [ebp + 8] 
00554e94  push edi 
00554e95  mov eax, esi 
00554e97  and esi, 0xfffffffe 
00554e9a  mov ecx, dword ptr [esi] 
00554e9c  mov dword ptr [ebp - 0xc], esp 
00554e9f  and eax, 1 
00554ea2  mov dword ptr [ebp - 8], 0x401040 
00554ea9  push esi 
00554eaa  mov dword ptr [ebp - 4], eax 
00554ead  mov dword ptr [ebp + 8], esi 
00554eb0  call dword ptr [ecx + 4] 
00554eb3  xor edi, edi 
00554eb5  push 0x5e017c 
00554eba  lea edx, [ebp - 0x80] 
00554ebd  mov dword ptr [ebp - 0x80], edi 
00554ec0  push edx 
00554ec1  mov dword ptr [ebp - 0x24], edi 
00554ec4  mov dword ptr [ebp - 0x28], edi 
00554ec7  mov dword ptr [ebp - 0x2c], edi 
00554eca  mov dword ptr [ebp - 0x30], edi 
00554ecd  mov dword ptr [ebp - 0x34], edi 
00554ed0  mov dword ptr [ebp - 0x38], edi 
00554ed3  mov dword ptr [ebp - 0x3c], edi 
00554ed6  mov dword ptr [ebp - 0x40], edi 
00554ed9  mov dword ptr [ebp - 0x50], edi 
00554edc  mov dword ptr [ebp - 0x60], edi 
00554edf  mov dword ptr [ebp - 0x70], edi 
00554ee2  mov dword ptr [ebp - 0x90], edi 
00554ee8  mov dword ptr [ebp - 0x78], 1 
00554eef  mov dword ptr [ebp - 0x80], 0x8002 
00554ef6  call dword ptr [0x5ea49c] __vbaVarTstNe
00554efc  test ax, ax 
00554eff  je 0x555925 
00554f05  cmp word ptr [esi + 0x34], di 
00554f09  jne 0x554f63 
00554f0b  cmp dword ptr [0x5e0574], edi 
00554f11  jne 0x554f23 
00554f13  push 0x5e0574 
00554f18  push 0x402f1c 
00554f1d  call dword ptr [0x5ea460] __vbaNew2
00554f23  mov ebx, dword ptr [0x5e0574] 
00554f29  mov edx, 0x5e0458 
00554f2e  lea ecx, [ebp - 0x50] 
00554f31  call dword ptr [0x5ea4d0] __vbaVarCopy
00554f37  mov eax, dword ptr [ebx] 
00554f39  lea ecx, [ebp - 0x50] 
00554f3c  push ecx 
00554f3d  push ebx 
00554f3e  call dword ptr [eax + 0x6fc] 
00554f44  cmp eax, edi 
00554f46  jge 0x554f5a 
00554f48  push 0x6fc 
00554f4d  push 0x40cbb8 
00554f52  push ebx 
00554f53  push eax 
00554f54  call dword ptr [0x5ea324] __vbaHresultCheckObj
00554f5a  lea ecx, [ebp - 0x50] 
00554f5d  call dword ptr [0x5ea2d8] __vbaFreeVar
00554f63  mov edx, dword ptr [esi] 
00554f65  push edi 
00554f66  push 0x68030000 
00554f6b  push esi 
00554f6c  mov word ptr [esi + 0x34], 0xffff 
00554f72  call dword ptr [edx + 0x304] 
00554f78  mov edi, dword ptr [0x5ea358] 
00554f7e  push eax 
00554f7f  lea eax, [ebp - 0x28] 
00554f82  push eax 
00554f83  call edi 
00554f85  push eax 
00554f86  lea ecx, [ebp - 0x50] 
00554f89  push ecx 
00554f8a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00554f90  add esp, 0x10 
00554f93  push eax 
00554f94  call dword ptr [0x5ea450] __vbaI2Var
00554f9a  xor ebx, ebx 
00554f9c  cmp ax, 0xa 
00554fa0  setl bl 
00554fa3  lea ecx, [ebp - 0x28] 
00554fa6  neg ebx 
00554fa8  call dword ptr [0x5ea514] __vbaFreeObj
00554fae  lea ecx, [ebp - 0x50] 
00554fb1  call dword ptr [0x5ea2d8] __vbaFreeVar
00554fb7  test bx, bx 
00554fba  je 0x554fd6 
00554fbc  lea edx, [ebp - 0x80] 
00554fbf  lea ecx, [ebp - 0x24] 
00554fc2  mov dword ptr [ebp - 0x78], 1 
00554fc9  mov dword ptr [ebp - 0x80], 2 
00554fd0  call dword ptr [0x5ea2cc] __vbaVarMove
00554fd6  mov edx, dword ptr [esi] 
00554fd8  push 0 
00554fda  push 0x68030000 
00554fdf  push esi 
00554fe0  call dword ptr [edx + 0x304] 
00554fe6  push eax 
00554fe7  lea eax, [ebp - 0x2c] 
00554fea  push eax 
00554feb  call edi 
00554fed  push eax 
00554fee  lea ecx, [ebp - 0x60] 
00554ff1  push ecx 
00554ff2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00554ff8  add esp, 0x10 
00554ffb  push eax 
00554ffc  call dword ptr [0x5ea450] __vbaI2Var
00555002  mov edx, dword ptr [esi] 
00555004  xor ebx, ebx 
00555006  cmp ax, 0x14 
0055500a  setl bl 
0055500d  push 0 
0055500f  push 0x68030000 
00555014  push esi 
00555015  neg ebx 
00555017  call dword ptr [edx + 0x304] 
0055501d  push eax 
0055501e  lea eax, [ebp - 0x28] 
00555021  push eax 
00555022  call edi 
00555024  push eax 
00555025  lea ecx, [ebp - 0x50] 
00555028  push ecx 
00555029  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055502f  add esp, 0x10 
00555032  push eax 
00555033  call dword ptr [0x5ea450] __vbaI2Var
00555039  xor edx, edx 
0055503b  cmp ax, 0xa 
0055503f  setge dl 
00555042  lea eax, [ebp - 0x2c] 
00555045  push eax 
00555046  lea ecx, [ebp - 0x28] 
00555049  push ecx 
0055504a  push 2 
0055504c  neg edx 
0055504e  and ebx, edx 
00555050  call dword ptr [0x5ea300] __vbaFreeObjList
00555056  add esp, 0xc 
00555059  lea edx, [ebp - 0x60] 
0055505c  push edx 
0055505d  lea eax, [ebp - 0x50] 
00555060  push eax 
00555061  push 2 
00555063  call dword ptr [0x5ea2f0] __vbaFreeVarList
00555069  add esp, 0xc 
0055506c  test bx, bx 
0055506f  je 0x555088 
00555071  mov eax, 2 
00555076  lea edx, [ebp - 0x80] 
00555079  lea ecx, [ebp - 0x24] 
0055507c  mov dword ptr [ebp - 0x78], eax 
0055507f  mov dword ptr [ebp - 0x80], eax 
00555082  call dword ptr [0x5ea2cc] __vbaVarMove
00555088  mov ecx, dword ptr [esi] 
0055508a  push 0 
0055508c  push 0x68030000 
00555091  push esi 
00555092  call dword ptr [ecx + 0x304] 
00555098  push eax 
00555099  lea edx, [ebp - 0x2c] 
0055509c  push edx 
0055509d  call edi 
0055509f  push eax 
005550a0  lea eax, [ebp - 0x60] 
005550a3  push eax 
005550a4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005550aa  add esp, 0x10 
005550ad  push eax 
005550ae  call dword ptr [0x5ea450] __vbaI2Var
005550b4  mov ecx, dword ptr [esi] 
005550b6  xor ebx, ebx 
005550b8  cmp ax, 0x1e 
005550bc  setl bl 
005550bf  push 0 
005550c1  push 0x68030000 
005550c6  push esi 
005550c7  neg ebx 
005550c9  call dword ptr [ecx + 0x304] 
005550cf  push eax 
005550d0  lea edx, [ebp - 0x28] 
005550d3  push edx 
005550d4  call edi 
005550d6  push eax 
005550d7  lea eax, [ebp - 0x50] 
005550da  push eax 
005550db  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005550e1  add esp, 0x10 
005550e4  push eax 
005550e5  call dword ptr [0x5ea450] __vbaI2Var
005550eb  xor ecx, ecx 
005550ed  cmp ax, 0x14 
005550f1  setge cl 
005550f4  lea edx, [ebp - 0x2c] 
005550f7  push edx 
005550f8  lea eax, [ebp - 0x28] 
005550fb  push eax 
005550fc  push 2 
005550fe  neg ecx 
00555100  and ebx, ecx 
00555102  call dword ptr [0x5ea300] __vbaFreeObjList
00555108  add esp, 0xc 
0055510b  lea ecx, [ebp - 0x60] 
0055510e  push ecx 
0055510f  lea edx, [ebp - 0x50] 
00555112  push edx 
00555113  push 2 
00555115  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055511b  add esp, 0xc 
0055511e  test bx, bx 
00555121  je 0x55513d 
00555123  lea edx, [ebp - 0x80] 
00555126  lea ecx, [ebp - 0x24] 
00555129  mov dword ptr [ebp - 0x78], 5 
00555130  mov dword ptr [ebp - 0x80], 2 
00555137  call dword ptr [0x5ea2cc] __vbaVarMove
0055513d  mov eax, dword ptr [esi] 
0055513f  push 0 
00555141  push 0x68030000 
00555146  push esi 
00555147  call dword ptr [eax + 0x304] 
0055514d  push eax 
0055514e  lea ecx, [ebp - 0x28] 
00555151  push ecx 
00555152  call edi 
00555154  push eax 
00555155  lea edx, [ebp - 0x50] 
00555158  push edx 
00555159  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055515f  add esp, 0x10 
00555162  push eax 
00555163  call dword ptr [0x5ea450] __vbaI2Var
00555169  xor ebx, ebx 
0055516b  cmp ax, 0x1e 
0055516f  mov eax, dword ptr [esi] 
00555171  setge bl 
00555174  push 0 
00555176  push 0x68030000 
0055517b  push esi 
0055517c  neg ebx 
0055517e  call dword ptr [eax + 0x304] 
00555184  push eax 
00555185  lea ecx, [ebp - 0x2c] 
00555188  push ecx 
00555189  call edi 
0055518b  push eax 
0055518c  lea edx, [ebp - 0x60] 
0055518f  push edx 
00555190  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00555196  add esp, 0x10 
00555199  push eax 
0055519a  call dword ptr [0x5ea450] __vbaI2Var
005551a0  xor ecx, ecx 
005551a2  cmp ax, 0x28 
005551a6  setl cl 
005551a9  lea edx, [ebp - 0x2c] 
005551ac  push edx 
005551ad  lea eax, [ebp - 0x28] 
005551b0  push eax 
005551b1  push 2 
005551b3  neg ecx 
005551b5  and ebx, ecx 
005551b7  call dword ptr [0x5ea300] __vbaFreeObjList
005551bd  add esp, 0xc 
005551c0  lea ecx, [ebp - 0x60] 
005551c3  push ecx 
005551c4  lea edx, [ebp - 0x50] 
005551c7  push edx 
005551c8  push 2 
005551ca  call dword ptr [0x5ea2f0] __vbaFreeVarList
005551d0  add esp, 0xc 
005551d3  test bx, bx 
005551d6  je 0x5551f2 
005551d8  lea edx, [ebp - 0x80] 
005551db  lea ecx, [ebp - 0x24] 
005551de  mov dword ptr [ebp - 0x78], 0xa 
005551e5  mov dword ptr [ebp - 0x80], 2 
005551ec  call dword ptr [0x5ea2cc] __vbaVarMove
005551f2  mov eax, dword ptr [esi] 
005551f4  push 0 
005551f6  push 0x68030000 
005551fb  push esi 
005551fc  call dword ptr [eax + 0x304] 
00555202  push eax 
00555203  lea ecx, [ebp - 0x2c] 
00555206  push ecx 
00555207  call edi 
00555209  push eax 
0055520a  lea edx, [ebp - 0x60] 
0055520d  push edx 
0055520e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00555214  add esp, 0x10 
00555217  push eax 
00555218  call dword ptr [0x5ea450] __vbaI2Var
0055521e  xor ebx, ebx 
00555220  cmp ax, 0x32 
00555224  mov eax, dword ptr [esi] 
00555226  setl bl 
00555229  push 0 
0055522b  push 0x68030000 
00555230  push esi 
00555231  neg ebx 
00555233  call dword ptr [eax + 0x304] 
00555239  push eax 
0055523a  lea ecx, [ebp - 0x28] 
0055523d  push ecx 
0055523e  call edi 
00555240  push eax 
00555241  lea edx, [ebp - 0x50] 
00555244  push edx 
00555245  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055524b  add esp, 0x10 
0055524e  push eax 
0055524f  call dword ptr [0x5ea450] __vbaI2Var
00555255  xor ecx, ecx 
00555257  cmp ax, 0x28 
0055525b  setge cl 
0055525e  lea edx, [ebp - 0x2c] 
00555261  push edx 
00555262  lea eax, [ebp - 0x28] 
00555265  push eax 
00555266  push 2 
00555268  neg ecx 
0055526a  and ebx, ecx 
0055526c  call dword ptr [0x5ea300] __vbaFreeObjList
00555272  add esp, 0xc 
00555275  lea ecx, [ebp - 0x60] 
00555278  push ecx 
00555279  lea edx, [ebp - 0x50] 
0055527c  push edx 
0055527d  push 2 
0055527f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00555285  add esp, 0xc 
00555288  test bx, bx 
0055528b  je 0x5552a7 
0055528d  lea edx, [ebp - 0x80] 
00555290  lea ecx, [ebp - 0x24] 
00555293  mov dword ptr [ebp - 0x78], 0x14 
0055529a  mov dword ptr [ebp - 0x80], 2 
005552a1  call dword ptr [0x5ea2cc] __vbaVarMove
005552a7  mov eax, dword ptr [esi] 
005552a9  push 0 
005552ab  push 0x68030000 
005552b0  push esi 
005552b1  call dword ptr [eax + 0x304] 
005552b7  push eax 
005552b8  lea ecx, [ebp - 0x2c] 
005552bb  push ecx 
005552bc  call edi 
005552be  push eax 
005552bf  lea edx, [ebp - 0x60] 
005552c2  push edx 
005552c3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005552c9  add esp, 0x10 
005552cc  push eax 
005552cd  call dword ptr [0x5ea450] __vbaI2Var
005552d3  xor ebx, ebx 
005552d5  cmp ax, 0x3c 
005552d9  mov eax, dword ptr [esi] 
005552db  setl bl 
005552de  push 0 
005552e0  push 0x68030000 
005552e5  push esi 
005552e6  neg ebx 
005552e8  call dword ptr [eax + 0x304] 
005552ee  push eax 
005552ef  lea ecx, [ebp - 0x28] 
005552f2  push ecx 
005552f3  call edi 
005552f5  push eax 
005552f6  lea edx, [ebp - 0x50] 
005552f9  push edx 
005552fa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00555300  add esp, 0x10 
00555303  push eax 
00555304  call dword ptr [0x5ea450] __vbaI2Var
0055530a  xor ecx, ecx 
0055530c  cmp ax, 0x32 
00555310  setge cl 
00555313  lea edx, [ebp - 0x2c] 
00555316  push edx 
00555317  lea eax, [ebp - 0x28] 
0055531a  push eax 
0055531b  push 2 
0055531d  neg ecx 
0055531f  and ebx, ecx 
00555321  call dword ptr [0x5ea300] __vbaFreeObjList
00555327  add esp, 0xc 
0055532a  lea ecx, [ebp - 0x60] 
0055532d  push ecx 
0055532e  lea edx, [ebp - 0x50] 
00555331  push edx 
00555332  push 2 
00555334  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055533a  add esp, 0xc 
0055533d  test bx, bx 
00555340  je 0x55535c 
00555342  lea edx, [ebp - 0x80] 
00555345  lea ecx, [ebp - 0x24] 
00555348  mov dword ptr [ebp - 0x78], 0x23 
0055534f  mov dword ptr [ebp - 0x80], 2 
00555356  call dword ptr [0x5ea2cc] __vbaVarMove
0055535c  mov eax, dword ptr [esi] 
0055535e  push 0 
00555360  push 0x68030000 
00555365  push esi 
00555366  call dword ptr [eax + 0x304] 
0055536c  push eax 
0055536d  lea ecx, [ebp - 0x2c] 
00555370  push ecx 
00555371  call edi 
00555373  push eax 
00555374  lea edx, [ebp - 0x60] 
00555377  push edx 
00555378  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055537e  add esp, 0x10 
00555381  push eax 
00555382  call dword ptr [0x5ea450] __vbaI2Var
00555388  xor ebx, ebx 
0055538a  cmp ax, 0x46 
0055538e  mov eax, dword ptr [esi] 
00555390  setl bl 
00555393  push 0 
00555395  push 0x68030000 
0055539a  push esi 
0055539b  neg ebx 
0055539d  call dword ptr [eax + 0x304] 
005553a3  push eax 
005553a4  lea ecx, [ebp - 0x28] 
005553a7  push ecx 
005553a8  call edi 
005553aa  push eax 
005553ab  lea edx, [ebp - 0x50] 
005553ae  push edx 
005553af  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005553b5  add esp, 0x10 
005553b8  push eax 
005553b9  call dword ptr [0x5ea450] __vbaI2Var
005553bf  xor ecx, ecx 
005553c1  cmp ax, 0x3c 
005553c5  setge cl 
005553c8  lea edx, [ebp - 0x2c] 
005553cb  push edx 
005553cc  lea eax, [ebp - 0x28] 
005553cf  push eax 
005553d0  push 2 
005553d2  neg ecx 
005553d4  and ebx, ecx 
005553d6  call dword ptr [0x5ea300] __vbaFreeObjList
005553dc  add esp, 0xc 
005553df  lea ecx, [ebp - 0x60] 
005553e2  push ecx 
005553e3  lea edx, [ebp - 0x50] 
005553e6  push edx 
005553e7  push 2 
005553e9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005553ef  add esp, 0xc 
005553f2  test bx, bx 
005553f5  je 0x555411 
005553f7  lea edx, [ebp - 0x80] 
005553fa  lea ecx, [ebp - 0x24] 
005553fd  mov dword ptr [ebp - 0x78], 0x32 
00555404  mov dword ptr [ebp - 0x80], 2 
0055540b  call dword ptr [0x5ea2cc] __vbaVarMove
00555411  mov eax, dword ptr [esi] 
00555413  push 0 
00555415  push 0x68030000 
0055541a  push esi 
0055541b  call dword ptr [eax + 0x304] 
00555421  push eax 
00555422  lea ecx, [ebp - 0x2c] 
00555425  push ecx 
00555426  call edi 
00555428  push eax 
00555429  lea edx, [ebp - 0x60] 
0055542c  push edx 
0055542d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00555433  add esp, 0x10 
00555436  push eax 
00555437  call dword ptr [0x5ea450] __vbaI2Var
0055543d  xor ebx, ebx 
0055543f  cmp ax, 0x50 
00555443  mov eax, dword ptr [esi] 
00555445  setl bl 
00555448  push 0 
0055544a  push 0x68030000 
0055544f  push esi 
00555450  neg ebx 
00555452  call dword ptr [eax + 0x304] 
00555458  push eax 
00555459  lea ecx, [ebp - 0x28] 
0055545c  push ecx 
0055545d  call edi 
0055545f  push eax 
00555460  lea edx, [ebp - 0x50] 
00555463  push edx 
00555464  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055546a  add esp, 0x10 
0055546d  push eax 
0055546e  call dword ptr [0x5ea450] __vbaI2Var
00555474  xor ecx, ecx 
00555476  cmp ax, 0x46 
0055547a  setge cl 
0055547d  lea edx, [ebp - 0x2c] 
00555480  push edx 
00555481  lea eax, [ebp - 0x28] 
00555484  push eax 
00555485  push 2 
00555487  neg ecx 
00555489  and ebx, ecx 
0055548b  call dword ptr [0x5ea300] __vbaFreeObjList
00555491  add esp, 0xc 
00555494  lea ecx, [ebp - 0x60] 
00555497  push ecx 
00555498  lea edx, [ebp - 0x50] 
0055549b  push edx 
0055549c  push 2 
0055549e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005554a4  add esp, 0xc 
005554a7  test bx, bx 
005554aa  je 0x5554c6 
005554ac  lea edx, [ebp - 0x80] 
005554af  lea ecx, [ebp - 0x24] 
005554b2  mov dword ptr [ebp - 0x78], 0x46 
005554b9  mov dword ptr [ebp - 0x80], 2 
005554c0  call dword ptr [0x5ea2cc] __vbaVarMove
005554c6  mov eax, dword ptr [esi] 
005554c8  push 0 
005554ca  push 0x68030000 
005554cf  push esi 
005554d0  call dword ptr [eax + 0x304] 
005554d6  push eax 
005554d7  lea ecx, [ebp - 0x2c] 
005554da  push ecx 
005554db  call edi 
005554dd  push eax 
005554de  lea edx, [ebp - 0x60] 
005554e1  push edx 
005554e2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005554e8  add esp, 0x10 
005554eb  push eax 
005554ec  call dword ptr [0x5ea450] __vbaI2Var
005554f2  xor ebx, ebx 
005554f4  cmp ax, 0x5a 
005554f8  mov eax, dword ptr [esi] 
005554fa  setl bl 
005554fd  push 0 
005554ff  push 0x68030000 
00555504  push esi 
00555505  neg ebx 
00555507  call dword ptr [eax + 0x304] 
0055550d  push eax 
0055550e  lea ecx, [ebp - 0x28] 
00555511  push ecx 
00555512  call edi 
00555514  push eax 
00555515  lea edx, [ebp - 0x50] 
00555518  push edx 
00555519  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055551f  add esp, 0x10 
00555522  push eax 
00555523  call dword ptr [0x5ea450] __vbaI2Var
00555529  xor ecx, ecx 
0055552b  cmp ax, 0x50 
0055552f  setge cl 
00555532  lea edx, [ebp - 0x2c] 
00555535  push edx 
00555536  lea eax, [ebp - 0x28] 
00555539  push eax 
0055553a  push 2 
0055553c  neg ecx 
0055553e  and ebx, ecx 
00555540  call dword ptr [0x5ea300] __vbaFreeObjList
00555546  add esp, 0xc 
00555549  lea ecx, [ebp - 0x60] 
0055554c  push ecx 
0055554d  lea edx, [ebp - 0x50] 
00555550  push edx 
00555551  push 2 
00555553  call dword ptr [0x5ea2f0] __vbaFreeVarList
00555559  add esp, 0xc 
0055555c  test bx, bx 
0055555f  je 0x55557b 
00555561  lea edx, [ebp - 0x80] 
00555564  lea ecx, [ebp - 0x24] 
00555567  mov dword ptr [ebp - 0x78], 0x5a 
0055556e  mov dword ptr [ebp - 0x80], 2 
00555575  call dword ptr [0x5ea2cc] __vbaVarMove
0055557b  mov eax, dword ptr [esi] 
0055557d  push 0 
0055557f  push 0x68030000 
00555584  push esi 
00555585  call dword ptr [eax + 0x304] 
0055558b  push eax 
0055558c  lea ecx, [ebp - 0x28] 
0055558f  push ecx 
00555590  call edi 
00555592  push eax 
00555593  lea edx, [ebp - 0x50] 
00555596  push edx 
00555597  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055559d  add esp, 0x10 
005555a0  push eax 
005555a1  call dword ptr [0x5ea450] __vbaI2Var
005555a7  xor ebx, ebx 
005555a9  cmp ax, 0x5a 
005555ad  mov eax, dword ptr [esi] 
005555af  setge bl 
005555b2  push 0 
005555b4  push 0x68030000 
005555b9  push esi 
005555ba  neg ebx 
005555bc  call dword ptr [eax + 0x304] 
005555c2  push eax 
005555c3  lea ecx, [ebp - 0x2c] 
005555c6  push ecx 
005555c7  call edi 
005555c9  push eax 
005555ca  lea edx, [ebp - 0x60] 
005555cd  push edx 
005555ce  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005555d4  add esp, 0x10 
005555d7  push eax 
005555d8  call dword ptr [0x5ea450] __vbaI2Var
005555de  xor ecx, ecx 
005555e0  cmp ax, 0x64 
005555e4  setl cl 
005555e7  lea edx, [ebp - 0x2c] 
005555ea  push edx 
005555eb  lea eax, [ebp - 0x28] 
005555ee  push eax 
005555ef  push 2 
005555f1  neg ecx 
005555f3  and ebx, ecx 
005555f5  call dword ptr [0x5ea300] __vbaFreeObjList
005555fb  add esp, 0xc 
005555fe  lea ecx, [ebp - 0x60] 
00555601  push ecx 
00555602  lea edx, [ebp - 0x50] 
00555605  push edx 
00555606  push 2 
00555608  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055560e  add esp, 0xc 
00555611  test bx, bx 
00555614  je 0x555630 
00555616  lea edx, [ebp - 0x80] 
00555619  lea ecx, [ebp - 0x24] 
0055561c  mov dword ptr [ebp - 0x78], 0xc8 
00555623  mov dword ptr [ebp - 0x80], 2 
0055562a  call dword ptr [0x5ea2cc] __vbaVarMove
00555630  mov eax, dword ptr [0x5e0588] 
00555635  test eax, eax 
00555637  jne 0x555649 
00555639  push 0x5e0588 
0055563e  push 0x4090f8 
00555643  call dword ptr [0x5ea460] __vbaNew2
00555649  mov ebx, dword ptr [0x5e0588] 
0055564f  mov eax, dword ptr [ebx] 
00555651  lea ecx, [ebp - 0x50] 
00555654  push ecx 
00555655  push ebx 
00555656  call dword ptr [eax + 0x754] 
0055565c  test eax, eax 
0055565e  jge 0x555672 
00555660  push 0x754 
00555665  push 0x40cc9c 
0055566a  push ebx 
0055566b  push eax 
0055566c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00555672  lea edx, [ebp - 0x50] 
00555675  push edx 
00555676  call dword ptr [0x5ea2e8] __vbaStrVarMove
0055567c  mov dword ptr [ebp - 0x68], eax 
0055567f  push 0 
00555681  mov eax, 8 
00555686  push 0x68030000 
0055568b  mov dword ptr [ebp - 0x70], eax 
0055568e  mov dword ptr [ebp - 0x80], eax 
00555691  mov eax, dword ptr [esi] 
00555693  push esi 
00555694  mov dword ptr [ebp - 0x78], 0x40d19c 
0055569b  call dword ptr [eax + 0x304] 
005556a1  push eax 
005556a2  lea ecx, [ebp - 0x28] 
005556a5  push ecx 
005556a6  call edi 
005556a8  mov ebx, dword ptr [0x5ea3e4] 
005556ae  push eax 
005556af  lea edx, [ebp - 0x60] 
005556b2  push edx 
005556b3  call ebx 
005556b5  add esp, 0x10 
005556b8  push eax 
005556b9  call dword ptr [0x5ea450] __vbaI2Var
005556bf  movsx eax, ax 
005556c2  mov dword ptr [ebp - 0x88], eax 
005556c8  mov eax, dword ptr [0x5e0588] 
005556cd  test eax, eax 
005556cf  jne 0x5556e6 
005556d1  push 0x5e0588 
005556d6  push 0x4090f8 
005556db  call dword ptr [0x5ea460] __vbaNew2
005556e1  mov eax, dword ptr [0x5e0588] 
005556e6  mov edx, dword ptr [ebp - 0x70] 
005556e9  sub esp, 0x10 
005556ec  mov ecx, esp 
005556ee  mov dword ptr [ecx], edx 
005556f0  mov edx, dword ptr [ebp - 0x6c] 
005556f3  mov dword ptr [ecx + 4], edx 
005556f6  mov edx, dword ptr [ebp - 0x68] 
005556f9  mov dword ptr [ecx + 8], edx 
005556fc  mov edx, dword ptr [ebp - 0x64] 
005556ff  mov dword ptr [ecx + 0xc], edx 
00555702  mov edx, dword ptr [ebp - 0x80] 
00555705  sub esp, 0x10 
00555708  mov ecx, esp 
0055570a  mov dword ptr [ecx], edx 
0055570c  mov edx, dword ptr [ebp - 0x7c] 
0055570f  mov dword ptr [ecx + 4], edx 
00555712  mov edx, dword ptr [ebp - 0x78] 
00555715  mov dword ptr [ecx + 8], edx 
00555718  mov edx, dword ptr [ebp - 0x74] 
0055571b  mov dword ptr [ecx + 0xc], edx 
0055571e  sub esp, 0x10 
00555721  mov edx, esp 
00555723  mov ecx, 3 
00555728  mov dword ptr [edx], ecx 
0055572a  mov ecx, dword ptr [ebp - 0x8c] 
00555730  mov dword ptr [edx + 4], ecx 
00555733  mov ecx, dword ptr [ebp - 0x88] 
00555739  mov dword ptr [edx + 8], ecx 
0055573c  mov ecx, dword ptr [ebp - 0x84] 
00555742  push 3 
00555744  push 0x1d 
00555746  mov dword ptr [edx + 0xc], ecx 
00555749  mov edx, dword ptr [eax] 
0055574b  push eax 
0055574c  call dword ptr [edx + 0x34c] 
00555752  push eax 
00555753  lea eax, [ebp - 0x2c] 
00555756  push eax 
00555757  call edi 
00555759  push eax 
0055575a  call dword ptr [0x5ea2e4] __vbaLateIdCall
00555760  add esp, 0x3c 
00555763  lea ecx, [ebp - 0x2c] 
00555766  push ecx 
00555767  lea edx, [ebp - 0x28] 
0055576a  push edx 
0055576b  push 2 
0055576d  call dword ptr [0x5ea300] __vbaFreeObjList
00555773  add esp, 0xc 
00555776  lea eax, [ebp - 0x70] 
00555779  push eax 
0055577a  lea ecx, [ebp - 0x50] 
0055577d  push ecx 
0055577e  lea edx, [ebp - 0x60] 
00555781  push edx 
00555782  push 3 
00555784  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055578a  mov eax, dword ptr [esi] 
0055578c  add esp, 0x10 
0055578f  push 0 
00555791  push 0x68030000 
00555796  push esi 
00555797  call dword ptr [eax + 0x304] 
0055579d  push eax 
0055579e  lea ecx, [ebp - 0x28] 
005557a1  push ecx 
005557a2  call edi 
005557a4  push eax 
005557a5  lea edx, [ebp - 0x50] 
005557a8  push edx 
005557a9  call ebx 
005557ab  mov eax, dword ptr [esi] 
005557ad  add esp, 0x10 
005557b0  push esi 
005557b1  call dword ptr [eax + 0x300] 
005557b7  push eax 
005557b8  lea ecx, [ebp - 0x40] 
005557bb  push ecx 
005557bc  call edi 
005557be  mov dword ptr [ebp - 0xa4], eax 
005557c4  push 0x40c928 
005557c9  mov edx, dword ptr [esi] 
005557cb  push 0 
005557cd  push 4 
005557cf  push esi 
005557d0  call dword ptr [edx + 0x308] 
005557d6  push eax 
005557d7  lea eax, [ebp - 0x2c] 
005557da  push eax 
005557db  call edi 
005557dd  push eax 
005557de  lea ecx, [ebp - 0x60] 
005557e1  push ecx 
005557e2  call ebx 
005557e4  add esp, 0x10 
005557e7  push eax 
005557e8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005557ee  push eax 
005557ef  lea edx, [ebp - 0x30] 
005557f2  push edx 
005557f3  call edi 
005557f5  mov esi, eax 
005557f7  lea eax, [ebp - 0x50] 
005557fa  push eax 
005557fb  call dword ptr [0x5ea450] __vbaI2Var
00555801  imul ax, ax, 6 
00555805  jo 0x55599d 
0055580b  movsx ecx, ax 
0055580e  mov dword ptr [ebp - 0xb8], ecx 
00555814  fild dword ptr [ebp - 0xb8] 
0055581a  fstp dword ptr [ebp - 0xbc] 
00555820  fld dword ptr [ebp - 0xbc] 
00555826  cmp dword ptr [0x5e0000], 0 
0055582d  jne 0x555837 
0055582f  fdiv dword ptr [0x401030] 
00555835  jmp 0x555842 
00555837  push dword ptr [0x401030] 
0055583d  call 0x402388 
00555842  fnstsw ax 
00555844  test al, 0xd 
00555846  jne 0x555998 
0055584c  call dword ptr [0x5ea4c0] __vbaFpI2
00555852  add ax, 1 
00555856  jo 0x55599d 
0055585c  mov word ptr [ebp - 0x68], ax 
00555860  lea eax, [ebp - 0x34] 
00555863  push eax 
00555864  lea ecx, [ebp - 0x70] 
00555867  push ecx 
00555868  mov dword ptr [ebp - 0x70], 2 
0055586f  mov edx, dword ptr [esi] 
00555871  push esi 
00555872  call dword ptr [edx + 0x24] 
00555875  test eax, eax 
00555877  jge 0x55588c 
00555879  mov ebx, dword ptr [0x5ea324] 
0055587f  push 0x24 
00555881  push 0x40c928 
00555886  push esi 
00555887  push eax 
00555888  call ebx 
0055588a  jmp 0x555892 
0055588c  mov ebx, dword ptr [0x5ea324] 
00555892  mov eax, dword ptr [ebp - 0x34] 
00555895  mov edx, dword ptr [eax] 
00555897  lea ecx, [ebp - 0x38] 
0055589a  push ecx 
0055589b  push eax 
0055589c  mov esi, eax 
0055589e  call dword ptr [edx + 0x34] 
005558a1  test eax, eax 
005558a3  jge 0x5558b0 
005558a5  push 0x34 
005558a7  push 0x40c970 
005558ac  push esi 
005558ad  push eax 
005558ae  call ebx 
005558b0  mov eax, dword ptr [ebp - 0x38] 
005558b3  mov esi, dword ptr [ebp - 0xa4] 
005558b9  push eax 
005558ba  mov dword ptr [ebp - 0x38], 0 
005558c1  mov edx, dword ptr [esi] 
005558c3  lea eax, [ebp - 0x3c] 
005558c6  push eax 
005558c7  mov dword ptr [ebp - 0xc0], edx 
005558cd  call edi 
005558cf  mov ecx, dword ptr [ebp - 0xc0] 
005558d5  push eax 
005558d6  push esi 
005558d7  call dword ptr [ecx + 0x5c] 
005558da  test eax, eax 
005558dc  jge 0x5558e9 
005558de  push 0x5c 
005558e0  push 0x40c980 
005558e5  push esi 
005558e6  push eax 
005558e7  call ebx 
005558e9  lea edx, [ebp - 0x40] 
005558ec  push edx 
005558ed  lea eax, [ebp - 0x3c] 
005558f0  push eax 
005558f1  lea ecx, [ebp - 0x34] 
005558f4  push ecx 
005558f5  lea edx, [ebp - 0x30] 
005558f8  push edx 
005558f9  lea eax, [ebp - 0x2c] 
005558fc  push eax 
005558fd  lea ecx, [ebp - 0x28] 
00555900  push ecx 
00555901  push 6 
00555903  call dword ptr [0x5ea300] __vbaFreeObjList
00555909  add esp, 0x1c 
0055590c  lea edx, [ebp - 0x70] 
0055590f  push edx 
00555910  lea eax, [ebp - 0x60] 
00555913  push eax 
00555914  lea ecx, [ebp - 0x50] 
00555917  push ecx 
00555918  push 3 
0055591a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00555920  add esp, 0x10 
00555923  xor edi, edi 
00555925  mov dword ptr [ebp - 4], edi 
00555928  wait  
00555929  push 0x555979 
0055592e  jmp 0x55596f 
00555930  lea edx, [ebp - 0x40] 
00555933  push edx 
00555934  lea eax, [ebp - 0x3c] 
00555937  push eax 
00555938  lea ecx, [ebp - 0x38] 
0055593b  push ecx 
0055593c  lea edx, [ebp - 0x34] 
0055593f  push edx 
00555940  lea eax, [ebp - 0x30] 
00555943  push eax 
00555944  lea ecx, [ebp - 0x2c] 
00555947  push ecx 
00555948  lea edx, [ebp - 0x28] 
0055594b  push edx 
0055594c  push 7 
0055594e  call dword ptr [0x5ea300] __vbaFreeObjList
00555954  add esp, 0x20 
00555957  lea eax, [ebp - 0x70] 
0055595a  push eax 
0055595b  lea ecx, [ebp - 0x60] 
0055595e  push ecx 
0055595f  lea edx, [ebp - 0x50] 
00555962  push edx 
00555963  push 3 
00555965  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055596b  add esp, 0x10 
0055596e  ret  
0055596f  lea ecx, [ebp - 0x24] 
00555972  jmp dword ptr [0x5ea2d8] __vbaFreeVar
00555978  ret  
00555979  mov eax, dword ptr [ebp + 8] 
0055597c  mov ecx, dword ptr [eax] 
0055597e  push eax 
0055597f  call dword ptr [ecx + 8] 
00555982  mov ecx, dword ptr [ebp - 0x14] 
00555985  mov eax, dword ptr [ebp - 4] 
00555988  pop edi 
00555989  pop esi 
0055598a  mov dword ptr fs:[0], ecx 
00555991  pop ebx 
00555992  mov esp, ebp 
00555994  pop ebp 
00555995  ret 4 
00555998  jmp 0x40237c 
0055599d  call dword ptr [0x5ea458] __vbaErrorOverflow
005559a3  nop  
005559a4  nop  
005559a5  nop  
005559a6  nop  
005559a7  nop  
005559a8  nop  
005559a9  nop  
005559aa  nop  
005559ab  nop  
005559ac  nop  
005559ad  nop  
005559ae  nop  
005559af  nop  
