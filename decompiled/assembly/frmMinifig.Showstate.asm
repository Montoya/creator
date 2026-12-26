005890a0  push ebp 
005890a1  mov ebp, esp 
005890a3  sub esp, 0xc 
005890a6  push 0x402376 
005890ab  mov eax, dword ptr fs:[0] 
005890b1  push eax 
005890b2  mov dword ptr fs:[0], esp 
005890b9  sub esp, 0x17c 
005890bf  push ebx 
005890c0  push esi 
005890c1  mov esi, dword ptr [ebp + 8] 
005890c4  mov eax, dword ptr [esi] 
005890c6  push edi 
005890c7  mov dword ptr [ebp - 0xc], esp 
005890ca  xor ebx, ebx 
005890cc  mov dword ptr [ebp - 8], 0x4017b8 
005890d3  push esi 
005890d4  mov dword ptr [ebp - 4], ebx 
005890d7  call dword ptr [eax + 4] 
005890da  mov ecx, dword ptr [ebp + 0xc] 
005890dd  or edi, 0xffffffff 
005890e0  mov word ptr [esi + 0xd0], di 
005890e7  cmp word ptr [ecx], bx 
005890ea  mov dword ptr [ebp - 0x24], ebx 
005890ed  mov dword ptr [ebp - 0x28], ebx 
005890f0  mov dword ptr [ebp - 0x2c], ebx 
005890f3  mov dword ptr [ebp - 0x30], ebx 
005890f6  mov dword ptr [ebp - 0x34], ebx 
005890f9  mov dword ptr [ebp - 0x38], ebx 
005890fc  mov dword ptr [ebp - 0x3c], ebx 
005890ff  mov dword ptr [ebp - 0x40], ebx 
00589102  mov dword ptr [ebp - 0x44], ebx 
00589105  mov dword ptr [ebp - 0x54], ebx 
00589108  mov dword ptr [ebp - 0x64], ebx 
0058910b  mov dword ptr [ebp - 0x74], ebx 
0058910e  mov dword ptr [ebp - 0x84], ebx 
00589114  mov dword ptr [ebp - 0x94], ebx 
0058911a  mov dword ptr [ebp - 0x98], ebx 
00589120  mov dword ptr [ebp - 0xc8], ebx 
00589126  mov dword ptr [ebp - 0xd8], ebx 
0058912c  mov dword ptr [ebp - 0xe8], ebx 
00589132  mov dword ptr [ebp - 0xf8], ebx 
00589138  mov dword ptr [ebp - 0x108], ebx 
0058913e  mov dword ptr [ebp - 0x118], ebx 
00589144  mov dword ptr [ebp - 0x128], ebx 
0058914a  mov dword ptr [ebp - 0x138], ebx 
00589150  mov dword ptr [ebp - 0x148], ebx 
00589156  jne 0x58a927 
0058915c  mov edx, 0x41019c 
00589161  lea ecx, [ebp - 0x28] 
00589164  call dword ptr [0x5ea474] __vbaStrCopy
0058916a  lea edx, [ebp - 0x28] 
0058916d  push edx 
0058916e  call 0x5b50f0 
00589173  lea ecx, [ebp - 0x28] 
00589176  call dword ptr [0x5ea510] __vbaFreeStr
0058917c  lea eax, [ebp - 0x98] 
00589182  push eax 
00589183  mov dword ptr [ebp - 0x98], edi 
00589189  call 0x5b20f0 
0058918e  mov ecx, dword ptr [esi] 
00589190  push esi 
00589191  call dword ptr [ecx + 0x708] 
00589197  cmp eax, ebx 
00589199  jge 0x5891b1 
0058919b  mov edi, dword ptr [0x5ea324] 
005891a1  push 0x708 
005891a6  push 0x40f698 
005891ab  push esi 
005891ac  push eax 
005891ad  call edi 
005891af  jmp 0x5891b7 
005891b1  mov edi, dword ptr [0x5ea324] 
005891b7  cmp dword ptr [0x5e0588], ebx 
005891bd  jne 0x5891cf 
005891bf  push 0x5e0588 
005891c4  push 0x4090f8 
005891c9  call dword ptr [0x5ea460] __vbaNew2
005891cf  mov eax, dword ptr [0x5e0588] 
005891d4  mov edx, dword ptr [eax] 
005891d6  lea ecx, [ebp - 0x54] 
005891d9  push ecx 
005891da  push eax 
005891db  mov dword ptr [ebp - 0x9c], eax 
005891e1  call dword ptr [edx + 0x760] 
005891e7  cmp eax, ebx 
005891e9  jge 0x5891ff 
005891eb  mov edx, dword ptr [ebp - 0x9c] 
005891f1  push 0x760 
005891f6  push 0x40cc9c 
005891fb  push edx 
005891fc  push eax 
005891fd  call edi 
005891ff  lea edx, [ebp - 0x54] 
00589202  lea ecx, [ebp - 0xc8] 
00589208  call dword ptr [0x5ea2cc] __vbaVarMove
0058920e  lea eax, [ebp - 0xc8] 
00589214  push eax 
00589215  lea ecx, [ebp - 0x74] 
00589218  push ecx 
00589219  mov dword ptr [ebp - 0x6c], 0x4101b4 
00589220  mov dword ptr [ebp - 0x74], 0x8008 
00589227  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058922d  test ax, ax 
00589230  je 0x58993b 
00589236  mov edx, dword ptr [esi] 
00589238  push esi 
00589239  call dword ptr [edx + 0x30c] 
0058923f  push eax 
00589240  lea eax, [ebp - 0x2c] 
00589243  push eax 
00589244  call dword ptr [0x5ea358] __vbaObjSet
0058924a  mov ecx, dword ptr [eax] 
0058924c  lea edx, [ebp - 0x30] 
0058924f  push edx 
00589250  push ebx 
00589251  push eax 
00589252  mov dword ptr [ebp - 0x9c], eax 
00589258  call dword ptr [ecx + 0x40] 
0058925b  cmp eax, ebx 
0058925d  jge 0x589270 
0058925f  mov ecx, dword ptr [ebp - 0x9c] 
00589265  push 0x40 
00589267  push 0x40dadc 
0058926c  push ecx 
0058926d  push eax 
0058926e  call edi 
00589270  mov eax, dword ptr [ebp - 0x30] 
00589273  mov edx, dword ptr [eax] 
00589275  push -1 
00589277  push eax 
00589278  mov dword ptr [ebp - 0xa4], eax 
0058927e  call dword ptr [edx + 0x8c] 
00589284  cmp eax, ebx 
00589286  jge 0x58929c 
00589288  mov ecx, dword ptr [ebp - 0xa4] 
0058928e  push 0x8c 
00589293  push 0x40c980 
00589298  push ecx 
00589299  push eax 
0058929a  call edi 
0058929c  lea edx, [ebp - 0x30] 
0058929f  push edx 
005892a0  lea eax, [ebp - 0x2c] 
005892a3  push eax 
005892a4  push 2 
005892a6  call dword ptr [0x5ea300] __vbaFreeObjList
005892ac  mov ecx, dword ptr [esi] 
005892ae  add esp, 0xc 
005892b1  push esi 
005892b2  call dword ptr [ecx + 0x30c] 
005892b8  push eax 
005892b9  lea edx, [ebp - 0x3c] 
005892bc  push edx 
005892bd  call dword ptr [0x5ea358] __vbaObjSet
005892c3  lea ecx, [ebp - 0x40] 
005892c6  push ecx 
005892c7  mov ebx, eax 
005892c9  mov eax, dword ptr [ebx] 
005892cb  push 2 
005892cd  push ebx 
005892ce  call dword ptr [eax + 0x40] 
005892d1  test eax, eax 
005892d3  jge 0x5892e0 
005892d5  push 0x40 
005892d7  push 0x40dadc 
005892dc  push ebx 
005892dd  push eax 
005892de  call edi 
005892e0  mov edx, dword ptr [ebp - 0x40] 
005892e3  mov eax, dword ptr [esi] 
005892e5  push 0x40c928 
005892ea  push 0 
005892ec  push 4 
005892ee  push esi 
005892ef  mov dword ptr [ebp - 0xb4], edx 
005892f5  call dword ptr [eax + 0x340] 
005892fb  mov ebx, dword ptr [0x5ea358] 
00589301  push eax 
00589302  lea ecx, [ebp - 0x2c] 
00589305  push ecx 
00589306  call ebx 
00589308  push eax 
00589309  lea edx, [ebp - 0x54] 
0058930c  push edx 
0058930d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00589313  add esp, 0x10 
00589316  push eax 
00589317  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058931d  push eax 
0058931e  lea eax, [ebp - 0x30] 
00589321  push eax 
00589322  call ebx 
00589324  mov ebx, eax 
00589326  lea edx, [ebp - 0x34] 
00589329  push edx 
0058932a  lea eax, [ebp - 0x64] 
0058932d  push eax 
0058932e  mov dword ptr [ebp - 0x5c], 5 
00589335  mov dword ptr [ebp - 0x64], 2 
0058933c  mov ecx, dword ptr [ebx] 
0058933e  push ebx 
0058933f  call dword ptr [ecx + 0x24] 
00589342  test eax, eax 
00589344  jge 0x589351 
00589346  push 0x24 
00589348  push 0x40c928 
0058934d  push ebx 
0058934e  push eax 
0058934f  call edi 
00589351  mov eax, dword ptr [ebp - 0x34] 
00589354  mov ecx, dword ptr [eax] 
00589356  lea edx, [ebp - 0x38] 
00589359  push edx 
0058935a  push eax 
0058935b  mov ebx, eax 
0058935d  call dword ptr [ecx + 0x34] 
00589360  test eax, eax 
00589362  jge 0x58936f 
00589364  push 0x34 
00589366  push 0x40c970 
0058936b  push ebx 
0058936c  push eax 
0058936d  call edi 
0058936f  mov eax, dword ptr [ebp - 0x38] 
00589372  mov ecx, dword ptr [ebp - 0xb4] 
00589378  push eax 
00589379  lea edx, [ebp - 0x44] 
0058937c  mov dword ptr [ebp - 0x38], 0 
00589383  mov ebx, dword ptr [ecx] 
00589385  push edx 
00589386  call dword ptr [0x5ea358] __vbaObjSet
0058938c  push eax 
0058938d  mov dword ptr [ebp - 0x174], ebx 
00589393  mov ebx, dword ptr [ebp - 0xb4] 
00589399  mov eax, dword ptr [ebp - 0x174] 
0058939f  push ebx 
005893a0  call dword ptr [eax + 0x5c] 
005893a3  test eax, eax 
005893a5  jge 0x5893b2 
005893a7  push 0x5c 
005893a9  push 0x40c980 
005893ae  push ebx 
005893af  push eax 
005893b0  call edi 
005893b2  lea ecx, [ebp - 0x40] 
005893b5  push ecx 
005893b6  lea edx, [ebp - 0x44] 
005893b9  push edx 
005893ba  lea eax, [ebp - 0x3c] 
005893bd  push eax 
005893be  lea ecx, [ebp - 0x34] 
005893c1  push ecx 
005893c2  lea edx, [ebp - 0x30] 
005893c5  push edx 
005893c6  lea eax, [ebp - 0x2c] 
005893c9  push eax 
005893ca  push 6 
005893cc  call dword ptr [0x5ea300] __vbaFreeObjList
005893d2  add esp, 0x1c 
005893d5  lea ecx, [ebp - 0x64] 
005893d8  push ecx 
005893d9  lea edx, [ebp - 0x54] 
005893dc  push edx 
005893dd  push 2 
005893df  call dword ptr [0x5ea2f0] __vbaFreeVarList
005893e5  mov eax, dword ptr [esi] 
005893e7  add esp, 0xc 
005893ea  push esi 
005893eb  mov word ptr [esi + 0xd2], 0 
005893f4  call dword ptr [eax + 0x2fc] 
005893fa  mov ebx, dword ptr [0x5ea358] 
00589400  push eax 
00589401  lea ecx, [ebp - 0x2c] 
00589404  push ecx 
00589405  call ebx 
00589407  mov edx, dword ptr [eax] 
00589409  push 0 
0058940b  push eax 
0058940c  mov dword ptr [ebp - 0x9c], eax 
00589412  call dword ptr [edx + 0x9c] 
00589418  test eax, eax 
0058941a  jge 0x589430 
0058941c  mov ecx, dword ptr [ebp - 0x9c] 
00589422  push 0x9c 
00589427  push 0x40d8e0 
0058942c  push ecx 
0058942d  push eax 
0058942e  call edi 
00589430  lea ecx, [ebp - 0x2c] 
00589433  call dword ptr [0x5ea514] __vbaFreeObj
00589439  mov edx, dword ptr [esi] 
0058943b  push esi 
0058943c  call dword ptr [edx + 0x314] 
00589442  push eax 
00589443  lea eax, [ebp - 0x2c] 
00589446  push eax 
00589447  call ebx 
00589449  mov ecx, dword ptr [eax] 
0058944b  push 0 
0058944d  push eax 
0058944e  mov dword ptr [ebp - 0x9c], eax 
00589454  call dword ptr [ecx + 0x9c] 
0058945a  test eax, eax 
0058945c  jge 0x589472 
0058945e  mov edx, dword ptr [ebp - 0x9c] 
00589464  push 0x9c 
00589469  push 0x40d8e0 
0058946e  push edx 
0058946f  push eax 
00589470  call edi 
00589472  lea ecx, [ebp - 0x2c] 
00589475  call dword ptr [0x5ea514] __vbaFreeObj
0058947b  mov eax, dword ptr [esi] 
0058947d  push esi 
0058947e  call dword ptr [eax + 0x314] 
00589484  push eax 
00589485  lea ecx, [ebp - 0x2c] 
00589488  push ecx 
00589489  call ebx 
0058948b  mov edx, dword ptr [eax] 
0058948d  push 0 
0058948f  push eax 
00589490  mov dword ptr [ebp - 0x9c], eax 
00589496  call dword ptr [edx + 0x9c] 
0058949c  test eax, eax 
0058949e  jge 0x5894b4 
005894a0  mov ecx, dword ptr [ebp - 0x9c] 
005894a6  push 0x9c 
005894ab  push 0x40d8e0 
005894b0  push ecx 
005894b1  push eax 
005894b2  call edi 
005894b4  lea ecx, [ebp - 0x2c] 
005894b7  call dword ptr [0x5ea514] __vbaFreeObj
005894bd  mov edx, dword ptr [esi] 
005894bf  push esi 
005894c0  call dword ptr [edx + 0x2fc] 
005894c6  push eax 
005894c7  lea eax, [ebp - 0x2c] 
005894ca  push eax 
005894cb  call ebx 
005894cd  mov ecx, dword ptr [eax] 
005894cf  push 0 
005894d1  push eax 
005894d2  mov dword ptr [ebp - 0x9c], eax 
005894d8  call dword ptr [ecx + 0x9c] 
005894de  test eax, eax 
005894e0  jge 0x5894f6 
005894e2  mov edx, dword ptr [ebp - 0x9c] 
005894e8  push 0x9c 
005894ed  push 0x40d8e0 
005894f2  push edx 
005894f3  push eax 
005894f4  call edi 
005894f6  lea ecx, [ebp - 0x2c] 
005894f9  call dword ptr [0x5ea514] __vbaFreeObj
005894ff  mov eax, dword ptr [esi] 
00589501  push esi 
00589502  call dword ptr [eax + 0x31c] 
00589508  push eax 
00589509  lea ecx, [ebp - 0x2c] 
0058950c  push ecx 
0058950d  call ebx 
0058950f  mov edx, dword ptr [eax] 
00589511  lea ecx, [ebp - 0x30] 
00589514  push ecx 
00589515  push 1 
00589517  push eax 
00589518  mov dword ptr [ebp - 0x9c], eax 
0058951e  call dword ptr [edx + 0x40] 
00589521  test eax, eax 
00589523  jge 0x589536 
00589525  mov edx, dword ptr [ebp - 0x9c] 
0058952b  push 0x40 
0058952d  push 0x40dadc 
00589532  push edx 
00589533  push eax 
00589534  call edi 
00589536  mov eax, dword ptr [ebp - 0x30] 
00589539  mov ecx, dword ptr [eax] 
0058953b  push -1 
0058953d  push eax 
0058953e  mov dword ptr [ebp - 0xa4], eax 
00589544  call dword ptr [ecx + 0x8c] 
0058954a  test eax, eax 
0058954c  jge 0x589562 
0058954e  mov edx, dword ptr [ebp - 0xa4] 
00589554  push 0x8c 
00589559  push 0x40c980 
0058955e  push edx 
0058955f  push eax 
00589560  call edi 
00589562  lea eax, [ebp - 0x30] 
00589565  push eax 
00589566  lea ecx, [ebp - 0x2c] 
00589569  push ecx 
0058956a  push 2 
0058956c  call dword ptr [0x5ea300] __vbaFreeObjList
00589572  mov edx, dword ptr [esi] 
00589574  add esp, 0xc 
00589577  push esi 
00589578  call dword ptr [edx + 0x31c] 
0058957e  push eax 
0058957f  lea eax, [ebp - 0x2c] 
00589582  push eax 
00589583  call ebx 
00589585  mov ecx, dword ptr [eax] 
00589587  lea edx, [ebp - 0x30] 
0058958a  push edx 
0058958b  push 2 
0058958d  push eax 
0058958e  mov dword ptr [ebp - 0x9c], eax 
00589594  call dword ptr [ecx + 0x40] 
00589597  test eax, eax 
00589599  jge 0x5895ac 
0058959b  mov ecx, dword ptr [ebp - 0x9c] 
005895a1  push 0x40 
005895a3  push 0x40dadc 
005895a8  push ecx 
005895a9  push eax 
005895aa  call edi 
005895ac  mov eax, dword ptr [ebp - 0x30] 
005895af  mov edx, dword ptr [eax] 
005895b1  push -1 
005895b3  push eax 
005895b4  mov dword ptr [ebp - 0xa4], eax 
005895ba  call dword ptr [edx + 0x8c] 
005895c0  test eax, eax 
005895c2  jge 0x5895d8 
005895c4  mov ecx, dword ptr [ebp - 0xa4] 
005895ca  push 0x8c 
005895cf  push 0x40c980 
005895d4  push ecx 
005895d5  push eax 
005895d6  call edi 
005895d8  lea edx, [ebp - 0x30] 
005895db  push edx 
005895dc  lea eax, [ebp - 0x2c] 
005895df  push eax 
005895e0  push 2 
005895e2  call dword ptr [0x5ea300] __vbaFreeObjList
005895e8  mov ecx, dword ptr [esi] 
005895ea  add esp, 0xc 
005895ed  push esi 
005895ee  call dword ptr [ecx + 0x31c] 
005895f4  push eax 
005895f5  lea edx, [ebp - 0x2c] 
005895f8  push edx 
005895f9  call ebx 
005895fb  mov ecx, dword ptr [eax] 
005895fd  lea edx, [ebp - 0x30] 
00589600  push edx 
00589601  push 3 
00589603  push eax 
00589604  mov dword ptr [ebp - 0x9c], eax 
0058960a  call dword ptr [ecx + 0x40] 
0058960d  test eax, eax 
0058960f  jge 0x589622 
00589611  mov ecx, dword ptr [ebp - 0x9c] 
00589617  push 0x40 
00589619  push 0x40dadc 
0058961e  push ecx 
0058961f  push eax 
00589620  call edi 
00589622  mov eax, dword ptr [ebp - 0x30] 
00589625  mov edx, dword ptr [eax] 
00589627  push -1 
00589629  push eax 
0058962a  mov dword ptr [ebp - 0xa4], eax 
00589630  call dword ptr [edx + 0x8c] 
00589636  test eax, eax 
00589638  jge 0x58964e 
0058963a  mov ecx, dword ptr [ebp - 0xa4] 
00589640  push 0x8c 
00589645  push 0x40c980 
0058964a  push ecx 
0058964b  push eax 
0058964c  call edi 
0058964e  lea edx, [ebp - 0x30] 
00589651  push edx 
00589652  lea eax, [ebp - 0x2c] 
00589655  push eax 
00589656  push 2 
00589658  call dword ptr [0x5ea300] __vbaFreeObjList
0058965e  mov ecx, dword ptr [esi] 
00589660  add esp, 0xc 
00589663  push esi 
00589664  call dword ptr [ecx + 0x324] 
0058966a  push eax 
0058966b  lea edx, [ebp - 0x2c] 
0058966e  push edx 
0058966f  call ebx 
00589671  mov ecx, dword ptr [eax] 
00589673  lea edx, [ebp - 0x30] 
00589676  push edx 
00589677  push 0 
00589679  push eax 
0058967a  mov dword ptr [ebp - 0x9c], eax 
00589680  call dword ptr [ecx + 0x40] 
00589683  test eax, eax 
00589685  jge 0x589698 
00589687  mov ecx, dword ptr [ebp - 0x9c] 
0058968d  push 0x40 
0058968f  push 0x40dadc 
00589694  push ecx 
00589695  push eax 
00589696  call edi 
00589698  mov eax, dword ptr [ebp - 0x30] 
0058969b  mov edx, dword ptr [eax] 
0058969d  push -1 
0058969f  push eax 
005896a0  mov dword ptr [ebp - 0xa4], eax 
005896a6  call dword ptr [edx + 0x8c] 
005896ac  test eax, eax 
005896ae  jge 0x5896c4 
005896b0  mov ecx, dword ptr [ebp - 0xa4] 
005896b6  push 0x8c 
005896bb  push 0x40c980 
005896c0  push ecx 
005896c1  push eax 
005896c2  call edi 
005896c4  lea edx, [ebp - 0x30] 
005896c7  push edx 
005896c8  lea eax, [ebp - 0x2c] 
005896cb  push eax 
005896cc  push 2 
005896ce  call dword ptr [0x5ea300] __vbaFreeObjList
005896d4  mov ecx, dword ptr [esi] 
005896d6  add esp, 0xc 
005896d9  push esi 
005896da  call dword ptr [ecx + 0x324] 
005896e0  push eax 
005896e1  lea edx, [ebp - 0x2c] 
005896e4  push edx 
005896e5  call ebx 
005896e7  mov ecx, dword ptr [eax] 
005896e9  lea edx, [ebp - 0x30] 
005896ec  push edx 
005896ed  push 1 
005896ef  push eax 
005896f0  mov dword ptr [ebp - 0x9c], eax 
005896f6  call dword ptr [ecx + 0x40] 
005896f9  test eax, eax 
005896fb  jge 0x58970e 
005896fd  mov ecx, dword ptr [ebp - 0x9c] 
00589703  push 0x40 
00589705  push 0x40dadc 
0058970a  push ecx 
0058970b  push eax 
0058970c  call edi 
0058970e  mov eax, dword ptr [ebp - 0x30] 
00589711  mov edx, dword ptr [eax] 
00589713  push -1 
00589715  push eax 
00589716  mov dword ptr [ebp - 0xa4], eax 
0058971c  call dword ptr [edx + 0x8c] 
00589722  test eax, eax 
00589724  jge 0x58973a 
00589726  mov ecx, dword ptr [ebp - 0xa4] 
0058972c  push 0x8c 
00589731  push 0x40c980 
00589736  push ecx 
00589737  push eax 
00589738  call edi 
0058973a  lea edx, [ebp - 0x30] 
0058973d  push edx 
0058973e  lea eax, [ebp - 0x2c] 
00589741  push eax 
00589742  push 2 
00589744  call dword ptr [0x5ea300] __vbaFreeObjList
0058974a  mov ecx, dword ptr [esi] 
0058974c  add esp, 0xc 
0058974f  push esi 
00589750  call dword ptr [ecx + 0x328] 
00589756  push eax 
00589757  lea edx, [ebp - 0x2c] 
0058975a  push edx 
0058975b  call ebx 
0058975d  mov ecx, dword ptr [eax] 
0058975f  lea edx, [ebp - 0x30] 
00589762  push edx 
00589763  push 3 
00589765  push eax 
00589766  mov dword ptr [ebp - 0x9c], eax 
0058976c  call dword ptr [ecx + 0x40] 
0058976f  test eax, eax 
00589771  jge 0x589784 
00589773  mov ecx, dword ptr [ebp - 0x9c] 
00589779  push 0x40 
0058977b  push 0x40dadc 
00589780  push ecx 
00589781  push eax 
00589782  call edi 
00589784  mov eax, dword ptr [ebp - 0x30] 
00589787  mov edx, dword ptr [eax] 
00589789  push -1 
0058978b  push eax 
0058978c  mov dword ptr [ebp - 0xa4], eax 
00589792  call dword ptr [edx + 0x8c] 
00589798  test eax, eax 
0058979a  jge 0x5897b0 
0058979c  mov ecx, dword ptr [ebp - 0xa4] 
005897a2  push 0x8c 
005897a7  push 0x40c980 
005897ac  push ecx 
005897ad  push eax 
005897ae  call edi 
005897b0  lea edx, [ebp - 0x30] 
005897b3  push edx 
005897b4  lea eax, [ebp - 0x2c] 
005897b7  push eax 
005897b8  push 2 
005897ba  call dword ptr [0x5ea300] __vbaFreeObjList
005897c0  mov ecx, dword ptr [esi] 
005897c2  add esp, 0xc 
005897c5  push esi 
005897c6  call dword ptr [ecx + 0x328] 
005897cc  push eax 
005897cd  lea edx, [ebp - 0x2c] 
005897d0  push edx 
005897d1  call ebx 
005897d3  mov ecx, dword ptr [eax] 
005897d5  lea edx, [ebp - 0x30] 
005897d8  push edx 
005897d9  push 4 
005897db  push eax 
005897dc  mov dword ptr [ebp - 0x9c], eax 
005897e2  call dword ptr [ecx + 0x40] 
005897e5  test eax, eax 
005897e7  jge 0x5897fa 
005897e9  mov ecx, dword ptr [ebp - 0x9c] 
005897ef  push 0x40 
005897f1  push 0x40dadc 
005897f6  push ecx 
005897f7  push eax 
005897f8  call edi 
005897fa  mov eax, dword ptr [ebp - 0x30] 
005897fd  mov edx, dword ptr [eax] 
005897ff  push -1 
00589801  push eax 
00589802  mov dword ptr [ebp - 0xa4], eax 
00589808  call dword ptr [edx + 0x8c] 
0058980e  test eax, eax 
00589810  jge 0x589826 
00589812  mov ecx, dword ptr [ebp - 0xa4] 
00589818  push 0x8c 
0058981d  push 0x40c980 
00589822  push ecx 
00589823  push eax 
00589824  call edi 
00589826  lea edx, [ebp - 0x30] 
00589829  push edx 
0058982a  lea eax, [ebp - 0x2c] 
0058982d  push eax 
0058982e  push 2 
00589830  call dword ptr [0x5ea300] __vbaFreeObjList
00589836  add esp, 0xc 
00589839  mov eax, 2 
0058983e  lea ecx, [ebp - 0x74] 
00589841  push ecx 
00589842  mov dword ptr [ebp - 0x74], eax 
00589845  mov dword ptr [ebp - 0x84], eax 
0058984b  mov dword ptr [ebp - 0x94], eax 
00589851  lea edx, [ebp - 0x84] 
00589857  push edx 
00589858  lea eax, [ebp - 0x94] 
0058985e  push eax 
0058985f  lea ecx, [ebp - 0xe8] 
00589865  push ecx 
00589866  lea edx, [ebp - 0xd8] 
0058986c  push edx 
0058986d  lea eax, [ebp - 0x24] 
00589870  push eax 
00589871  mov dword ptr [ebp - 0x6c], 1 
00589878  mov dword ptr [ebp - 0x7c], 4 
0058987f  mov dword ptr [ebp - 0x8c], 0 
00589889  call dword ptr [0x5ea340] __vbaVarForInit
0058988f  test eax, eax 
00589891  je 0x58a8b9 
00589897  mov ecx, dword ptr [esi] 
00589899  push esi 
0058989a  call dword ptr [ecx + 0x318] 
005898a0  push eax 
005898a1  lea edx, [ebp - 0x2c] 
005898a4  push edx 
005898a5  call ebx 
005898a7  mov ebx, dword ptr [eax] 
005898a9  mov dword ptr [ebp - 0x9c], eax 
005898af  lea eax, [ebp - 0x30] 
005898b2  push eax 
005898b3  lea ecx, [ebp - 0x24] 
005898b6  push ecx 
005898b7  call dword ptr [0x5ea450] __vbaI2Var
005898bd  mov dword ptr [ebp - 0x178], ebx 
005898c3  mov ebx, dword ptr [ebp - 0x9c] 
005898c9  mov edx, dword ptr [ebp - 0x178] 
005898cf  push eax 
005898d0  push ebx 
005898d1  call dword ptr [edx + 0x40] 
005898d4  test eax, eax 
005898d6  jge 0x5898e3 
005898d8  push 0x40 
005898da  push 0x40dadc 
005898df  push ebx 
005898e0  push eax 
005898e1  call edi 
005898e3  mov eax, dword ptr [ebp - 0x30] 
005898e6  mov ecx, dword ptr [eax] 
005898e8  push -1 
005898ea  push eax 
005898eb  mov ebx, eax 
005898ed  call dword ptr [ecx + 0x8c] 
005898f3  test eax, eax 
005898f5  jge 0x589905 
005898f7  push 0x8c 
005898fc  push 0x40c980 
00589901  push ebx 
00589902  push eax 
00589903  call edi 
00589905  lea edx, [ebp - 0x30] 
00589908  push edx 
00589909  lea eax, [ebp - 0x2c] 
0058990c  push eax 
0058990d  push 2 
0058990f  call dword ptr [0x5ea300] __vbaFreeObjList
00589915  add esp, 0xc 
00589918  lea ecx, [ebp - 0xe8] 
0058991e  push ecx 
0058991f  lea edx, [ebp - 0xd8] 
00589925  push edx 
00589926  lea eax, [ebp - 0x24] 
00589929  push eax 
0058992a  call dword ptr [0x5ea508] __vbaVarForNext
00589930  mov ebx, dword ptr [0x5ea358] 
00589936  jmp 0x58988f 
0058993b  mov ebx, dword ptr [0x5ea3c0] 
00589941  lea ecx, [ebp - 0xc8] 
00589947  push ecx 
00589948  lea edx, [ebp - 0x74] 
0058994b  push edx 
0058994c  mov dword ptr [ebp - 0x6c], 0x4101d4 
00589953  mov dword ptr [ebp - 0x74], 0x8008 
0058995a  call ebx 
0058995c  test ax, ax 
0058995f  je 0x589fd3 
00589965  mov eax, dword ptr [esi] 
00589967  push esi 
00589968  call dword ptr [eax + 0x30c] 
0058996e  push eax 
0058996f  lea ecx, [ebp - 0x2c] 
00589972  push ecx 
00589973  call dword ptr [0x5ea358] __vbaObjSet
00589979  mov ebx, eax 
0058997b  mov edx, dword ptr [ebx] 
0058997d  lea eax, [ebp - 0x30] 
00589980  push eax 
00589981  push 0 
00589983  push ebx 
00589984  call dword ptr [edx + 0x40] 
00589987  test eax, eax 
00589989  jge 0x589996 
0058998b  push 0x40 
0058998d  push 0x40dadc 
00589992  push ebx 
00589993  push eax 
00589994  call edi 
00589996  mov eax, dword ptr [ebp - 0x30] 
00589999  mov ecx, dword ptr [eax] 
0058999b  push 0 
0058999d  push eax 
0058999e  mov ebx, eax 
005899a0  call dword ptr [ecx + 0x8c] 
005899a6  test eax, eax 
005899a8  jge 0x5899b8 
005899aa  push 0x8c 
005899af  push 0x40c980 
005899b4  push ebx 
005899b5  push eax 
005899b6  call edi 
005899b8  lea edx, [ebp - 0x30] 
005899bb  push edx 
005899bc  lea eax, [ebp - 0x2c] 
005899bf  push eax 
005899c0  push 2 
005899c2  call dword ptr [0x5ea300] __vbaFreeObjList
005899c8  mov ecx, dword ptr [esi] 
005899ca  add esp, 0xc 
005899cd  push esi 
005899ce  call dword ptr [ecx + 0x30c] 
005899d4  push eax 
005899d5  lea edx, [ebp - 0x3c] 
005899d8  push edx 
005899d9  call dword ptr [0x5ea358] __vbaObjSet
005899df  lea ecx, [ebp - 0x40] 
005899e2  push ecx 
005899e3  mov ebx, eax 
005899e5  mov eax, dword ptr [ebx] 
005899e7  push 2 
005899e9  push ebx 
005899ea  call dword ptr [eax + 0x40] 
005899ed  test eax, eax 
005899ef  jge 0x5899fc 
005899f1  push 0x40 
005899f3  push 0x40dadc 
005899f8  push ebx 
005899f9  push eax 
005899fa  call edi 
005899fc  mov edx, dword ptr [ebp - 0x40] 
005899ff  mov eax, dword ptr [esi] 
00589a01  push 0x40c928 
00589a06  push 0 
00589a08  push 4 
00589a0a  push esi 
00589a0b  mov dword ptr [ebp - 0xb4], edx 
00589a11  call dword ptr [eax + 0x340] 
00589a17  mov ebx, dword ptr [0x5ea358] 
00589a1d  push eax 
00589a1e  lea ecx, [ebp - 0x2c] 
00589a21  push ecx 
00589a22  call ebx 
00589a24  push eax 
00589a25  lea edx, [ebp - 0x54] 
00589a28  push edx 
00589a29  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00589a2f  add esp, 0x10 
00589a32  push eax 
00589a33  call dword ptr [0x5ea3d4] __vbaCastObjVar
00589a39  push eax 
00589a3a  lea eax, [ebp - 0x30] 
00589a3d  push eax 
00589a3e  call ebx 
00589a40  mov ebx, eax 
00589a42  lea edx, [ebp - 0x34] 
00589a45  push edx 
00589a46  lea eax, [ebp - 0x64] 
00589a49  push eax 
00589a4a  mov dword ptr [ebp - 0x5c], 5 
00589a51  mov dword ptr [ebp - 0x64], 2 
00589a58  mov ecx, dword ptr [ebx] 
00589a5a  push ebx 
00589a5b  call dword ptr [ecx + 0x24] 
00589a5e  test eax, eax 
00589a60  jge 0x589a6d 
00589a62  push 0x24 
00589a64  push 0x40c928 
00589a69  push ebx 
00589a6a  push eax 
00589a6b  call edi 
00589a6d  mov eax, dword ptr [ebp - 0x34] 
00589a70  mov ecx, dword ptr [eax] 
00589a72  lea edx, [ebp - 0x38] 
00589a75  push edx 
00589a76  push eax 
00589a77  mov ebx, eax 
00589a79  call dword ptr [ecx + 0x34] 
00589a7c  test eax, eax 
00589a7e  jge 0x589a8b 
00589a80  push 0x34 
00589a82  push 0x40c970 
00589a87  push ebx 
00589a88  push eax 
00589a89  call edi 
00589a8b  mov eax, dword ptr [ebp - 0x38] 
00589a8e  mov ecx, dword ptr [ebp - 0xb4] 
00589a94  push eax 
00589a95  lea edx, [ebp - 0x44] 
00589a98  mov dword ptr [ebp - 0x38], 0 
00589a9f  mov ebx, dword ptr [ecx] 
00589aa1  push edx 
00589aa2  call dword ptr [0x5ea358] __vbaObjSet
00589aa8  push eax 
00589aa9  mov dword ptr [ebp - 0x17c], ebx 
00589aaf  mov ebx, dword ptr [ebp - 0xb4] 
00589ab5  mov eax, dword ptr [ebp - 0x17c] 
00589abb  push ebx 
00589abc  call dword ptr [eax + 0x5c] 
00589abf  test eax, eax 
00589ac1  jge 0x589ace 
00589ac3  push 0x5c 
00589ac5  push 0x40c980 
00589aca  push ebx 
00589acb  push eax 
00589acc  call edi 
00589ace  lea ecx, [ebp - 0x40] 
00589ad1  push ecx 
00589ad2  lea edx, [ebp - 0x44] 
00589ad5  push edx 
00589ad6  lea eax, [ebp - 0x3c] 
00589ad9  push eax 
00589ada  lea ecx, [ebp - 0x34] 
00589add  push ecx 
00589ade  lea edx, [ebp - 0x30] 
00589ae1  push edx 
00589ae2  lea eax, [ebp - 0x2c] 
00589ae5  push eax 
00589ae6  push 6 
00589ae8  call dword ptr [0x5ea300] __vbaFreeObjList
00589aee  add esp, 0x1c 
00589af1  lea ecx, [ebp - 0x64] 
00589af4  push ecx 
00589af5  lea edx, [ebp - 0x54] 
00589af8  push edx 
00589af9  push 2 
00589afb  call dword ptr [0x5ea2f0] __vbaFreeVarList
00589b01  mov eax, dword ptr [esi] 
00589b03  add esp, 0xc 
00589b06  push esi 
00589b07  mov word ptr [esi + 0xd2], 0 
00589b10  call dword ptr [eax + 0x2fc] 
00589b16  mov ebx, dword ptr [0x5ea358] 
00589b1c  push eax 
00589b1d  lea ecx, [ebp - 0x2c] 
00589b20  push ecx 
00589b21  call ebx 
00589b23  mov edx, dword ptr [eax] 
00589b25  push 0 
00589b27  push eax 
00589b28  mov dword ptr [ebp - 0x9c], eax 
00589b2e  call dword ptr [edx + 0x9c] 
00589b34  test eax, eax 
00589b36  jge 0x589b4c 
00589b38  mov ecx, dword ptr [ebp - 0x9c] 
00589b3e  push 0x9c 
00589b43  push 0x40d8e0 
00589b48  push ecx 
00589b49  push eax 
00589b4a  call edi 
00589b4c  lea ecx, [ebp - 0x2c] 
00589b4f  call dword ptr [0x5ea514] __vbaFreeObj
00589b55  mov edx, dword ptr [esi] 
00589b57  push esi 
00589b58  call dword ptr [edx + 0x314] 
00589b5e  push eax 
00589b5f  lea eax, [ebp - 0x2c] 
00589b62  push eax 
00589b63  call ebx 
00589b65  mov ecx, dword ptr [eax] 
00589b67  push 0 
00589b69  push eax 
00589b6a  mov dword ptr [ebp - 0x9c], eax 
00589b70  call dword ptr [ecx + 0x9c] 
00589b76  test eax, eax 
00589b78  jge 0x589b8e 
00589b7a  mov edx, dword ptr [ebp - 0x9c] 
00589b80  push 0x9c 
00589b85  push 0x40d8e0 
00589b8a  push edx 
00589b8b  push eax 
00589b8c  call edi 
00589b8e  lea ecx, [ebp - 0x2c] 
00589b91  call dword ptr [0x5ea514] __vbaFreeObj
00589b97  mov eax, dword ptr [esi] 
00589b99  push esi 
00589b9a  call dword ptr [eax + 0x31c] 
00589ba0  push eax 
00589ba1  lea ecx, [ebp - 0x2c] 
00589ba4  push ecx 
00589ba5  call ebx 
00589ba7  mov edx, dword ptr [eax] 
00589ba9  lea ecx, [ebp - 0x30] 
00589bac  push ecx 
00589bad  push 1 
00589baf  push eax 
00589bb0  mov dword ptr [ebp - 0x9c], eax 
00589bb6  call dword ptr [edx + 0x40] 
00589bb9  test eax, eax 
00589bbb  jge 0x589bce 
00589bbd  mov edx, dword ptr [ebp - 0x9c] 
00589bc3  push 0x40 
00589bc5  push 0x40dadc 
00589bca  push edx 
00589bcb  push eax 
00589bcc  call edi 
00589bce  mov eax, dword ptr [ebp - 0x30] 
00589bd1  mov ecx, dword ptr [eax] 
00589bd3  push 0 
00589bd5  push eax 
00589bd6  mov dword ptr [ebp - 0xa4], eax 
00589bdc  call dword ptr [ecx + 0x8c] 
00589be2  test eax, eax 
00589be4  jge 0x589bfa 
00589be6  mov edx, dword ptr [ebp - 0xa4] 
00589bec  push 0x8c 
00589bf1  push 0x40c980 
00589bf6  push edx 
00589bf7  push eax 
00589bf8  call edi 
00589bfa  lea eax, [ebp - 0x30] 
00589bfd  push eax 
00589bfe  lea ecx, [ebp - 0x2c] 
00589c01  push ecx 
00589c02  push 2 
00589c04  call dword ptr [0x5ea300] __vbaFreeObjList
00589c0a  mov edx, dword ptr [esi] 
00589c0c  add esp, 0xc 
00589c0f  push esi 
00589c10  call dword ptr [edx + 0x31c] 
00589c16  push eax 
00589c17  lea eax, [ebp - 0x2c] 
00589c1a  push eax 
00589c1b  call ebx 
00589c1d  mov ecx, dword ptr [eax] 
00589c1f  lea edx, [ebp - 0x30] 
00589c22  push edx 
00589c23  push 2 
00589c25  push eax 
00589c26  mov dword ptr [ebp - 0x9c], eax 
00589c2c  call dword ptr [ecx + 0x40] 
00589c2f  test eax, eax 
00589c31  jge 0x589c44 
00589c33  mov ecx, dword ptr [ebp - 0x9c] 
00589c39  push 0x40 
00589c3b  push 0x40dadc 
00589c40  push ecx 
00589c41  push eax 
00589c42  call edi 
00589c44  mov eax, dword ptr [ebp - 0x30] 
00589c47  mov edx, dword ptr [eax] 
00589c49  push 0 
00589c4b  push eax 
00589c4c  mov dword ptr [ebp - 0xa4], eax 
00589c52  call dword ptr [edx + 0x8c] 
00589c58  test eax, eax 
00589c5a  jge 0x589c70 
00589c5c  mov ecx, dword ptr [ebp - 0xa4] 
00589c62  push 0x8c 
00589c67  push 0x40c980 
00589c6c  push ecx 
00589c6d  push eax 
00589c6e  call edi 
00589c70  lea edx, [ebp - 0x30] 
00589c73  push edx 
00589c74  lea eax, [ebp - 0x2c] 
00589c77  push eax 
00589c78  push 2 
00589c7a  call dword ptr [0x5ea300] __vbaFreeObjList
00589c80  mov ecx, dword ptr [esi] 
00589c82  add esp, 0xc 
00589c85  push esi 
00589c86  call dword ptr [ecx + 0x31c] 
00589c8c  push eax 
00589c8d  lea edx, [ebp - 0x2c] 
00589c90  push edx 
00589c91  call ebx 
00589c93  mov ecx, dword ptr [eax] 
00589c95  lea edx, [ebp - 0x30] 
00589c98  push edx 
00589c99  push 3 
00589c9b  push eax 
00589c9c  mov dword ptr [ebp - 0x9c], eax 
00589ca2  call dword ptr [ecx + 0x40] 
00589ca5  test eax, eax 
00589ca7  jge 0x589cba 
00589ca9  mov ecx, dword ptr [ebp - 0x9c] 
00589caf  push 0x40 
00589cb1  push 0x40dadc 
00589cb6  push ecx 
00589cb7  push eax 
00589cb8  call edi 
00589cba  mov eax, dword ptr [ebp - 0x30] 
00589cbd  mov edx, dword ptr [eax] 
00589cbf  push 0 
00589cc1  push eax 
00589cc2  mov dword ptr [ebp - 0xa4], eax 
00589cc8  call dword ptr [edx + 0x8c] 
00589cce  test eax, eax 
00589cd0  jge 0x589ce6 
00589cd2  mov ecx, dword ptr [ebp - 0xa4] 
00589cd8  push 0x8c 
00589cdd  push 0x40c980 
00589ce2  push ecx 
00589ce3  push eax 
00589ce4  call edi 
00589ce6  lea edx, [ebp - 0x30] 
00589ce9  push edx 
00589cea  lea eax, [ebp - 0x2c] 
00589ced  push eax 
00589cee  push 2 
00589cf0  call dword ptr [0x5ea300] __vbaFreeObjList
00589cf6  mov ecx, dword ptr [esi] 
00589cf8  add esp, 0xc 
00589cfb  push esi 
00589cfc  call dword ptr [ecx + 0x324] 
00589d02  push eax 
00589d03  lea edx, [ebp - 0x2c] 
00589d06  push edx 
00589d07  call ebx 
00589d09  mov ecx, dword ptr [eax] 
00589d0b  lea edx, [ebp - 0x30] 
00589d0e  push edx 
00589d0f  push 0 
00589d11  push eax 
00589d12  mov dword ptr [ebp - 0x9c], eax 
00589d18  call dword ptr [ecx + 0x40] 
00589d1b  test eax, eax 
00589d1d  jge 0x589d30 
00589d1f  mov ecx, dword ptr [ebp - 0x9c] 
00589d25  push 0x40 
00589d27  push 0x40dadc 
00589d2c  push ecx 
00589d2d  push eax 
00589d2e  call edi 
00589d30  mov eax, dword ptr [ebp - 0x30] 
00589d33  mov edx, dword ptr [eax] 
00589d35  push 0 
00589d37  push eax 
00589d38  mov dword ptr [ebp - 0xa4], eax 
00589d3e  call dword ptr [edx + 0x8c] 
00589d44  test eax, eax 
00589d46  jge 0x589d5c 
00589d48  mov ecx, dword ptr [ebp - 0xa4] 
00589d4e  push 0x8c 
00589d53  push 0x40c980 
00589d58  push ecx 
00589d59  push eax 
00589d5a  call edi 
00589d5c  lea edx, [ebp - 0x30] 
00589d5f  push edx 
00589d60  lea eax, [ebp - 0x2c] 
00589d63  push eax 
00589d64  push 2 
00589d66  call dword ptr [0x5ea300] __vbaFreeObjList
00589d6c  mov ecx, dword ptr [esi] 
00589d6e  add esp, 0xc 
00589d71  push esi 
00589d72  call dword ptr [ecx + 0x324] 
00589d78  push eax 
00589d79  lea edx, [ebp - 0x2c] 
00589d7c  push edx 
00589d7d  call ebx 
00589d7f  mov ecx, dword ptr [eax] 
00589d81  lea edx, [ebp - 0x30] 
00589d84  push edx 
00589d85  push 1 
00589d87  push eax 
00589d88  mov dword ptr [ebp - 0x9c], eax 
00589d8e  call dword ptr [ecx + 0x40] 
00589d91  test eax, eax 
00589d93  jge 0x589da6 
00589d95  mov ecx, dword ptr [ebp - 0x9c] 
00589d9b  push 0x40 
00589d9d  push 0x40dadc 
00589da2  push ecx 
00589da3  push eax 
00589da4  call edi 
00589da6  mov eax, dword ptr [ebp - 0x30] 
00589da9  mov edx, dword ptr [eax] 
00589dab  push 0 
00589dad  push eax 
00589dae  mov dword ptr [ebp - 0xa4], eax 
00589db4  call dword ptr [edx + 0x8c] 
00589dba  test eax, eax 
00589dbc  jge 0x589dd2 
00589dbe  mov ecx, dword ptr [ebp - 0xa4] 
00589dc4  push 0x8c 
00589dc9  push 0x40c980 
00589dce  push ecx 
00589dcf  push eax 
00589dd0  call edi 
00589dd2  lea edx, [ebp - 0x30] 
00589dd5  push edx 
00589dd6  lea eax, [ebp - 0x2c] 
00589dd9  push eax 
00589dda  push 2 
00589ddc  call dword ptr [0x5ea300] __vbaFreeObjList
00589de2  mov ecx, dword ptr [esi] 
00589de4  add esp, 0xc 
00589de7  push esi 
00589de8  call dword ptr [ecx + 0x328] 
00589dee  push eax 
00589def  lea edx, [ebp - 0x2c] 
00589df2  push edx 
00589df3  call ebx 
00589df5  mov ecx, dword ptr [eax] 
00589df7  lea edx, [ebp - 0x30] 
00589dfa  push edx 
00589dfb  push 3 
00589dfd  push eax 
00589dfe  mov dword ptr [ebp - 0x9c], eax 
00589e04  call dword ptr [ecx + 0x40] 
00589e07  test eax, eax 
00589e09  jge 0x589e1c 
00589e0b  mov ecx, dword ptr [ebp - 0x9c] 
00589e11  push 0x40 
00589e13  push 0x40dadc 
00589e18  push ecx 
00589e19  push eax 
00589e1a  call edi 
00589e1c  mov eax, dword ptr [ebp - 0x30] 
00589e1f  mov edx, dword ptr [eax] 
00589e21  push 0 
00589e23  push eax 
00589e24  mov dword ptr [ebp - 0xa4], eax 
00589e2a  call dword ptr [edx + 0x8c] 
00589e30  test eax, eax 
00589e32  jge 0x589e48 
00589e34  mov ecx, dword ptr [ebp - 0xa4] 
00589e3a  push 0x8c 
00589e3f  push 0x40c980 
00589e44  push ecx 
00589e45  push eax 
00589e46  call edi 
00589e48  lea edx, [ebp - 0x30] 
00589e4b  push edx 
00589e4c  lea eax, [ebp - 0x2c] 
00589e4f  push eax 
00589e50  push 2 
00589e52  call dword ptr [0x5ea300] __vbaFreeObjList
00589e58  mov ecx, dword ptr [esi] 
00589e5a  add esp, 0xc 
00589e5d  push esi 
00589e5e  call dword ptr [ecx + 0x328] 
00589e64  push eax 
00589e65  lea edx, [ebp - 0x2c] 
00589e68  push edx 
00589e69  call ebx 
00589e6b  mov ecx, dword ptr [eax] 
00589e6d  lea edx, [ebp - 0x30] 
00589e70  push edx 
00589e71  push 4 
00589e73  push eax 
00589e74  mov dword ptr [ebp - 0x9c], eax 
00589e7a  call dword ptr [ecx + 0x40] 
00589e7d  test eax, eax 
00589e7f  jge 0x589e92 
00589e81  mov ecx, dword ptr [ebp - 0x9c] 
00589e87  push 0x40 
00589e89  push 0x40dadc 
00589e8e  push ecx 
00589e8f  push eax 
00589e90  call edi 
00589e92  mov eax, dword ptr [ebp - 0x30] 
00589e95  mov edx, dword ptr [eax] 
00589e97  push 0 
00589e99  push eax 
00589e9a  mov dword ptr [ebp - 0xa4], eax 
00589ea0  call dword ptr [edx + 0x8c] 
00589ea6  test eax, eax 
00589ea8  jge 0x589ebe 
00589eaa  mov ecx, dword ptr [ebp - 0xa4] 
00589eb0  push 0x8c 
00589eb5  push 0x40c980 
00589eba  push ecx 
00589ebb  push eax 
00589ebc  call edi 
00589ebe  lea edx, [ebp - 0x30] 
00589ec1  push edx 
00589ec2  lea eax, [ebp - 0x2c] 
00589ec5  push eax 
00589ec6  push 2 
00589ec8  call dword ptr [0x5ea300] __vbaFreeObjList
00589ece  add esp, 0xc 
00589ed1  mov eax, 2 
00589ed6  lea ecx, [ebp - 0x74] 
00589ed9  push ecx 
00589eda  mov dword ptr [ebp - 0x74], eax 
00589edd  mov dword ptr [ebp - 0x84], eax 
00589ee3  mov dword ptr [ebp - 0x94], eax 
00589ee9  lea edx, [ebp - 0x84] 
00589eef  push edx 
00589ef0  lea eax, [ebp - 0x94] 
00589ef6  push eax 
00589ef7  lea ecx, [ebp - 0x108] 
00589efd  push ecx 
00589efe  lea edx, [ebp - 0xf8] 
00589f04  push edx 
00589f05  lea eax, [ebp - 0x24] 
00589f08  push eax 
00589f09  mov dword ptr [ebp - 0x6c], 1 
00589f10  mov dword ptr [ebp - 0x7c], 4 
00589f17  mov dword ptr [ebp - 0x8c], 0 
00589f21  call dword ptr [0x5ea340] __vbaVarForInit
00589f27  test eax, eax 
00589f29  je 0x58a8b9 
00589f2f  mov ecx, dword ptr [esi] 
00589f31  push esi 
00589f32  call dword ptr [ecx + 0x318] 
00589f38  push eax 
00589f39  lea edx, [ebp - 0x2c] 
00589f3c  push edx 
00589f3d  call ebx 
00589f3f  mov ebx, dword ptr [eax] 
00589f41  mov dword ptr [ebp - 0x9c], eax 
00589f47  lea eax, [ebp - 0x30] 
00589f4a  push eax 
00589f4b  lea ecx, [ebp - 0x24] 
00589f4e  push ecx 
00589f4f  call dword ptr [0x5ea450] __vbaI2Var
00589f55  mov dword ptr [ebp - 0x180], ebx 
00589f5b  mov ebx, dword ptr [ebp - 0x9c] 
00589f61  mov edx, dword ptr [ebp - 0x180] 
00589f67  push eax 
00589f68  push ebx 
00589f69  call dword ptr [edx + 0x40] 
00589f6c  test eax, eax 
00589f6e  jge 0x589f7b 
00589f70  push 0x40 
00589f72  push 0x40dadc 
00589f77  push ebx 
00589f78  push eax 
00589f79  call edi 
00589f7b  mov eax, dword ptr [ebp - 0x30] 
00589f7e  mov ecx, dword ptr [eax] 
00589f80  push 0 
00589f82  push eax 
00589f83  mov ebx, eax 
00589f85  call dword ptr [ecx + 0x8c] 
00589f8b  test eax, eax 
00589f8d  jge 0x589f9d 
00589f8f  push 0x8c 
00589f94  push 0x40c980 
00589f99  push ebx 
00589f9a  push eax 
00589f9b  call edi 
00589f9d  lea edx, [ebp - 0x30] 
00589fa0  push edx 
00589fa1  lea eax, [ebp - 0x2c] 
00589fa4  push eax 
00589fa5  push 2 
00589fa7  call dword ptr [0x5ea300] __vbaFreeObjList
00589fad  add esp, 0xc 
00589fb0  lea ecx, [ebp - 0x108] 
00589fb6  push ecx 
00589fb7  lea edx, [ebp - 0xf8] 
00589fbd  push edx 
00589fbe  lea eax, [ebp - 0x24] 
00589fc1  push eax 
00589fc2  call dword ptr [0x5ea508] __vbaVarForNext
00589fc8  mov ebx, dword ptr [0x5ea358] 
00589fce  jmp 0x589f27 
00589fd3  lea ecx, [ebp - 0xc8] 
00589fd9  push ecx 
00589fda  lea edx, [ebp - 0x74] 
00589fdd  push edx 
00589fde  mov dword ptr [ebp - 0x6c], 0x4101f8 
00589fe5  mov dword ptr [ebp - 0x74], 0x8008 
00589fec  call ebx 
00589fee  test ax, ax 
00589ff1  je 0x58a448 
00589ff7  mov eax, dword ptr [esi] 
00589ff9  push esi 
00589ffa  call dword ptr [eax + 0x30c] 
0058a000  push eax 
0058a001  lea ecx, [ebp - 0x2c] 
0058a004  push ecx 
0058a005  call dword ptr [0x5ea358] __vbaObjSet
0058a00b  mov ebx, eax 
0058a00d  mov edx, dword ptr [ebx] 
0058a00f  lea eax, [ebp - 0x30] 
0058a012  push eax 
0058a013  push 0 
0058a015  push ebx 
0058a016  call dword ptr [edx + 0x40] 
0058a019  test eax, eax 
0058a01b  jge 0x58a028 
0058a01d  push 0x40 
0058a01f  push 0x40dadc 
0058a024  push ebx 
0058a025  push eax 
0058a026  call edi 
0058a028  mov eax, dword ptr [ebp - 0x30] 
0058a02b  mov ecx, dword ptr [eax] 
0058a02d  push 0 
0058a02f  push eax 
0058a030  mov ebx, eax 
0058a032  call dword ptr [ecx + 0x8c] 
0058a038  test eax, eax 
0058a03a  jge 0x58a04a 
0058a03c  push 0x8c 
0058a041  push 0x40c980 
0058a046  push ebx 
0058a047  push eax 
0058a048  call edi 
0058a04a  lea edx, [ebp - 0x30] 
0058a04d  push edx 
0058a04e  lea eax, [ebp - 0x2c] 
0058a051  push eax 
0058a052  push 2 
0058a054  call dword ptr [0x5ea300] __vbaFreeObjList
0058a05a  mov ecx, dword ptr [esi] 
0058a05c  add esp, 0xc 
0058a05f  push esi 
0058a060  call dword ptr [ecx + 0x30c] 
0058a066  push eax 
0058a067  lea edx, [ebp - 0x3c] 
0058a06a  push edx 
0058a06b  call dword ptr [0x5ea358] __vbaObjSet
0058a071  lea ecx, [ebp - 0x40] 
0058a074  push ecx 
0058a075  mov ebx, eax 
0058a077  mov eax, dword ptr [ebx] 
0058a079  push 2 
0058a07b  push ebx 
0058a07c  call dword ptr [eax + 0x40] 
0058a07f  test eax, eax 
0058a081  jge 0x58a08e 
0058a083  push 0x40 
0058a085  push 0x40dadc 
0058a08a  push ebx 
0058a08b  push eax 
0058a08c  call edi 
0058a08e  mov edx, dword ptr [ebp - 0x40] 
0058a091  mov eax, dword ptr [esi] 
0058a093  push 0x40c928 
0058a098  push 0 
0058a09a  push 4 
0058a09c  push esi 
0058a09d  mov dword ptr [ebp - 0xb4], edx 
0058a0a3  call dword ptr [eax + 0x340] 
0058a0a9  mov ebx, dword ptr [0x5ea358] 
0058a0af  push eax 
0058a0b0  lea ecx, [ebp - 0x2c] 
0058a0b3  push ecx 
0058a0b4  call ebx 
0058a0b6  push eax 
0058a0b7  lea edx, [ebp - 0x54] 
0058a0ba  push edx 
0058a0bb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058a0c1  add esp, 0x10 
0058a0c4  push eax 
0058a0c5  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058a0cb  push eax 
0058a0cc  lea eax, [ebp - 0x30] 
0058a0cf  push eax 
0058a0d0  call ebx 
0058a0d2  mov ebx, eax 
0058a0d4  lea edx, [ebp - 0x34] 
0058a0d7  push edx 
0058a0d8  lea eax, [ebp - 0x64] 
0058a0db  push eax 
0058a0dc  mov dword ptr [ebp - 0x5c], 3 
0058a0e3  mov dword ptr [ebp - 0x64], 2 
0058a0ea  mov ecx, dword ptr [ebx] 
0058a0ec  push ebx 
0058a0ed  call dword ptr [ecx + 0x24] 
0058a0f0  test eax, eax 
0058a0f2  jge 0x58a0ff 
0058a0f4  push 0x24 
0058a0f6  push 0x40c928 
0058a0fb  push ebx 
0058a0fc  push eax 
0058a0fd  call edi 
0058a0ff  mov eax, dword ptr [ebp - 0x34] 
0058a102  mov ecx, dword ptr [eax] 
0058a104  lea edx, [ebp - 0x38] 
0058a107  push edx 
0058a108  push eax 
0058a109  mov ebx, eax 
0058a10b  call dword ptr [ecx + 0x34] 
0058a10e  test eax, eax 
0058a110  jge 0x58a11d 
0058a112  push 0x34 
0058a114  push 0x40c970 
0058a119  push ebx 
0058a11a  push eax 
0058a11b  call edi 
0058a11d  mov eax, dword ptr [ebp - 0x38] 
0058a120  mov ecx, dword ptr [ebp - 0xb4] 
0058a126  push eax 
0058a127  lea edx, [ebp - 0x44] 
0058a12a  mov dword ptr [ebp - 0x38], 0 
0058a131  mov ebx, dword ptr [ecx] 
0058a133  push edx 
0058a134  call dword ptr [0x5ea358] __vbaObjSet
0058a13a  push eax 
0058a13b  mov dword ptr [ebp - 0x184], ebx 
0058a141  mov ebx, dword ptr [ebp - 0xb4] 
0058a147  mov eax, dword ptr [ebp - 0x184] 
0058a14d  push ebx 
0058a14e  call dword ptr [eax + 0x5c] 
0058a151  test eax, eax 
0058a153  jge 0x58a160 
0058a155  push 0x5c 
0058a157  push 0x40c980 
0058a15c  push ebx 
0058a15d  push eax 
0058a15e  call edi 
0058a160  lea ecx, [ebp - 0x40] 
0058a163  push ecx 
0058a164  lea edx, [ebp - 0x44] 
0058a167  push edx 
0058a168  lea eax, [ebp - 0x3c] 
0058a16b  push eax 
0058a16c  lea ecx, [ebp - 0x34] 
0058a16f  push ecx 
0058a170  lea edx, [ebp - 0x30] 
0058a173  push edx 
0058a174  lea eax, [ebp - 0x2c] 
0058a177  push eax 
0058a178  push 6 
0058a17a  call dword ptr [0x5ea300] __vbaFreeObjList
0058a180  add esp, 0x1c 
0058a183  lea ecx, [ebp - 0x64] 
0058a186  push ecx 
0058a187  lea edx, [ebp - 0x54] 
0058a18a  push edx 
0058a18b  push 2 
0058a18d  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058a193  mov eax, dword ptr [esi] 
0058a195  add esp, 0xc 
0058a198  push esi 
0058a199  mov word ptr [esi + 0xd2], 0xffff 
0058a1a2  call dword ptr [eax + 0x2fc] 
0058a1a8  push eax 
0058a1a9  lea ecx, [ebp - 0x2c] 
0058a1ac  push ecx 
0058a1ad  call dword ptr [0x5ea358] __vbaObjSet
0058a1b3  mov ebx, eax 
0058a1b5  mov edx, dword ptr [ebx] 
0058a1b7  push 0 
0058a1b9  push ebx 
0058a1ba  call dword ptr [edx + 0x9c] 
0058a1c0  test eax, eax 
0058a1c2  jge 0x58a1d2 
0058a1c4  push 0x9c 
0058a1c9  push 0x40d8e0 
0058a1ce  push ebx 
0058a1cf  push eax 
0058a1d0  call edi 
0058a1d2  lea ecx, [ebp - 0x2c] 
0058a1d5  call dword ptr [0x5ea514] __vbaFreeObj
0058a1db  mov eax, dword ptr [esi] 
0058a1dd  push esi 
0058a1de  call dword ptr [eax + 0x314] 
0058a1e4  push eax 
0058a1e5  lea ecx, [ebp - 0x2c] 
0058a1e8  push ecx 
0058a1e9  call dword ptr [0x5ea358] __vbaObjSet
0058a1ef  mov ebx, eax 
0058a1f1  mov edx, dword ptr [ebx] 
0058a1f3  push -1 
0058a1f5  push ebx 
0058a1f6  call dword ptr [edx + 0x9c] 
0058a1fc  test eax, eax 
0058a1fe  jge 0x58a20e 
0058a200  push 0x9c 
0058a205  push 0x40d8e0 
0058a20a  push ebx 
0058a20b  push eax 
0058a20c  call edi 
0058a20e  lea ecx, [ebp - 0x2c] 
0058a211  call dword ptr [0x5ea514] __vbaFreeObj
0058a217  mov eax, dword ptr [esi] 
0058a219  push esi 
0058a21a  call dword ptr [eax + 0x31c] 
0058a220  push eax 
0058a221  lea ecx, [ebp - 0x2c] 
0058a224  push ecx 
0058a225  call dword ptr [0x5ea358] __vbaObjSet
0058a22b  mov ebx, eax 
0058a22d  mov edx, dword ptr [ebx] 
0058a22f  lea eax, [ebp - 0x30] 
0058a232  push eax 
0058a233  push 1 
0058a235  push ebx 
0058a236  call dword ptr [edx + 0x40] 
0058a239  test eax, eax 
0058a23b  jge 0x58a248 
0058a23d  push 0x40 
0058a23f  push 0x40dadc 
0058a244  push ebx 
0058a245  push eax 
0058a246  call edi 
0058a248  mov eax, dword ptr [ebp - 0x30] 
0058a24b  mov ecx, dword ptr [eax] 
0058a24d  push 0 
0058a24f  push eax 
0058a250  mov ebx, eax 
0058a252  call dword ptr [ecx + 0x8c] 
0058a258  test eax, eax 
0058a25a  jge 0x58a26a 
0058a25c  push 0x8c 
0058a261  push 0x40c980 
0058a266  push ebx 
0058a267  push eax 
0058a268  call edi 
0058a26a  lea edx, [ebp - 0x30] 
0058a26d  push edx 
0058a26e  lea eax, [ebp - 0x2c] 
0058a271  push eax 
0058a272  push 2 
0058a274  call dword ptr [0x5ea300] __vbaFreeObjList
0058a27a  mov ecx, dword ptr [esi] 
0058a27c  add esp, 0xc 
0058a27f  push esi 
0058a280  call dword ptr [ecx + 0x31c] 
0058a286  push eax 
0058a287  lea edx, [ebp - 0x2c] 
0058a28a  push edx 
0058a28b  call dword ptr [0x5ea358] __vbaObjSet
0058a291  lea ecx, [ebp - 0x30] 
0058a294  push ecx 
0058a295  mov ebx, eax 
0058a297  mov eax, dword ptr [ebx] 
0058a299  push 2 
0058a29b  push ebx 
0058a29c  call dword ptr [eax + 0x40] 
0058a29f  test eax, eax 
0058a2a1  jge 0x58a2ae 
0058a2a3  push 0x40 
0058a2a5  push 0x40dadc 
0058a2aa  push ebx 
0058a2ab  push eax 
0058a2ac  call edi 
0058a2ae  mov eax, dword ptr [ebp - 0x30] 
0058a2b1  mov edx, dword ptr [eax] 
0058a2b3  push 0 
0058a2b5  push eax 
0058a2b6  mov ebx, eax 
0058a2b8  call dword ptr [edx + 0x8c] 
0058a2be  test eax, eax 
0058a2c0  jge 0x58a2d0 
0058a2c2  push 0x8c 
0058a2c7  push 0x40c980 
0058a2cc  push ebx 
0058a2cd  push eax 
0058a2ce  call edi 
0058a2d0  lea eax, [ebp - 0x30] 
0058a2d3  push eax 
0058a2d4  lea ecx, [ebp - 0x2c] 
0058a2d7  push ecx 
0058a2d8  push 2 
0058a2da  call dword ptr [0x5ea300] __vbaFreeObjList
0058a2e0  mov edx, dword ptr [esi] 
0058a2e2  add esp, 0xc 
0058a2e5  push esi 
0058a2e6  call dword ptr [edx + 0x31c] 
0058a2ec  push eax 
0058a2ed  lea eax, [ebp - 0x2c] 
0058a2f0  push eax 
0058a2f1  call dword ptr [0x5ea358] __vbaObjSet
0058a2f7  lea edx, [ebp - 0x30] 
0058a2fa  push edx 
0058a2fb  mov ebx, eax 
0058a2fd  mov ecx, dword ptr [ebx] 
0058a2ff  push 3 
0058a301  push ebx 
0058a302  call dword ptr [ecx + 0x40] 
0058a305  test eax, eax 
0058a307  jge 0x58a314 
0058a309  push 0x40 
0058a30b  push 0x40dadc 
0058a310  push ebx 
0058a311  push eax 
0058a312  call edi 
0058a314  mov eax, dword ptr [ebp - 0x30] 
0058a317  mov ecx, dword ptr [eax] 
0058a319  push 0 
0058a31b  push eax 
0058a31c  mov ebx, eax 
0058a31e  call dword ptr [ecx + 0x8c] 
0058a324  test eax, eax 
0058a326  jge 0x58a336 
0058a328  push 0x8c 
0058a32d  push 0x40c980 
0058a332  push ebx 
0058a333  push eax 
0058a334  call edi 
0058a336  lea edx, [ebp - 0x30] 
0058a339  push edx 
0058a33a  lea eax, [ebp - 0x2c] 
0058a33d  push eax 
0058a33e  mov ebx, 2 
0058a343  push ebx 
0058a344  call dword ptr [0x5ea300] __vbaFreeObjList
0058a34a  add esp, 0xc 
0058a34d  lea ecx, [ebp - 0x74] 
0058a350  push ecx 
0058a351  lea edx, [ebp - 0x84] 
0058a357  push edx 
0058a358  lea eax, [ebp - 0x94] 
0058a35e  push eax 
0058a35f  lea ecx, [ebp - 0x128] 
0058a365  push ecx 
0058a366  lea edx, [ebp - 0x118] 
0058a36c  push edx 
0058a36d  lea eax, [ebp - 0x24] 
0058a370  push eax 
0058a371  mov dword ptr [ebp - 0x6c], 1 
0058a378  mov dword ptr [ebp - 0x74], ebx 
0058a37b  mov dword ptr [ebp - 0x7c], 4 
0058a382  mov dword ptr [ebp - 0x84], ebx 
0058a388  mov dword ptr [ebp - 0x8c], 0 
0058a392  mov dword ptr [ebp - 0x94], ebx 
0058a398  call dword ptr [0x5ea340] __vbaVarForInit
0058a39e  test eax, eax 
0058a3a0  je 0x58a8b9 
0058a3a6  mov ecx, dword ptr [esi] 
0058a3a8  push esi 
0058a3a9  call dword ptr [ecx + 0x318] 
0058a3af  push eax 
0058a3b0  lea edx, [ebp - 0x2c] 
0058a3b3  push edx 
0058a3b4  call dword ptr [0x5ea358] __vbaObjSet
0058a3ba  mov ebx, dword ptr [eax] 
0058a3bc  mov dword ptr [ebp - 0x9c], eax 
0058a3c2  lea eax, [ebp - 0x30] 
0058a3c5  push eax 
0058a3c6  lea ecx, [ebp - 0x24] 
0058a3c9  push ecx 
0058a3ca  call dword ptr [0x5ea450] __vbaI2Var
0058a3d0  mov dword ptr [ebp - 0x188], ebx 
0058a3d6  mov ebx, dword ptr [ebp - 0x9c] 
0058a3dc  mov edx, dword ptr [ebp - 0x188] 
0058a3e2  push eax 
0058a3e3  push ebx 
0058a3e4  call dword ptr [edx + 0x40] 
0058a3e7  test eax, eax 
0058a3e9  jge 0x58a3f6 
0058a3eb  push 0x40 
0058a3ed  push 0x40dadc 
0058a3f2  push ebx 
0058a3f3  push eax 
0058a3f4  call edi 
0058a3f6  mov eax, dword ptr [ebp - 0x30] 
0058a3f9  mov ecx, dword ptr [eax] 
0058a3fb  push 0 
0058a3fd  push eax 
0058a3fe  mov ebx, eax 
0058a400  call dword ptr [ecx + 0x8c] 
0058a406  test eax, eax 
0058a408  jge 0x58a418 
0058a40a  push 0x8c 
0058a40f  push 0x40c980 
0058a414  push ebx 
0058a415  push eax 
0058a416  call edi 
0058a418  lea edx, [ebp - 0x30] 
0058a41b  push edx 
0058a41c  lea eax, [ebp - 0x2c] 
0058a41f  push eax 
0058a420  push 2 
0058a422  call dword ptr [0x5ea300] __vbaFreeObjList
0058a428  add esp, 0xc 
0058a42b  lea ecx, [ebp - 0x128] 
0058a431  push ecx 
0058a432  lea edx, [ebp - 0x118] 
0058a438  push edx 
0058a439  lea eax, [ebp - 0x24] 
0058a43c  push eax 
0058a43d  call dword ptr [0x5ea508] __vbaVarForNext
0058a443  jmp 0x58a39e 
0058a448  lea ecx, [ebp - 0xc8] 
0058a44e  push ecx 
0058a44f  lea edx, [ebp - 0x74] 
0058a452  push edx 
0058a453  mov dword ptr [ebp - 0x6c], 0x410220 
0058a45a  mov dword ptr [ebp - 0x74], 0x8008 
0058a461  call ebx 
0058a463  test ax, ax 
0058a466  je 0x58a8b9 
0058a46c  mov eax, dword ptr [esi] 
0058a46e  push esi 
0058a46f  call dword ptr [eax + 0x30c] 
0058a475  push eax 
0058a476  lea ecx, [ebp - 0x2c] 
0058a479  push ecx 
0058a47a  call dword ptr [0x5ea358] __vbaObjSet
0058a480  mov ebx, eax 
0058a482  mov edx, dword ptr [ebx] 
0058a484  lea eax, [ebp - 0x30] 
0058a487  push eax 
0058a488  push 0 
0058a48a  push ebx 
0058a48b  call dword ptr [edx + 0x40] 
0058a48e  test eax, eax 
0058a490  jge 0x58a49d 
0058a492  push 0x40 
0058a494  push 0x40dadc 
0058a499  push ebx 
0058a49a  push eax 
0058a49b  call edi 
0058a49d  mov eax, dword ptr [ebp - 0x30] 
0058a4a0  mov ecx, dword ptr [eax] 
0058a4a2  push 0 
0058a4a4  push eax 
0058a4a5  mov ebx, eax 
0058a4a7  call dword ptr [ecx + 0x8c] 
0058a4ad  test eax, eax 
0058a4af  jge 0x58a4bf 
0058a4b1  push 0x8c 
0058a4b6  push 0x40c980 
0058a4bb  push ebx 
0058a4bc  push eax 
0058a4bd  call edi 
0058a4bf  lea edx, [ebp - 0x30] 
0058a4c2  push edx 
0058a4c3  lea eax, [ebp - 0x2c] 
0058a4c6  push eax 
0058a4c7  push 2 
0058a4c9  call dword ptr [0x5ea300] __vbaFreeObjList
0058a4cf  mov ecx, dword ptr [esi] 
0058a4d1  add esp, 0xc 
0058a4d4  push esi 
0058a4d5  call dword ptr [ecx + 0x30c] 
0058a4db  push eax 
0058a4dc  lea edx, [ebp - 0x3c] 
0058a4df  push edx 
0058a4e0  call dword ptr [0x5ea358] __vbaObjSet
0058a4e6  lea ecx, [ebp - 0x40] 
0058a4e9  push ecx 
0058a4ea  mov ebx, eax 
0058a4ec  mov eax, dword ptr [ebx] 
0058a4ee  push 2 
0058a4f0  push ebx 
0058a4f1  call dword ptr [eax + 0x40] 
0058a4f4  test eax, eax 
0058a4f6  jge 0x58a503 
0058a4f8  push 0x40 
0058a4fa  push 0x40dadc 
0058a4ff  push ebx 
0058a500  push eax 
0058a501  call edi 
0058a503  mov edx, dword ptr [ebp - 0x40] 
0058a506  mov eax, dword ptr [esi] 
0058a508  push 0x40c928 
0058a50d  push 0 
0058a50f  push 4 
0058a511  push esi 
0058a512  mov dword ptr [ebp - 0xb4], edx 
0058a518  call dword ptr [eax + 0x340] 
0058a51e  mov ebx, dword ptr [0x5ea358] 
0058a524  push eax 
0058a525  lea ecx, [ebp - 0x2c] 
0058a528  push ecx 
0058a529  call ebx 
0058a52b  push eax 
0058a52c  lea edx, [ebp - 0x54] 
0058a52f  push edx 
0058a530  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058a536  add esp, 0x10 
0058a539  push eax 
0058a53a  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058a540  push eax 
0058a541  lea eax, [ebp - 0x30] 
0058a544  push eax 
0058a545  call ebx 
0058a547  mov ebx, eax 
0058a549  lea edx, [ebp - 0x34] 
0058a54c  push edx 
0058a54d  lea eax, [ebp - 0x64] 
0058a550  push eax 
0058a551  mov dword ptr [ebp - 0x5c], 3 
0058a558  mov dword ptr [ebp - 0x64], 2 
0058a55f  mov ecx, dword ptr [ebx] 
0058a561  push ebx 
0058a562  call dword ptr [ecx + 0x24] 
0058a565  test eax, eax 
0058a567  jge 0x58a574 
0058a569  push 0x24 
0058a56b  push 0x40c928 
0058a570  push ebx 
0058a571  push eax 
0058a572  call edi 
0058a574  mov eax, dword ptr [ebp - 0x34] 
0058a577  mov ecx, dword ptr [eax] 
0058a579  lea edx, [ebp - 0x38] 
0058a57c  push edx 
0058a57d  push eax 
0058a57e  mov ebx, eax 
0058a580  call dword ptr [ecx + 0x34] 
0058a583  test eax, eax 
0058a585  jge 0x58a592 
0058a587  push 0x34 
0058a589  push 0x40c970 
0058a58e  push ebx 
0058a58f  push eax 
0058a590  call edi 
0058a592  mov eax, dword ptr [ebp - 0x38] 
0058a595  mov ecx, dword ptr [ebp - 0xb4] 
0058a59b  push eax 
0058a59c  lea edx, [ebp - 0x44] 
0058a59f  mov dword ptr [ebp - 0x38], 0 
0058a5a6  mov ebx, dword ptr [ecx] 
0058a5a8  push edx 
0058a5a9  call dword ptr [0x5ea358] __vbaObjSet
0058a5af  push eax 
0058a5b0  mov dword ptr [ebp - 0x18c], ebx 
0058a5b6  mov ebx, dword ptr [ebp - 0xb4] 
0058a5bc  mov eax, dword ptr [ebp - 0x18c] 
0058a5c2  push ebx 
0058a5c3  call dword ptr [eax + 0x5c] 
0058a5c6  test eax, eax 
0058a5c8  jge 0x58a5d5 
0058a5ca  push 0x5c 
0058a5cc  push 0x40c980 
0058a5d1  push ebx 
0058a5d2  push eax 
0058a5d3  call edi 
0058a5d5  lea ecx, [ebp - 0x40] 
0058a5d8  push ecx 
0058a5d9  lea edx, [ebp - 0x44] 
0058a5dc  push edx 
0058a5dd  lea eax, [ebp - 0x3c] 
0058a5e0  push eax 
0058a5e1  lea ecx, [ebp - 0x34] 
0058a5e4  push ecx 
0058a5e5  lea edx, [ebp - 0x30] 
0058a5e8  push edx 
0058a5e9  lea eax, [ebp - 0x2c] 
0058a5ec  push eax 
0058a5ed  push 6 
0058a5ef  call dword ptr [0x5ea300] __vbaFreeObjList
0058a5f5  add esp, 0x1c 
0058a5f8  lea ecx, [ebp - 0x64] 
0058a5fb  push ecx 
0058a5fc  lea edx, [ebp - 0x54] 
0058a5ff  push edx 
0058a600  push 2 
0058a602  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058a608  mov eax, dword ptr [esi] 
0058a60a  add esp, 0xc 
0058a60d  push esi 
0058a60e  mov word ptr [esi + 0xd2], 0xffff 
0058a617  call dword ptr [eax + 0x2fc] 
0058a61d  push eax 
0058a61e  lea ecx, [ebp - 0x2c] 
0058a621  push ecx 
0058a622  call dword ptr [0x5ea358] __vbaObjSet
0058a628  mov ebx, eax 
0058a62a  mov edx, dword ptr [ebx] 
0058a62c  push 0 
0058a62e  push ebx 
0058a62f  call dword ptr [edx + 0x9c] 
0058a635  test eax, eax 
0058a637  jge 0x58a647 
0058a639  push 0x9c 
0058a63e  push 0x40d8e0 
0058a643  push ebx 
0058a644  push eax 
0058a645  call edi 
0058a647  lea ecx, [ebp - 0x2c] 
0058a64a  call dword ptr [0x5ea514] __vbaFreeObj
0058a650  mov eax, dword ptr [esi] 
0058a652  push esi 
0058a653  call dword ptr [eax + 0x314] 
0058a659  push eax 
0058a65a  lea ecx, [ebp - 0x2c] 
0058a65d  push ecx 
0058a65e  call dword ptr [0x5ea358] __vbaObjSet
0058a664  mov ebx, eax 
0058a666  mov edx, dword ptr [ebx] 
0058a668  push -1 
0058a66a  push ebx 
0058a66b  call dword ptr [edx + 0x9c] 
0058a671  test eax, eax 
0058a673  jge 0x58a683 
0058a675  push 0x9c 
0058a67a  push 0x40d8e0 
0058a67f  push ebx 
0058a680  push eax 
0058a681  call edi 
0058a683  lea ecx, [ebp - 0x2c] 
0058a686  call dword ptr [0x5ea514] __vbaFreeObj
0058a68c  mov eax, dword ptr [esi] 
0058a68e  push esi 
0058a68f  call dword ptr [eax + 0x31c] 
0058a695  push eax 
0058a696  lea ecx, [ebp - 0x2c] 
0058a699  push ecx 
0058a69a  call dword ptr [0x5ea358] __vbaObjSet
0058a6a0  mov ebx, eax 
0058a6a2  mov edx, dword ptr [ebx] 
0058a6a4  lea eax, [ebp - 0x30] 
0058a6a7  push eax 
0058a6a8  push 1 
0058a6aa  push ebx 
0058a6ab  call dword ptr [edx + 0x40] 
0058a6ae  test eax, eax 
0058a6b0  jge 0x58a6bd 
0058a6b2  push 0x40 
0058a6b4  push 0x40dadc 
0058a6b9  push ebx 
0058a6ba  push eax 
0058a6bb  call edi 
0058a6bd  mov eax, dword ptr [ebp - 0x30] 
0058a6c0  mov ecx, dword ptr [eax] 
0058a6c2  push 0 
0058a6c4  push eax 
0058a6c5  mov ebx, eax 
0058a6c7  call dword ptr [ecx + 0x8c] 
0058a6cd  test eax, eax 
0058a6cf  jge 0x58a6df 
0058a6d1  push 0x8c 
0058a6d6  push 0x40c980 
0058a6db  push ebx 
0058a6dc  push eax 
0058a6dd  call edi 
0058a6df  lea edx, [ebp - 0x30] 
0058a6e2  push edx 
0058a6e3  lea eax, [ebp - 0x2c] 
0058a6e6  push eax 
0058a6e7  push 2 
0058a6e9  call dword ptr [0x5ea300] __vbaFreeObjList
0058a6ef  mov ecx, dword ptr [esi] 
0058a6f1  add esp, 0xc 
0058a6f4  push esi 
0058a6f5  call dword ptr [ecx + 0x31c] 
0058a6fb  push eax 
0058a6fc  lea edx, [ebp - 0x2c] 
0058a6ff  push edx 
0058a700  call dword ptr [0x5ea358] __vbaObjSet
0058a706  lea ecx, [ebp - 0x30] 
0058a709  push ecx 
0058a70a  mov ebx, eax 
0058a70c  mov eax, dword ptr [ebx] 
0058a70e  push 2 
0058a710  push ebx 
0058a711  call dword ptr [eax + 0x40] 
0058a714  test eax, eax 
0058a716  jge 0x58a723 
0058a718  push 0x40 
0058a71a  push 0x40dadc 
0058a71f  push ebx 
0058a720  push eax 
0058a721  call edi 
0058a723  mov eax, dword ptr [ebp - 0x30] 
0058a726  mov edx, dword ptr [eax] 
0058a728  push -1 
0058a72a  push eax 
0058a72b  mov ebx, eax 
0058a72d  call dword ptr [edx + 0x8c] 
0058a733  test eax, eax 
0058a735  jge 0x58a745 
0058a737  push 0x8c 
0058a73c  push 0x40c980 
0058a741  push ebx 
0058a742  push eax 
0058a743  call edi 
0058a745  lea eax, [ebp - 0x30] 
0058a748  push eax 
0058a749  lea ecx, [ebp - 0x2c] 
0058a74c  push ecx 
0058a74d  push 2 
0058a74f  call dword ptr [0x5ea300] __vbaFreeObjList
0058a755  mov edx, dword ptr [esi] 
0058a757  add esp, 0xc 
0058a75a  push esi 
0058a75b  call dword ptr [edx + 0x31c] 
0058a761  push eax 
0058a762  lea eax, [ebp - 0x2c] 
0058a765  push eax 
0058a766  call dword ptr [0x5ea358] __vbaObjSet
0058a76c  lea edx, [ebp - 0x30] 
0058a76f  push edx 
0058a770  mov ebx, eax 
0058a772  mov ecx, dword ptr [ebx] 
0058a774  push 3 
0058a776  push ebx 
0058a777  call dword ptr [ecx + 0x40] 
0058a77a  test eax, eax 
0058a77c  jge 0x58a789 
0058a77e  push 0x40 
0058a780  push 0x40dadc 
0058a785  push ebx 
0058a786  push eax 
0058a787  call edi 
0058a789  mov eax, dword ptr [ebp - 0x30] 
0058a78c  mov ecx, dword ptr [eax] 
0058a78e  push -1 
0058a790  push eax 
0058a791  mov ebx, eax 
0058a793  call dword ptr [ecx + 0x8c] 
0058a799  test eax, eax 
0058a79b  jge 0x58a7ab 
0058a79d  push 0x8c 
0058a7a2  push 0x40c980 
0058a7a7  push ebx 
0058a7a8  push eax 
0058a7a9  call edi 
0058a7ab  lea edx, [ebp - 0x30] 
0058a7ae  push edx 
0058a7af  lea eax, [ebp - 0x2c] 
0058a7b2  push eax 
0058a7b3  mov ebx, 2 
0058a7b8  push ebx 
0058a7b9  call dword ptr [0x5ea300] __vbaFreeObjList
0058a7bf  add esp, 0xc 
0058a7c2  lea ecx, [ebp - 0x74] 
0058a7c5  push ecx 
0058a7c6  lea edx, [ebp - 0x84] 
0058a7cc  push edx 
0058a7cd  lea eax, [ebp - 0x94] 
0058a7d3  push eax 
0058a7d4  lea ecx, [ebp - 0x148] 
0058a7da  push ecx 
0058a7db  lea edx, [ebp - 0x138] 
0058a7e1  push edx 
0058a7e2  lea eax, [ebp - 0x24] 
0058a7e5  push eax 
0058a7e6  mov dword ptr [ebp - 0x6c], 1 
0058a7ed  mov dword ptr [ebp - 0x74], ebx 
0058a7f0  mov dword ptr [ebp - 0x7c], ebx 
0058a7f3  mov dword ptr [ebp - 0x84], ebx 
0058a7f9  mov dword ptr [ebp - 0x8c], 0 
0058a803  mov dword ptr [ebp - 0x94], ebx 
0058a809  call dword ptr [0x5ea340] __vbaVarForInit
0058a80f  test eax, eax 
0058a811  je 0x58a8b9 
0058a817  mov ecx, dword ptr [esi] 
0058a819  push esi 
0058a81a  call dword ptr [ecx + 0x318] 
0058a820  push eax 
0058a821  lea edx, [ebp - 0x2c] 
0058a824  push edx 
0058a825  call dword ptr [0x5ea358] __vbaObjSet
0058a82b  mov ebx, dword ptr [eax] 
0058a82d  mov dword ptr [ebp - 0x9c], eax 
0058a833  lea eax, [ebp - 0x30] 
0058a836  push eax 
0058a837  lea ecx, [ebp - 0x24] 
0058a83a  push ecx 
0058a83b  call dword ptr [0x5ea450] __vbaI2Var
0058a841  mov dword ptr [ebp - 0x190], ebx 
0058a847  mov ebx, dword ptr [ebp - 0x9c] 
0058a84d  mov edx, dword ptr [ebp - 0x190] 
0058a853  push eax 
0058a854  push ebx 
0058a855  call dword ptr [edx + 0x40] 
0058a858  test eax, eax 
0058a85a  jge 0x58a867 
0058a85c  push 0x40 
0058a85e  push 0x40dadc 
0058a863  push ebx 
0058a864  push eax 
0058a865  call edi 
0058a867  mov eax, dword ptr [ebp - 0x30] 
0058a86a  mov ecx, dword ptr [eax] 
0058a86c  push 0 
0058a86e  push eax 
0058a86f  mov ebx, eax 
0058a871  call dword ptr [ecx + 0x8c] 
0058a877  test eax, eax 
0058a879  jge 0x58a889 
0058a87b  push 0x8c 
0058a880  push 0x40c980 
0058a885  push ebx 
0058a886  push eax 
0058a887  call edi 
0058a889  lea edx, [ebp - 0x30] 
0058a88c  push edx 
0058a88d  lea eax, [ebp - 0x2c] 
0058a890  push eax 
0058a891  push 2 
0058a893  call dword ptr [0x5ea300] __vbaFreeObjList
0058a899  add esp, 0xc 
0058a89c  lea ecx, [ebp - 0x148] 
0058a8a2  push ecx 
0058a8a3  lea edx, [ebp - 0x138] 
0058a8a9  push edx 
0058a8aa  lea eax, [ebp - 0x24] 
0058a8ad  push eax 
0058a8ae  call dword ptr [0x5ea508] __vbaVarForNext
0058a8b4  jmp 0x58a80f 
0058a8b9  mov edx, dword ptr [esi] 
0058a8bb  sub esp, 0x10 
0058a8be  mov ecx, 0xa 
0058a8c3  mov dword ptr [ebp - 0x74], ecx 
0058a8c6  mov dword ptr [ebp - 0x84], ecx 
0058a8cc  mov ebx, esp 
0058a8ce  mov dword ptr [ebx], ecx 
0058a8d0  mov ecx, dword ptr [ebp - 0x80] 
0058a8d3  mov dword ptr [ebx + 4], ecx 
0058a8d6  mov eax, 0x80020004 
0058a8db  mov dword ptr [ebx + 8], eax 
0058a8de  mov dword ptr [ebp - 0x7c], eax 
0058a8e1  mov dword ptr [ebp - 0x6c], eax 
0058a8e4  mov eax, dword ptr [ebp - 0x78] 
0058a8e7  mov dword ptr [ebx + 0xc], eax 
0058a8ea  mov eax, dword ptr [ebp - 0x74] 
0058a8ed  sub esp, 0x10 
0058a8f0  mov ecx, esp 
0058a8f2  mov dword ptr [ecx], eax 
0058a8f4  mov eax, dword ptr [ebp - 0x70] 
0058a8f7  mov dword ptr [ecx + 4], eax 
0058a8fa  mov eax, dword ptr [ebp - 0x6c] 
0058a8fd  mov dword ptr [ecx + 8], eax 
0058a900  mov eax, dword ptr [ebp - 0x68] 
0058a903  push esi 
0058a904  mov dword ptr [ecx + 0xc], eax 
0058a907  call dword ptr [edx + 0x2b0] 
0058a90d  test eax, eax 
0058a90f  jge 0x58a923 
0058a911  push 0x2b0 
0058a916  push 0x40f668 
0058a91b  push esi 
0058a91c  push eax 
0058a91d  call edi 
0058a91f  xor ebx, ebx 
0058a921  jmp 0x58a92d 
0058a923  xor ebx, ebx 
0058a925  jmp 0x58a92d 
0058a927  mov edi, dword ptr [0x5ea324] 
0058a92d  mov ecx, dword ptr [esi] 
0058a92f  push esi 
0058a930  call dword ptr [ecx + 0x700] 
0058a936  cmp eax, ebx 
0058a938  jge 0x58a948 
0058a93a  push 0x700 
0058a93f  push 0x40f698 
0058a944  push esi 
0058a945  push eax 
0058a946  call edi 
0058a948  mov edx, dword ptr [esi] 
0058a94a  push esi 
0058a94b  call dword ptr [edx + 0x704] 
0058a951  cmp eax, ebx 
0058a953  jge 0x58a963 
0058a955  push 0x704 
0058a95a  push 0x40f698 
0058a95f  push esi 
0058a960  push eax 
0058a961  call edi 
0058a963  mov eax, dword ptr [esi] 
0058a965  push esi 
0058a966  call dword ptr [eax + 0x6fc] 
0058a96c  cmp eax, ebx 
0058a96e  jge 0x58a97e 
0058a970  push 0x6fc 
0058a975  push 0x40f698 
0058a97a  push esi 
0058a97b  push eax 
0058a97c  call edi 
0058a97e  cmp dword ptr [0x5e07fc], ebx 
0058a984  jne 0x58a996 
0058a986  push 0x5e07fc 
0058a98b  push 0x4074c4 
0058a990  call dword ptr [0x5ea460] __vbaNew2
0058a996  mov ebx, dword ptr [0x5e07fc] 
0058a99c  sub esp, 0x10 
0058a99f  mov eax, 0xa 
0058a9a4  mov dword ptr [ebp - 0x84], eax 
0058a9aa  mov dword ptr [ebp - 0x74], eax 
0058a9ad  mov edx, esp 
0058a9af  mov dword ptr [edx], eax 
0058a9b1  mov eax, dword ptr [ebp - 0x80] 
0058a9b4  mov dword ptr [edx + 4], eax 
0058a9b7  mov ecx, 0x80020004 
0058a9bc  mov dword ptr [ebp - 0x7c], ecx 
0058a9bf  mov eax, dword ptr [ebp - 0x7c] 
0058a9c2  mov dword ptr [edx + 8], eax 
0058a9c5  mov eax, dword ptr [ebp - 0x78] 
0058a9c8  mov dword ptr [edx + 0xc], eax 
0058a9cb  mov eax, dword ptr [ebp - 0x74] 
0058a9ce  sub esp, 0x10 
0058a9d1  mov edx, esp 
0058a9d3  mov dword ptr [edx], eax 
0058a9d5  mov eax, dword ptr [ebp - 0x70] 
0058a9d8  mov dword ptr [edx + 4], eax 
0058a9db  mov dword ptr [ebp - 0x6c], ecx 
0058a9de  mov eax, dword ptr [ebp - 0x6c] 
0058a9e1  mov ecx, dword ptr [ebx] 
0058a9e3  mov dword ptr [edx + 8], eax 
0058a9e6  mov eax, dword ptr [ebp - 0x68] 
0058a9e9  push ebx 
0058a9ea  mov dword ptr [edx + 0xc], eax 
0058a9ed  call dword ptr [ecx + 0x2b0] 
0058a9f3  test eax, eax 
0058a9f5  jge 0x58aa05 
0058a9f7  push 0x2b0 
0058a9fc  push 0x40f668 
0058aa01  push ebx 
0058aa02  push eax 
0058aa03  call edi 
0058aa05  mov eax, dword ptr [0x5e05b0] 
0058aa0a  test eax, eax 
0058aa0c  jne 0x58aa1e 
0058aa0e  push 0x5e05b0 
0058aa13  push 0x40802c 
0058aa18  call dword ptr [0x5ea460] __vbaNew2
0058aa1e  mov ebx, dword ptr [0x5e05b0] 
0058aa24  mov ecx, dword ptr [ebx] 
0058aa26  push 0 
0058aa28  push ebx 
0058aa29  call dword ptr [ecx + 0x1bc] 
0058aa2f  test eax, eax 
0058aa31  jge 0x58aa41 
0058aa33  push 0x1bc 
0058aa38  push 0x40d1d0 
0058aa3d  push ebx 
0058aa3e  push eax 
0058aa3f  call edi 
0058aa41  mov edx, 0x40d580 
0058aa46  lea ecx, [ebp - 0x28] 
0058aa49  call dword ptr [0x5ea474] __vbaStrCopy
0058aa4f  lea edx, [ebp - 0x28] 
0058aa52  push edx 
0058aa53  call 0x5b50f0 
0058aa58  lea ecx, [ebp - 0x28] 
0058aa5b  call dword ptr [0x5ea510] __vbaFreeStr
0058aa61  mov word ptr [esi + 0xd0], 0 
0058aa6a  push 0x58ab09 
0058aa6f  jmp 0x58aab5 
0058aa71  lea ecx, [ebp - 0x28] 
0058aa74  call dword ptr [0x5ea510] __vbaFreeStr
0058aa7a  lea eax, [ebp - 0x44] 
0058aa7d  push eax 
0058aa7e  lea ecx, [ebp - 0x40] 
0058aa81  push ecx 
0058aa82  lea edx, [ebp - 0x3c] 
0058aa85  push edx 
0058aa86  lea eax, [ebp - 0x38] 
0058aa89  push eax 
0058aa8a  lea ecx, [ebp - 0x34] 
0058aa8d  push ecx 
0058aa8e  lea edx, [ebp - 0x30] 
0058aa91  push edx 
0058aa92  lea eax, [ebp - 0x2c] 
0058aa95  push eax 
0058aa96  push 7 
0058aa98  call dword ptr [0x5ea300] __vbaFreeObjList
0058aa9e  add esp, 0x20 
0058aaa1  lea ecx, [ebp - 0x64] 
0058aaa4  push ecx 
0058aaa5  lea edx, [ebp - 0x54] 
0058aaa8  push edx 
0058aaa9  push 2 
0058aaab  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058aab1  add esp, 0xc 
0058aab4  ret  
0058aab5  lea eax, [ebp - 0x148] 
0058aabb  push eax 
0058aabc  lea ecx, [ebp - 0x138] 
0058aac2  push ecx 
0058aac3  lea edx, [ebp - 0x128] 
0058aac9  push edx 
0058aaca  lea eax, [ebp - 0x118] 
0058aad0  push eax 
0058aad1  lea ecx, [ebp - 0x108] 
0058aad7  push ecx 
0058aad8  lea edx, [ebp - 0xf8] 
0058aade  push edx 
0058aadf  lea eax, [ebp - 0xe8] 
0058aae5  push eax 
0058aae6  lea ecx, [ebp - 0xd8] 
0058aaec  push ecx 
0058aaed  lea edx, [ebp - 0xc8] 
0058aaf3  push edx 
0058aaf4  push 9 
0058aaf6  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058aafc  add esp, 0x28 
0058aaff  lea ecx, [ebp - 0x24] 
0058ab02  jmp dword ptr [0x5ea2d8] __vbaFreeVar
0058ab08  ret  
0058ab09  mov eax, dword ptr [ebp + 8] 
0058ab0c  mov ecx, dword ptr [eax] 
0058ab0e  push eax 
0058ab0f  call dword ptr [ecx + 8] 
0058ab12  mov ecx, dword ptr [ebp - 0x14] 
0058ab15  mov eax, dword ptr [ebp - 4] 
0058ab18  pop edi 
0058ab19  pop esi 
0058ab1a  mov dword ptr fs:[0], ecx 
0058ab21  pop ebx 
0058ab22  mov esp, ebp 
0058ab24  pop ebp 
0058ab25  ret 8 
0058ab28  nop  
0058ab29  nop  
0058ab2a  nop  
0058ab2b  nop  
0058ab2c  nop  
0058ab2d  nop  
0058ab2e  nop  
0058ab2f  nop  
