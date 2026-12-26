0057a610  push ebp 
0057a611  mov ebp, esp 
0057a613  sub esp, 0xc 
0057a616  push 0x402376 
0057a61b  mov eax, dword ptr fs:[0] 
0057a621  push eax 
0057a622  mov dword ptr fs:[0], esp 
0057a629  sub esp, 0x80 
0057a62f  push ebx 
0057a630  push esi 
0057a631  mov esi, dword ptr [ebp + 8] 
0057a634  push edi 
0057a635  mov eax, esi 
0057a637  and esi, 0xfffffffe 
0057a63a  mov ecx, dword ptr [esi] 
0057a63c  mov dword ptr [ebp - 0xc], esp 
0057a63f  and eax, 1 
0057a642  mov dword ptr [ebp - 8], 0x401618 
0057a649  push esi 
0057a64a  mov dword ptr [ebp - 4], eax 
0057a64d  mov dword ptr [ebp + 8], esi 
0057a650  call dword ptr [ecx + 4] 
0057a653  xor ebx, ebx 
0057a655  push 0x5e017c 
0057a65a  lea edx, [ebp - 0x6c] 
0057a65d  mov dword ptr [ebp - 0x6c], ebx 
0057a660  push edx 
0057a661  mov dword ptr [ebp - 0x18], ebx 
0057a664  mov dword ptr [ebp - 0x1c], ebx 
0057a667  mov dword ptr [ebp - 0x2c], ebx 
0057a66a  mov dword ptr [ebp - 0x3c], ebx 
0057a66d  mov dword ptr [ebp - 0x4c], ebx 
0057a670  mov dword ptr [ebp - 0x5c], ebx 
0057a673  mov dword ptr [ebp - 0x7c], ebx 
0057a676  mov dword ptr [ebp - 0x64], 1 
0057a67d  mov dword ptr [ebp - 0x6c], 0x8002 
0057a684  call dword ptr [0x5ea49c] __vbaVarTstNe
0057a68a  test ax, ax 
0057a68d  je 0x57aa76 
0057a693  cmp word ptr [esi + 0x90], bx 
0057a69a  jne 0x57aa76 
0057a6a0  cmp word ptr [esi + 0x92], bx 
0057a6a7  jne 0x57a701 
0057a6a9  cmp dword ptr [0x5e0574], ebx 
0057a6af  jne 0x57a6c1 
0057a6b1  push 0x5e0574 
0057a6b6  push 0x402f1c 
0057a6bb  call dword ptr [0x5ea460] __vbaNew2
0057a6c1  mov edi, dword ptr [0x5e0574] 
0057a6c7  mov edx, 0x5e0458 
0057a6cc  lea ecx, [ebp - 0x2c] 
0057a6cf  call dword ptr [0x5ea4d0] __vbaVarCopy
0057a6d5  mov eax, dword ptr [edi] 
0057a6d7  lea ecx, [ebp - 0x2c] 
0057a6da  push ecx 
0057a6db  push edi 
0057a6dc  call dword ptr [eax + 0x6fc] 
0057a6e2  cmp eax, ebx 
0057a6e4  jge 0x57a6f8 
0057a6e6  push 0x6fc 
0057a6eb  push 0x40cbb8 
0057a6f0  push edi 
0057a6f1  push eax 
0057a6f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057a6f8  lea ecx, [ebp - 0x2c] 
0057a6fb  call dword ptr [0x5ea2d8] __vbaFreeVar
0057a701  mov edx, dword ptr [esi] 
0057a703  push ebx 
0057a704  push 0x68030000 
0057a709  push esi 
0057a70a  mov word ptr [esi + 0x92], 0xffff 
0057a713  call dword ptr [edx + 0x33c] 
0057a719  mov edi, dword ptr [0x5ea358] 
0057a71f  push eax 
0057a720  lea eax, [ebp - 0x18] 
0057a723  push eax 
0057a724  call edi 
0057a726  push eax 
0057a727  lea ecx, [ebp - 0x2c] 
0057a72a  push ecx 
0057a72b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057a731  add esp, 0x10 
0057a734  push eax 
0057a735  call dword ptr [0x5ea450] __vbaI2Var
0057a73b  push ebx 
0057a73c  mov dx, ax 
0057a73f  mov eax, dword ptr [esi] 
0057a741  push 0x68030000 
0057a746  push esi 
0057a747  mov word ptr [ebp - 0x8e], dx 
0057a74e  call dword ptr [eax + 0x338] 
0057a754  push eax 
0057a755  lea ecx, [ebp - 0x1c] 
0057a758  push ecx 
0057a759  call edi 
0057a75b  push eax 
0057a75c  lea edx, [ebp - 0x3c] 
0057a75f  push edx 
0057a760  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057a766  add esp, 0x10 
0057a769  push eax 
0057a76a  call dword ptr [0x5ea450] __vbaI2Var
0057a770  mov dx, word ptr [ebp - 0x8e] 
0057a777  xor ecx, ecx 
0057a779  cmp dx, ax 
0057a77c  setg cl 
0057a77f  lea eax, [esi + 0x64] 
0057a782  lea edx, [ebp - 0x6c] 
0057a785  mov dword ptr [ebp - 0x94], eax 
0057a78b  mov dword ptr [ebp - 0x7c], 0xb 
0057a792  mov dword ptr [ebp - 0x64], 0x168 
0057a799  mov dword ptr [ebp - 0x6c], 0x8002 
0057a7a0  neg ecx 
0057a7a2  mov word ptr [ebp - 0x74], cx 
0057a7a6  lea ecx, [ebp - 0x7c] 
0057a7a9  push ecx 
0057a7aa  push eax 
0057a7ab  push edx 
0057a7ac  lea eax, [ebp - 0x4c] 
0057a7af  push eax 
0057a7b0  call dword ptr [0x5ea480] __vbaVarCmpLt
0057a7b6  push eax 
0057a7b7  lea ecx, [ebp - 0x5c] 
0057a7ba  push ecx 
0057a7bb  call dword ptr [0x5ea408] __vbaVarAnd
0057a7c1  push eax 
0057a7c2  call dword ptr [0x5ea38c] __vbaBoolVarNull
0057a7c8  lea edx, [ebp - 0x1c] 
0057a7cb  mov bx, ax 
0057a7ce  push edx 
0057a7cf  lea eax, [ebp - 0x18] 
0057a7d2  push eax 
0057a7d3  push 2 
0057a7d5  call dword ptr [0x5ea300] __vbaFreeObjList
0057a7db  add esp, 0xc 
0057a7de  lea ecx, [ebp - 0x7c] 
0057a7e1  push ecx 
0057a7e2  lea edx, [ebp - 0x3c] 
0057a7e5  push edx 
0057a7e6  lea eax, [ebp - 0x2c] 
0057a7e9  push eax 
0057a7ea  push 3 
0057a7ec  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057a7f2  add esp, 0x10 
0057a7f5  test bx, bx 
0057a7f8  je 0x57a887 
0057a7fe  mov ecx, dword ptr [esi] 
0057a800  push 0 
0057a802  push 0x68030000 
0057a807  push esi 
0057a808  call dword ptr [ecx + 0x338] 
0057a80e  push eax 
0057a80f  lea edx, [ebp - 0x18] 
0057a812  push edx 
0057a813  call edi 
0057a815  push eax 
0057a816  lea eax, [ebp - 0x2c] 
0057a819  push eax 
0057a81a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057a820  add esp, 0x10 
0057a823  push eax 
0057a824  call dword ptr [0x5ea450] __vbaI2Var
0057a82a  mov edx, dword ptr [ebp - 0x68] 
0057a82d  sub esp, 0x10 
0057a830  mov word ptr [ebp - 0x64], ax 
0057a834  mov ecx, esp 
0057a836  mov eax, 2 
0057a83b  mov dword ptr [ecx], eax 
0057a83d  mov dword ptr [ebp - 0x6c], eax 
0057a840  mov eax, dword ptr [ebp - 0x64] 
0057a843  mov dword ptr [ecx + 4], edx 
0057a846  mov edx, dword ptr [ebp - 0x60] 
0057a849  mov dword ptr [ecx + 8], eax 
0057a84c  mov eax, dword ptr [esi] 
0057a84e  push 0x68030000 
0057a853  push esi 
0057a854  mov dword ptr [ecx + 0xc], edx 
0057a857  call dword ptr [eax + 0x33c] 
0057a85d  push eax 
0057a85e  lea ecx, [ebp - 0x1c] 
0057a861  push ecx 
0057a862  call edi 
0057a864  push eax 
0057a865  call dword ptr [0x5ea4fc] __vbaLateIdSt
0057a86b  lea edx, [ebp - 0x1c] 
0057a86e  push edx 
0057a86f  lea eax, [ebp - 0x18] 
0057a872  push eax 
0057a873  push 2 
0057a875  call dword ptr [0x5ea300] __vbaFreeObjList
0057a87b  add esp, 0xc 
0057a87e  lea ecx, [ebp - 0x2c] 
0057a881  call dword ptr [0x5ea2d8] __vbaFreeVar
0057a887  mov ecx, dword ptr [esi] 
0057a889  push 0 
0057a88b  push 0x68030000 
0057a890  push esi 
0057a891  call dword ptr [ecx + 0x338] 
0057a897  push eax 
0057a898  lea edx, [ebp - 0x18] 
0057a89b  push edx 
0057a89c  call edi 
0057a89e  push eax 
0057a89f  lea eax, [ebp - 0x2c] 
0057a8a2  push eax 
0057a8a3  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057a8a9  add esp, 0x10 
0057a8ac  push eax 
0057a8ad  call dword ptr [0x5ea450] __vbaI2Var
0057a8b3  mov ecx, dword ptr [esi] 
0057a8b5  push 0 
0057a8b7  push 0x68030000 
0057a8bc  push esi 
0057a8bd  mov bx, ax 
0057a8c0  call dword ptr [ecx + 0x33c] 
0057a8c6  push eax 
0057a8c7  lea edx, [ebp - 0x1c] 
0057a8ca  push edx 
0057a8cb  call edi 
0057a8cd  push eax 
0057a8ce  lea eax, [ebp - 0x3c] 
0057a8d1  push eax 
0057a8d2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057a8d8  add esp, 0x10 
0057a8db  push eax 
0057a8dc  call dword ptr [0x5ea450] __vbaI2Var
0057a8e2  mov edx, dword ptr [ebp - 0x94] 
0057a8e8  sub bx, ax 
0057a8eb  lea ecx, [ebp - 0x6c] 
0057a8ee  jo 0x57aacf 
0057a8f4  push ecx 
0057a8f5  mov word ptr [ebp - 0x64], bx 
0057a8f9  push edx 
0057a8fa  lea eax, [ebp - 0x4c] 
0057a8fd  mov ebx, 2 
0057a902  push eax 
0057a903  mov dword ptr [ebp - 0x6c], ebx 
0057a906  mov dword ptr [ebp - 0x74], 0x64 
0057a90d  mov dword ptr [ebp - 0x7c], ebx 
0057a910  add esi, 0x74 
0057a913  call dword ptr [0x5ea414] __vbaVarMul
0057a919  push eax 
0057a91a  lea ecx, [ebp - 0x7c] 
0057a91d  push ecx 
0057a91e  lea edx, [ebp - 0x5c] 
0057a921  push edx 
0057a922  call dword ptr [0x5ea434] __vbaVarDiv
0057a928  mov edx, eax 
0057a92a  mov ecx, esi 
0057a92c  call dword ptr [0x5ea2cc] __vbaVarMove
0057a932  lea eax, [ebp - 0x1c] 
0057a935  push eax 
0057a936  lea ecx, [ebp - 0x18] 
0057a939  push ecx 
0057a93a  push ebx 
0057a93b  call dword ptr [0x5ea300] __vbaFreeObjList
0057a941  add esp, 0xc 
0057a944  lea edx, [ebp - 0x3c] 
0057a947  push edx 
0057a948  lea eax, [ebp - 0x2c] 
0057a94b  push eax 
0057a94c  push ebx 
0057a94d  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057a953  mov eax, dword ptr [0x5e0588] 
0057a958  add esp, 0xc 
0057a95b  test eax, eax 
0057a95d  jne 0x57a96f 
0057a95f  push 0x5e0588 
0057a964  push 0x4090f8 
0057a969  call dword ptr [0x5ea460] __vbaNew2
0057a96f  mov ebx, dword ptr [0x5e0588] 
0057a975  mov ecx, dword ptr [ebx] 
0057a977  lea edx, [ebp - 0x2c] 
0057a97a  push edx 
0057a97b  push ebx 
0057a97c  call dword ptr [ecx + 0x754] 
0057a982  test eax, eax 
0057a984  jge 0x57a998 
0057a986  push 0x754 
0057a98b  push 0x40cc9c 
0057a990  push ebx 
0057a991  push eax 
0057a992  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057a998  lea eax, [ebp - 0x2c] 
0057a99b  push eax 
0057a99c  call dword ptr [0x5ea2e8] __vbaStrVarMove
0057a9a2  mov dword ptr [ebp - 0x34], eax 
0057a9a5  mov eax, 8 
0057a9aa  push esi 
0057a9ab  mov dword ptr [ebp - 0x3c], eax 
0057a9ae  mov dword ptr [ebp - 0x64], 0x40f568 
0057a9b5  mov dword ptr [ebp - 0x6c], eax 
0057a9b8  call dword ptr [0x5ea4a0] __vbaI4Var
0057a9be  mov dword ptr [ebp - 0x74], eax 
0057a9c1  mov eax, dword ptr [0x5e0588] 
0057a9c6  test eax, eax 
0057a9c8  mov dword ptr [ebp - 0x7c], 3 
0057a9cf  jne 0x57a9e6 
0057a9d1  push 0x5e0588 
0057a9d6  push 0x4090f8 
0057a9db  call dword ptr [0x5ea460] __vbaNew2
0057a9e1  mov eax, dword ptr [0x5e0588] 
0057a9e6  mov edx, dword ptr [ebp - 0x3c] 
0057a9e9  sub esp, 0x10 
0057a9ec  mov ecx, esp 
0057a9ee  mov dword ptr [ecx], edx 
0057a9f0  mov edx, dword ptr [ebp - 0x38] 
0057a9f3  mov dword ptr [ecx + 4], edx 
0057a9f6  mov edx, dword ptr [ebp - 0x34] 
0057a9f9  mov dword ptr [ecx + 8], edx 
0057a9fc  mov edx, dword ptr [ebp - 0x30] 
0057a9ff  mov dword ptr [ecx + 0xc], edx 
0057aa02  mov edx, dword ptr [ebp - 0x6c] 
0057aa05  sub esp, 0x10 
0057aa08  mov ecx, esp 
0057aa0a  mov dword ptr [ecx], edx 
0057aa0c  mov edx, dword ptr [ebp - 0x68] 
0057aa0f  mov dword ptr [ecx + 4], edx 
0057aa12  mov edx, dword ptr [ebp - 0x64] 
0057aa15  mov dword ptr [ecx + 8], edx 
0057aa18  mov edx, dword ptr [ebp - 0x60] 
0057aa1b  mov dword ptr [ecx + 0xc], edx 
0057aa1e  mov edx, dword ptr [ebp - 0x7c] 
0057aa21  sub esp, 0x10 
0057aa24  mov ecx, esp 
0057aa26  mov dword ptr [ecx], edx 
0057aa28  mov edx, dword ptr [ebp - 0x78] 
0057aa2b  mov dword ptr [ecx + 4], edx 
0057aa2e  mov edx, dword ptr [ebp - 0x74] 
0057aa31  mov dword ptr [ecx + 8], edx 
0057aa34  mov edx, dword ptr [ebp - 0x70] 
0057aa37  push 3 
0057aa39  push 0x1d 
0057aa3b  mov dword ptr [ecx + 0xc], edx 
0057aa3e  mov ecx, dword ptr [eax] 
0057aa40  push eax 
0057aa41  call dword ptr [ecx + 0x34c] 
0057aa47  push eax 
0057aa48  lea edx, [ebp - 0x18] 
0057aa4b  push edx 
0057aa4c  call edi 
0057aa4e  push eax 
0057aa4f  call dword ptr [0x5ea2e4] __vbaLateIdCall
0057aa55  add esp, 0x3c 
0057aa58  lea ecx, [ebp - 0x18] 
0057aa5b  call dword ptr [0x5ea514] __vbaFreeObj
0057aa61  lea eax, [ebp - 0x3c] 
0057aa64  push eax 
0057aa65  lea ecx, [ebp - 0x2c] 
0057aa68  push ecx 
0057aa69  push 2 
0057aa6b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057aa71  add esp, 0xc 
0057aa74  xor ebx, ebx 
0057aa76  mov dword ptr [ebp - 4], ebx 
0057aa79  push 0x57aab0 
0057aa7e  jmp 0x57aaaf 
0057aa80  lea edx, [ebp - 0x1c] 
0057aa83  push edx 
0057aa84  lea eax, [ebp - 0x18] 
0057aa87  push eax 
0057aa88  push 2 
0057aa8a  call dword ptr [0x5ea300] __vbaFreeObjList
0057aa90  add esp, 0xc 
0057aa93  lea ecx, [ebp - 0x5c] 
0057aa96  push ecx 
0057aa97  lea edx, [ebp - 0x4c] 
0057aa9a  push edx 
0057aa9b  lea eax, [ebp - 0x3c] 
0057aa9e  push eax 
0057aa9f  lea ecx, [ebp - 0x2c] 
0057aaa2  push ecx 
0057aaa3  push 4 
0057aaa5  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057aaab  add esp, 0x14 
0057aaae  ret  
0057aaaf  ret  
0057aab0  mov eax, dword ptr [ebp + 8] 
0057aab3  mov edx, dword ptr [eax] 
0057aab5  push eax 
0057aab6  call dword ptr [edx + 8] 
0057aab9  mov ecx, dword ptr [ebp - 0x14] 
0057aabc  mov eax, dword ptr [ebp - 4] 
0057aabf  pop edi 
0057aac0  pop esi 
0057aac1  mov dword ptr fs:[0], ecx 
0057aac8  pop ebx 
0057aac9  mov esp, ebp 
0057aacb  pop ebp 
0057aacc  ret 4 
0057aacf  call dword ptr [0x5ea458] __vbaErrorOverflow
0057aad5  nop  
0057aad6  nop  
0057aad7  nop  
0057aad8  nop  
0057aad9  nop  
0057aada  nop  
0057aadb  nop  
0057aadc  nop  
0057aadd  nop  
0057aade  nop  
0057aadf  nop  
