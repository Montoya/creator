00579570  push ebp 
00579571  mov ebp, esp 
00579573  sub esp, 0xc 
00579576  push 0x402376 
0057957b  mov eax, dword ptr fs:[0] 
00579581  push eax 
00579582  mov dword ptr fs:[0], esp 
00579589  sub esp, 0xa4 
0057958f  push ebx 
00579590  push esi 
00579591  mov esi, dword ptr [ebp + 8] 
00579594  push edi 
00579595  mov eax, esi 
00579597  and esi, 0xfffffffe 
0057959a  mov ecx, dword ptr [esi] 
0057959c  mov dword ptr [ebp - 0xc], esp 
0057959f  and eax, 1 
005795a2  mov dword ptr [ebp - 8], 0x4015d0 
005795a9  push esi 
005795aa  mov dword ptr [ebp - 4], eax 
005795ad  mov dword ptr [ebp + 8], esi 
005795b0  call dword ptr [ecx + 4] 
005795b3  xor edi, edi 
005795b5  push 0x5e017c 
005795ba  lea edx, [ebp - 0x64] 
005795bd  mov dword ptr [ebp - 0x64], edi 
005795c0  push edx 
005795c1  mov dword ptr [ebp - 0x18], edi 
005795c4  mov dword ptr [ebp - 0x1c], edi 
005795c7  mov dword ptr [ebp - 0x20], edi 
005795ca  mov dword ptr [ebp - 0x24], edi 
005795cd  mov dword ptr [ebp - 0x28], edi 
005795d0  mov dword ptr [ebp - 0x2c], edi 
005795d3  mov dword ptr [ebp - 0x30], edi 
005795d6  mov dword ptr [ebp - 0x34], edi 
005795d9  mov dword ptr [ebp - 0x44], edi 
005795dc  mov dword ptr [ebp - 0x54], edi 
005795df  mov dword ptr [ebp - 0x74], edi 
005795e2  mov dword ptr [ebp - 0x5c], 1 
005795e9  mov dword ptr [ebp - 0x64], 0x8002 
005795f0  call dword ptr [0x5ea3c0] __vbaVarTstEq
005795f6  test ax, ax 
005795f9  je 0x579652 
005795fb  mov esi, dword ptr [ebp + 0xc] 
005795fe  cmp word ptr [esi], di 
00579601  jne 0x579623 
00579603  mov edx, 0x40f510 
00579608  lea ecx, [ebp - 0x18] 
0057960b  call dword ptr [0x5ea474] __vbaStrCopy
00579611  lea eax, [ebp - 0x18] 
00579614  push eax 
00579615  call 0x5b0550 
0057961a  lea ecx, [ebp - 0x18] 
0057961d  call dword ptr [0x5ea510] __vbaFreeStr
00579623  cmp word ptr [esi], 1 
00579627  jne 0x579d56 
0057962d  mov edx, 0x40f520 
00579632  lea ecx, [ebp - 0x18] 
00579635  call dword ptr [0x5ea474] __vbaStrCopy
0057963b  lea ecx, [ebp - 0x18] 
0057963e  push ecx 
0057963f  call 0x5b0550 
00579644  lea ecx, [ebp - 0x18] 
00579647  call dword ptr [0x5ea510] __vbaFreeStr
0057964d  jmp 0x579d56 
00579652  cmp dword ptr [0x5e0574], edi 
00579658  jne 0x57966a 
0057965a  push 0x5e0574 
0057965f  push 0x402f1c 
00579664  call dword ptr [0x5ea460] __vbaNew2
0057966a  mov ebx, dword ptr [0x5e0574] 
00579670  mov edx, 0x5e0438 
00579675  lea ecx, [ebp - 0x44] 
00579678  call dword ptr [0x5ea4d0] __vbaVarCopy
0057967e  mov edx, dword ptr [ebx] 
00579680  lea eax, [ebp - 0x44] 
00579683  push eax 
00579684  push ebx 
00579685  call dword ptr [edx + 0x6fc] 
0057968b  cmp eax, edi 
0057968d  jge 0x5796a1 
0057968f  push 0x6fc 
00579694  push 0x40cbb8 
00579699  push ebx 
0057969a  push eax 
0057969b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005796a1  lea ecx, [ebp - 0x44] 
005796a4  call dword ptr [0x5ea2d8] __vbaFreeVar
005796aa  mov ecx, dword ptr [ebp + 0xc] 
005796ad  movsx eax, word ptr [ecx] 
005796b0  sub eax, edi 
005796b2  je 0x5799ee 
005796b8  dec eax 
005796b9  jne 0x579d56 
005796bf  cmp dword ptr [0x5e0588], edi 
005796c5  jne 0x5796d7 
005796c7  push 0x5e0588 
005796cc  push 0x4090f8 
005796d1  call dword ptr [0x5ea460] __vbaNew2
005796d7  mov ebx, dword ptr [0x5e0588] 
005796dd  mov edx, dword ptr [ebx] 
005796df  lea eax, [ebp - 0x44] 
005796e2  push eax 
005796e3  push ebx 
005796e4  call dword ptr [edx + 0x754] 
005796ea  cmp eax, edi 
005796ec  jge 0x579700 
005796ee  push 0x754 
005796f3  push 0x40cc9c 
005796f8  push ebx 
005796f9  push eax 
005796fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579700  lea ecx, [ebp - 0x44] 
00579703  push ecx 
00579704  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057970a  mov dword ptr [ebp - 0x4c], eax 
0057970d  mov eax, 8 
00579712  mov dword ptr [ebp - 0x54], eax 
00579715  mov dword ptr [ebp - 0x64], eax 
00579718  mov eax, dword ptr [0x5e0588] 
0057971d  test eax, eax 
0057971f  mov dword ptr [ebp - 0x5c], 0x40f500 
00579726  mov edi, 1 
0057972b  mov ebx, 3 
00579730  jne 0x579747 
00579732  push 0x5e0588 
00579737  push 0x4090f8 
0057973c  call dword ptr [0x5ea460] __vbaNew2
00579742  mov eax, dword ptr [0x5e0588] 
00579747  mov ecx, dword ptr [ebp - 0x54] 
0057974a  sub esp, 0x10 
0057974d  mov edx, esp 
0057974f  mov dword ptr [edx], ecx 
00579751  mov ecx, dword ptr [ebp - 0x50] 
00579754  mov dword ptr [edx + 4], ecx 
00579757  mov ecx, dword ptr [ebp - 0x4c] 
0057975a  mov dword ptr [edx + 8], ecx 
0057975d  mov ecx, dword ptr [ebp - 0x48] 
00579760  mov dword ptr [edx + 0xc], ecx 
00579763  mov ecx, dword ptr [ebp - 0x64] 
00579766  sub esp, 0x10 
00579769  mov edx, esp 
0057976b  mov dword ptr [edx], ecx 
0057976d  mov ecx, dword ptr [ebp - 0x60] 
00579770  mov dword ptr [edx + 4], ecx 
00579773  mov ecx, dword ptr [ebp - 0x5c] 
00579776  mov dword ptr [edx + 8], ecx 
00579779  mov ecx, dword ptr [ebp - 0x58] 
0057977c  mov dword ptr [edx + 0xc], ecx 
0057977f  mov ecx, dword ptr [ebp - 0x70] 
00579782  sub esp, 0x10 
00579785  mov edx, esp 
00579787  mov dword ptr [edx], ebx 
00579789  mov dword ptr [edx + 4], ecx 
0057978c  mov ecx, dword ptr [ebp - 0x68] 
0057978f  push 3 
00579791  mov dword ptr [edx + 8], edi 
00579794  push 0x1d 
00579796  mov dword ptr [edx + 0xc], ecx 
00579799  mov edx, dword ptr [eax] 
0057979b  push eax 
0057979c  call dword ptr [edx + 0x34c] 
005797a2  mov edi, dword ptr [0x5ea358] 
005797a8  push eax 
005797a9  lea eax, [ebp - 0x1c] 
005797ac  push eax 
005797ad  call edi 
005797af  push eax 
005797b0  call dword ptr [0x5ea2e4] __vbaLateIdCall
005797b6  add esp, 0x3c 
005797b9  lea ecx, [ebp - 0x1c] 
005797bc  call dword ptr [0x5ea514] __vbaFreeObj
005797c2  lea ecx, [ebp - 0x54] 
005797c5  push ecx 
005797c6  lea edx, [ebp - 0x44] 
005797c9  push edx 
005797ca  push 2 
005797cc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005797d2  mov eax, dword ptr [esi] 
005797d4  add esp, 0xc 
005797d7  push esi 
005797d8  call dword ptr [eax + 0x300] 
005797de  push eax 
005797df  lea ecx, [ebp - 0x2c] 
005797e2  push ecx 
005797e3  call edi 
005797e5  mov ebx, eax 
005797e7  mov edx, dword ptr [ebx] 
005797e9  lea eax, [ebp - 0x30] 
005797ec  push eax 
005797ed  push 0 
005797ef  push ebx 
005797f0  call dword ptr [edx + 0x40] 
005797f3  test eax, eax 
005797f5  jge 0x579806 
005797f7  push 0x40 
005797f9  push 0x40dadc 
005797fe  push ebx 
005797ff  push eax 
00579800  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579806  mov ecx, dword ptr [ebp - 0x30] 
00579809  mov edx, dword ptr [esi] 
0057980b  push 0x40c928 
00579810  push 0 
00579812  push 4 
00579814  push esi 
00579815  mov dword ptr [ebp - 0x90], ecx 
0057981b  call dword ptr [edx + 0x344] 
00579821  push eax 
00579822  lea eax, [ebp - 0x1c] 
00579825  push eax 
00579826  call edi 
00579828  push eax 
00579829  lea ecx, [ebp - 0x44] 
0057982c  push ecx 
0057982d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00579833  add esp, 0x10 
00579836  push eax 
00579837  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057983d  push eax 
0057983e  lea edx, [ebp - 0x20] 
00579841  push edx 
00579842  call edi 
00579844  lea ecx, [ebp - 0x24] 
00579847  push ecx 
00579848  lea edx, [ebp - 0x54] 
0057984b  mov ebx, eax 
0057984d  push edx 
0057984e  mov dword ptr [ebp - 0x4c], 1 
00579855  mov dword ptr [ebp - 0x54], 2 
0057985c  mov eax, dword ptr [ebx] 
0057985e  push ebx 
0057985f  call dword ptr [eax + 0x24] 
00579862  test eax, eax 
00579864  jge 0x579875 
00579866  push 0x24 
00579868  push 0x40c928 
0057986d  push ebx 
0057986e  push eax 
0057986f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579875  mov eax, dword ptr [ebp - 0x24] 
00579878  mov ecx, dword ptr [eax] 
0057987a  lea edx, [ebp - 0x28] 
0057987d  push edx 
0057987e  push eax 
0057987f  mov ebx, eax 
00579881  call dword ptr [ecx + 0x34] 
00579884  test eax, eax 
00579886  jge 0x579897 
00579888  push 0x34 
0057988a  push 0x40c970 
0057988f  push ebx 
00579890  push eax 
00579891  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579897  mov eax, dword ptr [ebp - 0x28] 
0057989a  mov ecx, dword ptr [ebp - 0x90] 
005798a0  push eax 
005798a1  lea edx, [ebp - 0x34] 
005798a4  mov dword ptr [ebp - 0x28], 0 
005798ab  mov ebx, dword ptr [ecx] 
005798ad  push edx 
005798ae  call edi 
005798b0  push eax 
005798b1  mov dword ptr [ebp - 0xb4], ebx 
005798b7  mov ebx, dword ptr [ebp - 0x90] 
005798bd  mov eax, dword ptr [ebp - 0xb4] 
005798c3  push ebx 
005798c4  call dword ptr [eax + 0x5c] 
005798c7  test eax, eax 
005798c9  jge 0x5798da 
005798cb  push 0x5c 
005798cd  push 0x40c980 
005798d2  push ebx 
005798d3  push eax 
005798d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005798da  lea ecx, [ebp - 0x30] 
005798dd  push ecx 
005798de  lea edx, [ebp - 0x34] 
005798e1  push edx 
005798e2  lea eax, [ebp - 0x2c] 
005798e5  push eax 
005798e6  lea ecx, [ebp - 0x24] 
005798e9  push ecx 
005798ea  lea edx, [ebp - 0x20] 
005798ed  push edx 
005798ee  lea eax, [ebp - 0x1c] 
005798f1  push eax 
005798f2  push 6 
005798f4  call dword ptr [0x5ea300] __vbaFreeObjList
005798fa  add esp, 0x1c 
005798fd  lea ecx, [ebp - 0x54] 
00579900  push ecx 
00579901  lea edx, [ebp - 0x44] 
00579904  push edx 
00579905  push 2 
00579907  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057990d  mov eax, dword ptr [esi] 
0057990f  add esp, 0xc 
00579912  push esi 
00579913  call dword ptr [eax + 0x300] 
00579919  push eax 
0057991a  lea ecx, [ebp - 0x2c] 
0057991d  push ecx 
0057991e  call edi 
00579920  mov ebx, eax 
00579922  mov edx, dword ptr [ebx] 
00579924  lea eax, [ebp - 0x30] 
00579927  push eax 
00579928  push 1 
0057992a  push ebx 
0057992b  call dword ptr [edx + 0x40] 
0057992e  test eax, eax 
00579930  jge 0x579941 
00579932  push 0x40 
00579934  push 0x40dadc 
00579939  push ebx 
0057993a  push eax 
0057993b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579941  mov ecx, dword ptr [esi] 
00579943  mov ebx, dword ptr [ebp - 0x30] 
00579946  push 0x40c928 
0057994b  push 0 
0057994d  push 4 
0057994f  push esi 
00579950  call dword ptr [ecx + 0x344] 
00579956  push eax 
00579957  lea edx, [ebp - 0x1c] 
0057995a  push edx 
0057995b  call edi 
0057995d  push eax 
0057995e  lea eax, [ebp - 0x44] 
00579961  push eax 
00579962  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00579968  add esp, 0x10 
0057996b  push eax 
0057996c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00579972  push eax 
00579973  lea ecx, [ebp - 0x20] 
00579976  push ecx 
00579977  call edi 
00579979  mov esi, eax 
0057997b  mov eax, 2 
00579980  mov dword ptr [ebp - 0x4c], eax 
00579983  mov dword ptr [ebp - 0x54], eax 
00579986  mov edx, dword ptr [esi] 
00579988  lea eax, [ebp - 0x24] 
0057998b  push eax 
0057998c  lea ecx, [ebp - 0x54] 
0057998f  push ecx 
00579990  push esi 
00579991  call dword ptr [edx + 0x24] 
00579994  test eax, eax 
00579996  jge 0x5799a7 
00579998  push 0x24 
0057999a  push 0x40c928 
0057999f  push esi 
005799a0  push eax 
005799a1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005799a7  mov eax, dword ptr [ebp - 0x24] 
005799aa  mov edx, dword ptr [eax] 
005799ac  lea ecx, [ebp - 0x28] 
005799af  push ecx 
005799b0  push eax 
005799b1  mov esi, eax 
005799b3  call dword ptr [edx + 0x34] 
005799b6  test eax, eax 
005799b8  jge 0x5799c9 
005799ba  push 0x34 
005799bc  push 0x40c970 
005799c1  push esi 
005799c2  push eax 
005799c3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005799c9  mov eax, dword ptr [ebp - 0x28] 
005799cc  push eax 
005799cd  lea edx, [ebp - 0x34] 
005799d0  mov dword ptr [ebp - 0x28], 0 
005799d7  mov esi, dword ptr [ebx] 
005799d9  push edx 
005799da  call edi 
005799dc  push eax 
005799dd  push ebx 
005799de  call dword ptr [esi + 0x5c] 
005799e1  test eax, eax 
005799e3  jge 0x579d1e 
005799e9  jmp 0x579d0f 
005799ee  cmp dword ptr [0x5e0588], edi 
005799f4  jne 0x579a06 
005799f6  push 0x5e0588 
005799fb  push 0x4090f8 
00579a00  call dword ptr [0x5ea460] __vbaNew2
00579a06  mov ebx, dword ptr [0x5e0588] 
00579a0c  mov edx, dword ptr [ebx] 
00579a0e  lea eax, [ebp - 0x44] 
00579a11  push eax 
00579a12  push ebx 
00579a13  call dword ptr [edx + 0x754] 
00579a19  cmp eax, edi 
00579a1b  jge 0x579a2f 
00579a1d  push 0x754 
00579a22  push 0x40cc9c 
00579a27  push ebx 
00579a28  push eax 
00579a29  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579a2f  lea ecx, [ebp - 0x44] 
00579a32  push ecx 
00579a33  call dword ptr [0x5ea2e8] __vbaStrVarMove
00579a39  mov dword ptr [ebp - 0x4c], eax 
00579a3c  mov eax, 8 
00579a41  mov dword ptr [ebp - 0x54], eax 
00579a44  mov dword ptr [ebp - 0x64], eax 
00579a47  mov eax, dword ptr [0x5e0588] 
00579a4c  cmp eax, edi 
00579a4e  mov dword ptr [ebp - 0x5c], 0x40f500 
00579a55  mov ebx, 3 
00579a5a  jne 0x579a71 
00579a5c  push 0x5e0588 
00579a61  push 0x4090f8 
00579a66  call dword ptr [0x5ea460] __vbaNew2
00579a6c  mov eax, dword ptr [0x5e0588] 
00579a71  mov ecx, dword ptr [ebp - 0x54] 
00579a74  sub esp, 0x10 
00579a77  mov edx, esp 
00579a79  mov dword ptr [edx], ecx 
00579a7b  mov ecx, dword ptr [ebp - 0x50] 
00579a7e  mov dword ptr [edx + 4], ecx 
00579a81  mov ecx, dword ptr [ebp - 0x4c] 
00579a84  mov dword ptr [edx + 8], ecx 
00579a87  mov ecx, dword ptr [ebp - 0x48] 
00579a8a  mov dword ptr [edx + 0xc], ecx 
00579a8d  mov ecx, dword ptr [ebp - 0x64] 
00579a90  sub esp, 0x10 
00579a93  mov edx, esp 
00579a95  mov dword ptr [edx], ecx 
00579a97  mov ecx, dword ptr [ebp - 0x60] 
00579a9a  mov dword ptr [edx + 4], ecx 
00579a9d  mov ecx, dword ptr [ebp - 0x5c] 
00579aa0  mov dword ptr [edx + 8], ecx 
00579aa3  mov ecx, dword ptr [ebp - 0x58] 
00579aa6  mov dword ptr [edx + 0xc], ecx 
00579aa9  mov ecx, dword ptr [ebp - 0x70] 
00579aac  sub esp, 0x10 
00579aaf  mov edx, esp 
00579ab1  mov dword ptr [edx], ebx 
00579ab3  mov dword ptr [edx + 4], ecx 
00579ab6  mov ecx, dword ptr [ebp - 0x68] 
00579ab9  push 3 
00579abb  mov dword ptr [edx + 8], edi 
00579abe  push 0x1d 
00579ac0  mov dword ptr [edx + 0xc], ecx 
00579ac3  mov edx, dword ptr [eax] 
00579ac5  push eax 
00579ac6  call dword ptr [edx + 0x34c] 
00579acc  mov edi, dword ptr [0x5ea358] 
00579ad2  push eax 
00579ad3  lea eax, [ebp - 0x1c] 
00579ad6  push eax 
00579ad7  call edi 
00579ad9  push eax 
00579ada  call dword ptr [0x5ea2e4] __vbaLateIdCall
00579ae0  add esp, 0x3c 
00579ae3  lea ecx, [ebp - 0x1c] 
00579ae6  call dword ptr [0x5ea514] __vbaFreeObj
00579aec  lea ecx, [ebp - 0x54] 
00579aef  push ecx 
00579af0  lea edx, [ebp - 0x44] 
00579af3  push edx 
00579af4  push 2 
00579af6  call dword ptr [0x5ea2f0] __vbaFreeVarList
00579afc  mov eax, dword ptr [esi] 
00579afe  add esp, 0xc 
00579b01  push esi 
00579b02  call dword ptr [eax + 0x300] 
00579b08  push eax 
00579b09  lea ecx, [ebp - 0x2c] 
00579b0c  push ecx 
00579b0d  call edi 
00579b0f  mov ebx, eax 
00579b11  mov edx, dword ptr [ebx] 
00579b13  lea eax, [ebp - 0x30] 
00579b16  push eax 
00579b17  push 0 
00579b19  push ebx 
00579b1a  call dword ptr [edx + 0x40] 
00579b1d  test eax, eax 
00579b1f  jge 0x579b30 
00579b21  push 0x40 
00579b23  push 0x40dadc 
00579b28  push ebx 
00579b29  push eax 
00579b2a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579b30  mov ecx, dword ptr [ebp - 0x30] 
00579b33  mov edx, dword ptr [esi] 
00579b35  push 0x40c928 
00579b3a  push 0 
00579b3c  push 4 
00579b3e  push esi 
00579b3f  mov dword ptr [ebp - 0x90], ecx 
00579b45  call dword ptr [edx + 0x344] 
00579b4b  push eax 
00579b4c  lea eax, [ebp - 0x1c] 
00579b4f  push eax 
00579b50  call edi 
00579b52  push eax 
00579b53  lea ecx, [ebp - 0x44] 
00579b56  push ecx 
00579b57  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00579b5d  add esp, 0x10 
00579b60  push eax 
00579b61  call dword ptr [0x5ea3d4] __vbaCastObjVar
00579b67  push eax 
00579b68  lea edx, [ebp - 0x20] 
00579b6b  push edx 
00579b6c  call edi 
00579b6e  mov ebx, eax 
00579b70  lea ecx, [ebp - 0x24] 
00579b73  push ecx 
00579b74  mov eax, 2 
00579b79  lea edx, [ebp - 0x54] 
00579b7c  push edx 
00579b7d  mov dword ptr [ebp - 0x4c], eax 
00579b80  mov dword ptr [ebp - 0x54], eax 
00579b83  mov eax, dword ptr [ebx] 
00579b85  push ebx 
00579b86  call dword ptr [eax + 0x24] 
00579b89  test eax, eax 
00579b8b  jge 0x579b9c 
00579b8d  push 0x24 
00579b8f  push 0x40c928 
00579b94  push ebx 
00579b95  push eax 
00579b96  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579b9c  mov eax, dword ptr [ebp - 0x24] 
00579b9f  mov ecx, dword ptr [eax] 
00579ba1  lea edx, [ebp - 0x28] 
00579ba4  push edx 
00579ba5  push eax 
00579ba6  mov ebx, eax 
00579ba8  call dword ptr [ecx + 0x34] 
00579bab  test eax, eax 
00579bad  jge 0x579bbe 
00579baf  push 0x34 
00579bb1  push 0x40c970 
00579bb6  push ebx 
00579bb7  push eax 
00579bb8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579bbe  mov eax, dword ptr [ebp - 0x28] 
00579bc1  mov ecx, dword ptr [ebp - 0x90] 
00579bc7  push eax 
00579bc8  lea edx, [ebp - 0x34] 
00579bcb  mov dword ptr [ebp - 0x28], 0 
00579bd2  mov ebx, dword ptr [ecx] 
00579bd4  push edx 
00579bd5  call edi 
00579bd7  push eax 
00579bd8  mov dword ptr [ebp - 0xb8], ebx 
00579bde  mov ebx, dword ptr [ebp - 0x90] 
00579be4  mov eax, dword ptr [ebp - 0xb8] 
00579bea  push ebx 
00579beb  call dword ptr [eax + 0x5c] 
00579bee  test eax, eax 
00579bf0  jge 0x579c01 
00579bf2  push 0x5c 
00579bf4  push 0x40c980 
00579bf9  push ebx 
00579bfa  push eax 
00579bfb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579c01  lea ecx, [ebp - 0x30] 
00579c04  push ecx 
00579c05  lea edx, [ebp - 0x34] 
00579c08  push edx 
00579c09  lea eax, [ebp - 0x2c] 
00579c0c  push eax 
00579c0d  lea ecx, [ebp - 0x24] 
00579c10  push ecx 
00579c11  lea edx, [ebp - 0x20] 
00579c14  push edx 
00579c15  lea eax, [ebp - 0x1c] 
00579c18  push eax 
00579c19  push 6 
00579c1b  call dword ptr [0x5ea300] __vbaFreeObjList
00579c21  add esp, 0x1c 
00579c24  lea ecx, [ebp - 0x54] 
00579c27  push ecx 
00579c28  lea edx, [ebp - 0x44] 
00579c2b  push edx 
00579c2c  push 2 
00579c2e  call dword ptr [0x5ea2f0] __vbaFreeVarList
00579c34  mov eax, dword ptr [esi] 
00579c36  add esp, 0xc 
00579c39  push esi 
00579c3a  call dword ptr [eax + 0x300] 
00579c40  push eax 
00579c41  lea ecx, [ebp - 0x2c] 
00579c44  push ecx 
00579c45  call edi 
00579c47  mov ebx, eax 
00579c49  mov edx, dword ptr [ebx] 
00579c4b  lea eax, [ebp - 0x30] 
00579c4e  push eax 
00579c4f  push 1 
00579c51  push ebx 
00579c52  call dword ptr [edx + 0x40] 
00579c55  test eax, eax 
00579c57  jge 0x579c68 
00579c59  push 0x40 
00579c5b  push 0x40dadc 
00579c60  push ebx 
00579c61  push eax 
00579c62  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579c68  mov ecx, dword ptr [esi] 
00579c6a  mov ebx, dword ptr [ebp - 0x30] 
00579c6d  push 0x40c928 
00579c72  push 0 
00579c74  push 4 
00579c76  push esi 
00579c77  call dword ptr [ecx + 0x344] 
00579c7d  push eax 
00579c7e  lea edx, [ebp - 0x1c] 
00579c81  push edx 
00579c82  call edi 
00579c84  push eax 
00579c85  lea eax, [ebp - 0x44] 
00579c88  push eax 
00579c89  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00579c8f  add esp, 0x10 
00579c92  push eax 
00579c93  call dword ptr [0x5ea3d4] __vbaCastObjVar
00579c99  push eax 
00579c9a  lea ecx, [ebp - 0x20] 
00579c9d  push ecx 
00579c9e  call edi 
00579ca0  mov esi, eax 
00579ca2  lea eax, [ebp - 0x24] 
00579ca5  push eax 
00579ca6  lea ecx, [ebp - 0x54] 
00579ca9  push ecx 
00579caa  mov dword ptr [ebp - 0x4c], 1 
00579cb1  mov dword ptr [ebp - 0x54], 2 
00579cb8  mov edx, dword ptr [esi] 
00579cba  push esi 
00579cbb  call dword ptr [edx + 0x24] 
00579cbe  test eax, eax 
00579cc0  jge 0x579cd1 
00579cc2  push 0x24 
00579cc4  push 0x40c928 
00579cc9  push esi 
00579cca  push eax 
00579ccb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579cd1  mov eax, dword ptr [ebp - 0x24] 
00579cd4  mov edx, dword ptr [eax] 
00579cd6  lea ecx, [ebp - 0x28] 
00579cd9  push ecx 
00579cda  push eax 
00579cdb  mov esi, eax 
00579cdd  call dword ptr [edx + 0x34] 
00579ce0  test eax, eax 
00579ce2  jge 0x579cf3 
00579ce4  push 0x34 
00579ce6  push 0x40c970 
00579ceb  push esi 
00579cec  push eax 
00579ced  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579cf3  mov eax, dword ptr [ebp - 0x28] 
00579cf6  push eax 
00579cf7  lea edx, [ebp - 0x34] 
00579cfa  mov dword ptr [ebp - 0x28], 0 
00579d01  mov esi, dword ptr [ebx] 
00579d03  push edx 
00579d04  call edi 
00579d06  push eax 
00579d07  push ebx 
00579d08  call dword ptr [esi + 0x5c] 
00579d0b  test eax, eax 
00579d0d  jge 0x579d1e 
00579d0f  push 0x5c 
00579d11  push 0x40c980 
00579d16  push ebx 
00579d17  push eax 
00579d18  call dword ptr [0x5ea324] __vbaHresultCheckObj
00579d1e  lea eax, [ebp - 0x30] 
00579d21  push eax 
00579d22  lea ecx, [ebp - 0x34] 
00579d25  push ecx 
00579d26  lea edx, [ebp - 0x2c] 
00579d29  push edx 
00579d2a  lea eax, [ebp - 0x24] 
00579d2d  push eax 
00579d2e  lea ecx, [ebp - 0x20] 
00579d31  push ecx 
00579d32  lea edx, [ebp - 0x1c] 
00579d35  push edx 
00579d36  push 6 
00579d38  call dword ptr [0x5ea300] __vbaFreeObjList
00579d3e  add esp, 0x1c 
00579d41  lea eax, [ebp - 0x54] 
00579d44  push eax 
00579d45  lea ecx, [ebp - 0x44] 
00579d48  push ecx 
00579d49  push 2 
00579d4b  call dword ptr [0x5ea2f0] __vbaFreeVarList
00579d51  add esp, 0xc 
00579d54  xor edi, edi 
00579d56  mov dword ptr [ebp - 4], edi 
00579d59  push 0x579da5 
00579d5e  jmp 0x579da4 
00579d60  lea ecx, [ebp - 0x18] 
00579d63  call dword ptr [0x5ea510] __vbaFreeStr
00579d69  lea edx, [ebp - 0x34] 
00579d6c  push edx 
00579d6d  lea eax, [ebp - 0x30] 
00579d70  push eax 
00579d71  lea ecx, [ebp - 0x2c] 
00579d74  push ecx 
00579d75  lea edx, [ebp - 0x28] 
00579d78  push edx 
00579d79  lea eax, [ebp - 0x24] 
00579d7c  push eax 
00579d7d  lea ecx, [ebp - 0x20] 
00579d80  push ecx 
00579d81  lea edx, [ebp - 0x1c] 
00579d84  push edx 
00579d85  push 7 
00579d87  call dword ptr [0x5ea300] __vbaFreeObjList
00579d8d  add esp, 0x20 
00579d90  lea eax, [ebp - 0x54] 
00579d93  push eax 
00579d94  lea ecx, [ebp - 0x44] 
00579d97  push ecx 
00579d98  push 2 
00579d9a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00579da0  add esp, 0xc 
00579da3  ret  
00579da4  ret  
00579da5  mov eax, dword ptr [ebp + 8] 
00579da8  mov edx, dword ptr [eax] 
00579daa  push eax 
00579dab  call dword ptr [edx + 8] 
00579dae  mov ecx, dword ptr [ebp - 0x14] 
00579db1  mov eax, dword ptr [ebp - 4] 
00579db4  pop edi 
00579db5  pop esi 
00579db6  mov dword ptr fs:[0], ecx 
00579dbd  pop ebx 
00579dbe  mov esp, ebp 
00579dc0  pop ebp 
00579dc1  ret 8 
00579dc4  nop  
00579dc5  nop  
00579dc6  nop  
00579dc7  nop  
00579dc8  nop  
00579dc9  nop  
00579dca  nop  
00579dcb  nop  
00579dcc  nop  
00579dcd  nop  
00579dce  nop  
00579dcf  nop  
