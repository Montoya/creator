005d2d80  push ebp 
005d2d81  mov ebp, esp 
005d2d83  sub esp, 0xc 
005d2d86  push 0x402376 
005d2d8b  mov eax, dword ptr fs:[0] 
005d2d91  push eax 
005d2d92  mov dword ptr fs:[0], esp 
005d2d99  sub esp, 0x6c 
005d2d9c  push ebx 
005d2d9d  push esi 
005d2d9e  mov esi, dword ptr [ebp + 8] 
005d2da1  push edi 
005d2da2  mov eax, esi 
005d2da4  and esi, 0xfffffffe 
005d2da7  mov ecx, dword ptr [esi] 
005d2da9  mov dword ptr [ebp - 0xc], esp 
005d2dac  and eax, 1 
005d2daf  mov dword ptr [ebp - 8], 0x402148 
005d2db6  push esi 
005d2db7  mov dword ptr [ebp - 4], eax 
005d2dba  mov dword ptr [ebp + 8], esi 
005d2dbd  call dword ptr [ecx + 4] 
005d2dc0  xor edi, edi 
005d2dc2  push 0x5e017c 
005d2dc7  lea edx, [ebp - 0x3c] 
005d2dca  mov dword ptr [ebp - 0x3c], edi 
005d2dcd  push edx 
005d2dce  mov dword ptr [ebp - 0x18], edi 
005d2dd1  mov dword ptr [ebp - 0x1c], edi 
005d2dd4  mov dword ptr [ebp - 0x2c], edi 
005d2dd7  mov dword ptr [ebp - 0x4c], edi 
005d2dda  mov dword ptr [ebp - 0x5c], edi 
005d2ddd  mov dword ptr [ebp - 0x6c], edi 
005d2de0  mov dword ptr [ebp - 0x70], edi 
005d2de3  mov dword ptr [ebp - 0x34], 1 
005d2dea  mov dword ptr [ebp - 0x3c], 0x8002 
005d2df1  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d2df7  test ax, ax 
005d2dfa  je 0x5d2e21 
005d2dfc  mov edx, 0x40d1b4 
005d2e01  lea ecx, [ebp - 0x18] 
005d2e04  call dword ptr [0x5ea474] __vbaStrCopy
005d2e0a  lea eax, [ebp - 0x18] 
005d2e0d  push eax 
005d2e0e  call 0x5b0550 
005d2e13  lea ecx, [ebp - 0x18] 
005d2e16  call dword ptr [0x5ea510] __vbaFreeStr
005d2e1c  jmp 0x5d3179 
005d2e21  mov ecx, dword ptr [esi] 
005d2e23  push esi 
005d2e24  call dword ptr [ecx + 0x30c] 
005d2e2a  push eax 
005d2e2b  lea edx, [ebp - 0x1c] 
005d2e2e  push edx 
005d2e2f  call dword ptr [0x5ea358] __vbaObjSet
005d2e35  mov esi, eax 
005d2e37  mov eax, dword ptr [esi] 
005d2e39  push edi 
005d2e3a  push esi 
005d2e3b  call dword ptr [eax + 0x5c] 
005d2e3e  cmp eax, edi 
005d2e40  jge 0x5d2e55 
005d2e42  mov ebx, dword ptr [0x5ea324] 
005d2e48  push 0x5c 
005d2e4a  push 0x40e0fc 
005d2e4f  push esi 
005d2e50  push eax 
005d2e51  call ebx 
005d2e53  jmp 0x5d2e5b 
005d2e55  mov ebx, dword ptr [0x5ea324] 
005d2e5b  lea ecx, [ebp - 0x1c] 
005d2e5e  call dword ptr [0x5ea514] __vbaFreeObj
005d2e64  cmp dword ptr [0x5e0574], edi 
005d2e6a  jne 0x5d2e7c 
005d2e6c  push 0x5e0574 
005d2e71  push 0x402f1c 
005d2e76  call dword ptr [0x5ea460] __vbaNew2
005d2e7c  mov esi, dword ptr [0x5e0574] 
005d2e82  mov edx, 0x5e0428 
005d2e87  lea ecx, [ebp - 0x2c] 
005d2e8a  call dword ptr [0x5ea4d0] __vbaVarCopy
005d2e90  mov ecx, dword ptr [esi] 
005d2e92  lea edx, [ebp - 0x2c] 
005d2e95  push edx 
005d2e96  push esi 
005d2e97  call dword ptr [ecx + 0x6fc] 
005d2e9d  cmp eax, edi 
005d2e9f  jge 0x5d2eaf 
005d2ea1  push 0x6fc 
005d2ea6  push 0x40cbb8 
005d2eab  push esi 
005d2eac  push eax 
005d2ead  call ebx 
005d2eaf  lea ecx, [ebp - 0x2c] 
005d2eb2  call dword ptr [0x5ea2d8] __vbaFreeVar
005d2eb8  mov eax, dword ptr [0x5e0588] 
005d2ebd  cmp eax, edi 
005d2ebf  jne 0x5d2ed6 
005d2ec1  push 0x5e0588 
005d2ec6  push 0x4090f8 
005d2ecb  call dword ptr [0x5ea460] __vbaNew2
005d2ed1  mov eax, dword ptr [0x5e0588] 
005d2ed6  mov ecx, dword ptr [eax] 
005d2ed8  push eax 
005d2ed9  call dword ptr [ecx + 0x2fc] 
005d2edf  push eax 
005d2ee0  lea edx, [ebp - 0x1c] 
005d2ee3  push edx 
005d2ee4  call dword ptr [0x5ea358] __vbaObjSet
005d2eea  mov esi, eax 
005d2eec  mov eax, dword ptr [esi] 
005d2eee  push -1 
005d2ef0  push esi 
005d2ef1  call dword ptr [eax + 0x9c] 
005d2ef7  cmp eax, edi 
005d2ef9  jge 0x5d2f09 
005d2efb  push 0x9c 
005d2f00  push 0x40d8e0 
005d2f05  push esi 
005d2f06  push eax 
005d2f07  call ebx 
005d2f09  lea ecx, [ebp - 0x1c] 
005d2f0c  call dword ptr [0x5ea514] __vbaFreeObj
005d2f12  cmp word ptr [0x5e0088], 0x400 
005d2f1b  mov dword ptr [ebp - 0x34], 0x41400000 
005d2f22  mov dword ptr [ebp - 0x3c], 4 
005d2f29  jne 0x5d3001 
005d2f2f  mov eax, dword ptr [0x5e0588] 
005d2f34  test eax, eax 
005d2f36  mov edi, 2 
005d2f3b  mov esi, 0x2a 
005d2f40  mov ebx, 0x25f 
005d2f45  mov dword ptr [ebp - 0x6c], edi 
005d2f48  jne 0x5d2f5f 
005d2f4a  push 0x5e0588 
005d2f4f  push 0x4090f8 
005d2f54  call dword ptr [0x5ea460] __vbaNew2
005d2f5a  mov eax, dword ptr [0x5e0588] 
005d2f5f  mov edx, dword ptr [ebp - 0x3c] 
005d2f62  sub esp, 0x10 
005d2f65  mov ecx, esp 
005d2f67  mov dword ptr [ecx], edx 
005d2f69  mov edx, dword ptr [ebp - 0x38] 
005d2f6c  mov dword ptr [ecx + 4], edx 
005d2f6f  mov edx, dword ptr [ebp - 0x34] 
005d2f72  mov dword ptr [ecx + 8], edx 
005d2f75  mov edx, dword ptr [ebp - 0x30] 
005d2f78  mov dword ptr [ecx + 0xc], edx 
005d2f7b  mov edx, dword ptr [ebp - 0x48] 
005d2f7e  sub esp, 0x10 
005d2f81  mov ecx, esp 
005d2f83  mov dword ptr [ecx], edi 
005d2f85  mov dword ptr [ecx + 4], edx 
005d2f88  mov edx, dword ptr [ebp - 0x40] 
005d2f8b  mov dword ptr [ecx + 8], esi 
005d2f8e  mov dword ptr [ecx + 0xc], edx 
005d2f91  sub esp, 0x10 
005d2f94  mov edx, esp 
005d2f96  mov ecx, 2 
005d2f9b  mov dword ptr [edx], ecx 
005d2f9d  mov ecx, dword ptr [ebp - 0x58] 
005d2fa0  mov dword ptr [edx + 4], ecx 
005d2fa3  mov ecx, dword ptr [ebp - 0x50] 
005d2fa6  mov dword ptr [edx + 8], ebx 
005d2fa9  mov dword ptr [edx + 0xc], ecx 
005d2fac  mov ecx, dword ptr [ebp - 0x6c] 
005d2faf  sub esp, 0x10 
005d2fb2  mov edx, esp 
005d2fb4  mov dword ptr [edx], ecx 
005d2fb6  mov ecx, dword ptr [ebp - 0x68] 
005d2fb9  mov dword ptr [edx + 4], ecx 
005d2fbc  mov ecx, 0x1c4 
005d2fc1  mov dword ptr [edx + 8], ecx 
005d2fc4  mov ecx, dword ptr [ebp - 0x60] 
005d2fc7  push 4 
005d2fc9  push 0x80011002 
005d2fce  mov dword ptr [edx + 0xc], ecx 
005d2fd1  mov edx, dword ptr [eax] 
005d2fd3  push eax 
005d2fd4  call dword ptr [edx + 0x34c] 
005d2fda  mov edi, dword ptr [0x5ea358] 
005d2fe0  push eax 
005d2fe1  lea eax, [ebp - 0x1c] 
005d2fe4  push eax 
005d2fe5  call edi 
005d2fe7  push eax 
005d2fe8  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d2fee  mov ebx, dword ptr [0x5ea514] 
005d2ff4  add esp, 0x4c 
005d2ff7  lea ecx, [ebp - 0x1c] 
005d2ffa  call ebx 
005d2ffc  jmp 0x5d30d6 
005d3001  mov eax, dword ptr [0x5e0588] 
005d3006  test eax, eax 
005d3008  mov edi, 2 
005d300d  mov esi, 0x20 
005d3012  mov ebx, 0x1dd 
005d3017  mov dword ptr [ebp - 0x6c], edi 
005d301a  jne 0x5d3031 
005d301c  push 0x5e0588 
005d3021  push 0x4090f8 
005d3026  call dword ptr [0x5ea460] __vbaNew2
005d302c  mov eax, dword ptr [0x5e0588] 
005d3031  mov edx, dword ptr [ebp - 0x3c] 
005d3034  sub esp, 0x10 
005d3037  mov ecx, esp 
005d3039  mov dword ptr [ecx], edx 
005d303b  mov edx, dword ptr [ebp - 0x38] 
005d303e  mov dword ptr [ecx + 4], edx 
005d3041  mov edx, dword ptr [ebp - 0x34] 
005d3044  mov dword ptr [ecx + 8], edx 
005d3047  mov edx, dword ptr [ebp - 0x30] 
005d304a  mov dword ptr [ecx + 0xc], edx 
005d304d  mov edx, dword ptr [ebp - 0x48] 
005d3050  sub esp, 0x10 
005d3053  mov ecx, esp 
005d3055  mov dword ptr [ecx], edi 
005d3057  mov dword ptr [ecx + 4], edx 
005d305a  mov edx, dword ptr [ebp - 0x40] 
005d305d  mov dword ptr [ecx + 8], esi 
005d3060  mov dword ptr [ecx + 0xc], edx 
005d3063  sub esp, 0x10 
005d3066  mov edx, esp 
005d3068  mov ecx, 2 
005d306d  mov dword ptr [edx], ecx 
005d306f  mov ecx, dword ptr [ebp - 0x58] 
005d3072  mov dword ptr [edx + 4], ecx 
005d3075  mov ecx, dword ptr [ebp - 0x50] 
005d3078  mov dword ptr [edx + 8], ebx 
005d307b  mov dword ptr [edx + 0xc], ecx 
005d307e  mov ecx, dword ptr [ebp - 0x6c] 
005d3081  sub esp, 0x10 
005d3084  mov edx, esp 
005d3086  mov dword ptr [edx], ecx 
005d3088  mov ecx, dword ptr [ebp - 0x68] 
005d308b  mov dword ptr [edx + 4], ecx 
005d308e  mov ecx, 0x162 
005d3093  mov dword ptr [edx + 8], ecx 
005d3096  mov ecx, dword ptr [ebp - 0x60] 
005d3099  push 4 
005d309b  push 0x80011002 
005d30a0  mov dword ptr [edx + 0xc], ecx 
005d30a3  mov edx, dword ptr [eax] 
005d30a5  push eax 
005d30a6  call dword ptr [edx + 0x34c] 
005d30ac  push eax 
005d30ad  lea eax, [ebp - 0x1c] 
005d30b0  push eax 
005d30b1  call dword ptr [0x5ea358] __vbaObjSet
005d30b7  push eax 
005d30b8  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d30be  add esp, 0x4c 
005d30c1  lea ecx, [ebp - 0x1c] 
005d30c4  call dword ptr [0x5ea514] __vbaFreeObj
005d30ca  mov ebx, dword ptr [0x5ea514] 
005d30d0  mov edi, dword ptr [0x5ea358] 
005d30d6  mov eax, dword ptr [ebp + 8] 
005d30d9  mov ecx, dword ptr [eax] 
005d30db  push eax 
005d30dc  call dword ptr [ecx + 0x31c] 
005d30e2  push eax 
005d30e3  lea edx, [ebp - 0x1c] 
005d30e6  push edx 
005d30e7  call edi 
005d30e9  mov esi, eax 
005d30eb  mov eax, dword ptr [esi] 
005d30ed  push 0 
005d30ef  push esi 
005d30f0  call dword ptr [eax + 0x9c] 
005d30f6  test eax, eax 
005d30f8  jge 0x5d310c 
005d30fa  push 0x9c 
005d30ff  push 0x40d8e0 
005d3104  push esi 
005d3105  push eax 
005d3106  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d310c  lea ecx, [ebp - 0x1c] 
005d310f  call ebx 
005d3111  mov eax, dword ptr [0x5e0588] 
005d3116  test eax, eax 
005d3118  jne 0x5d312f 
005d311a  push 0x5e0588 
005d311f  push 0x4090f8 
005d3124  call dword ptr [0x5ea460] __vbaNew2
005d312a  mov eax, dword ptr [0x5e0588] 
005d312f  mov ecx, dword ptr [eax] 
005d3131  push eax 
005d3132  call dword ptr [ecx + 0x2fc] 
005d3138  push eax 
005d3139  lea edx, [ebp - 0x1c] 
005d313c  push edx 
005d313d  call edi 
005d313f  mov esi, eax 
005d3141  mov eax, dword ptr [esi] 
005d3143  push 0 
005d3145  push esi 
005d3146  call dword ptr [eax + 0x9c] 
005d314c  test eax, eax 
005d314e  jge 0x5d3162 
005d3150  push 0x9c 
005d3155  push 0x40d8e0 
005d315a  push esi 
005d315b  push eax 
005d315c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d3162  lea ecx, [ebp - 0x1c] 
005d3165  call ebx 
005d3167  lea ecx, [ebp - 0x70] 
005d316a  push ecx 
005d316b  mov dword ptr [ebp - 0x70], 0 
005d3172  call 0x5b20f0 
005d3177  xor edi, edi 
005d3179  mov dword ptr [ebp - 4], edi 
005d317c  wait  
005d317d  push 0x5d31a1 
005d3182  jmp 0x5d31a0 
005d3184  lea ecx, [ebp - 0x18] 
005d3187  call dword ptr [0x5ea510] __vbaFreeStr
005d318d  lea ecx, [ebp - 0x1c] 
005d3190  call dword ptr [0x5ea514] __vbaFreeObj
005d3196  lea ecx, [ebp - 0x2c] 
005d3199  call dword ptr [0x5ea2d8] __vbaFreeVar
005d319f  ret  
005d31a0  ret  
005d31a1  mov eax, dword ptr [ebp + 8] 
005d31a4  mov edx, dword ptr [eax] 
005d31a6  push eax 
005d31a7  call dword ptr [edx + 8] 
005d31aa  mov ecx, dword ptr [ebp - 0x14] 
005d31ad  mov eax, dword ptr [ebp - 4] 
005d31b0  pop edi 
005d31b1  pop esi 
005d31b2  mov dword ptr fs:[0], ecx 
005d31b9  pop ebx 
005d31ba  mov esp, ebp 
005d31bc  pop ebp 
005d31bd  ret 8 
