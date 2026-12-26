00599060  push ebp 
00599061  mov ebp, esp 
00599063  sub esp, 0xc 
00599066  push 0x402376 
0059906b  mov eax, dword ptr fs:[0] 
00599071  push eax 
00599072  mov dword ptr fs:[0], esp 
00599079  sub esp, 0x9c 
0059907f  push ebx 
00599080  push esi 
00599081  mov esi, dword ptr [ebp + 8] 
00599084  push edi 
00599085  mov eax, esi 
00599087  and esi, 0xfffffffe 
0059908a  mov ecx, dword ptr [esi] 
0059908c  mov dword ptr [ebp - 0xc], esp 
0059908f  and eax, 1 
00599092  mov dword ptr [ebp - 8], 0x401a20 
00599099  push esi 
0059909a  mov dword ptr [ebp - 4], eax 
0059909d  mov dword ptr [ebp + 8], esi 
005990a0  call dword ptr [ecx + 4] 
005990a3  xor edi, edi 
005990a5  push 0x5e017c 
005990aa  lea edx, [ebp - 0x5c] 
005990ad  mov dword ptr [ebp - 0x5c], edi 
005990b0  push edx 
005990b1  mov dword ptr [ebp - 0x24], edi 
005990b4  mov dword ptr [ebp - 0x28], edi 
005990b7  mov dword ptr [ebp - 0x2c], edi 
005990ba  mov dword ptr [ebp - 0x3c], edi 
005990bd  mov dword ptr [ebp - 0x4c], edi 
005990c0  mov dword ptr [ebp - 0x6c], edi 
005990c3  mov dword ptr [ebp - 0x7c], edi 
005990c6  mov dword ptr [ebp - 0x94], edi 
005990cc  mov dword ptr [ebp - 0xa4], edi 
005990d2  mov dword ptr [ebp - 0x54], 1 
005990d9  mov dword ptr [ebp - 0x5c], 0x8002 
005990e0  call dword ptr [0x5ea3c0] __vbaVarTstEq
005990e6  test ax, ax 
005990e9  je 0x599110 
005990eb  mov edx, 0x410c74 
005990f0  lea ecx, [ebp - 0x28] 
005990f3  call dword ptr [0x5ea474] __vbaStrCopy
005990f9  lea eax, [ebp - 0x28] 
005990fc  push eax 
005990fd  call 0x5b0550 
00599102  lea ecx, [ebp - 0x28] 
00599105  call dword ptr [0x5ea510] __vbaFreeStr
0059910b  jmp 0x599416 
00599110  mov ecx, dword ptr [esi] 
00599112  push esi 
00599113  call dword ptr [ecx + 0x33c] 
00599119  mov ebx, dword ptr [0x5ea358] 
0059911f  push eax 
00599120  lea edx, [ebp - 0x2c] 
00599123  push edx 
00599124  call ebx 
00599126  mov edi, eax 
00599128  mov eax, dword ptr [edi] 
0059912a  push 0x410c84 
0059912f  push edi 
00599130  call dword ptr [eax + 0xbc] 
00599136  test eax, eax 
00599138  jge 0x59914c 
0059913a  push 0xbc 
0059913f  push 0x40c980 
00599144  push edi 
00599145  push eax 
00599146  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059914c  lea ecx, [ebp - 0x2c] 
0059914f  call dword ptr [0x5ea514] __vbaFreeObj
00599155  mov eax, dword ptr [0x5e0574] 
0059915a  test eax, eax 
0059915c  jne 0x59916e 
0059915e  push 0x5e0574 
00599163  push 0x402f1c 
00599168  call dword ptr [0x5ea460] __vbaNew2
0059916e  mov edi, dword ptr [0x5e0574] 
00599174  mov edx, 0x5e03b8 
00599179  lea ecx, [ebp - 0x3c] 
0059917c  call dword ptr [0x5ea4d0] __vbaVarCopy
00599182  mov ecx, dword ptr [edi] 
00599184  lea edx, [ebp - 0x3c] 
00599187  push edx 
00599188  push edi 
00599189  call dword ptr [ecx + 0x6fc] 
0059918f  test eax, eax 
00599191  jge 0x5991a5 
00599193  push 0x6fc 
00599198  push 0x40cbb8 
0059919d  push edi 
0059919e  push eax 
0059919f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005991a5  lea ecx, [ebp - 0x3c] 
005991a8  call dword ptr [0x5ea2d8] __vbaFreeVar
005991ae  mov eax, dword ptr [esi] 
005991b0  push esi 
005991b1  call dword ptr [eax + 0x368] 
005991b7  push eax 
005991b8  lea ecx, [ebp - 0x2c] 
005991bb  push ecx 
005991bc  call ebx 
005991be  mov edi, eax 
005991c0  mov edx, dword ptr [edi] 
005991c2  push -1 
005991c4  push edi 
005991c5  call dword ptr [edx + 0x8c] 
005991cb  test eax, eax 
005991cd  jge 0x5991e1 
005991cf  push 0x8c 
005991d4  push 0x40c980 
005991d9  push edi 
005991da  push eax 
005991db  call dword ptr [0x5ea324] __vbaHresultCheckObj
005991e1  lea ecx, [ebp - 0x2c] 
005991e4  call dword ptr [0x5ea514] __vbaFreeObj
005991ea  mov eax, dword ptr [esi] 
005991ec  push esi 
005991ed  call dword ptr [eax + 0x30c] 
005991f3  push eax 
005991f4  lea ecx, [ebp - 0x2c] 
005991f7  push ecx 
005991f8  call ebx 
005991fa  mov edi, eax 
005991fc  mov edx, dword ptr [edi] 
005991fe  push 0 
00599200  push edi 
00599201  call dword ptr [edx + 0x9c] 
00599207  test eax, eax 
00599209  jge 0x59921d 
0059920b  push 0x9c 
00599210  push 0x40d8e0 
00599215  push edi 
00599216  push eax 
00599217  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059921d  mov edi, dword ptr [0x5ea514] 
00599223  lea ecx, [ebp - 0x2c] 
00599226  call edi 
00599228  mov eax, dword ptr [esi] 
0059922a  push esi 
0059922b  call dword ptr [eax + 0x338] 
00599231  push eax 
00599232  lea ecx, [ebp - 0x2c] 
00599235  push ecx 
00599236  call ebx 
00599238  mov esi, eax 
0059923a  mov edx, dword ptr [esi] 
0059923c  push 0 
0059923e  push esi 
0059923f  call dword ptr [edx + 0x8c] 
00599245  test eax, eax 
00599247  jge 0x59925b 
00599249  push 0x8c 
0059924e  push 0x410a68 
00599253  push esi 
00599254  push eax 
00599255  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059925b  lea ecx, [ebp - 0x2c] 
0059925e  call edi 
00599260  mov eax, dword ptr [0x5e136c] 
00599265  test eax, eax 
00599267  mov ebx, 2 
0059926c  mov dword ptr [ebp - 0x64], 0xffffffff 
00599273  mov dword ptr [ebp - 0x6c], ebx 
00599276  mov dword ptr [ebp - 0x74], 0 
0059927d  mov dword ptr [ebp - 0x7c], ebx 
00599280  jne 0x599292 
00599282  push 0x5e136c 
00599287  push 0x40c8e8 
0059928c  call dword ptr [0x5ea460] __vbaNew2
00599292  mov esi, dword ptr [0x5e136c] 
00599298  mov eax, dword ptr [esi] 
0059929a  lea ecx, [ebp - 0x2c] 
0059929d  push ecx 
0059929e  push esi 
0059929f  call dword ptr [eax + 0x28] 
005992a2  test eax, eax 
005992a4  jge 0x5992b5 
005992a6  push 0x28 
005992a8  push 0x40c8d8 
005992ad  push esi 
005992ae  push eax 
005992af  call dword ptr [0x5ea324] __vbaHresultCheckObj
005992b5  mov ecx, dword ptr [ebp - 0x2c] 
005992b8  lea edx, [ebp - 0x6c] 
005992bb  push edx 
005992bc  lea eax, [ebp - 0x7c] 
005992bf  push eax 
005992c0  push 0 
005992c2  push 0x40e224 
005992c7  push ecx 
005992c8  lea edx, [ebp - 0x3c] 
005992cb  push edx 
005992cc  mov dword ptr [ebp - 0x54], 1 
005992d3  mov dword ptr [ebp - 0x5c], ebx 
005992d6  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005992dc  add esp, 0x10 
005992df  push eax 
005992e0  lea eax, [ebp - 0x5c] 
005992e3  push eax 
005992e4  lea ecx, [ebp - 0x4c] 
005992e7  push ecx 
005992e8  call dword ptr [0x5ea2a8] __vbaVarSub
005992ee  push eax 
005992ef  lea edx, [ebp - 0xa4] 
005992f5  push edx 
005992f6  lea eax, [ebp - 0x94] 
005992fc  push eax 
005992fd  lea ecx, [ebp - 0x24] 
00599300  push ecx 
00599301  call dword ptr [0x5ea340] __vbaVarForInit
00599307  lea ecx, [ebp - 0x2c] 
0059930a  mov esi, eax 
0059930c  call edi 
0059930e  mov ebx, dword ptr [0x5ea2d8] 
00599314  lea ecx, [ebp - 0x3c] 
00599317  call ebx 
00599319  test esi, esi 
0059931b  je 0x599414 
00599321  mov eax, dword ptr [ebp - 0x24] 
00599324  test ah, 0x40 
00599327  mov dword ptr [ebp - 0x64], 0 
0059932e  mov dword ptr [ebp - 0x6c], 2 
00599335  je 0x59933c 
00599337  lea esi, [ebp - 0x24] 
0059933a  jmp 0x59934c 
0059933c  lea edx, [ebp - 0x24] 
0059933f  mov dword ptr [ebp - 0x54], edx 
00599342  mov dword ptr [ebp - 0x5c], 0x400c 
00599349  lea esi, [ebp - 0x5c] 
0059934c  mov eax, dword ptr [0x5e136c] 
00599351  test eax, eax 
00599353  jne 0x599365 
00599355  push 0x5e136c 
0059935a  push 0x40c8e8 
0059935f  call dword ptr [0x5ea460] __vbaNew2
00599365  mov edi, dword ptr [0x5e136c] 
0059936b  mov eax, dword ptr [edi] 
0059936d  lea ecx, [ebp - 0x2c] 
00599370  push ecx 
00599371  push edi 
00599372  call dword ptr [eax + 0x28] 
00599375  test eax, eax 
00599377  jge 0x599388 
00599379  push 0x28 
0059937b  push 0x40c8d8 
00599380  push edi 
00599381  push eax 
00599382  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599388  mov eax, dword ptr [ebp - 0x6c] 
0059938b  mov ecx, dword ptr [ebp - 0x68] 
0059938e  sub esp, 0x10 
00599391  mov edx, esp 
00599393  mov dword ptr [edx], eax 
00599395  mov eax, dword ptr [ebp - 0x64] 
00599398  mov dword ptr [edx + 4], ecx 
0059939b  mov ecx, dword ptr [ebp - 0x60] 
0059939e  mov dword ptr [edx + 8], eax 
005993a1  mov eax, dword ptr [esi] 
005993a3  mov dword ptr [edx + 0xc], ecx 
005993a6  mov ecx, dword ptr [esi + 4] 
005993a9  push 0x40e230 
005993ae  sub esp, 0x10 
005993b1  mov edx, esp 
005993b3  mov dword ptr [edx], eax 
005993b5  mov eax, dword ptr [esi + 8] 
005993b8  mov dword ptr [edx + 4], ecx 
005993bb  mov ecx, dword ptr [esi + 0xc] 
005993be  mov dword ptr [edx + 8], eax 
005993c1  push 1 
005993c3  mov dword ptr [edx + 0xc], ecx 
005993c6  mov edx, dword ptr [ebp - 0x2c] 
005993c9  push 0 
005993cb  push edx 
005993cc  lea eax, [ebp - 0x4c] 
005993cf  push eax 
005993d0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005993d6  add esp, 0x20 
005993d9  push eax 
005993da  call dword ptr [0x5ea3c4] __vbaObjVar
005993e0  push eax 
005993e1  call dword ptr [0x5ea334] __vbaLateMemSt
005993e7  lea ecx, [ebp - 0x2c] 
005993ea  call dword ptr [0x5ea514] __vbaFreeObj
005993f0  lea ecx, [ebp - 0x4c] 
005993f3  call ebx 
005993f5  lea ecx, [ebp - 0xa4] 
005993fb  push ecx 
005993fc  lea edx, [ebp - 0x94] 
00599402  push edx 
00599403  lea eax, [ebp - 0x24] 
00599406  push eax 
00599407  call dword ptr [0x5ea508] __vbaVarForNext
0059940d  mov esi, eax 
0059940f  jmp 0x599319 
00599414  xor edi, edi 
00599416  mov dword ptr [ebp - 4], edi 
00599419  push 0x599469 
0059941e  jmp 0x599446 
00599420  lea ecx, [ebp - 0x28] 
00599423  call dword ptr [0x5ea510] __vbaFreeStr
00599429  lea ecx, [ebp - 0x2c] 
0059942c  call dword ptr [0x5ea514] __vbaFreeObj
00599432  lea ecx, [ebp - 0x4c] 
00599435  push ecx 
00599436  lea edx, [ebp - 0x3c] 
00599439  push edx 
0059943a  push 2 
0059943c  call dword ptr [0x5ea2f0] __vbaFreeVarList
00599442  add esp, 0xc 
00599445  ret  
00599446  lea eax, [ebp - 0xa4] 
0059944c  push eax 
0059944d  lea ecx, [ebp - 0x94] 
00599453  push ecx 
00599454  push 2 
00599456  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059945c  add esp, 0xc 
0059945f  lea ecx, [ebp - 0x24] 
00599462  jmp dword ptr [0x5ea2d8] __vbaFreeVar
00599468  ret  
00599469  mov eax, dword ptr [ebp + 8] 
0059946c  mov edx, dword ptr [eax] 
0059946e  push eax 
0059946f  call dword ptr [edx + 8] 
00599472  mov ecx, dword ptr [ebp - 0x14] 
00599475  mov eax, dword ptr [ebp - 4] 
00599478  pop edi 
00599479  pop esi 
0059947a  mov dword ptr fs:[0], ecx 
00599481  pop ebx 
00599482  mov esp, ebp 
00599484  pop ebp 
00599485  ret 4 
00599488  nop  
00599489  nop  
0059948a  nop  
0059948b  nop  
0059948c  nop  
0059948d  nop  
0059948e  nop  
0059948f  nop  
