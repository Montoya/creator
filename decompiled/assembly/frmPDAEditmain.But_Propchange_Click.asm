00596160  push ebp 
00596161  mov ebp, esp 
00596163  sub esp, 0xc 
00596166  push 0x402376 
0059616b  mov eax, dword ptr fs:[0] 
00596171  push eax 
00596172  mov dword ptr fs:[0], esp 
00596179  sub esp, 0x5c 
0059617c  mov eax, dword ptr [ebp + 8] 
0059617f  push ebx 
00596180  push esi 
00596181  push edi 
00596182  mov ecx, eax 
00596184  and eax, 0xfffffffe 
00596187  mov edx, dword ptr [eax] 
00596189  mov dword ptr [ebp - 0xc], esp 
0059618c  and ecx, 1 
0059618f  mov dword ptr [ebp - 8], 0x401918 
00596196  push eax 
00596197  mov dword ptr [ebp - 4], ecx 
0059619a  mov dword ptr [ebp + 8], eax 
0059619d  call dword ptr [edx + 4] 
005961a0  xor esi, esi 
005961a2  push 0x5e017c 
005961a7  lea eax, [ebp - 0x3c] 
005961aa  mov dword ptr [ebp - 0x3c], esi 
005961ad  push eax 
005961ae  mov dword ptr [ebp - 0x18], esi 
005961b1  mov dword ptr [ebp - 0x1c], esi 
005961b4  mov dword ptr [ebp - 0x2c], esi 
005961b7  mov dword ptr [ebp - 0x4c], esi 
005961ba  mov dword ptr [ebp - 0x50], esi 
005961bd  mov dword ptr [ebp - 0x68], esi 
005961c0  mov dword ptr [ebp - 0x34], 1 
005961c7  mov dword ptr [ebp - 0x3c], 0x8002 
005961ce  call dword ptr [0x5ea3c0] __vbaVarTstEq
005961d4  test ax, ax 
005961d7  je 0x5961fe 
005961d9  mov edx, 0x410950 
005961de  lea ecx, [ebp - 0x18] 
005961e1  call dword ptr [0x5ea474] __vbaStrCopy
005961e7  lea ecx, [ebp - 0x18] 
005961ea  push ecx 
005961eb  call 0x5b0550 
005961f0  lea ecx, [ebp - 0x18] 
005961f3  call dword ptr [0x5ea510] __vbaFreeStr
005961f9  jmp 0x596a47 
005961fe  call 0x5abb80 
00596203  mov eax, dword ptr [0x5e05d8] 
00596208  cmp eax, esi 
0059620a  jne 0x596225 
0059620c  mov edi, dword ptr [0x5ea460] 
00596212  push 0x5e05d8 
00596217  push 0x403f60 
0059621c  call edi 
0059621e  mov eax, dword ptr [0x5e05d8] 
00596223  jmp 0x59622b 
00596225  mov edi, dword ptr [0x5ea460] 
0059622b  mov edx, dword ptr [eax] 
0059622d  push eax 
0059622e  call dword ptr [edx + 0x304] 
00596234  mov ebx, dword ptr [0x5ea358] 
0059623a  push eax 
0059623b  lea eax, [ebp - 0x1c] 
0059623e  push eax 
0059623f  call ebx 
00596241  mov esi, eax 
00596243  mov ecx, dword ptr [esi] 
00596245  push 0 
00596247  push esi 
00596248  call dword ptr [ecx + 0x94] 
0059624e  test eax, eax 
00596250  jge 0x596264 
00596252  push 0x94 
00596257  push 0x40d8e0 
0059625c  push esi 
0059625d  push eax 
0059625e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596264  mov esi, dword ptr [0x5ea514] 
0059626a  lea ecx, [ebp - 0x1c] 
0059626d  call esi 
0059626f  mov eax, dword ptr [0x5e0574] 
00596274  test eax, eax 
00596276  jne 0x596289 
00596278  push 0x5e0574 
0059627d  push 0x402f1c 
00596282  call edi 
00596284  mov eax, dword ptr [0x5e0574] 
00596289  mov edx, dword ptr [eax] 
0059628b  push 0 
0059628d  push 8 
0059628f  push eax 
00596290  call dword ptr [edx + 0x2fc] 
00596296  push eax 
00596297  lea eax, [ebp - 0x1c] 
0059629a  push eax 
0059629b  call ebx 
0059629d  mov ebx, dword ptr [0x5ea2e4] 
005962a3  push eax 
005962a4  call ebx 
005962a6  add esp, 0xc 
005962a9  lea ecx, [ebp - 0x1c] 
005962ac  call esi 
005962ae  mov eax, dword ptr [0x5e0574] 
005962b3  test eax, eax 
005962b5  jne 0x5962c3 
005962b7  push 0x5e0574 
005962bc  push 0x402f1c 
005962c1  call edi 
005962c3  mov esi, dword ptr [0x5e0574] 
005962c9  mov edx, 0x5e0378 
005962ce  lea ecx, [ebp - 0x2c] 
005962d1  call dword ptr [0x5ea4d0] __vbaVarCopy
005962d7  mov ecx, dword ptr [esi] 
005962d9  lea edx, [ebp - 0x2c] 
005962dc  push edx 
005962dd  push esi 
005962de  call dword ptr [ecx + 0x6fc] 
005962e4  test eax, eax 
005962e6  jge 0x5962fa 
005962e8  push 0x6fc 
005962ed  push 0x40cbb8 
005962f2  push esi 
005962f3  push eax 
005962f4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005962fa  lea ecx, [ebp - 0x2c] 
005962fd  call dword ptr [0x5ea2d8] __vbaFreeVar
00596303  mov eax, dword ptr [0x5e0588] 
00596308  test eax, eax 
0059630a  jne 0x596318 
0059630c  push 0x5e0588 
00596311  push 0x4090f8 
00596316  call edi 
00596318  mov esi, dword ptr [0x5e0588] 
0059631e  mov eax, dword ptr [esi] 
00596320  lea ecx, [ebp - 0x2c] 
00596323  push ecx 
00596324  push esi 
00596325  call dword ptr [eax + 0x760] 
0059632b  test eax, eax 
0059632d  jge 0x596341 
0059632f  push 0x760 
00596334  push 0x40cc9c 
00596339  push esi 
0059633a  push eax 
0059633b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596341  lea edx, [ebp - 0x2c] 
00596344  lea ecx, [ebp - 0x68] 
00596347  call dword ptr [0x5ea2cc] __vbaVarMove
0059634d  mov edi, dword ptr [0x5ea3c0] 
00596353  lea edx, [ebp - 0x68] 
00596356  push edx 
00596357  lea eax, [ebp - 0x3c] 
0059635a  mov esi, 0x8008 
0059635f  push eax 
00596360  mov dword ptr [ebp - 0x34], 0x4101b4 
00596367  mov dword ptr [ebp - 0x3c], esi 
0059636a  call edi 
0059636c  test ax, ax 
0059636f  je 0x596487 
00596375  mov eax, dword ptr [0x5e0588] 
0059637a  test eax, eax 
0059637c  mov edi, 2 
00596381  mov dword ptr [ebp - 0x34], 0xc 
00596388  mov dword ptr [ebp - 0x3c], edi 
0059638b  mov esi, 1 
00596390  jne 0x596617 
00596396  push 0x5e0588 
0059639b  push 0x4090f8 
005963a0  call dword ptr [0x5ea460] __vbaNew2
005963a6  mov edx, dword ptr [ebp - 0x3c] 
005963a9  mov eax, dword ptr [0x5e0588] 
005963ae  sub esp, 0x10 
005963b1  mov ecx, esp 
005963b3  mov dword ptr [ecx], edx 
005963b5  mov edx, dword ptr [ebp - 0x38] 
005963b8  mov dword ptr [ecx + 4], edx 
005963bb  mov edx, dword ptr [ebp - 0x34] 
005963be  mov dword ptr [ecx + 8], edx 
005963c1  mov edx, dword ptr [ebp - 0x30] 
005963c4  mov dword ptr [ecx + 0xc], edx 
005963c7  mov edx, dword ptr [ebp - 0x48] 
005963ca  sub esp, 0x10 
005963cd  mov ecx, esp 
005963cf  mov dword ptr [ecx], edi 
005963d1  mov dword ptr [ecx + 4], edx 
005963d4  mov edx, dword ptr [ebp - 0x40] 
005963d7  push edi 
005963d8  mov dword ptr [ecx + 8], esi 
005963db  push 5 
005963dd  mov dword ptr [ecx + 0xc], edx 
005963e0  mov ecx, dword ptr [eax] 
005963e2  push eax 
005963e3  call dword ptr [ecx + 0x34c] 
005963e9  push eax 
005963ea  lea edx, [ebp - 0x1c] 
005963ed  push edx 
005963ee  call dword ptr [0x5ea358] __vbaObjSet
005963f4  push eax 
005963f5  call ebx 
005963f7  add esp, 0x2c 
005963fa  lea ecx, [ebp - 0x1c] 
005963fd  call dword ptr [0x5ea514] __vbaFreeObj
00596403  mov eax, dword ptr [0x5e07fc] 
00596408  test eax, eax 
0059640a  jne 0x596689 
00596410  push 0x5e07fc 
00596415  push 0x4074c4 
0059641a  call dword ptr [0x5ea460] __vbaNew2
00596420  mov esi, dword ptr [0x5e07fc] 
00596426  mov eax, dword ptr [esi] 
00596428  push -1 
0059642a  push esi 
0059642b  call dword ptr [eax + 0x94] 
00596431  test eax, eax 
00596433  jge 0x5966b0 
00596439  push 0x94 
0059643e  push 0x40f668 
00596443  push esi 
00596444  push eax 
00596445  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059644b  mov eax, dword ptr [0x5e07fc] 
00596450  test eax, eax 
00596452  jne 0x5966c9 
00596458  push 0x5e07fc 
0059645d  push 0x4074c4 
00596462  call dword ptr [0x5ea460] __vbaNew2
00596468  mov esi, dword ptr [0x5e07fc] 
0059646e  lea edx, [ebp - 0x50] 
00596471  push edx 
00596472  mov dword ptr [ebp - 0x50], 0 
00596479  mov ecx, dword ptr [esi] 
0059647b  push esi 
0059647c  call dword ptr [ecx + 0x6f8] 
00596482  jmp 0x596803 
00596487  lea eax, [ebp - 0x68] 
0059648a  push eax 
0059648b  lea ecx, [ebp - 0x3c] 
0059648e  push ecx 
0059648f  mov dword ptr [ebp - 0x34], 0x4101d4 
00596496  mov dword ptr [ebp - 0x3c], esi 
00596499  call edi 
0059649b  test ax, ax 
0059649e  je 0x5965c8 
005964a4  mov eax, dword ptr [0x5e0588] 
005964a9  test eax, eax 
005964ab  mov edi, 2 
005964b0  mov dword ptr [ebp - 0x34], 0xc 
005964b7  mov dword ptr [ebp - 0x3c], edi 
005964ba  mov esi, 1 
005964bf  jne 0x596737 
005964c5  push 0x5e0588 
005964ca  push 0x4090f8 
005964cf  call dword ptr [0x5ea460] __vbaNew2
005964d5  mov ecx, dword ptr [ebp - 0x3c] 
005964d8  mov eax, dword ptr [0x5e0588] 
005964dd  sub esp, 0x10 
005964e0  mov edx, esp 
005964e2  mov dword ptr [edx], ecx 
005964e4  mov ecx, dword ptr [ebp - 0x38] 
005964e7  mov dword ptr [edx + 4], ecx 
005964ea  mov ecx, dword ptr [ebp - 0x34] 
005964ed  mov dword ptr [edx + 8], ecx 
005964f0  mov ecx, dword ptr [ebp - 0x30] 
005964f3  mov dword ptr [edx + 0xc], ecx 
005964f6  mov ecx, dword ptr [ebp - 0x48] 
005964f9  sub esp, 0x10 
005964fc  mov edx, esp 
005964fe  mov dword ptr [edx], edi 
00596500  mov dword ptr [edx + 4], ecx 
00596503  mov ecx, dword ptr [ebp - 0x40] 
00596506  push edi 
00596507  mov dword ptr [edx + 8], esi 
0059650a  push 5 
0059650c  mov dword ptr [edx + 0xc], ecx 
0059650f  mov edx, dword ptr [eax] 
00596511  push eax 
00596512  call dword ptr [edx + 0x34c] 
00596518  push eax 
00596519  lea eax, [ebp - 0x1c] 
0059651c  push eax 
0059651d  call dword ptr [0x5ea358] __vbaObjSet
00596523  push eax 
00596524  call ebx 
00596526  add esp, 0x2c 
00596529  lea ecx, [ebp - 0x1c] 
0059652c  call dword ptr [0x5ea514] __vbaFreeObj
00596532  mov eax, dword ptr [0x5e07fc] 
00596537  test eax, eax 
00596539  jne 0x5967a9 
0059653f  push 0x5e07fc 
00596544  push 0x4074c4 
00596549  call dword ptr [0x5ea460] __vbaNew2
0059654f  mov esi, dword ptr [0x5e07fc] 
00596555  mov ecx, dword ptr [esi] 
00596557  push -1 
00596559  push esi 
0059655a  call dword ptr [ecx + 0x94] 
00596560  test eax, eax 
00596562  jge 0x5967d0 
00596568  push 0x94 
0059656d  push 0x40f668 
00596572  push esi 
00596573  push eax 
00596574  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059657a  mov eax, dword ptr [0x5e07fc] 
0059657f  test eax, eax 
00596581  jne 0x5967e9 
00596587  push 0x5e07fc 
0059658c  push 0x4074c4 
00596591  call dword ptr [0x5ea460] __vbaNew2
00596597  mov esi, dword ptr [0x5e07fc] 
0059659d  lea eax, [ebp - 0x50] 
005965a0  push eax 
005965a1  mov dword ptr [ebp - 0x50], 0 
005965a8  mov edx, dword ptr [esi] 
005965aa  push esi 
005965ab  call dword ptr [edx + 0x6f8] 
005965b1  test eax, eax 
005965b3  jge 0x596a47 
005965b9  push 0x6f8 
005965be  push 0x40f698 
005965c3  jmp 0x596a3f 
005965c8  lea ecx, [ebp - 0x68] 
005965cb  push ecx 
005965cc  lea edx, [ebp - 0x3c] 
005965cf  push edx 
005965d0  mov dword ptr [ebp - 0x34], 0x4101f8 
005965d7  mov dword ptr [ebp - 0x3c], esi 
005965da  call edi 
005965dc  test ax, ax 
005965df  je 0x5966e8 
005965e5  mov eax, dword ptr [0x5e0588] 
005965ea  test eax, eax 
005965ec  mov edi, 2 
005965f1  mov dword ptr [ebp - 0x34], 0xc 
005965f8  mov dword ptr [ebp - 0x3c], edi 
005965fb  mov esi, 1 
00596600  jne 0x596617 
00596602  push 0x5e0588 
00596607  push 0x4090f8 
0059660c  call dword ptr [0x5ea460] __vbaNew2
00596612  mov eax, dword ptr [0x5e0588] 
00596617  mov edx, dword ptr [ebp - 0x3c] 
0059661a  sub esp, 0x10 
0059661d  mov ecx, esp 
0059661f  mov dword ptr [ecx], edx 
00596621  mov edx, dword ptr [ebp - 0x38] 
00596624  mov dword ptr [ecx + 4], edx 
00596627  mov edx, dword ptr [ebp - 0x34] 
0059662a  mov dword ptr [ecx + 8], edx 
0059662d  mov edx, dword ptr [ebp - 0x30] 
00596630  mov dword ptr [ecx + 0xc], edx 
00596633  mov edx, dword ptr [ebp - 0x48] 
00596636  sub esp, 0x10 
00596639  mov ecx, esp 
0059663b  mov dword ptr [ecx], edi 
0059663d  mov dword ptr [ecx + 4], edx 
00596640  mov edx, dword ptr [ebp - 0x40] 
00596643  push 2 
00596645  mov dword ptr [ecx + 8], esi 
00596648  push 5 
0059664a  mov dword ptr [ecx + 0xc], edx 
0059664d  mov ecx, dword ptr [eax] 
0059664f  push eax 
00596650  call dword ptr [ecx + 0x34c] 
00596656  push eax 
00596657  lea edx, [ebp - 0x1c] 
0059665a  push edx 
0059665b  call dword ptr [0x5ea358] __vbaObjSet
00596661  push eax 
00596662  call ebx 
00596664  add esp, 0x2c 
00596667  lea ecx, [ebp - 0x1c] 
0059666a  call dword ptr [0x5ea514] __vbaFreeObj
00596670  mov eax, dword ptr [0x5e07fc] 
00596675  test eax, eax 
00596677  jne 0x596689 
00596679  push 0x5e07fc 
0059667e  push 0x4074c4 
00596683  call dword ptr [0x5ea460] __vbaNew2
00596689  mov esi, dword ptr [0x5e07fc] 
0059668f  mov eax, dword ptr [esi] 
00596691  push -1 
00596693  push esi 
00596694  call dword ptr [eax + 0x94] 
0059669a  test eax, eax 
0059669c  jge 0x5966b0 
0059669e  push 0x94 
005966a3  push 0x40f668 
005966a8  push esi 
005966a9  push eax 
005966aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005966b0  mov eax, dword ptr [0x5e07fc] 
005966b5  test eax, eax 
005966b7  jne 0x5966c9 
005966b9  push 0x5e07fc 
005966be  push 0x4074c4 
005966c3  call dword ptr [0x5ea460] __vbaNew2
005966c9  mov esi, dword ptr [0x5e07fc] 
005966cf  lea edx, [ebp - 0x50] 
005966d2  push edx 
005966d3  mov dword ptr [ebp - 0x50], 0 
005966da  mov ecx, dword ptr [esi] 
005966dc  push esi 
005966dd  call dword ptr [ecx + 0x6f8] 
005966e3  jmp 0x596803 
005966e8  lea eax, [ebp - 0x68] 
005966eb  push eax 
005966ec  lea ecx, [ebp - 0x3c] 
005966ef  push ecx 
005966f0  mov dword ptr [ebp - 0x34], 0x410220 
005966f7  mov dword ptr [ebp - 0x3c], esi 
005966fa  call edi 
005966fc  test ax, ax 
005966ff  je 0x59681a 
00596705  mov eax, dword ptr [0x5e0588] 
0059670a  test eax, eax 
0059670c  mov edi, 2 
00596711  mov dword ptr [ebp - 0x34], 0xc 
00596718  mov dword ptr [ebp - 0x3c], edi 
0059671b  mov esi, 1 
00596720  jne 0x596737 
00596722  push 0x5e0588 
00596727  push 0x4090f8 
0059672c  call dword ptr [0x5ea460] __vbaNew2
00596732  mov eax, dword ptr [0x5e0588] 
00596737  mov ecx, dword ptr [ebp - 0x3c] 
0059673a  sub esp, 0x10 
0059673d  mov edx, esp 
0059673f  mov dword ptr [edx], ecx 
00596741  mov ecx, dword ptr [ebp - 0x38] 
00596744  mov dword ptr [edx + 4], ecx 
00596747  mov ecx, dword ptr [ebp - 0x34] 
0059674a  mov dword ptr [edx + 8], ecx 
0059674d  mov ecx, dword ptr [ebp - 0x30] 
00596750  mov dword ptr [edx + 0xc], ecx 
00596753  mov ecx, dword ptr [ebp - 0x48] 
00596756  sub esp, 0x10 
00596759  mov edx, esp 
0059675b  mov dword ptr [edx], edi 
0059675d  mov dword ptr [edx + 4], ecx 
00596760  mov ecx, dword ptr [ebp - 0x40] 
00596763  push 2 
00596765  mov dword ptr [edx + 8], esi 
00596768  push 5 
0059676a  mov dword ptr [edx + 0xc], ecx 
0059676d  mov edx, dword ptr [eax] 
0059676f  push eax 
00596770  call dword ptr [edx + 0x34c] 
00596776  push eax 
00596777  lea eax, [ebp - 0x1c] 
0059677a  push eax 
0059677b  call dword ptr [0x5ea358] __vbaObjSet
00596781  push eax 
00596782  call ebx 
00596784  add esp, 0x2c 
00596787  lea ecx, [ebp - 0x1c] 
0059678a  call dword ptr [0x5ea514] __vbaFreeObj
00596790  mov eax, dword ptr [0x5e07fc] 
00596795  test eax, eax 
00596797  jne 0x5967a9 
00596799  push 0x5e07fc 
0059679e  push 0x4074c4 
005967a3  call dword ptr [0x5ea460] __vbaNew2
005967a9  mov esi, dword ptr [0x5e07fc] 
005967af  mov ecx, dword ptr [esi] 
005967b1  push -1 
005967b3  push esi 
005967b4  call dword ptr [ecx + 0x94] 
005967ba  test eax, eax 
005967bc  jge 0x5967d0 
005967be  push 0x94 
005967c3  push 0x40f668 
005967c8  push esi 
005967c9  push eax 
005967ca  call dword ptr [0x5ea324] __vbaHresultCheckObj
005967d0  mov eax, dword ptr [0x5e07fc] 
005967d5  test eax, eax 
005967d7  jne 0x5967e9 
005967d9  push 0x5e07fc 
005967de  push 0x4074c4 
005967e3  call dword ptr [0x5ea460] __vbaNew2
005967e9  mov esi, dword ptr [0x5e07fc] 
005967ef  lea eax, [ebp - 0x50] 
005967f2  push eax 
005967f3  mov dword ptr [ebp - 0x50], 0 
005967fa  mov edx, dword ptr [esi] 
005967fc  push esi 
005967fd  call dword ptr [edx + 0x6f8] 
00596803  test eax, eax 
00596805  jge 0x596a47 
0059680b  push 0x6f8 
00596810  push 0x40f698 
00596815  jmp 0x596a3f 
0059681a  lea ecx, [ebp - 0x68] 
0059681d  push ecx 
0059681e  lea edx, [ebp - 0x3c] 
00596821  push edx 
00596822  mov dword ptr [ebp - 0x34], 0x410960 
00596829  mov dword ptr [ebp - 0x3c], esi 
0059682c  call edi 
0059682e  test ax, ax 
00596831  je 0x596931 
00596837  mov edx, 0x41019c 
0059683c  lea ecx, [ebp - 0x18] 
0059683f  call dword ptr [0x5ea474] __vbaStrCopy
00596845  lea eax, [ebp - 0x18] 
00596848  push eax 
00596849  call 0x5b50f0 
0059684e  lea ecx, [ebp - 0x18] 
00596851  call dword ptr [0x5ea510] __vbaFreeStr
00596857  lea ecx, [ebp - 0x50] 
0059685a  push ecx 
0059685b  mov dword ptr [ebp - 0x50], 0xffffffff 
00596862  call 0x5b20f0 
00596867  mov eax, dword ptr [0x5e0588] 
0059686c  test eax, eax 
0059686e  mov edi, 2 
00596873  mov dword ptr [ebp - 0x34], 0xc 
0059687a  mov dword ptr [ebp - 0x3c], edi 
0059687d  mov esi, 1 
00596882  jne 0x596899 
00596884  push 0x5e0588 
00596889  push 0x4090f8 
0059688e  call dword ptr [0x5ea460] __vbaNew2
00596894  mov eax, dword ptr [0x5e0588] 
00596899  mov ecx, dword ptr [ebp - 0x3c] 
0059689c  sub esp, 0x10 
0059689f  mov edx, esp 
005968a1  mov dword ptr [edx], ecx 
005968a3  mov ecx, dword ptr [ebp - 0x38] 
005968a6  mov dword ptr [edx + 4], ecx 
005968a9  mov ecx, dword ptr [ebp - 0x34] 
005968ac  mov dword ptr [edx + 8], ecx 
005968af  mov ecx, dword ptr [ebp - 0x30] 
005968b2  mov dword ptr [edx + 0xc], ecx 
005968b5  mov ecx, dword ptr [ebp - 0x48] 
005968b8  sub esp, 0x10 
005968bb  mov edx, esp 
005968bd  mov dword ptr [edx], edi 
005968bf  mov dword ptr [edx + 4], ecx 
005968c2  mov ecx, dword ptr [ebp - 0x40] 
005968c5  push 2 
005968c7  mov dword ptr [edx + 8], esi 
005968ca  push 5 
005968cc  mov dword ptr [edx + 0xc], ecx 
005968cf  mov edx, dword ptr [eax] 
005968d1  push eax 
005968d2  call dword ptr [edx + 0x34c] 
005968d8  push eax 
005968d9  lea eax, [ebp - 0x1c] 
005968dc  push eax 
005968dd  call dword ptr [0x5ea358] __vbaObjSet
005968e3  push eax 
005968e4  call ebx 
005968e6  add esp, 0x2c 
005968e9  lea ecx, [ebp - 0x1c] 
005968ec  call dword ptr [0x5ea514] __vbaFreeObj
005968f2  mov eax, dword ptr [0x5e07e8] 
005968f7  test eax, eax 
005968f9  jne 0x59690b 
005968fb  push 0x5e07e8 
00596900  push 0x406978 
00596905  call dword ptr [0x5ea460] __vbaNew2
0059690b  mov esi, dword ptr [0x5e07e8] 
00596911  mov ecx, dword ptr [esi] 
00596913  push esi 
00596914  call dword ptr [ecx + 0x6fc] 
0059691a  test eax, eax 
0059691c  jge 0x596a47 
00596922  push 0x6fc 
00596927  push 0x40f154 
0059692c  jmp 0x596a3f 
00596931  lea edx, [ebp - 0x68] 
00596934  push edx 
00596935  lea eax, [ebp - 0x3c] 
00596938  push eax 
00596939  mov dword ptr [ebp - 0x34], 0x410970 
00596940  mov dword ptr [ebp - 0x3c], esi 
00596943  call edi 
00596945  test ax, ax 
00596948  je 0x596a47 
0059694e  mov edx, 0x41019c 
00596953  lea ecx, [ebp - 0x18] 
00596956  call dword ptr [0x5ea474] __vbaStrCopy
0059695c  lea ecx, [ebp - 0x18] 
0059695f  push ecx 
00596960  call 0x5b50f0 
00596965  lea ecx, [ebp - 0x18] 
00596968  call dword ptr [0x5ea510] __vbaFreeStr
0059696e  mov eax, dword ptr [0x5e0588] 
00596973  test eax, eax 
00596975  mov edi, 2 
0059697a  mov dword ptr [ebp - 0x34], 0xc 
00596981  mov dword ptr [ebp - 0x3c], edi 
00596984  mov esi, 1 
00596989  jne 0x5969a0 
0059698b  push 0x5e0588 
00596990  push 0x4090f8 
00596995  call dword ptr [0x5ea460] __vbaNew2
0059699b  mov eax, dword ptr [0x5e0588] 
005969a0  mov ecx, dword ptr [ebp - 0x3c] 
005969a3  sub esp, 0x10 
005969a6  mov edx, esp 
005969a8  mov dword ptr [edx], ecx 
005969aa  mov ecx, dword ptr [ebp - 0x38] 
005969ad  mov dword ptr [edx + 4], ecx 
005969b0  mov ecx, dword ptr [ebp - 0x34] 
005969b3  mov dword ptr [edx + 8], ecx 
005969b6  mov ecx, dword ptr [ebp - 0x30] 
005969b9  mov dword ptr [edx + 0xc], ecx 
005969bc  mov ecx, dword ptr [ebp - 0x48] 
005969bf  sub esp, 0x10 
005969c2  mov edx, esp 
005969c4  mov dword ptr [edx], edi 
005969c6  mov dword ptr [edx + 4], ecx 
005969c9  mov ecx, dword ptr [ebp - 0x40] 
005969cc  push 2 
005969ce  mov dword ptr [edx + 8], esi 
005969d1  push 5 
005969d3  mov dword ptr [edx + 0xc], ecx 
005969d6  mov edx, dword ptr [eax] 
005969d8  push eax 
005969d9  call dword ptr [edx + 0x34c] 
005969df  push eax 
005969e0  lea eax, [ebp - 0x1c] 
005969e3  push eax 
005969e4  call dword ptr [0x5ea358] __vbaObjSet
005969ea  push eax 
005969eb  call ebx 
005969ed  add esp, 0x2c 
005969f0  lea ecx, [ebp - 0x1c] 
005969f3  call dword ptr [0x5ea514] __vbaFreeObj
005969f9  lea ecx, [ebp - 0x50] 
005969fc  push ecx 
005969fd  mov dword ptr [ebp - 0x50], 0xffffffff 
00596a04  call 0x5b20f0 
00596a09  mov eax, dword ptr [0x5e0010] 
00596a0e  test eax, eax 
00596a10  jne 0x596a22 
00596a12  push 0x5e0010 
00596a17  push 0x403c38 
00596a1c  call dword ptr [0x5ea460] __vbaNew2
00596a22  mov esi, dword ptr [0x5e0010] 
00596a28  mov edx, dword ptr [esi] 
00596a2a  push esi 
00596a2b  call dword ptr [edx + 0x6f8] 
00596a31  test eax, eax 
00596a33  jge 0x596a47 
00596a35  push 0x6f8 
00596a3a  push 0x40c330 
00596a3f  push esi 
00596a40  push eax 
00596a41  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596a47  mov dword ptr [ebp - 4], 0 
00596a4e  push 0x596a7b 
00596a53  jmp 0x596a71 
00596a55  lea ecx, [ebp - 0x18] 
00596a58  call dword ptr [0x5ea510] __vbaFreeStr
00596a5e  lea ecx, [ebp - 0x1c] 
00596a61  call dword ptr [0x5ea514] __vbaFreeObj
00596a67  lea ecx, [ebp - 0x2c] 
00596a6a  call dword ptr [0x5ea2d8] __vbaFreeVar
00596a70  ret  
00596a71  lea ecx, [ebp - 0x68] 
00596a74  jmp dword ptr [0x5ea2d8] __vbaFreeVar
00596a7a  ret  
00596a7b  mov eax, dword ptr [ebp + 8] 
00596a7e  mov ecx, dword ptr [eax] 
00596a80  push eax 
00596a81  call dword ptr [ecx + 8] 
00596a84  mov ecx, dword ptr [ebp - 0x14] 
00596a87  mov eax, dword ptr [ebp - 4] 
00596a8a  pop edi 
00596a8b  pop esi 
00596a8c  mov dword ptr fs:[0], ecx 
00596a93  pop ebx 
00596a94  mov esp, ebp 
00596a96  pop ebp 
00596a97  ret 4 
00596a9a  nop  
00596a9b  nop  
00596a9c  nop  
00596a9d  nop  
00596a9e  nop  
00596a9f  nop  
