005adea0  push ebp 
005adea1  mov ebp, esp 
005adea3  sub esp, 8 
005adea6  push 0x402376 
005adeab  mov eax, dword ptr fs:[0] 
005adeb1  push eax 
005adeb2  mov dword ptr fs:[0], esp 
005adeb9  sub esp, 0xc0 
005adebf  push ebx 
005adec0  push esi 
005adec1  push edi 
005adec2  mov dword ptr [ebp - 8], esp 
005adec5  xor ebx, ebx 
005adec7  push 0x411bd0 
005adecc  push 0x411bb8 
005aded1  push 0x410d70 
005aded6  push 0x410d54 
005adedb  mov dword ptr [ebp - 4], 0x401df0 
005adee2  mov dword ptr [ebp - 0x28], ebx 
005adee5  mov dword ptr [ebp - 0x38], ebx 
005adee8  mov dword ptr [ebp - 0x3c], ebx 
005adeeb  mov dword ptr [ebp - 0x40], ebx 
005adeee  mov dword ptr [ebp - 0x44], ebx 
005adef1  mov dword ptr [ebp - 0x54], ebx 
005adef4  mov dword ptr [ebp - 0x64], ebx 
005adef7  mov dword ptr [ebp - 0x74], ebx 
005adefa  mov dword ptr [ebp - 0x84], ebx 
005adf00  mov dword ptr [ebp - 0x88], ebx 
005adf06  mov dword ptr [ebp - 0x8c], ebx 
005adf0c  call dword ptr [0x5ea2b0] rtcSaveSetting
005adf12  mov esi, dword ptr [0x5ea4b8] 
005adf18  push 0x411be4 
005adf1d  lea eax, [ebp - 0x3c] 
005adf20  push eax 
005adf21  mov word ptr [0x5e0088], 0xffff 
005adf2a  call esi 
005adf2c  push eax 
005adf2d  push ebx 
005adf2e  push 1 
005adf30  call 0x40c5c4 
005adf35  mov dword ptr [ebp - 0x88], eax 
005adf3b  call dword ptr [0x5ea320] __vbaSetSystemError
005adf41  mov ecx, dword ptr [ebp - 0x88] 
005adf47  mov edi, dword ptr [0x5ea510] 
005adf4d  mov dword ptr [0x5e054c], ecx 
005adf53  lea ecx, [ebp - 0x3c] 
005adf56  call edi 
005adf58  mov eax, dword ptr [0x5e054c] 
005adf5d  cmp eax, ebx 
005adf5f  jne 0x5adf93 
005adf61  push 0x411be4 
005adf66  lea edx, [ebp - 0x3c] 
005adf69  push edx 
005adf6a  call esi 
005adf6c  push eax 
005adf6d  push ebx 
005adf6e  push ebx 
005adf6f  push ebx 
005adf70  call 0x40c588 
005adf75  mov dword ptr [ebp - 0x88], eax 
005adf7b  call dword ptr [0x5ea320] __vbaSetSystemError
005adf81  mov eax, dword ptr [ebp - 0x88] 
005adf87  lea ecx, [ebp - 0x3c] 
005adf8a  mov dword ptr [0x5e054c], eax 
005adf8f  call edi 
005adf91  jmp 0x5adf9f 
005adf93  push eax 
005adf94  call 0x40c600 
005adf99  call dword ptr [0x5ea320] __vbaSetSystemError
005adf9f  cmp dword ptr [0x5e136c], ebx 
005adfa5  jne 0x5adfb7 
005adfa7  push 0x5e136c 
005adfac  push 0x40c8e8 
005adfb1  call dword ptr [0x5ea460] __vbaNew2
005adfb7  mov esi, dword ptr [0x5e136c] 
005adfbd  mov ecx, dword ptr [esi] 
005adfbf  lea edx, [ebp - 0x44] 
005adfc2  push edx 
005adfc3  push esi 
005adfc4  call dword ptr [ecx + 0x18] 
005adfc7  cmp eax, ebx 
005adfc9  jge 0x5adfde 
005adfcb  mov ebx, dword ptr [0x5ea324] 
005adfd1  push 0x18 
005adfd3  push 0x40c8d8 
005adfd8  push esi 
005adfd9  push eax 
005adfda  call ebx 
005adfdc  jmp 0x5adfe4 
005adfde  mov ebx, dword ptr [0x5ea324] 
005adfe4  mov eax, dword ptr [ebp - 0x44] 
005adfe7  mov ecx, dword ptr [eax] 
005adfe9  lea edx, [ebp - 0x8c] 
005adfef  push edx 
005adff0  push eax 
005adff1  mov esi, eax 
005adff3  call dword ptr [ecx + 0x80] 
005adff9  test eax, eax 
005adffb  jge 0x5ae00b 
005adffd  push 0x80 
005ae002  push 0x40d900 
005ae007  push esi 
005ae008  push eax 
005ae009  call ebx 
005ae00b  mov eax, dword ptr [0x5e136c] 
005ae010  test eax, eax 
005ae012  jne 0x5ae024 
005ae014  push 0x5e136c 
005ae019  push 0x40c8e8 
005ae01e  call dword ptr [0x5ea460] __vbaNew2
005ae024  mov esi, dword ptr [0x5e136c] 
005ae02a  mov eax, dword ptr [esi] 
005ae02c  lea ecx, [ebp - 0x40] 
005ae02f  push ecx 
005ae030  push esi 
005ae031  call dword ptr [eax + 0x18] 
005ae034  test eax, eax 
005ae036  jge 0x5ae043 
005ae038  push 0x18 
005ae03a  push 0x40c8d8 
005ae03f  push esi 
005ae040  push eax 
005ae041  call ebx 
005ae043  mov eax, dword ptr [ebp - 0x40] 
005ae046  mov edx, dword ptr [eax] 
005ae048  lea ecx, [ebp - 0x88] 
005ae04e  push ecx 
005ae04f  push eax 
005ae050  mov esi, eax 
005ae052  call dword ptr [edx + 0x98] 
005ae058  test eax, eax 
005ae05a  jge 0x5ae06a 
005ae05c  push 0x98 
005ae061  push 0x40d900 
005ae066  push esi 
005ae067  push eax 
005ae068  call ebx 
005ae06a  fld dword ptr [ebp - 0x88] 
005ae070  cmp dword ptr [0x5e0000], 0 
005ae077  jne 0x5ae081 
005ae079  fdiv dword ptr [ebp - 0x8c] 
005ae07f  jmp 0x5ae08c 
005ae081  push dword ptr [ebp - 0x8c] 
005ae087  call 0x402388 
005ae08c  fnstsw ax 
005ae08e  test al, 0xd 
005ae090  jne 0x5ae735 
005ae096  call dword ptr [0x5ea4c0] __vbaFpI2
005ae09c  lea edx, [ebp - 0x44] 
005ae09f  push edx 
005ae0a0  mov edi, eax 
005ae0a2  lea eax, [ebp - 0x40] 
005ae0a5  push eax 
005ae0a6  push 2 
005ae0a8  call dword ptr [0x5ea300] __vbaFreeObjList
005ae0ae  mov eax, dword ptr [0x5e136c] 
005ae0b3  add esp, 0xc 
005ae0b6  test eax, eax 
005ae0b8  jne 0x5ae0ca 
005ae0ba  push 0x5e136c 
005ae0bf  push 0x40c8e8 
005ae0c4  call dword ptr [0x5ea460] __vbaNew2
005ae0ca  mov esi, dword ptr [0x5e136c] 
005ae0d0  mov ecx, dword ptr [esi] 
005ae0d2  lea edx, [ebp - 0x44] 
005ae0d5  push edx 
005ae0d6  push esi 
005ae0d7  call dword ptr [ecx + 0x18] 
005ae0da  test eax, eax 
005ae0dc  jge 0x5ae0e9 
005ae0de  push 0x18 
005ae0e0  push 0x40c8d8 
005ae0e5  push esi 
005ae0e6  push eax 
005ae0e7  call ebx 
005ae0e9  mov eax, dword ptr [ebp - 0x44] 
005ae0ec  mov ecx, dword ptr [eax] 
005ae0ee  lea edx, [ebp - 0x8c] 
005ae0f4  push edx 
005ae0f5  push eax 
005ae0f6  mov esi, eax 
005ae0f8  call dword ptr [ecx + 0x88] 
005ae0fe  test eax, eax 
005ae100  jge 0x5ae110 
005ae102  push 0x88 
005ae107  push 0x40d900 
005ae10c  push esi 
005ae10d  push eax 
005ae10e  call ebx 
005ae110  mov eax, dword ptr [0x5e136c] 
005ae115  test eax, eax 
005ae117  jne 0x5ae129 
005ae119  push 0x5e136c 
005ae11e  push 0x40c8e8 
005ae123  call dword ptr [0x5ea460] __vbaNew2
005ae129  mov esi, dword ptr [0x5e136c] 
005ae12f  mov eax, dword ptr [esi] 
005ae131  lea ecx, [ebp - 0x40] 
005ae134  push ecx 
005ae135  push esi 
005ae136  call dword ptr [eax + 0x18] 
005ae139  test eax, eax 
005ae13b  jge 0x5ae148 
005ae13d  push 0x18 
005ae13f  push 0x40c8d8 
005ae144  push esi 
005ae145  push eax 
005ae146  call ebx 
005ae148  mov eax, dword ptr [ebp - 0x40] 
005ae14b  mov edx, dword ptr [eax] 
005ae14d  lea ecx, [ebp - 0x88] 
005ae153  push ecx 
005ae154  push eax 
005ae155  mov esi, eax 
005ae157  call dword ptr [edx + 0x50] 
005ae15a  test eax, eax 
005ae15c  jge 0x5ae169 
005ae15e  push 0x50 
005ae160  push 0x40d900 
005ae165  push esi 
005ae166  push eax 
005ae167  call ebx 
005ae169  fld dword ptr [ebp - 0x88] 
005ae16f  cmp dword ptr [0x5e0000], 0 
005ae176  jne 0x5ae180 
005ae178  fdiv dword ptr [ebp - 0x8c] 
005ae17e  jmp 0x5ae18b 
005ae180  push dword ptr [ebp - 0x8c] 
005ae186  call 0x402388 
005ae18b  fnstsw ax 
005ae18d  test al, 0xd 
005ae18f  jne 0x5ae735 
005ae195  call dword ptr [0x5ea4c0] __vbaFpI2
005ae19b  lea edx, [ebp - 0x44] 
005ae19e  push edx 
005ae19f  mov esi, eax 
005ae1a1  lea eax, [ebp - 0x40] 
005ae1a4  push eax 
005ae1a5  push 2 
005ae1a7  call dword ptr [0x5ea300] __vbaFreeObjList
005ae1ad  add esp, 0xc 
005ae1b0  cmp di, 0x400 
005ae1b5  jl 0x5ae26b 
005ae1bb  cmp si, 0x300 
005ae1c0  jl 0x5ae260 
005ae1c6  sub di, 0x400 
005ae1cb  jo 0x5ae73a 
005ae1d1  movsx ecx, di 
005ae1d4  mov dword ptr [ebp - 0xb4], ecx 
005ae1da  mov edi, dword ptr [0x5ea2cc] 
005ae1e0  lea edx, [ebp - 0x74] 
005ae1e3  fild dword ptr [ebp - 0xb4] 
005ae1e9  mov ecx, 0x5e01a0 
005ae1ee  mov word ptr [0x5e0088], 0x400 
005ae1f7  mov dword ptr [ebp - 0x74], 4 
005ae1fe  fstp dword ptr [ebp - 0xb8] 
005ae204  fld dword ptr [ebp - 0xb8] 
005ae20a  cmp dword ptr [0x5e0000], 0 
005ae211  jne 0x5ae21b 
005ae213  fdiv dword ptr [0x401dd8] 
005ae219  jmp 0x5ae226 
005ae21b  push dword ptr [0x401dd8] 
005ae221  call 0x402388 
005ae226  fstp dword ptr [ebp - 0x6c] 
005ae229  fnstsw ax 
005ae22b  test al, 0xd 
005ae22d  jne 0x5ae735 
005ae233  call edi 
005ae235  sub si, 0x300 
005ae23a  jo 0x5ae73a 
005ae240  movsx edx, si 
005ae243  mov dword ptr [ebp - 0xbc], edx 
005ae249  fild dword ptr [ebp - 0xbc] 
005ae24f  fstp dword ptr [ebp - 0xc0] 
005ae255  fld dword ptr [ebp - 0xc0] 
005ae25b  jmp 0x5ae316 
005ae260  cmp di, 0x400 
005ae265  jge 0x5ae349 
005ae26b  cmp di, 0x320 
005ae270  jl 0x5ae349 
005ae276  cmp si, 0x258 
005ae27b  jl 0x5ae349 
005ae281  sub di, 0x320 
005ae286  jo 0x5ae73a 
005ae28c  movsx eax, di 
005ae28f  mov dword ptr [ebp - 0xc4], eax 
005ae295  mov edi, dword ptr [0x5ea2cc] 
005ae29b  lea edx, [ebp - 0x74] 
005ae29e  fild dword ptr [ebp - 0xc4] 
005ae2a4  mov ecx, 0x5e01a0 
005ae2a9  mov word ptr [0x5e0088], 0x320 
005ae2b2  mov dword ptr [ebp - 0x74], 4 
005ae2b9  fstp dword ptr [ebp - 0xc8] 
005ae2bf  fld dword ptr [ebp - 0xc8] 
005ae2c5  cmp dword ptr [0x5e0000], 0 
005ae2cc  jne 0x5ae2d6 
005ae2ce  fdiv dword ptr [0x401dd8] 
005ae2d4  jmp 0x5ae2e1 
005ae2d6  push dword ptr [0x401dd8] 
005ae2dc  call 0x402388 
005ae2e1  fstp dword ptr [ebp - 0x6c] 
005ae2e4  fnstsw ax 
005ae2e6  test al, 0xd 
005ae2e8  jne 0x5ae735 
005ae2ee  call edi 
005ae2f0  sub si, 0x258 
005ae2f5  jo 0x5ae73a 
005ae2fb  movsx ecx, si 
005ae2fe  mov dword ptr [ebp - 0xcc], ecx 
005ae304  fild dword ptr [ebp - 0xcc] 
005ae30a  fstp dword ptr [ebp - 0xd0] 
005ae310  fld dword ptr [ebp - 0xd0] 
005ae316  cmp dword ptr [0x5e0000], 0 
005ae31d  jne 0x5ae327 
005ae31f  fdiv dword ptr [0x401dd8] 
005ae325  jmp 0x5ae332 
005ae327  push dword ptr [0x401dd8] 
005ae32d  call 0x402388 
005ae332  fnstsw ax 
005ae334  test al, 0xd 
005ae336  jne 0x5ae735 
005ae33c  call dword ptr [0x5ea4cc] __vbaFpI4
005ae342  mov dword ptr [0x5e01b0], eax 
005ae347  jmp 0x5ae34f 
005ae349  mov edi, dword ptr [0x5ea2cc] 
005ae34f  push 0 
005ae351  call 0x40c658 
005ae356  mov dword ptr [ebp - 0x88], eax 
005ae35c  call dword ptr [0x5ea320] __vbaSetSystemError
005ae362  mov edx, dword ptr [ebp - 0x88] 
005ae368  mov dword ptr [ebp - 0x6c], edx 
005ae36b  mov ebx, 3 
005ae370  lea edx, [ebp - 0x74] 
005ae373  lea ecx, [ebp - 0x28] 
005ae376  mov dword ptr [ebp - 0x74], ebx 
005ae379  call edi 
005ae37b  mov esi, dword ptr [0x5ea4a0] 
005ae381  push 0x18 
005ae383  lea eax, [ebp - 0x28] 
005ae386  push eax 
005ae387  call esi 
005ae389  push eax 
005ae38a  call 0x40c6a4 
005ae38f  mov dword ptr [ebp - 0x88], eax 
005ae395  call dword ptr [0x5ea320] __vbaSetSystemError
005ae39b  mov ecx, dword ptr [ebp - 0x88] 
005ae3a1  mov dword ptr [ebp - 0x6c], ecx 
005ae3a4  lea edx, [ebp - 0x74] 
005ae3a7  lea ecx, [ebp - 0x38] 
005ae3aa  mov dword ptr [ebp - 0x74], ebx 
005ae3ad  call edi 
005ae3af  lea edx, [ebp - 0x28] 
005ae3b2  push edx 
005ae3b3  call esi 
005ae3b5  push eax 
005ae3b6  push 0 
005ae3b8  call 0x40c6e0 
005ae3bd  call dword ptr [0x5ea320] __vbaSetSystemError
005ae3c3  xor ecx, ecx 
005ae3c5  or eax, 0xffffffff 
005ae3c8  cmp word ptr [0x5e0088], ax 
005ae3cf  lea edx, [ebp - 0x84] 
005ae3d5  sete cl 
005ae3d8  push edx 
005ae3d9  mov dword ptr [ebp - 0x6c], eax 
005ae3dc  lea eax, [ebp - 0x38] 
005ae3df  push eax 
005ae3e0  lea edx, [ebp - 0x54] 
005ae3e3  mov dword ptr [ebp - 0x84], 0xb 
005ae3ed  neg ecx 
005ae3ef  mov word ptr [ebp - 0x7c], cx 
005ae3f3  lea ecx, [ebp - 0x74] 
005ae3f6  push ecx 
005ae3f7  push edx 
005ae3f8  mov dword ptr [ebp - 0x74], 0x8002 
005ae3ff  call dword ptr [0x5ea314] __vbaVarCmpNe
005ae405  push eax 
005ae406  lea eax, [ebp - 0x64] 
005ae409  push eax 
005ae40a  call dword ptr [0x5ea3d0] __vbaVarOr
005ae410  push eax 
005ae411  call dword ptr [0x5ea38c] __vbaBoolVarNull
005ae417  mov edi, dword ptr [0x5ea2d8] 
005ae41d  lea ecx, [ebp - 0x84] 
005ae423  mov si, ax 
005ae426  call edi 
005ae428  test si, si 
005ae42b  je 0x5ae4c1 
005ae431  mov eax, dword ptr [0x5e0614] 
005ae436  test eax, eax 
005ae438  jne 0x5ae44a 
005ae43a  push 0x5e0614 
005ae43f  push 0x4039a8 
005ae444  call dword ptr [0x5ea460] __vbaNew2
005ae44a  mov esi, dword ptr [0x5e0614] 
005ae450  mov ecx, dword ptr [esi] 
005ae452  push 0x40f098 
005ae457  push esi 
005ae458  call dword ptr [ecx + 0x1c4] 
005ae45e  test eax, eax 
005ae460  jge 0x5ae474 
005ae462  push 0x1c4 
005ae467  push 0x40e15c 
005ae46c  push esi 
005ae46d  push eax 
005ae46e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ae474  mov eax, dword ptr [0x5e0614] 
005ae479  test eax, eax 
005ae47b  jne 0x5ae48d 
005ae47d  push 0x5e0614 
005ae482  push 0x4039a8 
005ae487  call dword ptr [0x5ea460] __vbaNew2
005ae48d  mov esi, dword ptr [0x5e0614] 
005ae493  mov edx, dword ptr [esi] 
005ae495  push esi 
005ae496  call dword ptr [edx + 0x6f8] 
005ae49c  test eax, eax 
005ae49e  jge 0x5ae6db 
005ae4a4  push 0x6f8 
005ae4a9  push 0x40e18c 
005ae4ae  push esi 
005ae4af  push eax 
005ae4b0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ae4b6  wait  
005ae4b7  push 0x5ae724 
005ae4bc  jmp 0x5ae713 
005ae4c1  mov eax, dword ptr [0x5e136c] 
005ae4c6  test eax, eax 
005ae4c8  jne 0x5ae4da 
005ae4ca  push 0x5e136c 
005ae4cf  push 0x40c8e8 
005ae4d4  call dword ptr [0x5ea460] __vbaNew2
005ae4da  mov esi, dword ptr [0x5e136c] 
005ae4e0  mov eax, dword ptr [esi] 
005ae4e2  lea ecx, [ebp - 0x40] 
005ae4e5  push ecx 
005ae4e6  push esi 
005ae4e7  call dword ptr [eax + 0x18] 
005ae4ea  test eax, eax 
005ae4ec  jge 0x5ae4fd 
005ae4ee  push 0x18 
005ae4f0  push 0x40c8d8 
005ae4f5  push esi 
005ae4f6  push eax 
005ae4f7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ae4fd  mov eax, dword ptr [ebp - 0x40] 
005ae500  mov edx, dword ptr [eax] 
005ae502  push 0xb 
005ae504  push eax 
005ae505  mov esi, eax 
005ae507  call dword ptr [edx + 0x7c] 
005ae50a  test eax, eax 
005ae50c  jge 0x5ae51d 
005ae50e  push 0x7c 
005ae510  push 0x40d900 
005ae515  push esi 
005ae516  push eax 
005ae517  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ae51d  lea ecx, [ebp - 0x40] 
005ae520  call dword ptr [0x5ea514] __vbaFreeObj
005ae526  lea eax, [ebp - 0x54] 
005ae529  push eax 
005ae52a  call 0x5ae740 
005ae52f  lea ecx, [ebp - 0x54] 
005ae532  call edi 
005ae534  mov eax, dword ptr [0x5e0860] 
005ae539  test eax, eax 
005ae53b  jne 0x5ae54d 
005ae53d  push 0x5e0860 
005ae542  push 0x402a88 
005ae547  call dword ptr [0x5ea460] __vbaNew2
005ae54d  mov esi, dword ptr [0x5e0860] 
005ae553  sub esp, 0x10 
005ae556  mov ecx, 0xa 
005ae55b  mov dword ptr [ebp - 0x74], ecx 
005ae55e  mov dword ptr [ebp - 0x84], ecx 
005ae564  mov ebx, esp 
005ae566  mov dword ptr [ebx], ecx 
005ae568  mov ecx, dword ptr [ebp - 0x80] 
005ae56b  mov dword ptr [ebx + 4], ecx 
005ae56e  mov eax, 0x80020004 
005ae573  mov dword ptr [ebx + 8], eax 
005ae576  mov edx, eax 
005ae578  mov dword ptr [ebp - 0x7c], eax 
005ae57b  mov eax, dword ptr [ebp - 0x78] 
005ae57e  mov dword ptr [ebx + 0xc], eax 
005ae581  mov eax, dword ptr [ebp - 0x74] 
005ae584  sub esp, 0x10 
005ae587  mov ecx, esp 
005ae589  mov dword ptr [ecx], eax 
005ae58b  mov eax, dword ptr [ebp - 0x70] 
005ae58e  mov dword ptr [ecx + 4], eax 
005ae591  mov dword ptr [ebp - 0x6c], edx 
005ae594  mov edi, dword ptr [esi] 
005ae596  mov dword ptr [ecx + 8], edx 
005ae599  mov edx, dword ptr [ebp - 0x68] 
005ae59c  push esi 
005ae59d  mov dword ptr [ecx + 0xc], edx 
005ae5a0  call dword ptr [edi + 0x2b0] 
005ae5a6  test eax, eax 
005ae5a8  jge 0x5ae5c0 
005ae5aa  mov edi, dword ptr [0x5ea324] 
005ae5b0  push 0x2b0 
005ae5b5  push 0x411c0c 
005ae5ba  push esi 
005ae5bb  push eax 
005ae5bc  call edi 
005ae5be  jmp 0x5ae5c6 
005ae5c0  mov edi, dword ptr [0x5ea324] 
005ae5c6  call dword ptr [0x5ea370] rtcDoEvents
005ae5cc  push 0x411c78 
005ae5d1  call dword ptr [0x5ea3f4] __vbaNew
005ae5d7  push eax 
005ae5d8  push 0x5e0024 
005ae5dd  call dword ptr [0x5ea358] __vbaObjSet
005ae5e3  mov eax, dword ptr [0x5e0024] 
005ae5e8  lea edx, [ebp - 0x88] 
005ae5ee  push edx 
005ae5ef  mov dword ptr [ebp - 0x88], 1 
005ae5f9  mov ecx, dword ptr [eax] 
005ae5fb  push eax 
005ae5fc  call dword ptr [ecx + 0x1c] 
005ae5ff  test eax, eax 
005ae601  jge 0x5ae614 
005ae603  mov ecx, dword ptr [0x5e0024] 
005ae609  push 0x1c 
005ae60b  push 0x411c68 
005ae610  push ecx 
005ae611  push eax 
005ae612  call edi 
005ae614  mov eax, dword ptr [0x5e136c] 
005ae619  test eax, eax 
005ae61b  jne 0x5ae631 
005ae61d  mov ebx, dword ptr [0x5ea460] 
005ae623  push 0x5e136c 
005ae628  push 0x40c8e8 
005ae62d  call ebx 
005ae62f  jmp 0x5ae637 
005ae631  mov ebx, dword ptr [0x5ea460] 
005ae637  mov esi, dword ptr [0x5e136c] 
005ae63d  mov edx, dword ptr [esi] 
005ae63f  lea eax, [ebp - 0x40] 
005ae642  push eax 
005ae643  push esi 
005ae644  call dword ptr [edx + 0x18] 
005ae647  test eax, eax 
005ae649  jge 0x5ae656 
005ae64b  push 0x18 
005ae64d  push 0x40c8d8 
005ae652  push esi 
005ae653  push eax 
005ae654  call edi 
005ae656  mov eax, dword ptr [ebp - 0x40] 
005ae659  mov ecx, dword ptr [eax] 
005ae65b  push 0 
005ae65d  push eax 
005ae65e  mov esi, eax 
005ae660  call dword ptr [ecx + 0x7c] 
005ae663  test eax, eax 
005ae665  jge 0x5ae672 
005ae667  push 0x7c 
005ae669  push 0x40d900 
005ae66e  push esi 
005ae66f  push eax 
005ae670  call edi 
005ae672  lea ecx, [ebp - 0x40] 
005ae675  call dword ptr [0x5ea514] __vbaFreeObj
005ae67b  mov eax, dword ptr [0x5e136c] 
005ae680  test eax, eax 
005ae682  jne 0x5ae690 
005ae684  push 0x5e136c 
005ae689  push 0x40c8e8 
005ae68e  call ebx 
005ae690  mov eax, dword ptr [0x5e0874] 
005ae695  test eax, eax 
005ae697  mov esi, dword ptr [0x5e136c] 
005ae69d  jne 0x5ae6ab 
005ae69f  push 0x5e0874 
005ae6a4  push 0x402bd8 
005ae6a9  call ebx 
005ae6ab  mov edx, dword ptr [0x5e0874] 
005ae6b1  mov ebx, dword ptr [esi] 
005ae6b3  push edx 
005ae6b4  lea eax, [ebp - 0x40] 
005ae6b7  push eax 
005ae6b8  call dword ptr [0x5ea364] __vbaObjSetAddref
005ae6be  push eax 
005ae6bf  push esi 
005ae6c0  call dword ptr [ebx + 0xc] 
005ae6c3  test eax, eax 
005ae6c5  jge 0x5ae6d2 
005ae6c7  push 0xc 
005ae6c9  push 0x40c8d8 
005ae6ce  push esi 
005ae6cf  push eax 
005ae6d0  call edi 
005ae6d2  lea ecx, [ebp - 0x40] 
005ae6d5  call dword ptr [0x5ea514] __vbaFreeObj
005ae6db  wait  
005ae6dc  push 0x5ae724 
005ae6e1  jmp 0x5ae713 
005ae6e3  lea ecx, [ebp - 0x3c] 
005ae6e6  call dword ptr [0x5ea510] __vbaFreeStr
005ae6ec  lea ecx, [ebp - 0x44] 
005ae6ef  push ecx 
005ae6f0  lea edx, [ebp - 0x40] 
005ae6f3  push edx 
005ae6f4  push 2 
005ae6f6  call dword ptr [0x5ea300] __vbaFreeObjList
005ae6fc  add esp, 0xc 
005ae6ff  lea eax, [ebp - 0x64] 
005ae702  push eax 
005ae703  lea ecx, [ebp - 0x54] 
005ae706  push ecx 
005ae707  push 2 
005ae709  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ae70f  add esp, 0xc 
005ae712  ret  
005ae713  mov esi, dword ptr [0x5ea2d8] 
005ae719  lea ecx, [ebp - 0x28] 
005ae71c  call esi 
005ae71e  lea ecx, [ebp - 0x38] 
005ae721  jmp esi 
005ae723  ret  
005ae724  mov ecx, dword ptr [ebp - 0x10] 
005ae727  pop edi 
005ae728  pop esi 
005ae729  mov dword ptr fs:[0], ecx 
005ae730  pop ebx 
005ae731  mov esp, ebp 
005ae733  pop ebp 
005ae734  ret  
005ae735  jmp 0x40237c 
005ae73a  call dword ptr [0x5ea458] __vbaErrorOverflow
