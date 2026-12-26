005c2980  push ebp 
005c2981  mov ebp, esp 
005c2983  sub esp, 0xc 
005c2986  push 0x402376 
005c298b  mov eax, dword ptr fs:[0] 
005c2991  push eax 
005c2992  mov dword ptr fs:[0], esp 
005c2999  sub esp, 0x4c 
005c299c  push ebx 
005c299d  push esi 
005c299e  mov esi, dword ptr [ebp + 8] 
005c29a1  mov eax, dword ptr [esi] 
005c29a3  push edi 
005c29a4  mov dword ptr [ebp - 0xc], esp 
005c29a7  xor edi, edi 
005c29a9  mov dword ptr [ebp - 8], 0x401fb8 
005c29b0  push esi 
005c29b1  mov dword ptr [ebp - 4], edi 
005c29b4  call dword ptr [eax + 4] 
005c29b7  mov edx, dword ptr [ebp + 0xc] 
005c29ba  lea ecx, [ebp - 0x28] 
005c29bd  mov dword ptr [ebp - 0x18], edi 
005c29c0  mov dword ptr [ebp - 0x28], edi 
005c29c3  call dword ptr [0x5ea2d0] __vbaVarVargNofree
005c29c9  push eax 
005c29ca  call dword ptr [0x5ea4a0] __vbaI4Var
005c29d0  sub esp, 0x10 
005c29d3  mov ebx, esp 
005c29d5  mov ecx, 3 
005c29da  mov dword ptr [ebx], ecx 
005c29dc  mov edi, ecx 
005c29de  mov ecx, dword ptr [ebp - 0x34] 
005c29e1  mov dword ptr [ebx + 4], ecx 
005c29e4  mov dword ptr [ebx + 8], eax 
005c29e7  mov eax, dword ptr [ebp - 0x2c] 
005c29ea  mov dword ptr [ebx + 0xc], eax 
005c29ed  mov eax, dword ptr [ebp - 0x44] 
005c29f0  sub esp, 0x10 
005c29f3  mov ecx, esp 
005c29f5  mov dword ptr [ecx], edi 
005c29f7  mov dword ptr [ecx + 4], eax 
005c29fa  or edx, 0xffffffff 
005c29fd  mov dword ptr [ecx + 8], edx 
005c2a00  mov edx, dword ptr [ebp - 0x3c] 
005c2a03  mov dword ptr [ecx + 0xc], edx 
005c2a06  mov edx, dword ptr [ebp - 0x54] 
005c2a09  sub esp, 0x10 
005c2a0c  mov ecx, esp 
005c2a0e  mov eax, edi 
005c2a10  mov dword ptr [ecx], eax 
005c2a12  mov dword ptr [ecx + 4], edx 
005c2a15  or eax, 0xffffffff 
005c2a18  mov dword ptr [ecx + 8], eax 
005c2a1b  mov eax, dword ptr [ebp - 0x4c] 
005c2a1e  push edi 
005c2a1f  push 0xa 
005c2a21  mov dword ptr [ecx + 0xc], eax 
005c2a24  mov ecx, dword ptr [esi] 
005c2a26  push esi 
005c2a27  call dword ptr [ecx + 0x2fc] 
005c2a2d  push eax 
005c2a2e  lea edx, [ebp - 0x18] 
005c2a31  push edx 
005c2a32  call dword ptr [0x5ea358] __vbaObjSet
005c2a38  push eax 
005c2a39  call dword ptr [0x5ea2e4] __vbaLateIdCall
005c2a3f  add esp, 0x3c 
005c2a42  lea ecx, [ebp - 0x18] 
005c2a45  call dword ptr [0x5ea514] __vbaFreeObj
005c2a4b  push 0x5c2a5d 
005c2a50  jmp 0x5c2a5c 
005c2a52  lea ecx, [ebp - 0x18] 
005c2a55  call dword ptr [0x5ea514] __vbaFreeObj
005c2a5b  ret  
005c2a5c  ret  
005c2a5d  mov eax, dword ptr [ebp + 8] 
005c2a60  mov ecx, dword ptr [eax] 
005c2a62  push eax 
005c2a63  call dword ptr [ecx + 8] 
005c2a66  mov ecx, dword ptr [ebp - 0x14] 
005c2a69  mov eax, dword ptr [ebp - 4] 
005c2a6c  pop edi 
005c2a6d  pop esi 
005c2a6e  mov dword ptr fs:[0], ecx 
005c2a75  pop ebx 
005c2a76  mov esp, ebp 
005c2a78  pop ebp 
005c2a79  ret 8 
005c2a7c  nop  
005c2a7d  nop  
005c2a7e  nop  
005c2a7f  nop  
