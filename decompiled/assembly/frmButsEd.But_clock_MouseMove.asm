0056e3a0  push ebp 
0056e3a1  mov ebp, esp 
0056e3a3  sub esp, 0xc 
0056e3a6  push 0x402376 
0056e3ab  mov eax, dword ptr fs:[0] 
0056e3b1  push eax 
0056e3b2  mov dword ptr fs:[0], esp 
0056e3b9  sub esp, 0xc0 
0056e3bf  push ebx 
0056e3c0  push esi 
0056e3c1  mov esi, dword ptr [ebp + 8] 
0056e3c4  push edi 
0056e3c5  mov eax, esi 
0056e3c7  and esi, 0xfffffffe 
0056e3ca  mov ecx, dword ptr [esi] 
0056e3cc  mov dword ptr [ebp - 0xc], esp 
0056e3cf  and eax, 1 
0056e3d2  mov dword ptr [ebp - 8], 0x401418 
0056e3d9  push esi 
0056e3da  mov dword ptr [ebp - 4], eax 
0056e3dd  mov dword ptr [ebp + 8], esi 
0056e3e0  call dword ptr [ecx + 4] 
0056e3e3  mov edx, dword ptr [esi] 
0056e3e5  xor edi, edi 
0056e3e7  push esi 
0056e3e8  mov dword ptr [ebp - 0x24], edi 
0056e3eb  mov dword ptr [ebp - 0x34], edi 
0056e3ee  mov dword ptr [ebp - 0x44], edi 
0056e3f1  mov dword ptr [ebp - 0x54], edi 
0056e3f4  mov dword ptr [ebp - 0x58], edi 
0056e3f7  mov dword ptr [ebp - 0x68], edi 
0056e3fa  mov dword ptr [ebp - 0x78], edi 
0056e3fd  mov dword ptr [ebp - 0x88], edi 
0056e403  mov dword ptr [ebp - 0x98], edi 
0056e409  mov dword ptr [ebp - 0xa8], edi 
0056e40f  mov dword ptr [ebp - 0xb8], edi 
0056e415  mov dword ptr [ebp - 0xbc], edi 
0056e41b  mov dword ptr [ebp - 0xc0], edi 
0056e421  call dword ptr [edx + 0x394] 
0056e427  push eax 
0056e428  lea eax, [ebp - 0x58] 
0056e42b  push eax 
0056e42c  call dword ptr [0x5ea358] __vbaObjSet
0056e432  lea edx, [ebp - 0xbc] 
0056e438  mov ebx, eax 
0056e43a  mov ecx, dword ptr [ebx] 
0056e43c  push edx 
0056e43d  push ebx 
0056e43e  call dword ptr [ecx + 0x70] 
0056e441  cmp eax, edi 
0056e443  jge 0x56e454 
0056e445  push 0x70 
0056e447  push 0x40c980 
0056e44c  push ebx 
0056e44d  push eax 
0056e44e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e454  fld dword ptr [ebp - 0xbc] 
0056e45a  mov edx, dword ptr [esi] 
0056e45c  cmp dword ptr [0x5e0000], 0 
0056e463  jne 0x56e46d 
0056e465  fdiv dword ptr [0x401278] 
0056e46b  jmp 0x56e478 
0056e46d  push dword ptr [0x401278] 
0056e473  call 0x402388 
0056e478  lea ebx, [ebp - 0xc0] 
0056e47e  push ebx 
0056e47f  sub esp, 0x10 
0056e482  mov ecx, 3 
0056e487  mov dword ptr [ebp - 0x90], ecx 
0056e48d  mov dword ptr [ebp - 0x98], ecx 
0056e493  mov ebx, esp 
0056e495  mov dword ptr [ebx], ecx 
0056e497  mov dword ptr [ebp - 0xa8], ecx 
0056e49d  mov ecx, dword ptr [ebp - 0xa4] 
0056e4a3  mov dword ptr [ebx + 4], ecx 
0056e4a6  mov eax, 1 
0056e4ab  mov dword ptr [ebx + 8], eax 
0056e4ae  mov dword ptr [ebp - 0xa0], eax 
0056e4b4  mov eax, dword ptr [ebp - 0x9c] 
0056e4ba  mov dword ptr [ebx + 0xc], eax 
0056e4bd  mov eax, dword ptr [ebp - 0x98] 
0056e4c3  sub esp, 0x10 
0056e4c6  mov ecx, esp 
0056e4c8  mov dword ptr [ecx], eax 
0056e4ca  mov eax, dword ptr [ebp - 0x94] 
0056e4d0  mov dword ptr [ecx + 4], eax 
0056e4d3  mov eax, dword ptr [ebp - 0x90] 
0056e4d9  mov dword ptr [ecx + 8], eax 
0056e4dc  mov eax, dword ptr [ebp - 0x8c] 
0056e4e2  mov dword ptr [ecx + 0xc], eax 
0056e4e5  push ecx 
0056e4e6  fnstsw ax 
0056e4e8  test al, 0xd 
0056e4ea  jne 0x56e987 
0056e4f0  fstp dword ptr [esp] 
0056e4f3  push esi 
0056e4f4  call dword ptr [edx + 0x2dc] 
0056e4fa  cmp eax, edi 
0056e4fc  jge 0x56e510 
0056e4fe  push 0x2dc 
0056e503  push 0x40dafc 
0056e508  push esi 
0056e509  push eax 
0056e50a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e510  mov ecx, dword ptr [ebp - 0xc0] 
0056e516  mov edi, dword ptr [0x5ea2cc] 
0056e51c  mov dword ptr [ebp - 0xb0], ecx 
0056e522  lea edx, [ebp - 0xb8] 
0056e528  lea ecx, [ebp - 0x44] 
0056e52b  mov dword ptr [ebp - 0xb8], 4 
0056e535  call edi 
0056e537  lea ecx, [ebp - 0x58] 
0056e53a  call dword ptr [0x5ea514] __vbaFreeObj
0056e540  mov edx, dword ptr [esi] 
0056e542  push esi 
0056e543  call dword ptr [edx + 0x394] 
0056e549  push eax 
0056e54a  lea eax, [ebp - 0x58] 
0056e54d  push eax 
0056e54e  call dword ptr [0x5ea358] __vbaObjSet
0056e554  lea edx, [ebp - 0xbc] 
0056e55a  mov ebx, eax 
0056e55c  mov ecx, dword ptr [ebx] 
0056e55e  push edx 
0056e55f  push ebx 
0056e560  call dword ptr [ecx + 0x78] 
0056e563  test eax, eax 
0056e565  jge 0x56e576 
0056e567  push 0x78 
0056e569  push 0x40c980 
0056e56e  push ebx 
0056e56f  push eax 
0056e570  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e576  fld dword ptr [ebp - 0xbc] 
0056e57c  mov edx, dword ptr [esi] 
0056e57e  cmp dword ptr [0x5e0000], 0 
0056e585  jne 0x56e58f 
0056e587  fdiv dword ptr [0x401278] 
0056e58d  jmp 0x56e59a 
0056e58f  push dword ptr [0x401278] 
0056e595  call 0x402388 
0056e59a  lea ebx, [ebp - 0xc0] 
0056e5a0  push ebx 
0056e5a1  sub esp, 0x10 
0056e5a4  mov ecx, 3 
0056e5a9  mov dword ptr [ebp - 0x90], ecx 
0056e5af  mov dword ptr [ebp - 0x98], ecx 
0056e5b5  mov ebx, esp 
0056e5b7  mov dword ptr [ebx], ecx 
0056e5b9  mov dword ptr [ebp - 0xa8], ecx 
0056e5bf  mov ecx, dword ptr [ebp - 0xa4] 
0056e5c5  mov dword ptr [ebx + 4], ecx 
0056e5c8  mov eax, 1 
0056e5cd  mov dword ptr [ebx + 8], eax 
0056e5d0  mov dword ptr [ebp - 0xa0], eax 
0056e5d6  mov eax, dword ptr [ebp - 0x9c] 
0056e5dc  mov dword ptr [ebx + 0xc], eax 
0056e5df  mov eax, dword ptr [ebp - 0x98] 
0056e5e5  sub esp, 0x10 
0056e5e8  mov ecx, esp 
0056e5ea  mov dword ptr [ecx], eax 
0056e5ec  mov eax, dword ptr [ebp - 0x94] 
0056e5f2  mov dword ptr [ecx + 4], eax 
0056e5f5  mov eax, dword ptr [ebp - 0x90] 
0056e5fb  mov dword ptr [ecx + 8], eax 
0056e5fe  mov eax, dword ptr [ebp - 0x8c] 
0056e604  mov dword ptr [ecx + 0xc], eax 
0056e607  push ecx 
0056e608  fnstsw ax 
0056e60a  test al, 0xd 
0056e60c  jne 0x56e987 
0056e612  fstp dword ptr [esp] 
0056e615  push esi 
0056e616  call dword ptr [edx + 0x2e0] 
0056e61c  test eax, eax 
0056e61e  jge 0x56e632 
0056e620  push 0x2e0 
0056e625  push 0x40dafc 
0056e62a  push esi 
0056e62b  push eax 
0056e62c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056e632  mov ecx, dword ptr [ebp - 0xc0] 
0056e638  mov dword ptr [ebp - 0xb0], ecx 
0056e63e  lea edx, [ebp - 0xb8] 
0056e644  lea ecx, [ebp - 0x34] 
0056e647  mov dword ptr [ebp - 0xb8], 4 
0056e651  call edi 
0056e653  lea ecx, [ebp - 0x58] 
0056e656  call dword ptr [0x5ea514] __vbaFreeObj
0056e65c  mov ebx, dword ptr [ebp + 0x18] 
0056e65f  mov edx, dword ptr [ebx] 
0056e661  mov ecx, dword ptr [ebp + 0x14] 
0056e664  mov eax, 4 
0056e669  mov dword ptr [ebp - 0x90], edx 
0056e66f  mov edx, dword ptr [ecx] 
0056e671  mov dword ptr [ebp - 0x98], eax 
0056e677  mov dword ptr [ebp - 0xa8], eax 
0056e67d  lea eax, [ebp - 0x98] 
0056e683  push eax 
0056e684  lea ecx, [ebp - 0x34] 
0056e687  mov dword ptr [ebp - 0xa0], edx 
0056e68d  push ecx 
0056e68e  lea edx, [ebp - 0x68] 
0056e691  push edx 
0056e692  call dword ptr [0x5ea2a8] __vbaVarSub
0056e698  push eax 
0056e699  lea eax, [ebp - 0xa8] 
0056e69f  push eax 
0056e6a0  lea ecx, [ebp - 0x44] 
0056e6a3  push ecx 
0056e6a4  lea edx, [ebp - 0x78] 
0056e6a7  push edx 
0056e6a8  call dword ptr [0x5ea2a8] __vbaVarSub
0056e6ae  push eax 
0056e6af  lea eax, [ebp - 0x88] 
0056e6b5  push eax 
0056e6b6  call dword ptr [0x5ea434] __vbaVarDiv
0056e6bc  mov edx, eax 
0056e6be  lea ecx, [ebp - 0x24] 
0056e6c1  call edi 
0056e6c3  lea ecx, [ebp - 0x24] 
0056e6c6  push ecx 
0056e6c7  lea edx, [ebp - 0x24] 
0056e6ca  push edx 
0056e6cb  lea eax, [ebp - 0x68] 
0056e6ce  push eax 
0056e6cf  mov dword ptr [ebp - 0x90], 1 
0056e6d9  mov dword ptr [ebp - 0x98], 2 
0056e6e3  call dword ptr [0x5ea414] __vbaVarMul
0056e6e9  push eax 
0056e6ea  lea ecx, [ebp - 0x98] 
0056e6f0  push ecx 
0056e6f1  lea edx, [ebp - 0x78] 
0056e6f4  push edx 
0056e6f5  call dword ptr [0x5ea4b0] __vbaVarAdd
0056e6fb  push eax 
0056e6fc  call dword ptr [0x5ea48c] __vbaR8Var
0056e702  sub esp, 8 
0056e705  fstp qword ptr [esp] 
0056e708  call dword ptr [0x5ea4bc] rtcSqr
0056e70e  lea eax, [ebp - 0x24] 
0056e711  fstp qword ptr [ebp - 0xa0] 
0056e717  push eax 
0056e718  lea ecx, [ebp - 0xa8] 
0056e71e  push ecx 
0056e71f  lea edx, [ebp - 0x88] 
0056e725  push edx 
0056e726  mov dword ptr [ebp - 0xa8], 5 
0056e730  call dword ptr [0x5ea434] __vbaVarDiv
0056e736  push eax 
0056e737  call dword ptr [0x5ea48c] __vbaR8Var
0056e73d  sub esp, 8 
0056e740  fstp qword ptr [esp] 
0056e743  call dword ptr [0x5ea2c4] rtcAtn
0056e749  fmul qword ptr [0x401280] 
0056e74f  mov dword ptr [ebp - 0xb8], 5 
0056e759  cmp dword ptr [0x5e0000], 0 
0056e760  jne 0x56e76a 
0056e762  fdiv qword ptr [0x401288] 
0056e768  jmp 0x56e77b 
0056e76a  push dword ptr [0x40128c] 
0056e770  push dword ptr [0x401288] 
0056e776  call 0x402394 
0056e77b  fstp qword ptr [ebp - 0xb0] 
0056e781  fnstsw ax 
0056e783  test al, 0xd 
0056e785  jne 0x56e987 
0056e78b  lea edx, [ebp - 0xb8] 
0056e791  lea ecx, [ebp - 0x54] 
0056e794  call edi 
0056e796  lea ecx, [ebp - 0x78] 
0056e799  call dword ptr [0x5ea2d8] __vbaFreeVar
0056e79f  mov eax, dword ptr [ebx] 
0056e7a1  mov edi, dword ptr [0x5ea388] 
0056e7a7  lea ecx, [ebp - 0x98] 
0056e7ad  push ecx 
0056e7ae  lea edx, [ebp - 0x34] 
0056e7b1  mov ebx, 0x8004 
0056e7b6  push edx 
0056e7b7  mov dword ptr [ebp - 0x90], eax 
0056e7bd  mov dword ptr [ebp - 0x98], ebx 
0056e7c3  call edi 
0056e7c5  test ax, ax 
0056e7c8  je 0x56e830 
0056e7ca  mov eax, dword ptr [ebp + 0x14] 
0056e7cd  mov ecx, dword ptr [eax] 
0056e7cf  lea edx, [ebp - 0x98] 
0056e7d5  push edx 
0056e7d6  lea eax, [ebp - 0x44] 
0056e7d9  push eax 
0056e7da  mov dword ptr [ebp - 0x90], ecx 
0056e7e0  mov dword ptr [ebp - 0x98], ebx 
0056e7e6  call dword ptr [0x5ea2ac] __vbaVarTstGt
0056e7ec  test ax, ax 
0056e7ef  je 0x56e7ff 
0056e7f1  mov edx, 0x40ec9c 
0056e7f6  lea ecx, [esi + 0x38] 
0056e7f9  call dword ptr [0x5ea474] __vbaStrCopy
0056e7ff  mov ecx, dword ptr [ebp + 0x14] 
0056e802  mov edx, dword ptr [ecx] 
0056e804  lea eax, [ebp - 0x98] 
0056e80a  push eax 
0056e80b  lea ecx, [ebp - 0x44] 
0056e80e  push ecx 
0056e80f  mov dword ptr [ebp - 0x90], edx 
0056e815  mov dword ptr [ebp - 0x98], ebx 
0056e81b  call edi 
0056e81d  test ax, ax 
0056e820  je 0x56e91a 
0056e826  mov edx, 0x40ea60 
0056e82b  jmp 0x56e911 
0056e830  mov edi, dword ptr [0x5ea398] 
0056e836  mov eax, 0x8002 
0056e83b  lea edx, [ebp - 0x54] 
0056e83e  mov dword ptr [ebp - 0x98], eax 
0056e844  mov dword ptr [ebp - 0xa8], eax 
0056e84a  push edx 
0056e84b  lea eax, [ebp - 0x98] 
0056e851  push eax 
0056e852  lea ecx, [ebp - 0x68] 
0056e855  push ecx 
0056e856  mov dword ptr [ebp - 0x90], 0 
0056e860  mov dword ptr [ebp - 0xa0], 0x1e 
0056e86a  call edi 
0056e86c  mov ebx, dword ptr [0x5ea480] 
0056e872  push eax 
0056e873  lea edx, [ebp - 0x54] 
0056e876  push edx 
0056e877  lea eax, [ebp - 0xa8] 
0056e87d  push eax 
0056e87e  lea ecx, [ebp - 0x78] 
0056e881  push ecx 
0056e882  call ebx 
0056e884  push eax 
0056e885  lea edx, [ebp - 0x88] 
0056e88b  push edx 
0056e88c  call dword ptr [0x5ea408] __vbaVarAnd
0056e892  push eax 
0056e893  call dword ptr [0x5ea38c] __vbaBoolVarNull
0056e899  test ax, ax 
0056e89c  je 0x56e8a5 
0056e89e  mov edx, 0x40ec9c 
0056e8a3  jmp 0x56e911 
0056e8a5  mov eax, 0x8002 
0056e8aa  mov dword ptr [ebp - 0x98], eax 
0056e8b0  mov dword ptr [ebp - 0xa8], eax 
0056e8b6  lea eax, [ebp - 0x54] 
0056e8b9  push eax 
0056e8ba  lea ecx, [ebp - 0x98] 
0056e8c0  push ecx 
0056e8c1  lea edx, [ebp - 0x68] 
0056e8c4  push edx 
0056e8c5  mov dword ptr [ebp - 0x90], 0 
0056e8cf  mov dword ptr [ebp - 0xa0], 0xffffffe5 
0056e8d9  call ebx 
0056e8db  push eax 
0056e8dc  lea eax, [ebp - 0x54] 
0056e8df  push eax 
0056e8e0  lea ecx, [ebp - 0xa8] 
0056e8e6  push ecx 
0056e8e7  lea edx, [ebp - 0x78] 
0056e8ea  push edx 
0056e8eb  call edi 
0056e8ed  push eax 
0056e8ee  lea eax, [ebp - 0x88] 
0056e8f4  push eax 
0056e8f5  call dword ptr [0x5ea408] __vbaVarAnd
0056e8fb  push eax 
0056e8fc  call dword ptr [0x5ea38c] __vbaBoolVarNull
0056e902  test ax, ax 
0056e905  mov edx, 0x40ea60 
0056e90a  jne 0x56e911 
0056e90c  mov edx, 0x40ec88 
0056e911  lea ecx, [esi + 0x38] 
0056e914  call dword ptr [0x5ea474] __vbaStrCopy
0056e91a  mov dword ptr [ebp - 4], 0 
0056e921  wait  
0056e922  push 0x56e968 
0056e927  jmp 0x56e94d 
0056e929  lea ecx, [ebp - 0x58] 
0056e92c  call dword ptr [0x5ea514] __vbaFreeObj
0056e932  lea ecx, [ebp - 0x88] 
0056e938  push ecx 
0056e939  lea edx, [ebp - 0x78] 
0056e93c  push edx 
0056e93d  lea eax, [ebp - 0x68] 
0056e940  push eax 
0056e941  push 3 
0056e943  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056e949  add esp, 0x10 
0056e94c  ret  
0056e94d  mov esi, dword ptr [0x5ea2d8] 
0056e953  lea ecx, [ebp - 0x24] 
0056e956  call esi 
0056e958  lea ecx, [ebp - 0x34] 
0056e95b  call esi 
0056e95d  lea ecx, [ebp - 0x44] 
0056e960  call esi 
0056e962  lea ecx, [ebp - 0x54] 
0056e965  jmp esi 
0056e967  ret  
0056e968  mov eax, dword ptr [ebp + 8] 
0056e96b  mov ecx, dword ptr [eax] 
0056e96d  push eax 
0056e96e  call dword ptr [ecx + 8] 
0056e971  mov ecx, dword ptr [ebp - 0x14] 
0056e974  mov eax, dword ptr [ebp - 4] 
0056e977  pop edi 
0056e978  pop esi 
0056e979  mov dword ptr fs:[0], ecx 
0056e980  pop ebx 
0056e981  mov esp, ebp 
0056e983  pop ebp 
0056e984  ret 0x14 
0056e987  jmp 0x40237c 
0056e98c  nop  
0056e98d  nop  
0056e98e  nop  
0056e98f  nop  
