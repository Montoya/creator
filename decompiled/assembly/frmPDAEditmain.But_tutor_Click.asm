00596d70  push ebp 
00596d71  mov ebp, esp 
00596d73  sub esp, 0xc 
00596d76  push 0x402376 
00596d7b  mov eax, dword ptr fs:[0] 
00596d81  push eax 
00596d82  mov dword ptr fs:[0], esp 
00596d89  sub esp, 0x44 
00596d8c  mov eax, dword ptr [ebp + 8] 
00596d8f  push ebx 
00596d90  push esi 
00596d91  push edi 
00596d92  mov ecx, eax 
00596d94  and eax, 0xfffffffe 
00596d97  mov edx, dword ptr [eax] 
00596d99  mov dword ptr [ebp - 0xc], esp 
00596d9c  and ecx, 1 
00596d9f  mov dword ptr [ebp - 8], 0x401950 
00596da6  push eax 
00596da7  mov dword ptr [ebp - 4], ecx 
00596daa  mov dword ptr [ebp + 8], eax 
00596dad  call dword ptr [edx + 4] 
00596db0  xor edi, edi 
00596db2  push 0x5e017c 
00596db7  lea eax, [ebp - 0x38] 
00596dba  mov dword ptr [ebp - 0x38], edi 
00596dbd  push eax 
00596dbe  mov dword ptr [ebp - 0x18], edi 
00596dc1  mov dword ptr [ebp - 0x28], edi 
00596dc4  mov dword ptr [ebp - 0x48], edi 
00596dc7  mov dword ptr [ebp - 0x30], 1 
00596dce  mov dword ptr [ebp - 0x38], 0x8002 
00596dd5  call dword ptr [0x5ea3c0] __vbaVarTstEq
00596ddb  test ax, ax 
00596dde  je 0x596e05 
00596de0  mov edx, 0x410998 
00596de5  lea ecx, [ebp - 0x18] 
00596de8  call dword ptr [0x5ea474] __vbaStrCopy
00596dee  lea ecx, [ebp - 0x18] 
00596df1  push ecx 
00596df2  call 0x5b0550 
00596df7  lea ecx, [ebp - 0x18] 
00596dfa  call dword ptr [0x5ea510] __vbaFreeStr
00596e00  jmp 0x596ed2 
00596e05  cmp dword ptr [0x5e0810], edi 
00596e0b  jne 0x596e1d 
00596e0d  push 0x5e0810 
00596e12  push 0x404834 
00596e17  call dword ptr [0x5ea460] __vbaNew2
00596e1d  mov esi, dword ptr [0x5e0810] 
00596e23  sub esp, 0x10 
00596e26  mov ebx, esp 
00596e28  mov ecx, 0xa 
00596e2d  mov dword ptr [ebx], ecx 
00596e2f  mov dword ptr [ebp - 0x38], ecx 
00596e32  mov ecx, dword ptr [ebp - 0x44] 
00596e35  mov dword ptr [ebx + 4], ecx 
00596e38  mov eax, 0x80020004 
00596e3d  mov dword ptr [ebx + 8], eax 
00596e40  mov edx, eax 
00596e42  mov eax, dword ptr [ebp - 0x3c] 
00596e45  mov dword ptr [ebx + 0xc], eax 
00596e48  mov eax, dword ptr [ebp - 0x38] 
00596e4b  sub esp, 0x10 
00596e4e  mov ecx, esp 
00596e50  mov dword ptr [ecx], eax 
00596e52  mov eax, dword ptr [ebp - 0x34] 
00596e55  mov dword ptr [ecx + 4], eax 
00596e58  mov dword ptr [ebp - 0x30], edx 
00596e5b  mov edi, dword ptr [esi] 
00596e5d  mov dword ptr [ecx + 8], edx 
00596e60  mov edx, dword ptr [ebp - 0x2c] 
00596e63  push esi 
00596e64  mov dword ptr [ecx + 0xc], edx 
00596e67  call dword ptr [edi + 0x2b0] 
00596e6d  xor edi, edi 
00596e6f  cmp eax, edi 
00596e71  jge 0x596e85 
00596e73  push 0x2b0 
00596e78  push 0x4109a4 
00596e7d  push esi 
00596e7e  push eax 
00596e7f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596e85  cmp dword ptr [0x5e0810], edi 
00596e8b  jne 0x596e9d 
00596e8d  push 0x5e0810 
00596e92  push 0x404834 
00596e97  call dword ptr [0x5ea460] __vbaNew2
00596e9d  mov esi, dword ptr [0x5e0810] 
00596ea3  mov eax, dword ptr [esi] 
00596ea5  push esi 
00596ea6  call dword ptr [eax + 0x2a0] 
00596eac  cmp eax, edi 
00596eae  jge 0x596ec2 
00596eb0  push 0x2a0 
00596eb5  push 0x4109a4 
00596eba  push esi 
00596ebb  push eax 
00596ebc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596ec2  mov eax, dword ptr [ebp + 8] 
00596ec5  mov ecx, dword ptr [eax] 
00596ec7  push eax 
00596ec8  mov word ptr [eax + 0x34], di 
00596ecc  call dword ptr [ecx + 0x760] 
00596ed2  mov dword ptr [ebp - 4], edi 
00596ed5  push 0x596ef0 
00596eda  jmp 0x596eef 
00596edc  lea ecx, [ebp - 0x18] 
00596edf  call dword ptr [0x5ea510] __vbaFreeStr
00596ee5  lea ecx, [ebp - 0x28] 
00596ee8  call dword ptr [0x5ea2d8] __vbaFreeVar
00596eee  ret  
00596eef  ret  
00596ef0  mov eax, dword ptr [ebp + 8] 
00596ef3  mov edx, dword ptr [eax] 
00596ef5  push eax 
00596ef6  call dword ptr [edx + 8] 
00596ef9  mov ecx, dword ptr [ebp - 0x14] 
00596efc  mov eax, dword ptr [ebp - 4] 
00596eff  pop edi 
00596f00  pop esi 
00596f01  mov dword ptr fs:[0], ecx 
00596f08  pop ebx 
00596f09  mov esp, ebp 
00596f0b  pop ebp 
00596f0c  ret 4 
00596f0f  nop  
