005730b0  push ebp 
005730b1  mov ebp, esp 
005730b3  sub esp, 0xc 
005730b6  push 0x402376 
005730bb  mov eax, dword ptr fs:[0] 
005730c1  push eax 
005730c2  mov dword ptr fs:[0], esp 
005730c9  sub esp, 0x134 
005730cf  push ebx 
005730d0  push esi 
005730d1  push edi 
005730d2  mov edi, dword ptr [ebp + 8] 
005730d5  mov eax, edi 
005730d7  and edi, 0xfffffffe 
005730da  mov ecx, dword ptr [edi] 
005730dc  mov dword ptr [ebp - 0xc], esp 
005730df  and eax, 1 
005730e2  mov dword ptr [ebp - 8], 0x401558 
005730e9  push edi 
005730ea  mov dword ptr [ebp - 4], eax 
005730ed  mov dword ptr [ebp + 8], edi 
005730f0  call dword ptr [ecx + 4] 
005730f3  mov edx, dword ptr [ebp + 0xc] 
005730f6  movsx eax, word ptr [edx] 
005730f9  xor ebx, ebx 
005730fb  sub eax, ebx 
005730fd  mov dword ptr [ebp - 0x24], ebx 
00573100  mov dword ptr [ebp - 0x28], ebx 
00573103  mov dword ptr [ebp - 0x2c], ebx 
00573106  mov dword ptr [ebp - 0x30], ebx 
00573109  mov dword ptr [ebp - 0x34], ebx 
0057310c  mov dword ptr [ebp - 0x38], ebx 
0057310f  mov dword ptr [ebp - 0x3c], ebx 
00573112  mov dword ptr [ebp - 0x40], ebx 
00573115  mov dword ptr [ebp - 0x44], ebx 
00573118  mov dword ptr [ebp - 0x54], ebx 
0057311b  mov dword ptr [ebp - 0x64], ebx 
0057311e  mov dword ptr [ebp - 0x74], ebx 
00573121  mov dword ptr [ebp - 0x84], ebx 
00573127  mov dword ptr [ebp - 0x94], ebx 
0057312d  mov dword ptr [ebp - 0xa4], ebx 
00573133  mov dword ptr [ebp - 0xb4], ebx 
00573139  mov dword ptr [ebp - 0xc4], ebx 
0057313f  mov dword ptr [ebp - 0xc8], ebx 
00573145  mov dword ptr [ebp - 0xcc], ebx 
0057314b  mov dword ptr [ebp - 0xd0], ebx 
00573151  mov dword ptr [ebp - 0xf4], ebx 
00573157  mov dword ptr [ebp - 0x104], ebx 
0057315d  mov dword ptr [ebp - 0x114], ebx 
00573163  je 0x57320e 
00573169  dec eax 
0057316a  jne 0x5744c5 
00573170  cmp dword ptr [0x5e0574], ebx 
00573176  jne 0x573188 
00573178  push 0x5e0574 
0057317d  push 0x402f1c 
00573182  call dword ptr [0x5ea460] __vbaNew2
00573188  mov esi, dword ptr [0x5e0574] 
0057318e  mov edx, 0x5e03b8 
00573193  lea ecx, [ebp - 0x54] 
00573196  call dword ptr [0x5ea4d0] __vbaVarCopy
0057319c  mov eax, dword ptr [esi] 
0057319e  lea ecx, [ebp - 0x54] 
005731a1  push ecx 
005731a2  push esi 
005731a3  call dword ptr [eax + 0x6fc] 
005731a9  cmp eax, ebx 
005731ab  jge 0x5731bf 
005731ad  push 0x6fc 
005731b2  push 0x40cbb8 
005731b7  push esi 
005731b8  push eax 
005731b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005731bf  lea ecx, [ebp - 0x54] 
005731c2  call dword ptr [0x5ea2d8] __vbaFreeVar
005731c8  cmp dword ptr [0x5e0614], ebx 
005731ce  jne 0x5731e0 
005731d0  push 0x5e0614 
005731d5  push 0x4039a8 
005731da  call dword ptr [0x5ea460] __vbaNew2
005731e0  mov esi, dword ptr [0x5e0614] 
005731e6  mov edx, dword ptr [esi] 
005731e8  push esi 
005731e9  call dword ptr [edx + 0x2b4] 
005731ef  cmp eax, ebx 
005731f1  jge 0x5744c5 
005731f7  push 0x2b4 
005731fc  push 0x40e15c 
00573201  push esi 
00573202  push eax 
00573203  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573209  jmp 0x5744c5 
0057320e  mov eax, dword ptr [edi] 
00573210  lea ecx, [ebp - 0x28] 
00573213  push ecx 
00573214  push edi 
00573215  call dword ptr [eax + 0x1c0] 
0057321b  cmp eax, ebx 
0057321d  jge 0x573231 
0057321f  push 0x1c0 
00573224  push 0x40e15c 
00573229  push edi 
0057322a  push eax 
0057322b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573231  mov edx, dword ptr [ebp - 0x28] 
00573234  lea ecx, [ebp - 0xf4] 
0057323a  mov dword ptr [ebp - 0x28], ebx 
0057323d  call dword ptr [0x5ea4e8] __vbaStrMove
00573243  mov edx, dword ptr [ebp - 0xf4] 
00573249  mov esi, dword ptr [0x5ea3bc] 
0057324f  push edx 
00573250  push 0x40f098 
00573255  call esi 
00573257  test eax, eax 
00573259  jne 0x57359f 
0057325f  mov eax, dword ptr [edi] 
00573261  push edi 
00573262  call dword ptr [eax + 0x300] 
00573268  mov ebx, dword ptr [0x5ea358] 
0057326e  push eax 
0057326f  lea ecx, [ebp - 0x3c] 
00573272  push ecx 
00573273  call ebx 
00573275  mov esi, eax 
00573277  mov edx, dword ptr [esi] 
00573279  lea eax, [ebp - 0x40] 
0057327c  push eax 
0057327d  push 0 
0057327f  push esi 
00573280  call dword ptr [edx + 0x40] 
00573283  test eax, eax 
00573285  jge 0x573296 
00573287  push 0x40 
00573289  push 0x40dadc 
0057328e  push esi 
0057328f  push eax 
00573290  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573296  mov ecx, dword ptr [ebp - 0x40] 
00573299  mov edx, dword ptr [edi] 
0057329b  push 0x40c928 
005732a0  push 0 
005732a2  push 4 
005732a4  push edi 
005732a5  mov dword ptr [ebp - 0xec], ecx 
005732ab  call dword ptr [edx + 0x304] 
005732b1  push eax 
005732b2  lea eax, [ebp - 0x2c] 
005732b5  push eax 
005732b6  call ebx 
005732b8  push eax 
005732b9  lea ecx, [ebp - 0x54] 
005732bc  push ecx 
005732bd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005732c3  add esp, 0x10 
005732c6  push eax 
005732c7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005732cd  push eax 
005732ce  lea edx, [ebp - 0x30] 
005732d1  push edx 
005732d2  call ebx 
005732d4  mov esi, eax 
005732d6  lea ecx, [ebp - 0x34] 
005732d9  push ecx 
005732da  mov eax, 2 
005732df  lea edx, [ebp - 0x64] 
005732e2  push edx 
005732e3  mov dword ptr [ebp - 0x5c], eax 
005732e6  mov dword ptr [ebp - 0x64], eax 
005732e9  mov eax, dword ptr [esi] 
005732eb  push esi 
005732ec  call dword ptr [eax + 0x24] 
005732ef  test eax, eax 
005732f1  jge 0x573302 
005732f3  push 0x24 
005732f5  push 0x40c928 
005732fa  push esi 
005732fb  push eax 
005732fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573302  mov eax, dword ptr [ebp - 0x34] 
00573305  mov ecx, dword ptr [eax] 
00573307  lea edx, [ebp - 0x38] 
0057330a  push edx 
0057330b  push eax 
0057330c  mov esi, eax 
0057330e  call dword ptr [ecx + 0x34] 
00573311  test eax, eax 
00573313  jge 0x573324 
00573315  push 0x34 
00573317  push 0x40c970 
0057331c  push esi 
0057331d  push eax 
0057331e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573324  mov eax, dword ptr [ebp - 0x38] 
00573327  mov esi, dword ptr [ebp - 0xec] 
0057332d  push eax 
0057332e  mov dword ptr [ebp - 0x38], 0 
00573335  mov edx, dword ptr [esi] 
00573337  lea eax, [ebp - 0x44] 
0057333a  push eax 
0057333b  mov dword ptr [ebp - 0x134], edx 
00573341  call ebx 
00573343  mov ecx, dword ptr [ebp - 0x134] 
00573349  push eax 
0057334a  push esi 
0057334b  call dword ptr [ecx + 0x5c] 
0057334e  test eax, eax 
00573350  jge 0x573365 
00573352  push 0x5c 
00573354  push 0x40c980 
00573359  push esi 
0057335a  mov esi, dword ptr [0x5ea324] 
00573360  push eax 
00573361  call esi 
00573363  jmp 0x57336b 
00573365  mov esi, dword ptr [0x5ea324] 
0057336b  lea edx, [ebp - 0x40] 
0057336e  push edx 
0057336f  lea eax, [ebp - 0x44] 
00573372  push eax 
00573373  lea ecx, [ebp - 0x3c] 
00573376  push ecx 
00573377  lea edx, [ebp - 0x34] 
0057337a  push edx 
0057337b  lea eax, [ebp - 0x30] 
0057337e  push eax 
0057337f  lea ecx, [ebp - 0x2c] 
00573382  push ecx 
00573383  push 6 
00573385  call dword ptr [0x5ea300] __vbaFreeObjList
0057338b  add esp, 0x1c 
0057338e  lea edx, [ebp - 0x64] 
00573391  push edx 
00573392  lea eax, [ebp - 0x54] 
00573395  push eax 
00573396  push 2 
00573398  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057339e  mov ecx, dword ptr [edi] 
005733a0  add esp, 0xc 
005733a3  lea edx, [ebp - 0xd0] 
005733a9  push edx 
005733aa  push edi 
005733ab  call dword ptr [ecx + 0x80] 
005733b1  test eax, eax 
005733b3  jge 0x5733c3 
005733b5  push 0x80 
005733ba  push 0x40e15c 
005733bf  push edi 
005733c0  push eax 
005733c1  call esi 
005733c3  mov eax, dword ptr [0x5e136c] 
005733c8  test eax, eax 
005733ca  jne 0x5733dc 
005733cc  push 0x5e136c 
005733d1  push 0x40c8e8 
005733d6  call dword ptr [0x5ea460] __vbaNew2
005733dc  mov ebx, dword ptr [0x5e136c] 
005733e2  mov eax, dword ptr [ebx] 
005733e4  lea ecx, [ebp - 0x2c] 
005733e7  push ecx 
005733e8  push ebx 
005733e9  call dword ptr [eax + 0x18] 
005733ec  test eax, eax 
005733ee  jge 0x5733fb 
005733f0  push 0x18 
005733f2  push 0x40c8d8 
005733f7  push ebx 
005733f8  push eax 
005733f9  call esi 
005733fb  mov eax, dword ptr [ebp - 0x2c] 
005733fe  mov edx, dword ptr [eax] 
00573400  lea ecx, [ebp - 0xcc] 
00573406  push ecx 
00573407  push eax 
00573408  mov ebx, eax 
0057340a  call dword ptr [edx + 0x98] 
00573410  test eax, eax 
00573412  jge 0x573422 
00573414  push 0x98 
00573419  push 0x40d900 
0057341e  push ebx 
0057341f  push eax 
00573420  call esi 
00573422  fld dword ptr [ebp - 0xcc] 
00573428  mov ebx, dword ptr [edi] 
0057342a  fsub dword ptr [ebp - 0xd0] 
00573430  fnstsw ax 
00573432  test al, 0xd 
00573434  jne 0x574578 
0057343a  call dword ptr [0x5ea4c0] __vbaFpI2
00573440  movsx edx, ax 
00573443  mov dword ptr [ebp - 0x138], edx 
00573449  push ecx 
0057344a  fild dword ptr [ebp - 0x138] 
00573450  fstp dword ptr [ebp - 0x13c] 
00573456  fld dword ptr [ebp - 0x13c] 
0057345c  cmp dword ptr [0x5e0000], 0 
00573463  jne 0x57346d 
00573465  fdiv dword ptr [0x401548] 
0057346b  jmp 0x573478 
0057346d  push dword ptr [0x401548] 
00573473  call 0x402388 
00573478  fnstsw ax 
0057347a  test al, 0xd 
0057347c  jne 0x574578 
00573482  fstp dword ptr [esp] 
00573485  push edi 
00573486  call dword ptr [ebx + 0x74] 
00573489  test eax, eax 
0057348b  jge 0x573498 
0057348d  push 0x74 
0057348f  push 0x40e15c 
00573494  push edi 
00573495  push eax 
00573496  call esi 
00573498  lea ecx, [ebp - 0x2c] 
0057349b  call dword ptr [0x5ea514] __vbaFreeObj
005734a1  mov eax, dword ptr [edi] 
005734a3  lea ecx, [ebp - 0xd0] 
005734a9  push ecx 
005734aa  push edi 
005734ab  call dword ptr [eax + 0x78] 
005734ae  test eax, eax 
005734b0  jge 0x5734bd 
005734b2  push 0x78 
005734b4  push 0x40e15c 
005734b9  push edi 
005734ba  push eax 
005734bb  call esi 
005734bd  mov eax, dword ptr [0x5e136c] 
005734c2  test eax, eax 
005734c4  jne 0x5734d6 
005734c6  push 0x5e136c 
005734cb  push 0x40c8e8 
005734d0  call dword ptr [0x5ea460] __vbaNew2
005734d6  mov ebx, dword ptr [0x5e136c] 
005734dc  mov edx, dword ptr [ebx] 
005734de  lea eax, [ebp - 0x2c] 
005734e1  push eax 
005734e2  push ebx 
005734e3  call dword ptr [edx + 0x18] 
005734e6  test eax, eax 
005734e8  jge 0x5734f5 
005734ea  push 0x18 
005734ec  push 0x40c8d8 
005734f1  push ebx 
005734f2  push eax 
005734f3  call esi 
005734f5  mov eax, dword ptr [ebp - 0x2c] 
005734f8  mov ecx, dword ptr [eax] 
005734fa  lea edx, [ebp - 0xcc] 
00573500  push edx 
00573501  push eax 
00573502  mov ebx, eax 
00573504  call dword ptr [ecx + 0x50] 
00573507  test eax, eax 
00573509  jge 0x573516 
0057350b  push 0x50 
0057350d  push 0x40d900 
00573512  push ebx 
00573513  push eax 
00573514  call esi 
00573516  fld dword ptr [ebp - 0xcc] 
0057351c  mov ebx, dword ptr [edi] 
0057351e  fsub dword ptr [ebp - 0xd0] 
00573524  fnstsw ax 
00573526  test al, 0xd 
00573528  jne 0x574578 
0057352e  call dword ptr [0x5ea4c0] __vbaFpI2
00573534  movsx eax, ax 
00573537  mov dword ptr [ebp - 0x140], eax 
0057353d  push ecx 
0057353e  fild dword ptr [ebp - 0x140] 
00573544  fstp dword ptr [ebp - 0x144] 
0057354a  fld dword ptr [ebp - 0x144] 
00573550  cmp dword ptr [0x5e0000], 0 
00573557  jne 0x573561 
00573559  fdiv dword ptr [0x401548] 
0057355f  jmp 0x57356c 
00573561  push dword ptr [0x401548] 
00573567  call 0x402388 
0057356c  fnstsw ax 
0057356e  test al, 0xd 
00573570  jne 0x574578 
00573576  fstp dword ptr [esp] 
00573579  push edi 
0057357a  call dword ptr [ebx + 0x7c] 
0057357d  test eax, eax 
0057357f  jge 0x57358c 
00573581  push 0x7c 
00573583  push 0x40e15c 
00573588  push edi 
00573589  push eax 
0057358a  call esi 
0057358c  lea ecx, [ebp - 0x2c] 
0057358f  call dword ptr [0x5ea514] __vbaFreeObj
00573595  call 0x5b0530 
0057359a  jmp 0x5744c5 
0057359f  mov ecx, dword ptr [ebp - 0xf4] 
005735a5  push ecx 
005735a6  push 0x40f0a8 
005735ab  call esi 
005735ad  test eax, eax 
005735af  jne 0x57374d 
005735b5  mov edx, dword ptr [edi] 
005735b7  push edi 
005735b8  call dword ptr [edx + 0x2b4] 
005735be  cmp eax, ebx 
005735c0  jge 0x5735d4 
005735c2  push 0x2b4 
005735c7  push 0x40e15c 
005735cc  push edi 
005735cd  push eax 
005735ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005735d4  mov eax, dword ptr [0x5e0574] 
005735d9  cmp eax, ebx 
005735db  jne 0x5735f2 
005735dd  push 0x5e0574 
005735e2  push 0x402f1c 
005735e7  call dword ptr [0x5ea460] __vbaNew2
005735ed  mov eax, dword ptr [0x5e0574] 
005735f2  mov ecx, dword ptr [eax] 
005735f4  push ebx 
005735f5  push 8 
005735f7  push eax 
005735f8  call dword ptr [ecx + 0x2fc] 
005735fe  mov edi, dword ptr [0x5ea358] 
00573604  push eax 
00573605  lea edx, [ebp - 0x2c] 
00573608  push edx 
00573609  call edi 
0057360b  push eax 
0057360c  call dword ptr [0x5ea2e4] __vbaLateIdCall
00573612  add esp, 0xc 
00573615  lea ecx, [ebp - 0x2c] 
00573618  call dword ptr [0x5ea514] __vbaFreeObj
0057361e  cmp dword ptr [0x5e0574], ebx 
00573624  jne 0x573636 
00573626  push 0x5e0574 
0057362b  push 0x402f1c 
00573630  call dword ptr [0x5ea460] __vbaNew2
00573636  mov esi, dword ptr [0x5e0574] 
0057363c  mov edx, 0x5e0428 
00573641  lea ecx, [ebp - 0x54] 
00573644  call dword ptr [0x5ea4d0] __vbaVarCopy
0057364a  mov eax, dword ptr [esi] 
0057364c  lea ecx, [ebp - 0x54] 
0057364f  push ecx 
00573650  push esi 
00573651  call dword ptr [eax + 0x6fc] 
00573657  cmp eax, ebx 
00573659  jge 0x57366d 
0057365b  push 0x6fc 
00573660  push 0x40cbb8 
00573665  push esi 
00573666  push eax 
00573667  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057366d  lea ecx, [ebp - 0x54] 
00573670  call dword ptr [0x5ea2d8] __vbaFreeVar
00573676  lea edx, [ebp - 0xc8] 
0057367c  or esi, 0xffffffff 
0057367f  push edx 
00573680  mov dword ptr [ebp - 0xc8], esi 
00573686  call 0x5b5b40 
0057368b  mov eax, 2 
00573690  mov dword ptr [ebp - 0xa4], eax 
00573696  mov dword ptr [ebp - 0xb4], eax 
0057369c  mov eax, dword ptr [0x5e0588] 
005736a1  cmp eax, ebx 
005736a3  mov dword ptr [ebp - 0x9c], ebx 
005736a9  mov dword ptr [ebp - 0xac], 0xd 
005736b3  jne 0x5736ca 
005736b5  push 0x5e0588 
005736ba  push 0x4090f8 
005736bf  call dword ptr [0x5ea460] __vbaNew2
005736c5  mov eax, dword ptr [0x5e0588] 
005736ca  mov edx, dword ptr [ebp - 0xa4] 
005736d0  sub esp, 0x10 
005736d3  mov ecx, esp 
005736d5  mov dword ptr [ecx], edx 
005736d7  mov edx, dword ptr [ebp - 0xa0] 
005736dd  mov dword ptr [ecx + 4], edx 
005736e0  mov edx, dword ptr [ebp - 0x9c] 
005736e6  mov dword ptr [ecx + 8], edx 
005736e9  mov edx, dword ptr [ebp - 0x98] 
005736ef  mov dword ptr [ecx + 0xc], edx 
005736f2  mov edx, dword ptr [ebp - 0xb4] 
005736f8  sub esp, 0x10 
005736fb  mov ecx, esp 
005736fd  mov dword ptr [ecx], edx 
005736ff  mov edx, dword ptr [ebp - 0xb0] 
00573705  mov dword ptr [ecx + 4], edx 
00573708  mov edx, dword ptr [ebp - 0xac] 
0057370e  mov dword ptr [ecx + 8], edx 
00573711  mov edx, dword ptr [ebp - 0xa8] 
00573717  push 2 
00573719  push 5 
0057371b  mov dword ptr [ecx + 0xc], edx 
0057371e  mov ecx, dword ptr [eax] 
00573720  push eax 
00573721  call dword ptr [ecx + 0x34c] 
00573727  push eax 
00573728  lea edx, [ebp - 0x2c] 
0057372b  push edx 
0057372c  call edi 
0057372e  push eax 
0057372f  call dword ptr [0x5ea2e4] __vbaLateIdCall
00573735  add esp, 0x2c 
00573738  lea ecx, [ebp - 0x2c] 
0057373b  call dword ptr [0x5ea514] __vbaFreeObj
00573741  mov word ptr [0x5e0072], si 
00573748  jmp 0x5744c5 
0057374d  mov eax, dword ptr [ebp - 0xf4] 
00573753  push eax 
00573754  push 0x40f0bc 
00573759  call esi 
0057375b  test eax, eax 
0057375d  jne 0x573acc 
00573763  lea edx, [ebp - 0xa4] 
00573769  mov ecx, 0x5e063c 
0057376e  mov dword ptr [ebp - 0x9c], ebx 
00573774  mov dword ptr [ebp - 0xa4], 2 
0057377e  call dword ptr [0x5ea2cc] __vbaVarMove
00573784  cmp dword ptr [0x5e05b0], ebx 
0057378a  jne 0x57379c 
0057378c  push 0x5e05b0 
00573791  push 0x40802c 
00573796  call dword ptr [0x5ea460] __vbaNew2
0057379c  mov esi, dword ptr [0x5e05b0] 
005737a2  mov ecx, dword ptr [esi] 
005737a4  push 0xb 
005737a6  push esi 
005737a7  call dword ptr [ecx + 0xa4] 
005737ad  cmp eax, ebx 
005737af  jge 0x5737c3 
005737b1  push 0xa4 
005737b6  push 0x40d1d0 
005737bb  push esi 
005737bc  push eax 
005737bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005737c3  mov edx, dword ptr [0x5e00ac] 
005737c9  mov edi, dword ptr [0x5ea328] 
005737cf  push 0x5e0670 
005737d4  lea eax, [ebp - 0x54] 
005737d7  mov esi, 8 
005737dc  push eax 
005737dd  mov dword ptr [ebp - 0xac], edx 
005737e3  mov dword ptr [ebp - 0xb4], esi 
005737e9  mov dword ptr [ebp - 0x9c], 3 
005737f3  mov dword ptr [ebp - 0xa4], 2 
005737fd  call edi 
005737ff  mov ebx, dword ptr [0x5ea2a8] 
00573805  push eax 
00573806  lea ecx, [ebp - 0xa4] 
0057380c  push ecx 
0057380d  lea edx, [ebp - 0x64] 
00573810  push edx 
00573811  call ebx 
00573813  push eax 
00573814  call dword ptr [0x5ea4a0] __vbaI4Var
0057381a  push eax 
0057381b  push 0x5e0670 
00573820  lea eax, [ebp - 0x74] 
00573823  push eax 
00573824  call dword ptr [0x5ea4d8] rtcLeftCharVar
0057382a  lea ecx, [ebp - 0xb4] 
00573830  push ecx 
00573831  lea edx, [ebp - 0x74] 
00573834  push edx 
00573835  lea eax, [ebp - 0x84] 
0057383b  mov dword ptr [ebp - 0xc4], esi 
00573841  mov esi, dword ptr [0x5ea4b0] 
00573847  push eax 
00573848  mov dword ptr [ebp - 0xbc], 0x40f0d8 
00573852  call esi 
00573854  push eax 
00573855  lea ecx, [ebp - 0xc4] 
0057385b  push ecx 
0057385c  lea edx, [ebp - 0x94] 
00573862  push edx 
00573863  call esi 
00573865  push eax 
00573866  call dword ptr [0x5ea3b8] rtcKillFiles
0057386c  lea eax, [ebp - 0x94] 
00573872  push eax 
00573873  lea ecx, [ebp - 0x84] 
00573879  push ecx 
0057387a  lea edx, [ebp - 0x74] 
0057387d  push edx 
0057387e  push 3 
00573880  call dword ptr [0x5ea2f0] __vbaFreeVarList
00573886  mov eax, dword ptr [0x5e00ac] 
0057388b  add esp, 0x10 
0057388e  push 0x5e0670 
00573893  lea ecx, [ebp - 0x54] 
00573896  push ecx 
00573897  mov dword ptr [ebp - 0xac], eax 
0057389d  mov dword ptr [ebp - 0xb4], 8 
005738a7  mov dword ptr [ebp - 0x9c], 3 
005738b1  mov dword ptr [ebp - 0xa4], 2 
005738bb  call edi 
005738bd  push eax 
005738be  lea edx, [ebp - 0xa4] 
005738c4  push edx 
005738c5  lea eax, [ebp - 0x64] 
005738c8  push eax 
005738c9  call ebx 
005738cb  push eax 
005738cc  call dword ptr [0x5ea4a0] __vbaI4Var
005738d2  push eax 
005738d3  push 0x5e0670 
005738d8  lea ecx, [ebp - 0x74] 
005738db  push ecx 
005738dc  call dword ptr [0x5ea4d8] rtcLeftCharVar
005738e2  lea edx, [ebp - 0xb4] 
005738e8  push edx 
005738e9  lea eax, [ebp - 0x74] 
005738ec  mov dword ptr [ebp - 0xbc], 0x40f0e4 
005738f6  mov dword ptr [ebp - 0xc4], 8 
00573900  push eax 
00573901  lea ecx, [ebp - 0x84] 
00573907  push ecx 
00573908  call esi 
0057390a  push eax 
0057390b  lea edx, [ebp - 0xc4] 
00573911  push edx 
00573912  lea eax, [ebp - 0x94] 
00573918  push eax 
00573919  call esi 
0057391b  push eax 
0057391c  call dword ptr [0x5ea3b8] rtcKillFiles
00573922  lea ecx, [ebp - 0x94] 
00573928  push ecx 
00573929  lea edx, [ebp - 0x84] 
0057392f  push edx 
00573930  lea eax, [ebp - 0x74] 
00573933  push eax 
00573934  push 3 
00573936  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057393c  mov eax, dword ptr [0x5e0574] 
00573941  add esp, 0x10 
00573944  test eax, eax 
00573946  jne 0x57395d 
00573948  push 0x5e0574 
0057394d  push 0x402f1c 
00573952  call dword ptr [0x5ea460] __vbaNew2
00573958  mov eax, dword ptr [0x5e0574] 
0057395d  mov ecx, dword ptr [eax] 
0057395f  push 0 
00573961  push 8 
00573963  push eax 
00573964  call dword ptr [ecx + 0x2fc] 
0057396a  mov edi, dword ptr [0x5ea358] 
00573970  push eax 
00573971  lea edx, [ebp - 0x2c] 
00573974  push edx 
00573975  call edi 
00573977  push eax 
00573978  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057397e  add esp, 0xc 
00573981  lea ecx, [ebp - 0x2c] 
00573984  call dword ptr [0x5ea514] __vbaFreeObj
0057398a  mov eax, dword ptr [0x5e0574] 
0057398f  test eax, eax 
00573991  jne 0x5739a3 
00573993  push 0x5e0574 
00573998  push 0x402f1c 
0057399d  call dword ptr [0x5ea460] __vbaNew2
005739a3  mov ebx, dword ptr [0x5ea4d0] 
005739a9  mov esi, dword ptr [0x5e0574] 
005739af  mov edx, 0x5e0508 
005739b4  lea ecx, [ebp - 0x54] 
005739b7  call ebx 
005739b9  mov eax, dword ptr [esi] 
005739bb  lea ecx, [ebp - 0x54] 
005739be  push ecx 
005739bf  push esi 
005739c0  call dword ptr [eax + 0x6fc] 
005739c6  test eax, eax 
005739c8  jge 0x5739dc 
005739ca  push 0x6fc 
005739cf  push 0x40cbb8 
005739d4  push esi 
005739d5  push eax 
005739d6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005739dc  lea ecx, [ebp - 0x54] 
005739df  call dword ptr [0x5ea2d8] __vbaFreeVar
005739e5  mov eax, dword ptr [0x5e05b0] 
005739ea  test eax, eax 
005739ec  jne 0x573a03 
005739ee  push 0x5e05b0 
005739f3  push 0x40802c 
005739f8  call dword ptr [0x5ea460] __vbaNew2
005739fe  mov eax, dword ptr [0x5e05b0] 
00573a03  mov edx, dword ptr [eax] 
00573a05  push eax 
00573a06  call dword ptr [edx + 0x348] 
00573a0c  push eax 
00573a0d  lea eax, [ebp - 0x2c] 
00573a10  push eax 
00573a11  call edi 
00573a13  mov edx, dword ptr [0x5e00ac] 
00573a19  mov esi, eax 
00573a1b  mov ecx, dword ptr [esi] 
00573a1d  push edx 
00573a1e  push esi 
00573a1f  call dword ptr [ecx + 0xac] 
00573a25  test eax, eax 
00573a27  jge 0x573a3f 
00573a29  mov edi, dword ptr [0x5ea324] 
00573a2f  push 0xac 
00573a34  push 0x40f0ec 
00573a39  push esi 
00573a3a  push eax 
00573a3b  call edi 
00573a3d  jmp 0x573a45 
00573a3f  mov edi, dword ptr [0x5ea324] 
00573a45  lea ecx, [ebp - 0x2c] 
00573a48  call dword ptr [0x5ea514] __vbaFreeObj
00573a4e  mov edx, 0x5e06d0 
00573a53  mov ecx, 0x5e06e4 
00573a58  call ebx 
00573a5a  mov eax, dword ptr [0x5e05b0] 
00573a5f  test eax, eax 
00573a61  mov dword ptr [0x5e0728], 1 
00573a6b  jne 0x573a7d 
00573a6d  push 0x5e05b0 
00573a72  push 0x40802c 
00573a77  call dword ptr [0x5ea460] __vbaNew2
00573a7d  mov esi, dword ptr [0x5e05b0] 
00573a83  mov eax, dword ptr [esi] 
00573a85  push 0 
00573a87  push esi 
00573a88  call dword ptr [eax + 0xa4] 
00573a8e  test eax, eax 
00573a90  jge 0x573aa0 
00573a92  push 0xa4 
00573a97  push 0x40d1d0 
00573a9c  push esi 
00573a9d  push eax 
00573a9e  call edi 
00573aa0  call 0x5c13a0 
00573aa5  mov esi, dword ptr [ebp + 8] 
00573aa8  mov ecx, dword ptr [esi] 
00573aaa  push esi 
00573aab  call dword ptr [ecx + 0x2b4] 
00573ab1  test eax, eax 
00573ab3  jge 0x5744c5 
00573ab9  push 0x2b4 
00573abe  push 0x40e15c 
00573ac3  push esi 
00573ac4  push eax 
00573ac5  call edi 
00573ac7  jmp 0x5744c5 
00573acc  mov edx, dword ptr [ebp - 0xf4] 
00573ad2  push edx 
00573ad3  push 0x40f100 
00573ad8  call esi 
00573ada  test eax, eax 
00573adc  jne 0x573e66 
00573ae2  lea edx, [ebp - 0xa4] 
00573ae8  mov ecx, 0x5e063c 
00573aed  mov dword ptr [ebp - 0x9c], ebx 
00573af3  mov dword ptr [ebp - 0xa4], 2 
00573afd  call dword ptr [0x5ea2cc] __vbaVarMove
00573b03  cmp dword ptr [0x5e05b0], ebx 
00573b09  jne 0x573b1b 
00573b0b  push 0x5e05b0 
00573b10  push 0x40802c 
00573b15  call dword ptr [0x5ea460] __vbaNew2
00573b1b  mov esi, dword ptr [0x5e05b0] 
00573b21  mov eax, dword ptr [esi] 
00573b23  push 0xb 
00573b25  push esi 
00573b26  call dword ptr [eax + 0xa4] 
00573b2c  cmp eax, ebx 
00573b2e  jge 0x573b42 
00573b30  push 0xa4 
00573b35  push 0x40d1d0 
00573b3a  push esi 
00573b3b  push eax 
00573b3c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573b42  mov ecx, dword ptr [0x5e00b0] 
00573b48  mov edi, dword ptr [0x5ea328] 
00573b4e  push 0x5e0670 
00573b53  lea edx, [ebp - 0x54] 
00573b56  mov esi, 8 
00573b5b  push edx 
00573b5c  mov dword ptr [ebp - 0xac], ecx 
00573b62  mov dword ptr [ebp - 0xb4], esi 
00573b68  mov dword ptr [ebp - 0x9c], 3 
00573b72  mov dword ptr [ebp - 0xa4], 2 
00573b7c  call edi 
00573b7e  mov ebx, dword ptr [0x5ea2a8] 
00573b84  push eax 
00573b85  lea eax, [ebp - 0xa4] 
00573b8b  push eax 
00573b8c  lea ecx, [ebp - 0x64] 
00573b8f  push ecx 
00573b90  call ebx 
00573b92  push eax 
00573b93  call dword ptr [0x5ea4a0] __vbaI4Var
00573b99  push eax 
00573b9a  push 0x5e0670 
00573b9f  lea edx, [ebp - 0x74] 
00573ba2  push edx 
00573ba3  call dword ptr [0x5ea4d8] rtcLeftCharVar
00573ba9  lea eax, [ebp - 0xb4] 
00573baf  push eax 
00573bb0  lea ecx, [ebp - 0x74] 
00573bb3  push ecx 
00573bb4  lea edx, [ebp - 0x84] 
00573bba  mov dword ptr [ebp - 0xc4], esi 
00573bc0  mov esi, dword ptr [0x5ea4b0] 
00573bc6  push edx 
00573bc7  mov dword ptr [ebp - 0xbc], 0x40f0d8 
00573bd1  call esi 
00573bd3  push eax 
00573bd4  lea eax, [ebp - 0xc4] 
00573bda  push eax 
00573bdb  lea ecx, [ebp - 0x94] 
00573be1  push ecx 
00573be2  call esi 
00573be4  push eax 
00573be5  call dword ptr [0x5ea3b8] rtcKillFiles
00573beb  lea edx, [ebp - 0x94] 
00573bf1  push edx 
00573bf2  lea eax, [ebp - 0x84] 
00573bf8  push eax 
00573bf9  lea ecx, [ebp - 0x74] 
00573bfc  push ecx 
00573bfd  push 3 
00573bff  call dword ptr [0x5ea2f0] __vbaFreeVarList
00573c05  mov edx, dword ptr [0x5e00b0] 
00573c0b  add esp, 0x10 
00573c0e  push 0x5e0670 
00573c13  lea eax, [ebp - 0x54] 
00573c16  push eax 
00573c17  mov dword ptr [ebp - 0xac], edx 
00573c1d  mov dword ptr [ebp - 0xb4], 8 
00573c27  mov dword ptr [ebp - 0x9c], 3 
00573c31  mov dword ptr [ebp - 0xa4], 2 
00573c3b  call edi 
00573c3d  push eax 
00573c3e  lea ecx, [ebp - 0xa4] 
00573c44  push ecx 
00573c45  lea edx, [ebp - 0x64] 
00573c48  push edx 
00573c49  call ebx 
00573c4b  push eax 
00573c4c  call dword ptr [0x5ea4a0] __vbaI4Var
00573c52  push eax 
00573c53  push 0x5e0670 
00573c58  lea eax, [ebp - 0x74] 
00573c5b  push eax 
00573c5c  call dword ptr [0x5ea4d8] rtcLeftCharVar
00573c62  lea ecx, [ebp - 0xb4] 
00573c68  push ecx 
00573c69  lea edx, [ebp - 0x74] 
00573c6c  mov dword ptr [ebp - 0xbc], 0x40f0e4 
00573c76  mov dword ptr [ebp - 0xc4], 8 
00573c80  push edx 
00573c81  lea eax, [ebp - 0x84] 
00573c87  push eax 
00573c88  call esi 
00573c8a  push eax 
00573c8b  lea ecx, [ebp - 0xc4] 
00573c91  push ecx 
00573c92  lea edx, [ebp - 0x94] 
00573c98  push edx 
00573c99  call esi 
00573c9b  push eax 
00573c9c  call dword ptr [0x5ea3b8] rtcKillFiles
00573ca2  lea eax, [ebp - 0x94] 
00573ca8  push eax 
00573ca9  lea ecx, [ebp - 0x84] 
00573caf  push ecx 
00573cb0  lea edx, [ebp - 0x74] 
00573cb3  push edx 
00573cb4  push 3 
00573cb6  call dword ptr [0x5ea2f0] __vbaFreeVarList
00573cbc  mov eax, dword ptr [0x5e0574] 
00573cc1  add esp, 0x10 
00573cc4  test eax, eax 
00573cc6  jne 0x573cdd 
00573cc8  push 0x5e0574 
00573ccd  push 0x402f1c 
00573cd2  call dword ptr [0x5ea460] __vbaNew2
00573cd8  mov eax, dword ptr [0x5e0574] 
00573cdd  mov ecx, dword ptr [eax] 
00573cdf  push 0 
00573ce1  push 8 
00573ce3  push eax 
00573ce4  call dword ptr [ecx + 0x2fc] 
00573cea  mov edi, dword ptr [0x5ea358] 
00573cf0  push eax 
00573cf1  lea edx, [ebp - 0x2c] 
00573cf4  push edx 
00573cf5  call edi 
00573cf7  push eax 
00573cf8  call dword ptr [0x5ea2e4] __vbaLateIdCall
00573cfe  add esp, 0xc 
00573d01  lea ecx, [ebp - 0x2c] 
00573d04  call dword ptr [0x5ea514] __vbaFreeObj
00573d0a  mov eax, dword ptr [0x5e0574] 
00573d0f  test eax, eax 
00573d11  jne 0x573d27 
00573d13  mov ebx, dword ptr [0x5ea460] 
00573d19  push 0x5e0574 
00573d1e  push 0x402f1c 
00573d23  call ebx 
00573d25  jmp 0x573d2d 
00573d27  mov ebx, dword ptr [0x5ea460] 
00573d2d  mov esi, dword ptr [0x5e0574] 
00573d33  mov edx, 0x5e0508 
00573d38  lea ecx, [ebp - 0x54] 
00573d3b  call dword ptr [0x5ea4d0] __vbaVarCopy
00573d41  mov eax, dword ptr [esi] 
00573d43  lea ecx, [ebp - 0x54] 
00573d46  push ecx 
00573d47  push esi 
00573d48  call dword ptr [eax + 0x6fc] 
00573d4e  test eax, eax 
00573d50  jge 0x573d64 
00573d52  push 0x6fc 
00573d57  push 0x40cbb8 
00573d5c  push esi 
00573d5d  push eax 
00573d5e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573d64  lea ecx, [ebp - 0x54] 
00573d67  call dword ptr [0x5ea2d8] __vbaFreeVar
00573d6d  mov eax, dword ptr [0x5e05b0] 
00573d72  test eax, eax 
00573d74  jne 0x573d87 
00573d76  push 0x5e05b0 
00573d7b  push 0x40802c 
00573d80  call ebx 
00573d82  mov eax, dword ptr [0x5e05b0] 
00573d87  mov edx, dword ptr [eax] 
00573d89  push eax 
00573d8a  call dword ptr [edx + 0x348] 
00573d90  push eax 
00573d91  lea eax, [ebp - 0x2c] 
00573d94  push eax 
00573d95  call edi 
00573d97  mov edx, dword ptr [0x5e00b0] 
00573d9d  mov esi, eax 
00573d9f  mov ecx, dword ptr [esi] 
00573da1  push edx 
00573da2  push esi 
00573da3  call dword ptr [ecx + 0xac] 
00573da9  test eax, eax 
00573dab  jge 0x573dbf 
00573dad  push 0xac 
00573db2  push 0x40f0ec 
00573db7  push esi 
00573db8  push eax 
00573db9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573dbf  lea ecx, [ebp - 0x2c] 
00573dc2  call dword ptr [0x5ea514] __vbaFreeObj
00573dc8  mov ax, word ptr [0x5e06e0] 
00573dce  mov esi, 2 
00573dd3  lea edx, [ebp - 0xa4] 
00573dd9  mov ecx, 0x5e06e4 
00573dde  mov word ptr [ebp - 0x9c], ax 
00573de5  mov dword ptr [ebp - 0xa4], esi 
00573deb  call dword ptr [0x5ea2cc] __vbaVarMove
00573df1  mov dword ptr [0x5e0728], esi 
00573df7  call 0x5c13a0 
00573dfc  mov eax, dword ptr [0x5e05b0] 
00573e01  test eax, eax 
00573e03  jne 0x573e11 
00573e05  push 0x5e05b0 
00573e0a  push 0x40802c 
00573e0f  call ebx 
00573e11  mov esi, dword ptr [0x5e05b0] 
00573e17  mov ecx, dword ptr [esi] 
00573e19  push 0 
00573e1b  push esi 
00573e1c  call dword ptr [ecx + 0xa4] 
00573e22  test eax, eax 
00573e24  jge 0x573e38 
00573e26  push 0xa4 
00573e2b  push 0x40d1d0 
00573e30  push esi 
00573e31  push eax 
00573e32  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573e38  mov eax, dword ptr [ebp + 8] 
00573e3b  mov edx, dword ptr [eax] 
00573e3d  push eax 
00573e3e  call dword ptr [edx + 0x2b4] 
00573e44  test eax, eax 
00573e46  jge 0x5744c5 
00573e4c  mov ecx, dword ptr [ebp + 8] 
00573e4f  push 0x2b4 
00573e54  push 0x40e15c 
00573e59  push ecx 
00573e5a  push eax 
00573e5b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573e61  jmp 0x5744c5 
00573e66  mov edx, dword ptr [ebp - 0xf4] 
00573e6c  push edx 
00573e6d  push 0x40e150 
00573e72  call esi 
00573e74  test eax, eax 
00573e76  jne 0x5744c5 
00573e7c  mov eax, dword ptr [edi] 
00573e7e  push edi 
00573e7f  call dword ptr [eax + 0x6fc] 
00573e85  cmp eax, ebx 
00573e87  jge 0x573e9b 
00573e89  push 0x6fc 
00573e8e  push 0x40e18c 
00573e93  push edi 
00573e94  push eax 
00573e95  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573e9b  mov eax, dword ptr [0x5e0574] 
00573ea0  cmp eax, ebx 
00573ea2  jne 0x573eb9 
00573ea4  push 0x5e0574 
00573ea9  push 0x402f1c 
00573eae  call dword ptr [0x5ea460] __vbaNew2
00573eb4  mov eax, dword ptr [0x5e0574] 
00573eb9  mov ecx, dword ptr [eax] 
00573ebb  push ebx 
00573ebc  push 8 
00573ebe  push eax 
00573ebf  call dword ptr [ecx + 0x2fc] 
00573ec5  mov edi, dword ptr [0x5ea358] 
00573ecb  push eax 
00573ecc  lea edx, [ebp - 0x2c] 
00573ecf  push edx 
00573ed0  call edi 
00573ed2  push eax 
00573ed3  call dword ptr [0x5ea2e4] __vbaLateIdCall
00573ed9  add esp, 0xc 
00573edc  lea ecx, [ebp - 0x2c] 
00573edf  call dword ptr [0x5ea514] __vbaFreeObj
00573ee5  cmp dword ptr [0x5e0574], ebx 
00573eeb  jne 0x573efd 
00573eed  push 0x5e0574 
00573ef2  push 0x402f1c 
00573ef7  call dword ptr [0x5ea460] __vbaNew2
00573efd  mov esi, dword ptr [0x5e0574] 
00573f03  mov edx, 0x5e03a8 
00573f08  lea ecx, [ebp - 0x54] 
00573f0b  call dword ptr [0x5ea4d0] __vbaVarCopy
00573f11  mov eax, dword ptr [esi] 
00573f13  lea ecx, [ebp - 0x54] 
00573f16  push ecx 
00573f17  push esi 
00573f18  call dword ptr [eax + 0x6fc] 
00573f1e  test eax, eax 
00573f20  jge 0x573f34 
00573f22  push 0x6fc 
00573f27  push 0x40cbb8 
00573f2c  push esi 
00573f2d  push eax 
00573f2e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573f34  lea ecx, [ebp - 0x54] 
00573f37  call dword ptr [0x5ea2d8] __vbaFreeVar
00573f3d  mov eax, dword ptr [0x5e0588] 
00573f42  test eax, eax 
00573f44  jne 0x573f56 
00573f46  push 0x5e0588 
00573f4b  push 0x4090f8 
00573f50  call dword ptr [0x5ea460] __vbaNew2
00573f56  mov esi, dword ptr [0x5e0588] 
00573f5c  mov edx, dword ptr [esi] 
00573f5e  push 0 
00573f60  push esi 
00573f61  call dword ptr [edx + 0x1bc] 
00573f67  test eax, eax 
00573f69  jge 0x573f7d 
00573f6b  push 0x1bc 
00573f70  push 0x40cc6c 
00573f75  push esi 
00573f76  push eax 
00573f77  call dword ptr [0x5ea324] __vbaHresultCheckObj
00573f7d  mov eax, dword ptr [0x5e0588] 
00573f82  test eax, eax 
00573f84  mov esi, 2 
00573f89  mov dword ptr [ebp - 0x9c], 1 
00573f93  mov dword ptr [ebp - 0xa4], esi 
00573f99  mov dword ptr [ebp - 0xac], 0x64 
00573fa3  mov dword ptr [ebp - 0xb4], esi 
00573fa9  jne 0x573fc0 
00573fab  push 0x5e0588 
00573fb0  push 0x4090f8 
00573fb5  call dword ptr [0x5ea460] __vbaNew2
00573fbb  mov eax, dword ptr [0x5e0588] 
00573fc0  mov edx, dword ptr [ebp - 0xa4] 
00573fc6  sub esp, 0x10 
00573fc9  mov ecx, esp 
00573fcb  mov dword ptr [ecx], edx 
00573fcd  mov edx, dword ptr [ebp - 0xa0] 
00573fd3  mov dword ptr [ecx + 4], edx 
00573fd6  mov edx, dword ptr [ebp - 0x9c] 
00573fdc  mov dword ptr [ecx + 8], edx 
00573fdf  mov edx, dword ptr [ebp - 0x98] 
00573fe5  mov dword ptr [ecx + 0xc], edx 
00573fe8  mov edx, dword ptr [ebp - 0xb4] 
00573fee  sub esp, 0x10 
00573ff1  mov ecx, esp 
00573ff3  mov dword ptr [ecx], edx 
00573ff5  mov edx, dword ptr [ebp - 0xb0] 
00573ffb  mov dword ptr [ecx + 4], edx 
00573ffe  mov edx, dword ptr [ebp - 0xac] 
00574004  mov dword ptr [ecx + 8], edx 
00574007  mov edx, dword ptr [ebp - 0xa8] 
0057400d  push esi 
0057400e  push 5 
00574010  mov dword ptr [ecx + 0xc], edx 
00574013  mov ecx, dword ptr [eax] 
00574015  push eax 
00574016  call dword ptr [ecx + 0x34c] 
0057401c  push eax 
0057401d  lea edx, [ebp - 0x2c] 
00574020  push edx 
00574021  call edi 
00574023  push eax 
00574024  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057402a  add esp, 0x2c 
0057402d  lea ecx, [ebp - 0x2c] 
00574030  call dword ptr [0x5ea514] __vbaFreeObj
00574036  mov ebx, dword ptr [0x5ea37c] 
0057403c  push 0x5e03a8 
00574041  call dword ptr [0x5ea4a0] __vbaI4Var
00574047  mov dword ptr [ebp - 0x9c], eax 
0057404d  mov eax, dword ptr [0x5e0574] 
00574052  test eax, eax 
00574054  mov dword ptr [ebp - 0xa4], 3 
0057405e  jne 0x574075 
00574060  push 0x5e0574 
00574065  push 0x402f1c 
0057406a  call dword ptr [0x5ea460] __vbaNew2
00574070  mov eax, dword ptr [0x5e0574] 
00574075  mov edx, dword ptr [ebp - 0xa4] 
0057407b  sub esp, 0x10 
0057407e  mov ecx, esp 
00574080  mov dword ptr [ecx], edx 
00574082  mov edx, dword ptr [ebp - 0xa0] 
00574088  mov dword ptr [ecx + 4], edx 
0057408b  mov edx, dword ptr [ebp - 0x9c] 
00574091  mov dword ptr [ecx + 8], edx 
00574094  mov edx, dword ptr [ebp - 0x98] 
0057409a  push 1 
0057409c  push 0x14 
0057409e  mov dword ptr [ecx + 0xc], edx 
005740a1  mov ecx, dword ptr [eax] 
005740a3  push eax 
005740a4  call dword ptr [ecx + 0x2fc] 
005740aa  push eax 
005740ab  lea edx, [ebp - 0x2c] 
005740ae  push edx 
005740af  call edi 
005740b1  push eax 
005740b2  lea eax, [ebp - 0x54] 
005740b5  push eax 
005740b6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005740bc  add esp, 0x20 
005740bf  push eax 
005740c0  call ebx 
005740c2  lea ecx, [ebp - 0x2c] 
005740c5  mov si, ax 
005740c8  call dword ptr [0x5ea514] __vbaFreeObj
005740ce  lea ecx, [ebp - 0x54] 
005740d1  call dword ptr [0x5ea2d8] __vbaFreeVar
005740d7  test si, si 
005740da  jne 0x57403c 
005740e0  mov eax, dword ptr [0x5e0574] 
005740e5  test eax, eax 
005740e7  jne 0x5740fe 
005740e9  push 0x5e0574 
005740ee  push 0x402f1c 
005740f3  call dword ptr [0x5ea460] __vbaNew2
005740f9  mov eax, dword ptr [0x5e0574] 
005740fe  mov ecx, dword ptr [eax] 
00574100  push 0 
00574102  push 8 
00574104  push eax 
00574105  call dword ptr [ecx + 0x2fc] 
0057410b  push eax 
0057410c  lea edx, [ebp - 0x2c] 
0057410f  push edx 
00574110  call edi 
00574112  mov esi, dword ptr [0x5ea2e4] 
00574118  push eax 
00574119  call esi 
0057411b  add esp, 0xc 
0057411e  lea ecx, [ebp - 0x2c] 
00574121  call dword ptr [0x5ea514] __vbaFreeObj
00574127  mov eax, dword ptr [0x5e0628] 
0057412c  test eax, eax 
0057412e  jne 0x574145 
00574130  push 0x5e0628 
00574135  push 0x402d6c 
0057413a  call dword ptr [0x5ea460] __vbaNew2
00574140  mov eax, dword ptr [0x5e0628] 
00574145  mov ecx, dword ptr [eax] 
00574147  push 0 
00574149  push 8 
0057414b  push eax 
0057414c  call dword ptr [ecx + 0x2fc] 
00574152  push eax 
00574153  lea edx, [ebp - 0x2c] 
00574156  push edx 
00574157  call edi 
00574159  push eax 
0057415a  call esi 
0057415c  add esp, 0xc 
0057415f  lea ecx, [ebp - 0x2c] 
00574162  call dword ptr [0x5ea514] __vbaFreeObj
00574168  mov ebx, dword ptr [ebp + 8] 
0057416b  mov eax, dword ptr [ebx] 
0057416d  push ebx 
0057416e  call dword ptr [eax + 0x300] 
00574174  push eax 
00574175  lea ecx, [ebp - 0x3c] 
00574178  push ecx 
00574179  call edi 
0057417b  mov esi, eax 
0057417d  mov edx, dword ptr [esi] 
0057417f  lea eax, [ebp - 0x40] 
00574182  push eax 
00574183  push 0 
00574185  push esi 
00574186  call dword ptr [edx + 0x40] 
00574189  test eax, eax 
0057418b  jge 0x57419c 
0057418d  push 0x40 
0057418f  push 0x40dadc 
00574194  push esi 
00574195  push eax 
00574196  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057419c  mov ecx, dword ptr [ebp - 0x40] 
0057419f  mov edx, dword ptr [ebx] 
005741a1  push 0x40c928 
005741a6  push 0 
005741a8  push 4 
005741aa  push ebx 
005741ab  mov dword ptr [ebp - 0xec], ecx 
005741b1  call dword ptr [edx + 0x304] 
005741b7  push eax 
005741b8  lea eax, [ebp - 0x2c] 
005741bb  push eax 
005741bc  call edi 
005741be  push eax 
005741bf  lea ecx, [ebp - 0x54] 
005741c2  push ecx 
005741c3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005741c9  add esp, 0x10 
005741cc  push eax 
005741cd  call dword ptr [0x5ea3d4] __vbaCastObjVar
005741d3  push eax 
005741d4  lea edx, [ebp - 0x30] 
005741d7  push edx 
005741d8  call edi 
005741da  mov esi, eax 
005741dc  lea ecx, [ebp - 0x34] 
005741df  push ecx 
005741e0  mov eax, 2 
005741e5  lea edx, [ebp - 0x64] 
005741e8  push edx 
005741e9  mov dword ptr [ebp - 0x5c], eax 
005741ec  mov dword ptr [ebp - 0x64], eax 
005741ef  mov eax, dword ptr [esi] 
005741f1  push esi 
005741f2  call dword ptr [eax + 0x24] 
005741f5  test eax, eax 
005741f7  jge 0x574208 
005741f9  push 0x24 
005741fb  push 0x40c928 
00574200  push esi 
00574201  push eax 
00574202  call dword ptr [0x5ea324] __vbaHresultCheckObj
00574208  mov eax, dword ptr [ebp - 0x34] 
0057420b  mov ecx, dword ptr [eax] 
0057420d  lea edx, [ebp - 0x38] 
00574210  push edx 
00574211  push eax 
00574212  mov esi, eax 
00574214  call dword ptr [ecx + 0x34] 
00574217  test eax, eax 
00574219  jge 0x57422a 
0057421b  push 0x34 
0057421d  push 0x40c970 
00574222  push esi 
00574223  push eax 
00574224  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057422a  mov eax, dword ptr [ebp - 0x38] 
0057422d  mov esi, dword ptr [ebp - 0xec] 
00574233  push eax 
00574234  mov dword ptr [ebp - 0x38], 0 
0057423b  mov edx, dword ptr [esi] 
0057423d  lea eax, [ebp - 0x44] 
00574240  push eax 
00574241  mov dword ptr [ebp - 0x148], edx 
00574247  call edi 
00574249  mov ecx, dword ptr [ebp - 0x148] 
0057424f  push eax 
00574250  push esi 
00574251  call dword ptr [ecx + 0x5c] 
00574254  test eax, eax 
00574256  jge 0x57426b 
00574258  push 0x5c 
0057425a  push 0x40c980 
0057425f  push esi 
00574260  mov esi, dword ptr [0x5ea324] 
00574266  push eax 
00574267  call esi 
00574269  jmp 0x574271 
0057426b  mov esi, dword ptr [0x5ea324] 
00574271  lea edx, [ebp - 0x40] 
00574274  push edx 
00574275  lea eax, [ebp - 0x44] 
00574278  push eax 
00574279  lea ecx, [ebp - 0x3c] 
0057427c  push ecx 
0057427d  lea edx, [ebp - 0x34] 
00574280  push edx 
00574281  lea eax, [ebp - 0x30] 
00574284  push eax 
00574285  lea ecx, [ebp - 0x2c] 
00574288  push ecx 
00574289  push 6 
0057428b  call dword ptr [0x5ea300] __vbaFreeObjList
00574291  add esp, 0x1c 
00574294  lea edx, [ebp - 0x64] 
00574297  push edx 
00574298  lea eax, [ebp - 0x54] 
0057429b  push eax 
0057429c  mov edi, 2 
005742a1  push edi 
005742a2  call dword ptr [0x5ea2f0] __vbaFreeVarList
005742a8  mov ecx, dword ptr [ebx] 
005742aa  add esp, 0xc 
005742ad  push ebx 
005742ae  call dword ptr [ecx + 0x2a0] 
005742b4  test eax, eax 
005742b6  jge 0x5742c6 
005742b8  push 0x2a0 
005742bd  push 0x40e15c 
005742c2  push ebx 
005742c3  push eax 
005742c4  call esi 
005742c6  mov eax, dword ptr [0x5e136c] 
005742cb  test eax, eax 
005742cd  mov dword ptr [ebp - 0xac], 0xffffffff 
005742d7  mov dword ptr [ebp - 0xb4], edi 
005742dd  mov dword ptr [ebp - 0xbc], 0 
005742e7  mov dword ptr [ebp - 0xc4], edi 
005742ed  jne 0x5742ff 
005742ef  push 0x5e136c 
005742f4  push 0x40c8e8 
005742f9  call dword ptr [0x5ea460] __vbaNew2
005742ff  mov edi, dword ptr [0x5e136c] 
00574305  mov edx, dword ptr [edi] 
00574307  lea eax, [ebp - 0x2c] 
0057430a  push eax 
0057430b  push edi 
0057430c  call dword ptr [edx + 0x28] 
0057430f  test eax, eax 
00574311  jge 0x57431e 
00574313  push 0x28 
00574315  push 0x40c8d8 
0057431a  push edi 
0057431b  push eax 
0057431c  call esi 
0057431e  mov eax, dword ptr [ebp - 0x2c] 
00574321  lea ecx, [ebp - 0xb4] 
00574327  push ecx 
00574328  lea edx, [ebp - 0xc4] 
0057432e  push edx 
0057432f  push 0 
00574331  push 0x40e224 
00574336  push eax 
00574337  lea ecx, [ebp - 0x54] 
0057433a  push ecx 
0057433b  mov dword ptr [ebp - 0x9c], 1 
00574345  mov dword ptr [ebp - 0xa4], 2 
0057434f  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
00574355  add esp, 0x10 
00574358  push eax 
00574359  lea edx, [ebp - 0xa4] 
0057435f  push edx 
00574360  lea eax, [ebp - 0x64] 
00574363  push eax 
00574364  call dword ptr [0x5ea2a8] __vbaVarSub
0057436a  push eax 
0057436b  lea ecx, [ebp - 0x114] 
00574371  push ecx 
00574372  lea edx, [ebp - 0x104] 
00574378  push edx 
00574379  lea eax, [ebp - 0x24] 
0057437c  push eax 
0057437d  call dword ptr [0x5ea340] __vbaVarForInit
00574383  lea ecx, [ebp - 0x2c] 
00574386  mov esi, eax 
00574388  call dword ptr [0x5ea514] __vbaFreeObj
0057438e  lea ecx, [ebp - 0x54] 
00574391  call dword ptr [0x5ea2d8] __vbaFreeVar
00574397  mov ebx, dword ptr [0x5ea334] 
0057439d  test esi, esi 
0057439f  je 0x5744b3 
005743a5  mov eax, dword ptr [ebp - 0x24] 
005743a8  test ah, 0x40 
005743ab  mov dword ptr [ebp - 0xac], 0xb 
005743b5  mov dword ptr [ebp - 0xb4], 2 
005743bf  je 0x5743c6 
005743c1  lea esi, [ebp - 0x24] 
005743c4  jmp 0x5743df 
005743c6  lea ecx, [ebp - 0x24] 
005743c9  mov dword ptr [ebp - 0x9c], ecx 
005743cf  mov dword ptr [ebp - 0xa4], 0x400c 
005743d9  lea esi, [ebp - 0xa4] 
005743df  mov eax, dword ptr [0x5e136c] 
005743e4  test eax, eax 
005743e6  jne 0x5743f8 
005743e8  push 0x5e136c 
005743ed  push 0x40c8e8 
005743f2  call dword ptr [0x5ea460] __vbaNew2
005743f8  mov edi, dword ptr [0x5e136c] 
005743fe  mov edx, dword ptr [edi] 
00574400  lea eax, [ebp - 0x2c] 
00574403  push eax 
00574404  push edi 
00574405  call dword ptr [edx + 0x28] 
00574408  test eax, eax 
0057440a  jge 0x57441b 
0057440c  push 0x28 
0057440e  push 0x40c8d8 
00574413  push edi 
00574414  push eax 
00574415  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057441b  mov edx, dword ptr [ebp - 0xb4] 
00574421  mov eax, dword ptr [ebp - 0xb0] 
00574427  sub esp, 0x10 
0057442a  mov ecx, esp 
0057442c  mov dword ptr [ecx], edx 
0057442e  mov edx, dword ptr [ebp - 0xac] 
00574434  mov dword ptr [ecx + 4], eax 
00574437  mov eax, dword ptr [ebp - 0xa8] 
0057443d  mov dword ptr [ecx + 8], edx 
00574440  mov edx, dword ptr [esi] 
00574442  mov dword ptr [ecx + 0xc], eax 
00574445  mov eax, dword ptr [esi + 4] 
00574448  push 0x40e230 
0057444d  sub esp, 0x10 
00574450  mov ecx, esp 
00574452  mov dword ptr [ecx], edx 
00574454  mov edx, dword ptr [esi + 8] 
00574457  mov dword ptr [ecx + 4], eax 
0057445a  mov eax, dword ptr [esi + 0xc] 
0057445d  mov dword ptr [ecx + 8], edx 
00574460  push 1 
00574462  mov dword ptr [ecx + 0xc], eax 
00574465  mov ecx, dword ptr [ebp - 0x2c] 
00574468  push 0 
0057446a  push ecx 
0057446b  lea edx, [ebp - 0x64] 
0057446e  push edx 
0057446f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00574475  add esp, 0x20 
00574478  push eax 
00574479  call dword ptr [0x5ea3c4] __vbaObjVar
0057447f  push eax 
00574480  call ebx 
00574482  lea ecx, [ebp - 0x2c] 
00574485  call dword ptr [0x5ea514] __vbaFreeObj
0057448b  lea ecx, [ebp - 0x64] 
0057448e  call dword ptr [0x5ea2d8] __vbaFreeVar
00574494  lea eax, [ebp - 0x114] 
0057449a  push eax 
0057449b  lea ecx, [ebp - 0x104] 
005744a1  push ecx 
005744a2  lea edx, [ebp - 0x24] 
005744a5  push edx 
005744a6  call dword ptr [0x5ea508] __vbaVarForNext
005744ac  mov esi, eax 
005744ae  jmp 0x57439d 
005744b3  lea eax, [ebp - 0x54] 
005744b6  push eax 
005744b7  call 0x5aed50 
005744bc  lea ecx, [ebp - 0x54] 
005744bf  call dword ptr [0x5ea2d8] __vbaFreeVar
005744c5  mov dword ptr [ebp - 4], 0 
005744cc  wait  
005744cd  push 0x574559 
005744d2  jmp 0x57452a 
005744d4  lea ecx, [ebp - 0x28] 
005744d7  call dword ptr [0x5ea510] __vbaFreeStr
005744dd  lea ecx, [ebp - 0x44] 
005744e0  push ecx 
005744e1  lea edx, [ebp - 0x40] 
005744e4  push edx 
005744e5  lea eax, [ebp - 0x3c] 
005744e8  push eax 
005744e9  lea ecx, [ebp - 0x38] 
005744ec  push ecx 
005744ed  lea edx, [ebp - 0x34] 
005744f0  push edx 
005744f1  lea eax, [ebp - 0x30] 
005744f4  push eax 
005744f5  lea ecx, [ebp - 0x2c] 
005744f8  push ecx 
005744f9  push 7 
005744fb  call dword ptr [0x5ea300] __vbaFreeObjList
00574501  add esp, 0x20 
00574504  lea edx, [ebp - 0x94] 
0057450a  push edx 
0057450b  lea eax, [ebp - 0x84] 
00574511  push eax 
00574512  lea ecx, [ebp - 0x74] 
00574515  push ecx 
00574516  lea edx, [ebp - 0x64] 
00574519  push edx 
0057451a  lea eax, [ebp - 0x54] 
0057451d  push eax 
0057451e  push 5 
00574520  call dword ptr [0x5ea2f0] __vbaFreeVarList
00574526  add esp, 0x18 
00574529  ret  
0057452a  lea ecx, [ebp - 0xf4] 
00574530  call dword ptr [0x5ea510] __vbaFreeStr
00574536  lea ecx, [ebp - 0x114] 
0057453c  push ecx 
0057453d  lea edx, [ebp - 0x104] 
00574543  push edx 
00574544  push 2 
00574546  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057454c  add esp, 0xc 
0057454f  lea ecx, [ebp - 0x24] 
00574552  jmp dword ptr [0x5ea2d8] __vbaFreeVar
00574558  ret  
00574559  mov eax, dword ptr [ebp + 8] 
0057455c  mov ecx, dword ptr [eax] 
0057455e  push eax 
0057455f  call dword ptr [ecx + 8] 
00574562  mov ecx, dword ptr [ebp - 0x14] 
00574565  mov eax, dword ptr [ebp - 4] 
00574568  pop edi 
00574569  pop esi 
0057456a  mov dword ptr fs:[0], ecx 
00574571  pop ebx 
00574572  mov esp, ebp 
00574574  pop ebp 
00574575  ret 8 
00574578  jmp 0x40237c 
0057457d  nop  
0057457e  nop  
0057457f  nop  
