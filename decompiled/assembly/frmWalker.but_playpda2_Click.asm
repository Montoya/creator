005a28f0  push ebp 
005a28f1  mov ebp, esp 
005a28f3  sub esp, 0xc 
005a28f6  push 0x402376 
005a28fb  mov eax, dword ptr fs:[0] 
005a2901  push eax 
005a2902  mov dword ptr fs:[0], esp 
005a2909  sub esp, 0x5c 
005a290c  mov eax, dword ptr [ebp + 8] 
005a290f  push ebx 
005a2910  push esi 
005a2911  push edi 
005a2912  mov ecx, eax 
005a2914  and eax, 0xfffffffe 
005a2917  mov edx, dword ptr [eax] 
005a2919  mov dword ptr [ebp - 0xc], esp 
005a291c  and ecx, 1 
005a291f  mov dword ptr [ebp - 8], 0x401c78 
005a2926  push eax 
005a2927  mov dword ptr [ebp - 4], ecx 
005a292a  mov dword ptr [ebp + 8], eax 
005a292d  call dword ptr [edx + 4] 
005a2930  xor edi, edi 
005a2932  push 0x5e017c 
005a2937  lea eax, [ebp - 0x3c] 
005a293a  mov dword ptr [ebp - 0x3c], edi 
005a293d  push eax 
005a293e  mov dword ptr [ebp - 0x18], edi 
005a2941  mov dword ptr [ebp - 0x1c], edi 
005a2944  mov dword ptr [ebp - 0x2c], edi 
005a2947  mov dword ptr [ebp - 0x4c], edi 
005a294a  mov dword ptr [ebp - 0x5c], edi 
005a294d  mov dword ptr [ebp - 0x34], 1 
005a2954  mov dword ptr [ebp - 0x3c], 0x8002 
005a295b  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a2961  test ax, ax 
005a2964  je 0x5a298b 
005a2966  mov edx, 0x4113d4 
005a296b  lea ecx, [ebp - 0x18] 
005a296e  call dword ptr [0x5ea474] __vbaStrCopy
005a2974  lea ecx, [ebp - 0x18] 
005a2977  push ecx 
005a2978  call 0x5b0550 
005a297d  lea ecx, [ebp - 0x18] 
005a2980  call dword ptr [0x5ea510] __vbaFreeStr
005a2986  jmp 0x5a2dad 
005a298b  cmp dword ptr [0x5e0574], edi 
005a2991  jne 0x5a29a3 
005a2993  push 0x5e0574 
005a2998  push 0x402f1c 
005a299d  call dword ptr [0x5ea460] __vbaNew2
005a29a3  mov esi, dword ptr [0x5e0574] 
005a29a9  mov edx, 0x5e03b8 
005a29ae  lea ecx, [ebp - 0x2c] 
005a29b1  call dword ptr [0x5ea4d0] __vbaVarCopy
005a29b7  mov edx, dword ptr [esi] 
005a29b9  lea eax, [ebp - 0x2c] 
005a29bc  push eax 
005a29bd  push esi 
005a29be  call dword ptr [edx + 0x6fc] 
005a29c4  cmp eax, edi 
005a29c6  jge 0x5a29da 
005a29c8  push 0x6fc 
005a29cd  push 0x40cbb8 
005a29d2  push esi 
005a29d3  push eax 
005a29d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a29da  lea ecx, [ebp - 0x2c] 
005a29dd  call dword ptr [0x5ea2d8] __vbaFreeVar
005a29e3  cmp dword ptr [0x5e05c4], edi 
005a29e9  jne 0x5a29fb 
005a29eb  push 0x5e05c4 
005a29f0  push 0x4030dc 
005a29f5  call dword ptr [0x5ea460] __vbaNew2
005a29fb  mov esi, dword ptr [0x5e05c4] 
005a2a01  sub esp, 0x10 
005a2a04  mov ebx, esp 
005a2a06  mov ecx, 0xa 
005a2a0b  mov dword ptr [ebx], ecx 
005a2a0d  mov dword ptr [ebp - 0x3c], ecx 
005a2a10  mov ecx, dword ptr [ebp - 0x48] 
005a2a13  mov dword ptr [ebx + 4], ecx 
005a2a16  mov eax, 0x80020004 
005a2a1b  mov dword ptr [ebx + 8], eax 
005a2a1e  mov edx, eax 
005a2a20  mov eax, dword ptr [ebp - 0x40] 
005a2a23  mov dword ptr [ebx + 0xc], eax 
005a2a26  mov eax, dword ptr [ebp - 0x3c] 
005a2a29  sub esp, 0x10 
005a2a2c  mov ecx, esp 
005a2a2e  mov dword ptr [ecx], eax 
005a2a30  mov eax, dword ptr [ebp - 0x38] 
005a2a33  mov dword ptr [ecx + 4], eax 
005a2a36  mov dword ptr [ebp - 0x34], edx 
005a2a39  mov edi, dword ptr [esi] 
005a2a3b  mov dword ptr [ecx + 8], edx 
005a2a3e  mov edx, dword ptr [ebp - 0x30] 
005a2a41  push esi 
005a2a42  mov dword ptr [ecx + 0xc], edx 
005a2a45  call dword ptr [edi + 0x2b0] 
005a2a4b  test eax, eax 
005a2a4d  jge 0x5a2a61 
005a2a4f  push 0x2b0 
005a2a54  push 0x40d7d4 
005a2a59  push esi 
005a2a5a  push eax 
005a2a5b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2a61  mov edi, dword ptr [ebp + 8] 
005a2a64  mov eax, dword ptr [edi] 
005a2a66  push edi 
005a2a67  call dword ptr [eax + 0x308] 
005a2a6d  mov ebx, dword ptr [0x5ea358] 
005a2a73  push eax 
005a2a74  lea ecx, [ebp - 0x1c] 
005a2a77  push ecx 
005a2a78  call ebx 
005a2a7a  mov esi, eax 
005a2a7c  mov edx, dword ptr [esi] 
005a2a7e  push 0 
005a2a80  push esi 
005a2a81  call dword ptr [edx + 0x5c] 
005a2a84  test eax, eax 
005a2a86  jge 0x5a2a97 
005a2a88  push 0x5c 
005a2a8a  push 0x40e0fc 
005a2a8f  push esi 
005a2a90  push eax 
005a2a91  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2a97  lea ecx, [ebp - 0x1c] 
005a2a9a  call dword ptr [0x5ea514] __vbaFreeObj
005a2aa0  mov eax, dword ptr [edi] 
005a2aa2  push edi 
005a2aa3  call dword ptr [eax + 0x31c] 
005a2aa9  push eax 
005a2aaa  lea ecx, [ebp - 0x1c] 
005a2aad  push ecx 
005a2aae  call ebx 
005a2ab0  mov esi, eax 
005a2ab2  mov edx, dword ptr [esi] 
005a2ab4  push 0 
005a2ab6  push esi 
005a2ab7  call dword ptr [edx + 0x5c] 
005a2aba  test eax, eax 
005a2abc  jge 0x5a2acd 
005a2abe  push 0x5c 
005a2ac0  push 0x40e0fc 
005a2ac5  push esi 
005a2ac6  push eax 
005a2ac7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2acd  lea ecx, [ebp - 0x1c] 
005a2ad0  call dword ptr [0x5ea514] __vbaFreeObj
005a2ad6  mov eax, dword ptr [0x5e05c4] 
005a2adb  test eax, eax 
005a2add  jne 0x5a2aef 
005a2adf  push 0x5e05c4 
005a2ae4  push 0x4030dc 
005a2ae9  call dword ptr [0x5ea460] __vbaNew2
005a2aef  mov esi, dword ptr [0x5e05c4] 
005a2af5  mov ebx, dword ptr [ebp - 0x48] 
005a2af8  mov eax, 0x80020004 
005a2afd  mov edx, eax 
005a2aff  mov ecx, 0xa 
005a2b04  mov dword ptr [ebp - 0x3c], ecx 
005a2b07  mov dword ptr [ebp - 0x34], edx 
005a2b0a  mov edi, dword ptr [esi] 
005a2b0c  sub esp, 0x10 
005a2b0f  mov dword ptr [ebp - 0x70], edi 
005a2b12  mov edi, esp 
005a2b14  mov dword ptr [edi], ecx 
005a2b16  mov dword ptr [edi + 4], ebx 
005a2b19  mov dword ptr [edi + 8], eax 
005a2b1c  mov eax, dword ptr [ebp - 0x40] 
005a2b1f  mov dword ptr [edi + 0xc], eax 
005a2b22  mov eax, dword ptr [ebp - 0x3c] 
005a2b25  sub esp, 0x10 
005a2b28  mov ecx, esp 
005a2b2a  mov dword ptr [ecx], eax 
005a2b2c  mov eax, dword ptr [ebp - 0x38] 
005a2b2f  mov dword ptr [ecx + 4], eax 
005a2b32  mov eax, dword ptr [ebp - 0x70] 
005a2b35  mov dword ptr [ecx + 8], edx 
005a2b38  mov edx, dword ptr [ebp - 0x30] 
005a2b3b  push esi 
005a2b3c  mov dword ptr [ecx + 0xc], edx 
005a2b3f  call dword ptr [eax + 0x2b0] 
005a2b45  test eax, eax 
005a2b47  jge 0x5a2b5b 
005a2b49  push 0x2b0 
005a2b4e  push 0x40d7d4 
005a2b53  push esi 
005a2b54  push eax 
005a2b55  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2b5b  mov eax, dword ptr [0x5e0588] 
005a2b60  test eax, eax 
005a2b62  jne 0x5a2b74 
005a2b64  push 0x5e0588 
005a2b69  push 0x4090f8 
005a2b6e  call dword ptr [0x5ea460] __vbaNew2
005a2b74  mov esi, dword ptr [0x5e0588] 
005a2b7a  mov ecx, dword ptr [esi] 
005a2b7c  push esi 
005a2b7d  call dword ptr [ecx + 0x2a8] 
005a2b83  test eax, eax 
005a2b85  jge 0x5a2b99 
005a2b87  push 0x2a8 
005a2b8c  push 0x40cc6c 
005a2b91  push esi 
005a2b92  push eax 
005a2b93  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a2b99  mov eax, dword ptr [0x5e0588] 
005a2b9e  test eax, eax 
005a2ba0  mov edi, 8 
005a2ba5  mov dword ptr [ebp - 0x34], 0x410cac 
005a2bac  mov dword ptr [ebp - 0x3c], edi 
005a2baf  mov esi, 0x410ce8 
005a2bb4  jne 0x5a2bcb 
005a2bb6  push 0x5e0588 
005a2bbb  push 0x4090f8 
005a2bc0  call dword ptr [0x5ea460] __vbaNew2
005a2bc6  mov eax, dword ptr [0x5e0588] 
005a2bcb  mov ecx, dword ptr [ebp - 0x3c] 
005a2bce  sub esp, 0x10 
005a2bd1  mov edx, esp 
005a2bd3  mov dword ptr [edx], ecx 
005a2bd5  mov ecx, dword ptr [ebp - 0x38] 
005a2bd8  mov dword ptr [edx + 4], ecx 
005a2bdb  mov ecx, dword ptr [ebp - 0x34] 
005a2bde  mov dword ptr [edx + 8], ecx 
005a2be1  mov ecx, dword ptr [ebp - 0x30] 
005a2be4  mov dword ptr [edx + 0xc], ecx 
005a2be7  mov ecx, dword ptr [ebp - 0x40] 
005a2bea  sub esp, 0x10 
005a2bed  mov edx, esp 
005a2bef  mov dword ptr [edx], edi 
005a2bf1  mov dword ptr [edx + 4], ebx 
005a2bf4  push 2 
005a2bf6  mov dword ptr [edx + 8], esi 
005a2bf9  push 0x1c 
005a2bfb  mov dword ptr [edx + 0xc], ecx 
005a2bfe  mov edx, dword ptr [eax] 
005a2c00  push eax 
005a2c01  call dword ptr [edx + 0x34c] 
005a2c07  push eax 
005a2c08  lea eax, [ebp - 0x1c] 
005a2c0b  push eax 
005a2c0c  call dword ptr [0x5ea358] __vbaObjSet
005a2c12  push eax 
005a2c13  lea ecx, [ebp - 0x2c] 
005a2c16  push ecx 
005a2c17  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a2c1d  add esp, 0x30 
005a2c20  push eax 
005a2c21  call dword ptr [0x5ea4a0] __vbaI4Var
005a2c27  mov esi, eax 
005a2c29  neg esi 
005a2c2b  sbb esi, esi 
005a2c2d  inc esi 
005a2c2e  lea ecx, [ebp - 0x1c] 
005a2c31  neg esi 
005a2c33  call dword ptr [0x5ea514] __vbaFreeObj
005a2c39  lea ecx, [ebp - 0x2c] 
005a2c3c  call dword ptr [0x5ea2d8] __vbaFreeVar
005a2c42  test si, si 
005a2c45  je 0x5a2dab 
005a2c4b  mov eax, dword ptr [0x5e0588] 
005a2c50  test eax, eax 
005a2c52  mov edi, 8 
005a2c57  mov dword ptr [ebp - 0x34], 0x410cac 
005a2c5e  mov dword ptr [ebp - 0x3c], edi 
005a2c61  mov esi, 0x410ce8 
005a2c66  mov ebx, 1 
005a2c6b  jne 0x5a2c82 
005a2c6d  push 0x5e0588 
005a2c72  push 0x4090f8 
005a2c77  call dword ptr [0x5ea460] __vbaNew2
005a2c7d  mov eax, dword ptr [0x5e0588] 
005a2c82  mov ecx, dword ptr [ebp - 0x3c] 
005a2c85  sub esp, 0x10 
005a2c88  mov edx, esp 
005a2c8a  mov dword ptr [edx], ecx 
005a2c8c  mov ecx, dword ptr [ebp - 0x38] 
005a2c8f  mov dword ptr [edx + 4], ecx 
005a2c92  mov ecx, dword ptr [ebp - 0x34] 
005a2c95  mov dword ptr [edx + 8], ecx 
005a2c98  mov ecx, dword ptr [ebp - 0x30] 
005a2c9b  mov dword ptr [edx + 0xc], ecx 
005a2c9e  mov ecx, dword ptr [ebp - 0x48] 
005a2ca1  sub esp, 0x10 
005a2ca4  mov edx, esp 
005a2ca6  mov dword ptr [edx], edi 
005a2ca8  mov edi, dword ptr [ebp - 0x50] 
005a2cab  mov dword ptr [edx + 4], ecx 
005a2cae  mov ecx, dword ptr [ebp - 0x40] 
005a2cb1  mov dword ptr [edx + 8], esi 
005a2cb4  mov esi, dword ptr [ebp - 0x58] 
005a2cb7  mov dword ptr [edx + 0xc], ecx 
005a2cba  sub esp, 0x10 
005a2cbd  mov edx, esp 
005a2cbf  mov ecx, 3 
005a2cc4  mov dword ptr [edx], ecx 
005a2cc6  push ecx 
005a2cc7  mov ecx, dword ptr [eax] 
005a2cc9  mov dword ptr [edx + 4], esi 
005a2ccc  push 0x1d 
005a2cce  mov dword ptr [edx + 8], ebx 
005a2cd1  push eax 
005a2cd2  mov dword ptr [edx + 0xc], edi 
005a2cd5  call dword ptr [ecx + 0x34c] 
005a2cdb  push eax 
005a2cdc  lea edx, [ebp - 0x1c] 
005a2cdf  push edx 
005a2ce0  call dword ptr [0x5ea358] __vbaObjSet
005a2ce6  mov ebx, dword ptr [0x5ea2e4] 
005a2cec  push eax 
005a2ced  call ebx 
005a2cef  add esp, 0x3c 
005a2cf2  lea ecx, [ebp - 0x1c] 
005a2cf5  call dword ptr [0x5ea514] __vbaFreeObj
005a2cfb  mov eax, 8 
005a2d00  mov dword ptr [ebp - 0x3c], eax 
005a2d03  mov dword ptr [ebp - 0x4c], eax 
005a2d06  mov eax, dword ptr [0x5e0588] 
005a2d0b  test eax, eax 
005a2d0d  mov dword ptr [ebp - 0x34], 0x410d14 
005a2d14  mov dword ptr [ebp - 0x54], 1 
005a2d1b  jne 0x5a2d32 
005a2d1d  push 0x5e0588 
005a2d22  push 0x4090f8 
005a2d27  call dword ptr [0x5ea460] __vbaNew2
005a2d2d  mov eax, dword ptr [0x5e0588] 
005a2d32  mov edx, dword ptr [ebp - 0x3c] 
005a2d35  sub esp, 0x10 
005a2d38  mov ecx, esp 
005a2d3a  mov dword ptr [ecx], edx 
005a2d3c  mov edx, dword ptr [ebp - 0x38] 
005a2d3f  mov dword ptr [ecx + 4], edx 
005a2d42  mov edx, dword ptr [ebp - 0x34] 
005a2d45  mov dword ptr [ecx + 8], edx 
005a2d48  mov edx, dword ptr [ebp - 0x30] 
005a2d4b  mov dword ptr [ecx + 0xc], edx 
005a2d4e  mov ecx, dword ptr [ebp - 0x4c] 
005a2d51  sub esp, 0x10 
005a2d54  mov edx, esp 
005a2d56  mov dword ptr [edx], ecx 
005a2d58  mov ecx, dword ptr [ebp - 0x48] 
005a2d5b  mov dword ptr [edx + 4], ecx 
005a2d5e  mov ecx, 0x40ff38 
005a2d63  mov dword ptr [edx + 8], ecx 
005a2d66  mov ecx, dword ptr [ebp - 0x40] 
005a2d69  mov dword ptr [edx + 0xc], ecx 
005a2d6c  sub esp, 0x10 
005a2d6f  mov edx, esp 
005a2d71  mov ecx, 3 
005a2d76  mov dword ptr [edx], ecx 
005a2d78  mov ecx, dword ptr [ebp - 0x54] 
005a2d7b  mov dword ptr [edx + 4], esi 
005a2d7e  push 3 
005a2d80  mov dword ptr [edx + 8], ecx 
005a2d83  push 0x1d 
005a2d85  mov dword ptr [edx + 0xc], edi 
005a2d88  mov edx, dword ptr [eax] 
005a2d8a  push eax 
005a2d8b  call dword ptr [edx + 0x34c] 
005a2d91  push eax 
005a2d92  lea eax, [ebp - 0x1c] 
005a2d95  push eax 
005a2d96  call dword ptr [0x5ea358] __vbaObjSet
005a2d9c  push eax 
005a2d9d  call ebx 
005a2d9f  add esp, 0x3c 
005a2da2  lea ecx, [ebp - 0x1c] 
005a2da5  call dword ptr [0x5ea514] __vbaFreeObj
005a2dab  xor edi, edi 
005a2dad  mov dword ptr [ebp - 4], edi 
005a2db0  push 0x5a2dd4 
005a2db5  jmp 0x5a2dd3 
005a2db7  lea ecx, [ebp - 0x18] 
005a2dba  call dword ptr [0x5ea510] __vbaFreeStr
005a2dc0  lea ecx, [ebp - 0x1c] 
005a2dc3  call dword ptr [0x5ea514] __vbaFreeObj
005a2dc9  lea ecx, [ebp - 0x2c] 
005a2dcc  call dword ptr [0x5ea2d8] __vbaFreeVar
005a2dd2  ret  
005a2dd3  ret  
005a2dd4  mov eax, dword ptr [ebp + 8] 
005a2dd7  mov ecx, dword ptr [eax] 
005a2dd9  push eax 
005a2dda  call dword ptr [ecx + 8] 
005a2ddd  mov ecx, dword ptr [ebp - 0x14] 
005a2de0  mov eax, dword ptr [ebp - 4] 
005a2de3  pop edi 
005a2de4  pop esi 
005a2de5  mov dword ptr fs:[0], ecx 
005a2dec  pop ebx 
005a2ded  mov esp, ebp 
005a2def  pop ebp 
005a2df0  ret 4 
005a2df3  nop  
005a2df4  nop  
005a2df5  nop  
005a2df6  nop  
005a2df7  nop  
005a2df8  nop  
005a2df9  nop  
005a2dfa  nop  
005a2dfb  nop  
005a2dfc  nop  
005a2dfd  nop  
005a2dfe  nop  
005a2dff  nop  
