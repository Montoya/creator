00555fa0  push ebp 
00555fa1  mov ebp, esp 
00555fa3  sub esp, 0xc 
00555fa6  push 0x402376 
00555fab  mov eax, dword ptr fs:[0] 
00555fb1  push eax 
00555fb2  mov dword ptr fs:[0], esp 
00555fb9  sub esp, 0xa0 
00555fbf  push ebx 
00555fc0  push esi 
00555fc1  mov esi, dword ptr [ebp + 8] 
00555fc4  mov eax, dword ptr [esi] 
00555fc6  push edi 
00555fc7  mov dword ptr [ebp - 0xc], esp 
00555fca  xor ebx, ebx 
00555fcc  mov dword ptr [ebp - 8], 0x401080 
00555fd3  push esi 
00555fd4  mov dword ptr [ebp - 4], ebx 
00555fd7  call dword ptr [eax + 4] 
00555fda  mov word ptr [esi + 0x34], 0xffff 
00555fe0  mov eax, dword ptr [0x5e0588] 
00555fe5  cmp eax, ebx 
00555fe7  mov edi, 2 
00555fec  mov esi, 1 
00555ff1  mov dword ptr [ebp - 0x74], ebx 
00555ff4  mov dword ptr [ebp - 0x18], ebx 
00555ff7  mov dword ptr [ebp - 0x1c], ebx 
00555ffa  mov dword ptr [ebp - 0x20], ebx 
00555ffd  mov dword ptr [ebp - 0x24], ebx 
00556000  mov dword ptr [ebp - 0x28], ebx 
00556003  mov dword ptr [ebp - 0x2c], ebx 
00556006  mov dword ptr [ebp - 0x30], ebx 
00556009  mov dword ptr [ebp - 0x34], ebx 
0055600c  mov dword ptr [ebp - 0x44], ebx 
0055600f  mov dword ptr [ebp - 0x54], ebx 
00556012  mov dword ptr [ebp - 0x64], ebx 
00556015  mov dword ptr [ebp - 0x6c], 0xc 
0055601c  mov dword ptr [ebp - 0x74], edi 
0055601f  mov dword ptr [ebp - 0x7c], esi 
00556022  jne 0x556039 
00556024  push 0x5e0588 
00556029  push 0x4090f8 
0055602e  call dword ptr [0x5ea460] __vbaNew2
00556034  mov eax, dword ptr [0x5e0588] 
00556039  mov edx, dword ptr [ebp - 0x74] 
0055603c  sub esp, 0x10 
0055603f  mov ecx, esp 
00556041  mov dword ptr [ecx], edx 
00556043  mov edx, dword ptr [ebp - 0x70] 
00556046  mov dword ptr [ecx + 4], edx 
00556049  mov edx, dword ptr [ebp - 0x6c] 
0055604c  mov dword ptr [ecx + 8], edx 
0055604f  mov edx, dword ptr [ebp - 0x68] 
00556052  mov dword ptr [ecx + 0xc], edx 
00556055  mov edx, dword ptr [ebp - 0x80] 
00556058  sub esp, 0x10 
0055605b  mov ecx, esp 
0055605d  mov dword ptr [ecx], edi 
0055605f  mov dword ptr [ecx + 4], edx 
00556062  mov edx, dword ptr [ebp - 0x78] 
00556065  push 2 
00556067  mov dword ptr [ecx + 8], esi 
0055606a  push 5 
0055606c  mov dword ptr [ecx + 0xc], edx 
0055606f  mov ecx, dword ptr [eax] 
00556071  push eax 
00556072  call dword ptr [ecx + 0x34c] 
00556078  mov esi, dword ptr [0x5ea358] 
0055607e  push eax 
0055607f  lea edx, [ebp - 0x20] 
00556082  push edx 
00556083  call esi 
00556085  push eax 
00556086  call dword ptr [0x5ea2e4] __vbaLateIdCall
0055608c  add esp, 0x2c 
0055608f  lea ecx, [ebp - 0x20] 
00556092  call dword ptr [0x5ea514] __vbaFreeObj
00556098  cmp dword ptr [0x5e0588], ebx 
0055609e  jne 0x5560b0 
005560a0  push 0x5e0588 
005560a5  push 0x4090f8 
005560aa  call dword ptr [0x5ea460] __vbaNew2
005560b0  mov edi, dword ptr [0x5e0588] 
005560b6  mov eax, dword ptr [edi] 
005560b8  lea ecx, [ebp - 0x44] 
005560bb  push ecx 
005560bc  push edi 
005560bd  call dword ptr [eax + 0x754] 
005560c3  cmp eax, ebx 
005560c5  jge 0x5560d9 
005560c7  push 0x754 
005560cc  push 0x40cc9c 
005560d1  push edi 
005560d2  push eax 
005560d3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005560d9  lea edx, [ebp - 0x44] 
005560dc  push edx 
005560dd  call dword ptr [0x5ea2e8] __vbaStrVarMove
005560e3  mov dword ptr [ebp - 0x4c], eax 
005560e6  mov eax, 8 
005560eb  mov dword ptr [ebp - 0x54], eax 
005560ee  mov dword ptr [ebp - 0x74], eax 
005560f1  mov eax, dword ptr [0x5e0588] 
005560f6  cmp eax, ebx 
005560f8  mov dword ptr [ebp - 0x6c], 0x40d19c 
005560ff  jne 0x556116 
00556101  push 0x5e0588 
00556106  push 0x4090f8 
0055610b  call dword ptr [0x5ea460] __vbaNew2
00556111  mov eax, dword ptr [0x5e0588] 
00556116  mov edx, dword ptr [ebp - 0x54] 
00556119  sub esp, 0x10 
0055611c  mov ecx, esp 
0055611e  mov dword ptr [ecx], edx 
00556120  mov edx, dword ptr [ebp - 0x50] 
00556123  mov dword ptr [ecx + 4], edx 
00556126  mov edx, dword ptr [ebp - 0x4c] 
00556129  mov dword ptr [ecx + 8], edx 
0055612c  mov edx, dword ptr [ebp - 0x48] 
0055612f  mov dword ptr [ecx + 0xc], edx 
00556132  mov edx, dword ptr [ebp - 0x74] 
00556135  sub esp, 0x10 
00556138  mov ecx, esp 
0055613a  mov dword ptr [ecx], edx 
0055613c  mov edx, dword ptr [ebp - 0x70] 
0055613f  mov dword ptr [ecx + 4], edx 
00556142  mov edx, dword ptr [ebp - 0x6c] 
00556145  mov dword ptr [ecx + 8], edx 
00556148  mov edx, dword ptr [ebp - 0x68] 
0055614b  push 2 
0055614d  push 0x1c 
0055614f  mov dword ptr [ecx + 0xc], edx 
00556152  mov ecx, dword ptr [eax] 
00556154  push eax 
00556155  call dword ptr [ecx + 0x34c] 
0055615b  push eax 
0055615c  lea edx, [ebp - 0x20] 
0055615f  push edx 
00556160  call esi 
00556162  push eax 
00556163  lea eax, [ebp - 0x64] 
00556166  push eax 
00556167  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055616d  add esp, 0x30 
00556170  push eax 
00556171  call dword ptr [0x5ea4a0] __vbaI4Var
00556177  mov ecx, eax 
00556179  call dword ptr [0x5ea3c8] __vbaI2I4
0055617f  mov word ptr [ebp - 0x7c], ax 
00556183  mov eax, dword ptr [0x5e0010] 
00556188  cmp eax, ebx 
0055618a  mov edi, 2 
0055618f  jne 0x5561a6 
00556191  push 0x5e0010 
00556196  push 0x403c38 
0055619b  call dword ptr [0x5ea460] __vbaNew2
005561a1  mov eax, dword ptr [0x5e0010] 
005561a6  mov edx, dword ptr [ebp - 0x80] 
005561a9  sub esp, 0x10 
005561ac  mov ecx, esp 
005561ae  mov dword ptr [ecx], edi 
005561b0  mov dword ptr [ecx + 4], edx 
005561b3  mov edx, dword ptr [ebp - 0x7c] 
005561b6  mov dword ptr [ecx + 8], edx 
005561b9  mov edx, dword ptr [ebp - 0x78] 
005561bc  push 0x68030000 
005561c1  mov dword ptr [ecx + 0xc], edx 
005561c4  mov ecx, dword ptr [eax] 
005561c6  push eax 
005561c7  call dword ptr [ecx + 0x304] 
005561cd  push eax 
005561ce  lea edx, [ebp - 0x24] 
005561d1  push edx 
005561d2  call esi 
005561d4  push eax 
005561d5  call dword ptr [0x5ea4fc] __vbaLateIdSt
005561db  lea eax, [ebp - 0x24] 
005561de  push eax 
005561df  lea ecx, [ebp - 0x20] 
005561e2  push ecx 
005561e3  push 2 
005561e5  call dword ptr [0x5ea300] __vbaFreeObjList
005561eb  add esp, 0xc 
005561ee  lea edx, [ebp - 0x64] 
005561f1  push edx 
005561f2  lea eax, [ebp - 0x54] 
005561f5  push eax 
005561f6  lea ecx, [ebp - 0x44] 
005561f9  push ecx 
005561fa  push 3 
005561fc  call dword ptr [0x5ea2f0] __vbaFreeVarList
00556202  mov eax, dword ptr [0x5e0010] 
00556207  add esp, 0x10 
0055620a  cmp eax, ebx 
0055620c  jne 0x556227 
0055620e  mov edi, dword ptr [0x5ea460] 
00556214  push 0x5e0010 
00556219  push 0x403c38 
0055621e  call edi 
00556220  mov eax, dword ptr [0x5e0010] 
00556225  jmp 0x55622d 
00556227  mov edi, dword ptr [0x5ea460] 
0055622d  mov edx, dword ptr [eax] 
0055622f  push ebx 
00556230  push 0x68030000 
00556235  push eax 
00556236  call dword ptr [edx + 0x304] 
0055623c  push eax 
0055623d  lea eax, [ebp - 0x20] 
00556240  push eax 
00556241  call esi 
00556243  push eax 
00556244  lea ecx, [ebp - 0x44] 
00556247  push ecx 
00556248  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055624e  add esp, 0x10 
00556251  push eax 
00556252  call dword ptr [0x5ea450] __vbaI2Var
00556258  movsx edx, ax 
0055625b  mov dword ptr [ebp - 0xac], edx 
00556261  fild dword ptr [ebp - 0xac] 
00556267  fstp dword ptr [ebp - 0xb0] 
0055626d  fld dword ptr [ebp - 0xb0] 
00556273  cmp dword ptr [0x5e0000], 0 
0055627a  jne 0x556284 
0055627c  fdiv dword ptr [0x401030] 
00556282  jmp 0x55628f 
00556284  push dword ptr [0x401030] 
0055628a  call 0x402388 
0055628f  fmul dword ptr [0x401034] 
00556295  fsub dword ptr [0x401038] 
0055629b  fnstsw ax 
0055629d  test al, 0xd 
0055629f  jne 0x556550 
005562a5  call dword ptr [0x5ea4c0] __vbaFpI2
005562ab  lea ecx, [ebp - 0x20] 
005562ae  mov dword ptr [ebp - 0x18], eax 
005562b1  call dword ptr [0x5ea514] __vbaFreeObj
005562b7  lea ecx, [ebp - 0x44] 
005562ba  call dword ptr [0x5ea2d8] __vbaFreeVar
005562c0  mov eax, 7 
005562c5  cmp word ptr [ebp - 0x18], ax 
005562c9  jle 0x5562ce 
005562cb  mov dword ptr [ebp - 0x18], eax 
005562ce  mov eax, dword ptr [0x5e0010] 
005562d3  cmp eax, ebx 
005562d5  jne 0x5562e8 
005562d7  push 0x5e0010 
005562dc  push 0x403c38 
005562e1  call edi 
005562e3  mov eax, dword ptr [0x5e0010] 
005562e8  mov ecx, dword ptr [eax] 
005562ea  push eax 
005562eb  call dword ptr [ecx + 0x300] 
005562f1  push eax 
005562f2  lea edx, [ebp - 0x34] 
005562f5  push edx 
005562f6  call esi 
005562f8  mov dword ptr [ebp - 0x98], eax 
005562fe  mov eax, dword ptr [0x5e0010] 
00556303  cmp eax, ebx 
00556305  jne 0x556318 
00556307  push 0x5e0010 
0055630c  push 0x403c38 
00556311  call edi 
00556313  mov eax, dword ptr [0x5e0010] 
00556318  mov ecx, dword ptr [eax] 
0055631a  push 0x40c928 
0055631f  push ebx 
00556320  push 4 
00556322  push eax 
00556323  call dword ptr [ecx + 0x308] 
00556329  push eax 
0055632a  lea edx, [ebp - 0x20] 
0055632d  push edx 
0055632e  call esi 
00556330  push eax 
00556331  lea eax, [ebp - 0x44] 
00556334  push eax 
00556335  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0055633b  add esp, 0x10 
0055633e  push eax 
0055633f  call dword ptr [0x5ea3d4] __vbaCastObjVar
00556345  push eax 
00556346  lea ecx, [ebp - 0x24] 
00556349  push ecx 
0055634a  call esi 
0055634c  lea edx, [ebp - 0x18] 
0055634f  mov dword ptr [ebp - 0x6c], edx 
00556352  lea ecx, [ebp - 0x28] 
00556355  push ecx 
00556356  lea edx, [ebp - 0x74] 
00556359  mov edi, eax 
0055635b  push edx 
0055635c  mov dword ptr [ebp - 0x74], 0x4002 
00556363  mov eax, dword ptr [edi] 
00556365  push edi 
00556366  call dword ptr [eax + 0x24] 
00556369  cmp eax, ebx 
0055636b  jge 0x55637c 
0055636d  push 0x24 
0055636f  push 0x40c928 
00556374  push edi 
00556375  push eax 
00556376  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055637c  mov eax, dword ptr [ebp - 0x28] 
0055637f  mov ecx, dword ptr [eax] 
00556381  lea edx, [ebp - 0x2c] 
00556384  push edx 
00556385  push eax 
00556386  mov edi, eax 
00556388  call dword ptr [ecx + 0x34] 
0055638b  cmp eax, ebx 
0055638d  jge 0x55639e 
0055638f  push 0x34 
00556391  push 0x40c970 
00556396  push edi 
00556397  push eax 
00556398  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055639e  mov eax, dword ptr [ebp - 0x2c] 
005563a1  mov edi, dword ptr [ebp - 0x98] 
005563a7  push eax 
005563a8  mov dword ptr [ebp - 0x2c], ebx 
005563ab  mov edx, dword ptr [edi] 
005563ad  lea eax, [ebp - 0x30] 
005563b0  push eax 
005563b1  mov dword ptr [ebp - 0xb4], edx 
005563b7  call esi 
005563b9  mov ecx, dword ptr [ebp - 0xb4] 
005563bf  push eax 
005563c0  push edi 
005563c1  call dword ptr [ecx + 0x5c] 
005563c4  cmp eax, ebx 
005563c6  jge 0x5563d7 
005563c8  push 0x5c 
005563ca  push 0x40c980 
005563cf  push edi 
005563d0  push eax 
005563d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005563d7  lea edx, [ebp - 0x34] 
005563da  push edx 
005563db  lea eax, [ebp - 0x30] 
005563de  push eax 
005563df  lea ecx, [ebp - 0x28] 
005563e2  push ecx 
005563e3  lea edx, [ebp - 0x24] 
005563e6  push edx 
005563e7  lea eax, [ebp - 0x20] 
005563ea  push eax 
005563eb  push 5 
005563ed  call dword ptr [0x5ea300] __vbaFreeObjList
005563f3  add esp, 0x18 
005563f6  lea ecx, [ebp - 0x44] 
005563f9  call dword ptr [0x5ea2d8] __vbaFreeVar
005563ff  cmp dword ptr [0x5e0010], ebx 
00556405  jne 0x556417 
00556407  push 0x5e0010 
0055640c  push 0x403c38 
00556411  call dword ptr [0x5ea460] __vbaNew2
00556417  mov esi, dword ptr [0x5e0010] 
0055641d  sub esp, 0x10 
00556420  mov ebx, esp 
00556422  mov ecx, 0xa 
00556427  mov dword ptr [ebx], ecx 
00556429  mov dword ptr [ebp - 0x74], ecx 
0055642c  mov ecx, dword ptr [ebp - 0x80] 
0055642f  mov dword ptr [ebx + 4], ecx 
00556432  mov eax, 0x80020004 
00556437  mov dword ptr [ebx + 8], eax 
0055643a  mov edx, eax 
0055643c  mov eax, dword ptr [ebp - 0x78] 
0055643f  mov dword ptr [ebx + 0xc], eax 
00556442  mov eax, dword ptr [ebp - 0x74] 
00556445  sub esp, 0x10 
00556448  mov ecx, esp 
0055644a  mov dword ptr [ecx], eax 
0055644c  mov eax, dword ptr [ebp - 0x70] 
0055644f  mov dword ptr [ecx + 4], eax 
00556452  mov dword ptr [ebp - 0x6c], edx 
00556455  mov edi, dword ptr [esi] 
00556457  mov dword ptr [ecx + 8], edx 
0055645a  mov edx, dword ptr [ebp - 0x68] 
0055645d  push esi 
0055645e  mov dword ptr [ecx + 0xc], edx 
00556461  call dword ptr [edi + 0x2b0] 
00556467  test eax, eax 
00556469  jge 0x55647d 
0055646b  push 0x2b0 
00556470  push 0x40c300 
00556475  push esi 
00556476  push eax 
00556477  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055647d  mov eax, dword ptr [0x5e05b0] 
00556482  test eax, eax 
00556484  jne 0x556496 
00556486  push 0x5e05b0 
0055648b  push 0x40802c 
00556490  call dword ptr [0x5ea460] __vbaNew2
00556496  mov esi, dword ptr [0x5e05b0] 
0055649c  mov eax, dword ptr [esi] 
0055649e  push esi 
0055649f  call dword ptr [eax + 0x2b4] 
005564a5  test eax, eax 
005564a7  jge 0x5564bb 
005564a9  push 0x2b4 
005564ae  push 0x40d1d0 
005564b3  push esi 
005564b4  push eax 
005564b5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005564bb  mov edx, 0x40d580 
005564c0  lea ecx, [ebp - 0x1c] 
005564c3  call dword ptr [0x5ea474] __vbaStrCopy
005564c9  lea ecx, [ebp - 0x1c] 
005564cc  push ecx 
005564cd  call 0x5b50f0 
005564d2  lea ecx, [ebp - 0x1c] 
005564d5  call dword ptr [0x5ea510] __vbaFreeStr
005564db  mov edx, dword ptr [ebp + 8] 
005564de  mov word ptr [edx + 0x34], 0 
005564e4  wait  
005564e5  push 0x556531 
005564ea  jmp 0x556530 
005564ec  lea ecx, [ebp - 0x1c] 
005564ef  call dword ptr [0x5ea510] __vbaFreeStr
005564f5  lea eax, [ebp - 0x34] 
005564f8  push eax 
005564f9  lea ecx, [ebp - 0x30] 
005564fc  push ecx 
005564fd  lea edx, [ebp - 0x2c] 
00556500  push edx 
00556501  lea eax, [ebp - 0x28] 
00556504  push eax 
00556505  lea ecx, [ebp - 0x24] 
00556508  push ecx 
00556509  lea edx, [ebp - 0x20] 
0055650c  push edx 
0055650d  push 6 
0055650f  call dword ptr [0x5ea300] __vbaFreeObjList
00556515  add esp, 0x1c 
00556518  lea eax, [ebp - 0x64] 
0055651b  push eax 
0055651c  lea ecx, [ebp - 0x54] 
0055651f  push ecx 
00556520  lea edx, [ebp - 0x44] 
00556523  push edx 
00556524  push 3 
00556526  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055652c  add esp, 0x10 
0055652f  ret  
00556530  ret  
00556531  mov eax, dword ptr [ebp + 8] 
00556534  mov ecx, dword ptr [eax] 
00556536  push eax 
00556537  call dword ptr [ecx + 8] 
0055653a  mov ecx, dword ptr [ebp - 0x14] 
0055653d  mov eax, dword ptr [ebp - 4] 
00556540  pop edi 
00556541  pop esi 
00556542  mov dword ptr fs:[0], ecx 
00556549  pop ebx 
0055654a  mov esp, ebp 
0055654c  pop ebp 
0055654d  ret 4 
00556550  jmp 0x40237c 
00556555  nop  
00556556  nop  
00556557  nop  
00556558  nop  
00556559  nop  
0055655a  nop  
0055655b  nop  
0055655c  nop  
0055655d  nop  
0055655e  nop  
0055655f  nop  
