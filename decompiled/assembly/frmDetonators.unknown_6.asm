005dc0a0  push ebp 
005dc0a1  mov ebp, esp 
005dc0a3  sub esp, 8 
005dc0a6  push 0x402376 
005dc0ab  mov eax, dword ptr fs:[0] 
005dc0b1  push eax 
005dc0b2  mov dword ptr fs:[0], esp 
005dc0b9  sub esp, 0x80 
005dc0bf  xor eax, eax 
005dc0c1  push ebx 
005dc0c2  push esi 
005dc0c3  push edi 
005dc0c4  mov dword ptr [ebp - 8], esp 
005dc0c7  mov dword ptr [ebp - 0x20], eax 
005dc0ca  mov dword ptr [ebp - 0x30], eax 
005dc0cd  mov dword ptr [ebp - 0x34], eax 
005dc0d0  mov dword ptr [ebp - 0x38], eax 
005dc0d3  mov dword ptr [ebp - 0x48], eax 
005dc0d6  mov dword ptr [ebp - 0x58], eax 
005dc0d9  mov dword ptr [ebp - 0x78], eax 
005dc0dc  mov dword ptr [ebp - 0x88], eax 
005dc0e2  push 0x5e017c 
005dc0e7  lea eax, [ebp - 0x68] 
005dc0ea  push eax 
005dc0eb  mov dword ptr [ebp - 4], 0x4022f0 
005dc0f2  mov dword ptr [ebp - 0x60], 1 
005dc0f9  mov dword ptr [ebp - 0x68], 0x8002 
005dc100  call dword ptr [0x5ea3c0] __vbaVarTstEq
005dc106  test ax, ax 
005dc109  je 0x5dc135 
005dc10b  mov edx, 0x40eca8 
005dc110  lea ecx, [ebp - 0x34] 
005dc113  call dword ptr [0x5ea474] __vbaStrCopy
005dc119  lea ecx, [ebp - 0x34] 
005dc11c  push ecx 
005dc11d  call 0x5b0550 
005dc122  lea ecx, [ebp - 0x34] 
005dc125  call dword ptr [0x5ea510] __vbaFreeStr
005dc12b  push 0x5dc314 
005dc130  jmp 0x5dc303 
005dc135  mov eax, dword ptr [0x5e0628] 
005dc13a  or esi, 0xffffffff 
005dc13d  or ebx, 0xffffffff 
005dc140  test eax, eax 
005dc142  mov dword ptr [ebp - 0x60], 0x5e02d0 
005dc149  mov dword ptr [ebp - 0x68], 0x4003 
005dc150  mov edi, 3 
005dc155  jne 0x5dc16c 
005dc157  push 0x5e0628 
005dc15c  push 0x402d6c 
005dc161  call dword ptr [0x5ea460] __vbaNew2
005dc167  mov eax, dword ptr [0x5e0628] 
005dc16c  mov ecx, dword ptr [ebp - 0x68] 
005dc16f  sub esp, 0x10 
005dc172  mov edx, esp 
005dc174  mov dword ptr [edx], ecx 
005dc176  mov ecx, dword ptr [ebp - 0x64] 
005dc179  mov dword ptr [edx + 4], ecx 
005dc17c  mov ecx, dword ptr [ebp - 0x60] 
005dc17f  mov dword ptr [edx + 8], ecx 
005dc182  mov ecx, dword ptr [ebp - 0x5c] 
005dc185  mov dword ptr [edx + 0xc], ecx 
005dc188  mov ecx, dword ptr [ebp - 0x74] 
005dc18b  sub esp, 0x10 
005dc18e  mov edx, esp 
005dc190  mov dword ptr [edx], edi 
005dc192  mov dword ptr [edx + 4], ecx 
005dc195  mov ecx, dword ptr [ebp - 0x6c] 
005dc198  mov dword ptr [edx + 8], esi 
005dc19b  mov dword ptr [edx + 0xc], ecx 
005dc19e  sub esp, 0x10 
005dc1a1  mov edx, esp 
005dc1a3  mov ecx, 3 
005dc1a8  mov dword ptr [edx], ecx 
005dc1aa  mov ecx, dword ptr [ebp - 0x84] 
005dc1b0  mov dword ptr [edx + 4], ecx 
005dc1b3  mov ecx, dword ptr [ebp - 0x7c] 
005dc1b6  push 3 
005dc1b8  mov dword ptr [edx + 8], ebx 
005dc1bb  push 0xa 
005dc1bd  mov dword ptr [edx + 0xc], ecx 
005dc1c0  mov edx, dword ptr [eax] 
005dc1c2  push eax 
005dc1c3  call dword ptr [edx + 0x2fc] 
005dc1c9  push eax 
005dc1ca  lea eax, [ebp - 0x38] 
005dc1cd  push eax 
005dc1ce  call dword ptr [0x5ea358] __vbaObjSet
005dc1d4  push eax 
005dc1d5  call dword ptr [0x5ea2e4] __vbaLateIdCall
005dc1db  add esp, 0x3c 
005dc1de  lea ecx, [ebp - 0x38] 
005dc1e1  call dword ptr [0x5ea514] __vbaFreeObj
005dc1e7  mov esi, dword ptr [0x5ea3c4] 
005dc1ed  push 0 
005dc1ef  push 0x411fd4 
005dc1f4  lea ecx, [ebp - 0x30] 
005dc1f7  push ecx 
005dc1f8  mov dword ptr [ebp - 0x60], 0xffffffff 
005dc1ff  mov dword ptr [ebp - 0x68], 0x800b 
005dc206  call esi 
005dc208  push eax 
005dc209  lea edx, [ebp - 0x48] 
005dc20c  push edx 
005dc20d  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005dc213  add esp, 0x10 
005dc216  push eax 
005dc217  lea eax, [ebp - 0x68] 
005dc21a  push eax 
005dc21b  call dword ptr [0x5ea3c0] __vbaVarTstEq
005dc221  lea ecx, [ebp - 0x48] 
005dc224  mov edi, eax 
005dc226  call dword ptr [0x5ea2d8] __vbaFreeVar
005dc22c  test di, di 
005dc22f  je 0x5dc26d 
005dc231  sub esp, 0x10 
005dc234  mov edx, esp 
005dc236  mov ecx, 0xb 
005dc23b  mov dword ptr [edx], ecx 
005dc23d  mov dword ptr [ebp - 0x68], ecx 
005dc240  mov ecx, dword ptr [ebp - 0x64] 
005dc243  xor eax, eax 
005dc245  mov dword ptr [edx + 4], ecx 
005dc248  mov dword ptr [edx + 8], eax 
005dc24b  mov dword ptr [ebp - 0x60], eax 
005dc24e  mov eax, dword ptr [ebp - 0x5c] 
005dc251  push 0x411fd4 
005dc256  lea ecx, [ebp - 0x30] 
005dc259  push ecx 
005dc25a  mov dword ptr [edx + 0xc], eax 
005dc25d  call esi 
005dc25f  mov edi, dword ptr [0x5ea334] 
005dc265  push eax 
005dc266  call edi 
005dc268  or eax, 0xffffffff 
005dc26b  jmp 0x5dc2a7 
005dc26d  sub esp, 0x10 
005dc270  mov edx, esp 
005dc272  mov ecx, 0xb 
005dc277  mov dword ptr [edx], ecx 
005dc279  mov dword ptr [ebp - 0x68], ecx 
005dc27c  mov ecx, dword ptr [ebp - 0x64] 
005dc27f  or eax, 0xffffffff 
005dc282  mov dword ptr [edx + 4], ecx 
005dc285  mov dword ptr [edx + 8], eax 
005dc288  mov dword ptr [ebp - 0x60], eax 
005dc28b  mov eax, dword ptr [ebp - 0x5c] 
005dc28e  push 0x411fd4 
005dc293  lea ecx, [ebp - 0x30] 
005dc296  push ecx 
005dc297  mov dword ptr [edx + 0xc], eax 
005dc29a  call esi 
005dc29c  mov edi, dword ptr [0x5ea334] 
005dc2a2  push eax 
005dc2a3  call edi 
005dc2a5  xor eax, eax 
005dc2a7  sub esp, 0x10 
005dc2aa  mov edx, esp 
005dc2ac  mov ecx, 0xb 
005dc2b1  mov dword ptr [edx], ecx 
005dc2b3  mov dword ptr [ebp - 0x68], ecx 
005dc2b6  mov ecx, dword ptr [ebp - 0x64] 
005dc2b9  mov dword ptr [edx + 4], ecx 
005dc2bc  mov dword ptr [edx + 8], eax 
005dc2bf  mov dword ptr [ebp - 0x60], eax 
005dc2c2  mov eax, dword ptr [ebp - 0x5c] 
005dc2c5  push 0x411fd4 
005dc2ca  lea ecx, [ebp - 0x20] 
005dc2cd  push ecx 
005dc2ce  mov dword ptr [edx + 0xc], eax 
005dc2d1  call esi 
005dc2d3  push eax 
005dc2d4  call edi 
005dc2d6  push 0x5dc314 
005dc2db  jmp 0x5dc303 
005dc2dd  lea ecx, [ebp - 0x34] 
005dc2e0  call dword ptr [0x5ea510] __vbaFreeStr
005dc2e6  lea ecx, [ebp - 0x38] 
005dc2e9  call dword ptr [0x5ea514] __vbaFreeObj
005dc2ef  lea edx, [ebp - 0x58] 
005dc2f2  push edx 
005dc2f3  lea eax, [ebp - 0x48] 
005dc2f6  push eax 
005dc2f7  push 2 
005dc2f9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dc2ff  add esp, 0xc 
005dc302  ret  
005dc303  mov esi, dword ptr [0x5ea2d8] 
005dc309  lea ecx, [ebp - 0x20] 
005dc30c  call esi 
005dc30e  lea ecx, [ebp - 0x30] 
005dc311  jmp esi 
005dc313  ret  
005dc314  mov ecx, dword ptr [ebp - 0x10] 
005dc317  pop edi 
005dc318  pop esi 
005dc319  xor eax, eax 
005dc31b  mov dword ptr fs:[0], ecx 
005dc322  pop ebx 
005dc323  mov esp, ebp 
005dc325  pop ebp 
005dc326  ret 4 
005dc329  nop  
005dc32a  nop  
005dc32b  nop  
005dc32c  nop  
005dc32d  nop  
005dc32e  nop  
005dc32f  nop  
