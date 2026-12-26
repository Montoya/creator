005d6120  push ebp 
005d6121  mov ebp, esp 
005d6123  sub esp, 0xc 
005d6126  push 0x402376 
005d612b  mov eax, dword ptr fs:[0] 
005d6131  push eax 
005d6132  mov dword ptr fs:[0], esp 
005d6139  sub esp, 0xc8 
005d613f  push ebx 
005d6140  push esi 
005d6141  mov esi, dword ptr [ebp + 8] 
005d6144  push edi 
005d6145  mov eax, esi 
005d6147  and esi, 0xfffffffe 
005d614a  mov ecx, dword ptr [esi] 
005d614c  mov dword ptr [ebp - 0xc], esp 
005d614f  and eax, 1 
005d6152  mov dword ptr [ebp - 8], 0x4021e8 
005d6159  push esi 
005d615a  mov dword ptr [ebp - 4], eax 
005d615d  mov dword ptr [ebp + 8], esi 
005d6160  call dword ptr [ecx + 4] 
005d6163  xor eax, eax 
005d6165  lea ebx, [esi + 0xec] 
005d616b  push ebx 
005d616c  mov dword ptr [ebp - 0x64], eax 
005d616f  lea edx, [ebp - 0x64] 
005d6172  mov dword ptr [ebp - 0x24], eax 
005d6175  mov dword ptr [ebp - 0x34], eax 
005d6178  mov dword ptr [ebp - 0x44], eax 
005d617b  mov dword ptr [ebp - 0x54], eax 
005d617e  mov dword ptr [ebp - 0x74], eax 
005d6181  mov dword ptr [ebp - 0x84], eax 
005d6187  mov dword ptr [ebp - 0x94], eax 
005d618d  mov dword ptr [ebp - 0xa4], eax 
005d6193  mov dword ptr [ebp - 0xb4], eax 
005d6199  mov dword ptr [ebp - 0xc4], eax 
005d619f  push edx 
005d61a0  lea eax, [ebp - 0x54] 
005d61a3  push eax 
005d61a4  mov dword ptr [ebp - 0x5c], 5 
005d61ab  mov dword ptr [ebp - 0x64], 2 
005d61b2  call dword ptr [0x5ea434] __vbaVarDiv
005d61b8  mov edi, dword ptr [0x5ea4e4] 
005d61be  push eax 
005d61bf  call edi 
005d61c1  lea edx, [ebp - 0x74] 
005d61c4  lea ecx, [ebp - 0x44] 
005d61c7  mov word ptr [ebp - 0x6c], ax 
005d61cb  mov dword ptr [ebp - 0x74], 2 
005d61d2  call dword ptr [0x5ea2cc] __vbaVarMove
005d61d8  fild dword ptr [esi + 0xfc] 
005d61de  fstp qword ptr [ebp - 0xdc] 
005d61e4  fld qword ptr [ebp - 0xdc] 
005d61ea  cmp dword ptr [0x5e0000], 0 
005d61f1  jne 0x5d61fb 
005d61f3  fdiv qword ptr [0x402098] 
005d61f9  jmp 0x5d620c 
005d61fb  push dword ptr [0x40209c] 
005d6201  push dword ptr [0x402098] 
005d6207  call 0x402394 
005d620c  fnstsw ax 
005d620e  test al, 0xd 
005d6210  jne 0x5d65d4 
005d6216  call dword ptr [0x5ea4c0] __vbaFpI2
005d621c  lea edx, [ebp - 0x64] 
005d621f  lea ecx, [ebp - 0x34] 
005d6222  mov word ptr [ebp - 0x5c], ax 
005d6226  mov dword ptr [ebp - 0x64], 2 
005d622d  call dword ptr [0x5ea2cc] __vbaVarMove
005d6233  mov ecx, 1 
005d6238  mov dword ptr [ebp - 0x5c], ecx 
005d623b  mov dword ptr [ebp - 0x7c], ecx 
005d623e  mov eax, 2 
005d6243  lea ecx, [ebp - 0x64] 
005d6246  push ecx 
005d6247  mov dword ptr [ebp - 0x64], eax 
005d624a  mov dword ptr [ebp - 0x74], eax 
005d624d  mov dword ptr [ebp - 0x84], eax 
005d6253  lea edx, [ebp - 0x74] 
005d6256  push edx 
005d6257  lea eax, [ebp - 0x84] 
005d625d  push eax 
005d625e  lea ecx, [ebp - 0xa4] 
005d6264  push ecx 
005d6265  lea edx, [ebp - 0x94] 
005d626b  push edx 
005d626c  lea eax, [ebp - 0x24] 
005d626f  push eax 
005d6270  mov dword ptr [ebp - 0x6c], 5 
005d6277  call dword ptr [0x5ea340] __vbaVarForInit
005d627d  test eax, eax 
005d627f  je 0x5d6336 
005d6285  push ebx 
005d6286  lea ecx, [ebp - 0x44] 
005d6289  push ecx 
005d628a  lea edx, [ebp - 0x54] 
005d628d  push edx 
005d628e  call dword ptr [0x5ea2a8] __vbaVarSub
005d6294  push eax 
005d6295  call edi 
005d6297  lea edx, [ebp - 0x64] 
005d629a  mov ecx, ebx 
005d629c  mov word ptr [ebp - 0x5c], ax 
005d62a0  mov dword ptr [ebp - 0x64], 2 
005d62a7  call dword ptr [0x5ea2cc] __vbaVarMove
005d62ad  mov eax, dword ptr [esi + 0xfc] 
005d62b3  lea ecx, [ebp - 0x64] 
005d62b6  push ecx 
005d62b7  lea edx, [ebp - 0x34] 
005d62ba  mov dword ptr [ebp - 0x5c], eax 
005d62bd  push edx 
005d62be  lea eax, [ebp - 0x54] 
005d62c1  push eax 
005d62c2  mov dword ptr [ebp - 0x64], 3 
005d62c9  call dword ptr [0x5ea2a8] __vbaVarSub
005d62cf  push eax 
005d62d0  call edi 
005d62d2  mov edx, dword ptr [esi + 0x100] 
005d62d8  movsx ecx, ax 
005d62db  push edx 
005d62dc  push 0x413288 
005d62e1  mov dword ptr [esi + 0xfc], ecx 
005d62e7  call dword ptr [0x5ea3bc] __vbaStrCmp
005d62ed  test eax, eax 
005d62ef  jne 0x5d62fa 
005d62f1  mov eax, dword ptr [esi] 
005d62f3  push esi 
005d62f4  call dword ptr [eax + 0x800] 
005d62fa  mov ecx, dword ptr [esi + 0x100] 
005d6300  push ecx 
005d6301  push 0x4132a0 
005d6306  call dword ptr [0x5ea3bc] __vbaStrCmp
005d630c  test eax, eax 
005d630e  jne 0x5d6319 
005d6310  mov edx, dword ptr [esi] 
005d6312  push esi 
005d6313  call dword ptr [edx + 0x804] 
005d6319  lea eax, [ebp - 0xa4] 
005d631f  push eax 
005d6320  lea ecx, [ebp - 0x94] 
005d6326  push ecx 
005d6327  lea edx, [ebp - 0x24] 
005d632a  push edx 
005d632b  call dword ptr [0x5ea508] __vbaVarForNext
005d6331  jmp 0x5d627d 
005d6336  mov eax, 2 
005d633b  mov ecx, 1 
005d6340  mov dword ptr [ebp - 0x64], eax 
005d6343  mov dword ptr [ebp - 0x6c], eax 
005d6346  mov dword ptr [ebp - 0x74], eax 
005d6349  mov dword ptr [ebp - 0x84], eax 
005d634f  mov dword ptr [ebp - 0x5c], ecx 
005d6352  mov dword ptr [ebp - 0x7c], ecx 
005d6355  lea eax, [ebp - 0x64] 
005d6358  push eax 
005d6359  lea ecx, [ebp - 0x74] 
005d635c  push ecx 
005d635d  lea edx, [ebp - 0x84] 
005d6363  push edx 
005d6364  lea eax, [ebp - 0xc4] 
005d636a  push eax 
005d636b  lea ecx, [ebp - 0xb4] 
005d6371  push ecx 
005d6372  lea edx, [ebp - 0x24] 
005d6375  push edx 
005d6376  call dword ptr [0x5ea340] __vbaVarForInit
005d637c  mov edi, dword ptr [0x5ea3c0] 
005d6382  test eax, eax 
005d6384  je 0x5d6542 
005d638a  lea edx, [ebp - 0x44] 
005d638d  mov ecx, ebx 
005d638f  call dword ptr [0x5ea4d0] __vbaVarCopy
005d6395  lea eax, [ebp - 0x34] 
005d6398  push eax 
005d6399  call dword ptr [0x5ea4a0] __vbaI4Var
005d639f  push 0x5e011c 
005d63a4  lea ecx, [ebp - 0x64] 
005d63a7  push ecx 
005d63a8  mov dword ptr [esi + 0xfc], eax 
005d63ae  mov dword ptr [ebp - 0x5c], 2 
005d63b5  mov dword ptr [ebp - 0x64], 0x8002 
005d63bc  call edi 
005d63be  test ax, ax 
005d63c1  je 0x5d63cc 
005d63c3  mov edx, dword ptr [esi] 
005d63c5  push esi 
005d63c6  call dword ptr [edx + 0x800] 
005d63cc  push 0x5e011c 
005d63d1  lea eax, [ebp - 0x64] 
005d63d4  push eax 
005d63d5  mov dword ptr [ebp - 0x5c], 1 
005d63dc  mov dword ptr [ebp - 0x64], 0x8002 
005d63e3  call edi 
005d63e5  test ax, ax 
005d63e8  je 0x5d63f3 
005d63ea  mov ecx, dword ptr [esi] 
005d63ec  push esi 
005d63ed  call dword ptr [ecx + 0x804] 
005d63f3  lea edx, [ebp - 0x44] 
005d63f6  push edx 
005d63f7  lea eax, [ebp - 0x64] 
005d63fa  push eax 
005d63fb  lea ecx, [ebp - 0x54] 
005d63fe  push ecx 
005d63ff  mov dword ptr [ebp - 0x5c], 0xffffffff 
005d6406  mov dword ptr [ebp - 0x64], 2 
005d640d  call dword ptr [0x5ea414] __vbaVarMul
005d6413  mov edx, eax 
005d6415  mov ecx, ebx 
005d6417  call dword ptr [0x5ea2cc] __vbaVarMove
005d641d  lea edx, [ebp - 0x34] 
005d6420  push edx 
005d6421  lea eax, [ebp - 0x64] 
005d6424  push eax 
005d6425  lea ecx, [ebp - 0x54] 
005d6428  push ecx 
005d6429  mov dword ptr [ebp - 0x5c], 0xffffffff 
005d6430  mov dword ptr [ebp - 0x64], 2 
005d6437  call dword ptr [0x5ea414] __vbaVarMul
005d643d  push eax 
005d643e  call dword ptr [0x5ea4a0] __vbaI4Var
005d6444  push 0x5e011c 
005d6449  lea edx, [ebp - 0x64] 
005d644c  push edx 
005d644d  mov dword ptr [esi + 0xfc], eax 
005d6453  mov dword ptr [ebp - 0x5c], 2 
005d645a  mov dword ptr [ebp - 0x64], 0x8002 
005d6461  call edi 
005d6463  test ax, ax 
005d6466  je 0x5d6471 
005d6468  mov eax, dword ptr [esi] 
005d646a  push esi 
005d646b  call dword ptr [eax + 0x800] 
005d6471  push 0x5e011c 
005d6476  lea ecx, [ebp - 0x64] 
005d6479  push ecx 
005d647a  mov dword ptr [ebp - 0x5c], 1 
005d6481  mov dword ptr [ebp - 0x64], 0x8002 
005d6488  call edi 
005d648a  test ax, ax 
005d648d  je 0x5d6498 
005d648f  mov edx, dword ptr [esi] 
005d6491  push esi 
005d6492  call dword ptr [edx + 0x804] 
005d6498  lea edx, [ebp - 0x64] 
005d649b  mov ecx, ebx 
005d649d  mov dword ptr [ebp - 0x5c], 0 
005d64a4  mov dword ptr [ebp - 0x64], 2 
005d64ab  call dword ptr [0x5ea2cc] __vbaVarMove
005d64b1  push 0x5e011c 
005d64b6  lea eax, [ebp - 0x64] 
005d64b9  push eax 
005d64ba  mov dword ptr [esi + 0xfc], 0 
005d64c4  mov dword ptr [ebp - 0x5c], 2 
005d64cb  mov dword ptr [ebp - 0x64], 0x8002 
005d64d2  call edi 
005d64d4  test ax, ax 
005d64d7  je 0x5d64e2 
005d64d9  mov ecx, dword ptr [esi] 
005d64db  push esi 
005d64dc  call dword ptr [ecx + 0x800] 
005d64e2  push 0x5e011c 
005d64e7  lea edx, [ebp - 0x64] 
005d64ea  push edx 
005d64eb  mov dword ptr [ebp - 0x5c], 1 
005d64f2  mov dword ptr [ebp - 0x64], 0x8002 
005d64f9  call edi 
005d64fb  test ax, ax 
005d64fe  je 0x5d6509 
005d6500  mov eax, dword ptr [esi] 
005d6502  push esi 
005d6503  call dword ptr [eax + 0x804] 
005d6509  lea edx, [ebp - 0x64] 
005d650c  mov ecx, 0x5e011c 
005d6511  mov dword ptr [ebp - 0x5c], 0 
005d6518  mov dword ptr [ebp - 0x64], 2 
005d651f  call dword ptr [0x5ea2cc] __vbaVarMove
005d6525  lea ecx, [ebp - 0xc4] 
005d652b  push ecx 
005d652c  lea edx, [ebp - 0xb4] 
005d6532  push edx 
005d6533  lea eax, [ebp - 0x24] 
005d6536  push eax 
005d6537  call dword ptr [0x5ea508] __vbaVarForNext
005d653d  jmp 0x5d6382 
005d6542  lea edx, [ebp - 0x64] 
005d6545  lea ecx, [esi + 0x84] 
005d654b  mov dword ptr [ebp - 0x5c], 0 
005d6552  mov dword ptr [ebp - 0x64], 0xb 
005d6559  call dword ptr [0x5ea2cc] __vbaVarMove
005d655f  mov dword ptr [ebp - 4], 0 
005d6566  wait  
005d6567  push 0x5d65b5 
005d656c  jmp 0x5d6578 
005d656e  lea ecx, [ebp - 0x54] 
005d6571  call dword ptr [0x5ea2d8] __vbaFreeVar
005d6577  ret  
005d6578  lea ecx, [ebp - 0xc4] 
005d657e  push ecx 
005d657f  lea edx, [ebp - 0xb4] 
005d6585  push edx 
005d6586  lea eax, [ebp - 0xa4] 
005d658c  push eax 
005d658d  lea ecx, [ebp - 0x94] 
005d6593  push ecx 
005d6594  push 4 
005d6596  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d659c  mov esi, dword ptr [0x5ea2d8] 
005d65a2  add esp, 0x14 
005d65a5  lea ecx, [ebp - 0x24] 
005d65a8  call esi 
005d65aa  lea ecx, [ebp - 0x34] 
005d65ad  call esi 
005d65af  lea ecx, [ebp - 0x44] 
005d65b2  jmp esi 
005d65b4  ret  
005d65b5  mov eax, dword ptr [ebp + 8] 
005d65b8  mov edx, dword ptr [eax] 
005d65ba  push eax 
005d65bb  call dword ptr [edx + 8] 
005d65be  mov ecx, dword ptr [ebp - 0x14] 
005d65c1  mov eax, dword ptr [ebp - 4] 
005d65c4  pop edi 
005d65c5  pop esi 
005d65c6  mov dword ptr fs:[0], ecx 
005d65cd  pop ebx 
005d65ce  mov esp, ebp 
005d65d0  pop ebp 
005d65d1  ret 0x14 
005d65d4  jmp 0x40237c 
005d65d9  nop  
005d65da  nop  
005d65db  nop  
005d65dc  nop  
005d65dd  nop  
005d65de  nop  
005d65df  nop  
