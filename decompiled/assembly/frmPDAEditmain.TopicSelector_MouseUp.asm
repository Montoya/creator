00598310  push ebp 
00598311  mov ebp, esp 
00598313  sub esp, 0xc 
00598316  push 0x402376 
0059831b  mov eax, dword ptr fs:[0] 
00598321  push eax 
00598322  mov dword ptr fs:[0], esp 
00598329  sub esp, 0x84 
0059832f  push ebx 
00598330  push esi 
00598331  mov esi, dword ptr [ebp + 8] 
00598334  push edi 
00598335  mov eax, esi 
00598337  and esi, 0xfffffffe 
0059833a  mov ecx, dword ptr [esi] 
0059833c  mov dword ptr [ebp - 0xc], esp 
0059833f  and eax, 1 
00598342  mov dword ptr [ebp - 8], 0x4019e0 
00598349  push esi 
0059834a  mov dword ptr [ebp - 4], eax 
0059834d  mov dword ptr [ebp + 8], esi 
00598350  call dword ptr [ecx + 4] 
00598353  mov edx, dword ptr [esi] 
00598355  xor eax, eax 
00598357  push esi 
00598358  mov dword ptr [ebp - 0x18], eax 
0059835b  mov dword ptr [ebp - 0x1c], eax 
0059835e  mov dword ptr [ebp - 0x20], eax 
00598361  mov dword ptr [ebp - 0x24], eax 
00598364  mov dword ptr [ebp - 0x28], eax 
00598367  mov dword ptr [ebp - 0x2c], eax 
0059836a  mov dword ptr [ebp - 0x30], eax 
0059836d  mov dword ptr [ebp - 0x34], eax 
00598370  mov dword ptr [ebp - 0x44], eax 
00598373  mov dword ptr [ebp - 0x54], eax 
00598376  call dword ptr [edx + 0x320] 
0059837c  mov ebx, dword ptr [0x5ea358] 
00598382  push eax 
00598383  lea eax, [ebp - 0x1c] 
00598386  push eax 
00598387  call ebx 
00598389  mov edi, eax 
0059838b  mov eax, dword ptr [ebp + 0xc] 
0059838e  mov ecx, dword ptr [edi] 
00598390  lea edx, [ebp - 0x20] 
00598393  push edx 
00598394  xor edx, edx 
00598396  mov dx, word ptr [eax] 
00598399  push edx 
0059839a  push edi 
0059839b  call dword ptr [ecx + 0x40] 
0059839e  test eax, eax 
005983a0  jge 0x5983b1 
005983a2  push 0x40 
005983a4  push 0x40dadc 
005983a9  push edi 
005983aa  push eax 
005983ab  call dword ptr [0x5ea324] __vbaHresultCheckObj
005983b1  mov eax, dword ptr [ebp - 0x20] 
005983b4  mov ecx, dword ptr [eax] 
005983b6  lea edx, [ebp - 0x18] 
005983b9  push edx 
005983ba  push eax 
005983bb  mov edi, eax 
005983bd  call dword ptr [ecx + 0x1b8] 
005983c3  test eax, eax 
005983c5  jge 0x5983d9 
005983c7  push 0x1b8 
005983cc  push 0x40d8e0 
005983d1  push edi 
005983d2  push eax 
005983d3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005983d9  mov eax, dword ptr [ebp - 0x18] 
005983dc  push eax 
005983dd  push 0x410c44 
005983e2  call dword ptr [0x5ea3bc] __vbaStrCmp
005983e8  mov edi, eax 
005983ea  neg edi 
005983ec  sbb edi, edi 
005983ee  inc edi 
005983ef  lea ecx, [ebp - 0x18] 
005983f2  neg edi 
005983f4  call dword ptr [0x5ea510] __vbaFreeStr
005983fa  lea ecx, [ebp - 0x20] 
005983fd  push ecx 
005983fe  lea edx, [ebp - 0x1c] 
00598401  push edx 
00598402  push 2 
00598404  call dword ptr [0x5ea300] __vbaFreeObjList
0059840a  add esp, 0xc 
0059840d  test di, di 
00598410  je 0x59854f 
00598416  mov eax, dword ptr [esi] 
00598418  push esi 
00598419  call dword ptr [eax + 0x320] 
0059841f  push eax 
00598420  lea ecx, [ebp - 0x2c] 
00598423  push ecx 
00598424  call ebx 
00598426  mov ecx, dword ptr [ebp + 0xc] 
00598429  mov edi, eax 
0059842b  mov edx, dword ptr [edi] 
0059842d  lea eax, [ebp - 0x30] 
00598430  push eax 
00598431  xor eax, eax 
00598433  mov ax, word ptr [ecx] 
00598436  push eax 
00598437  push edi 
00598438  call dword ptr [edx + 0x40] 
0059843b  test eax, eax 
0059843d  jge 0x59844e 
0059843f  push 0x40 
00598441  push 0x40dadc 
00598446  push edi 
00598447  push eax 
00598448  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059844e  mov ecx, dword ptr [ebp - 0x30] 
00598451  mov edx, dword ptr [esi] 
00598453  push 0x40c928 
00598458  push 0 
0059845a  push 4 
0059845c  push esi 
0059845d  mov dword ptr [ebp - 0x80], ecx 
00598460  call dword ptr [edx + 0x36c] 
00598466  push eax 
00598467  lea eax, [ebp - 0x1c] 
0059846a  push eax 
0059846b  call ebx 
0059846d  push eax 
0059846e  lea ecx, [ebp - 0x44] 
00598471  push ecx 
00598472  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00598478  add esp, 0x10 
0059847b  push eax 
0059847c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00598482  push eax 
00598483  lea edx, [ebp - 0x20] 
00598486  push edx 
00598487  call ebx 
00598489  lea ecx, [ebp - 0x24] 
0059848c  push ecx 
0059848d  lea edx, [ebp - 0x54] 
00598490  mov edi, eax 
00598492  push edx 
00598493  mov dword ptr [ebp - 0x4c], 0x13 
0059849a  mov dword ptr [ebp - 0x54], 2 
005984a1  mov eax, dword ptr [edi] 
005984a3  push edi 
005984a4  call dword ptr [eax + 0x24] 
005984a7  test eax, eax 
005984a9  jge 0x5984ba 
005984ab  push 0x24 
005984ad  push 0x40c928 
005984b2  push edi 
005984b3  push eax 
005984b4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005984ba  mov eax, dword ptr [ebp - 0x24] 
005984bd  mov ecx, dword ptr [eax] 
005984bf  lea edx, [ebp - 0x28] 
005984c2  push edx 
005984c3  push eax 
005984c4  mov edi, eax 
005984c6  call dword ptr [ecx + 0x34] 
005984c9  test eax, eax 
005984cb  jge 0x5984dc 
005984cd  push 0x34 
005984cf  push 0x40c970 
005984d4  push edi 
005984d5  push eax 
005984d6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005984dc  mov eax, dword ptr [ebp - 0x28] 
005984df  mov ecx, dword ptr [ebp - 0x80] 
005984e2  push eax 
005984e3  lea edx, [ebp - 0x34] 
005984e6  mov dword ptr [ebp - 0x28], 0 
005984ed  mov edi, dword ptr [ecx] 
005984ef  push edx 
005984f0  call ebx 
005984f2  push eax 
005984f3  mov dword ptr [ebp - 0x98], edi 
005984f9  mov edi, dword ptr [ebp - 0x80] 
005984fc  mov eax, dword ptr [ebp - 0x98] 
00598502  push edi 
00598503  call dword ptr [eax + 0x64] 
00598506  test eax, eax 
00598508  jge 0x598519 
0059850a  push 0x64 
0059850c  push 0x40d8e0 
00598511  push edi 
00598512  push eax 
00598513  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598519  lea ecx, [ebp - 0x30] 
0059851c  push ecx 
0059851d  lea edx, [ebp - 0x34] 
00598520  push edx 
00598521  lea eax, [ebp - 0x2c] 
00598524  push eax 
00598525  lea ecx, [ebp - 0x24] 
00598528  push ecx 
00598529  lea edx, [ebp - 0x20] 
0059852c  push edx 
0059852d  lea eax, [ebp - 0x1c] 
00598530  push eax 
00598531  push 6 
00598533  call dword ptr [0x5ea300] __vbaFreeObjList
00598539  add esp, 0x1c 
0059853c  lea ecx, [ebp - 0x54] 
0059853f  push ecx 
00598540  lea edx, [ebp - 0x44] 
00598543  push edx 
00598544  push 2 
00598546  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059854c  add esp, 0xc 
0059854f  mov eax, dword ptr [esi] 
00598551  push esi 
00598552  call dword ptr [eax + 0x320] 
00598558  push eax 
00598559  lea ecx, [ebp - 0x1c] 
0059855c  push ecx 
0059855d  call ebx 
0059855f  mov ecx, dword ptr [ebp + 0xc] 
00598562  mov edi, eax 
00598564  mov edx, dword ptr [edi] 
00598566  lea eax, [ebp - 0x20] 
00598569  push eax 
0059856a  xor eax, eax 
0059856c  mov ax, word ptr [ecx] 
0059856f  push eax 
00598570  push edi 
00598571  call dword ptr [edx + 0x40] 
00598574  test eax, eax 
00598576  jge 0x598587 
00598578  push 0x40 
0059857a  push 0x40dadc 
0059857f  push edi 
00598580  push eax 
00598581  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598587  mov eax, dword ptr [ebp - 0x20] 
0059858a  mov ecx, dword ptr [eax] 
0059858c  lea edx, [ebp - 0x18] 
0059858f  push edx 
00598590  push eax 
00598591  mov edi, eax 
00598593  call dword ptr [ecx + 0x1b8] 
00598599  test eax, eax 
0059859b  jge 0x5985af 
0059859d  push 0x1b8 
005985a2  push 0x40d8e0 
005985a7  push edi 
005985a8  push eax 
005985a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005985af  mov eax, dword ptr [ebp - 0x18] 
005985b2  push eax 
005985b3  push 0x410c54 
005985b8  call dword ptr [0x5ea3bc] __vbaStrCmp
005985be  mov edi, eax 
005985c0  neg edi 
005985c2  sbb edi, edi 
005985c4  inc edi 
005985c5  lea ecx, [ebp - 0x18] 
005985c8  neg edi 
005985ca  call dword ptr [0x5ea510] __vbaFreeStr
005985d0  lea ecx, [ebp - 0x20] 
005985d3  push ecx 
005985d4  lea edx, [ebp - 0x1c] 
005985d7  push edx 
005985d8  push 2 
005985da  call dword ptr [0x5ea300] __vbaFreeObjList
005985e0  add esp, 0xc 
005985e3  test di, di 
005985e6  je 0x598710 
005985ec  mov eax, dword ptr [esi] 
005985ee  push esi 
005985ef  call dword ptr [eax + 0x320] 
005985f5  push eax 
005985f6  lea ecx, [ebp - 0x2c] 
005985f9  push ecx 
005985fa  call ebx 
005985fc  mov ecx, dword ptr [ebp + 0xc] 
005985ff  mov edi, eax 
00598601  mov edx, dword ptr [edi] 
00598603  lea eax, [ebp - 0x30] 
00598606  push eax 
00598607  xor eax, eax 
00598609  mov ax, word ptr [ecx] 
0059860c  push eax 
0059860d  push edi 
0059860e  call dword ptr [edx + 0x40] 
00598611  test eax, eax 
00598613  jge 0x598624 
00598615  push 0x40 
00598617  push 0x40dadc 
0059861c  push edi 
0059861d  push eax 
0059861e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00598624  mov ecx, dword ptr [esi] 
00598626  mov edi, dword ptr [ebp - 0x30] 
00598629  push 0x40c928 
0059862e  push 0 
00598630  push 4 
00598632  push esi 
00598633  call dword ptr [ecx + 0x36c] 
00598639  push eax 
0059863a  lea edx, [ebp - 0x1c] 
0059863d  push edx 
0059863e  call ebx 
00598640  push eax 
00598641  lea eax, [ebp - 0x44] 
00598644  push eax 
00598645  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0059864b  add esp, 0x10 
0059864e  push eax 
0059864f  call dword ptr [0x5ea3d4] __vbaCastObjVar
00598655  push eax 
00598656  lea ecx, [ebp - 0x20] 
00598659  push ecx 
0059865a  call ebx 
0059865c  mov esi, eax 
0059865e  lea eax, [ebp - 0x24] 
00598661  push eax 
00598662  lea ecx, [ebp - 0x54] 
00598665  push ecx 
00598666  mov dword ptr [ebp - 0x4c], 0x14 
0059866d  mov dword ptr [ebp - 0x54], 2 
00598674  mov edx, dword ptr [esi] 
00598676  push esi 
00598677  call dword ptr [edx + 0x24] 
0059867a  test eax, eax 
0059867c  jge 0x59868d 
0059867e  push 0x24 
00598680  push 0x40c928 
00598685  push esi 
00598686  push eax 
00598687  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059868d  mov eax, dword ptr [ebp - 0x24] 
00598690  mov edx, dword ptr [eax] 
00598692  lea ecx, [ebp - 0x28] 
00598695  push ecx 
00598696  push eax 
00598697  mov esi, eax 
00598699  call dword ptr [edx + 0x34] 
0059869c  test eax, eax 
0059869e  jge 0x5986af 
005986a0  push 0x34 
005986a2  push 0x40c970 
005986a7  push esi 
005986a8  push eax 
005986a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005986af  mov eax, dword ptr [ebp - 0x28] 
005986b2  push eax 
005986b3  lea edx, [ebp - 0x34] 
005986b6  mov dword ptr [ebp - 0x28], 0 
005986bd  mov esi, dword ptr [edi] 
005986bf  push edx 
005986c0  call ebx 
005986c2  push eax 
005986c3  push edi 
005986c4  call dword ptr [esi + 0x64] 
005986c7  test eax, eax 
005986c9  jge 0x5986da 
005986cb  push 0x64 
005986cd  push 0x40d8e0 
005986d2  push edi 
005986d3  push eax 
005986d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005986da  lea eax, [ebp - 0x30] 
005986dd  push eax 
005986de  lea ecx, [ebp - 0x34] 
005986e1  push ecx 
005986e2  lea edx, [ebp - 0x2c] 
005986e5  push edx 
005986e6  lea eax, [ebp - 0x24] 
005986e9  push eax 
005986ea  lea ecx, [ebp - 0x20] 
005986ed  push ecx 
005986ee  lea edx, [ebp - 0x1c] 
005986f1  push edx 
005986f2  push 6 
005986f4  call dword ptr [0x5ea300] __vbaFreeObjList
005986fa  add esp, 0x1c 
005986fd  lea eax, [ebp - 0x54] 
00598700  push eax 
00598701  lea ecx, [ebp - 0x44] 
00598704  push ecx 
00598705  push 2 
00598707  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059870d  add esp, 0xc 
00598710  mov dword ptr [ebp - 4], 0 
00598717  push 0x598763 
0059871c  jmp 0x598762 
0059871e  lea ecx, [ebp - 0x18] 
00598721  call dword ptr [0x5ea510] __vbaFreeStr
00598727  lea edx, [ebp - 0x34] 
0059872a  push edx 
0059872b  lea eax, [ebp - 0x30] 
0059872e  push eax 
0059872f  lea ecx, [ebp - 0x2c] 
00598732  push ecx 
00598733  lea edx, [ebp - 0x28] 
00598736  push edx 
00598737  lea eax, [ebp - 0x24] 
0059873a  push eax 
0059873b  lea ecx, [ebp - 0x20] 
0059873e  push ecx 
0059873f  lea edx, [ebp - 0x1c] 
00598742  push edx 
00598743  push 7 
00598745  call dword ptr [0x5ea300] __vbaFreeObjList
0059874b  add esp, 0x20 
0059874e  lea eax, [ebp - 0x54] 
00598751  push eax 
00598752  lea ecx, [ebp - 0x44] 
00598755  push ecx 
00598756  push 2 
00598758  call dword ptr [0x5ea2f0] __vbaFreeVarList
0059875e  add esp, 0xc 
00598761  ret  
00598762  ret  
00598763  mov eax, dword ptr [ebp + 8] 
00598766  mov edx, dword ptr [eax] 
00598768  push eax 
00598769  call dword ptr [edx + 8] 
0059876c  mov ecx, dword ptr [ebp - 0x14] 
0059876f  mov eax, dword ptr [ebp - 4] 
00598772  pop edi 
00598773  pop esi 
00598774  mov dword ptr fs:[0], ecx 
0059877b  pop ebx 
0059877c  mov esp, ebp 
0059877e  pop ebp 
0059877f  ret 0x18 
00598782  nop  
00598783  nop  
00598784  nop  
00598785  nop  
00598786  nop  
00598787  nop  
00598788  nop  
00598789  nop  
0059878a  nop  
0059878b  nop  
0059878c  nop  
0059878d  nop  
0059878e  nop  
0059878f  nop  
