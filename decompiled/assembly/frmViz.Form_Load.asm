005c2d20  push ebp 
005c2d21  mov ebp, esp 
005c2d23  sub esp, 0xc 
005c2d26  push 0x402376 
005c2d2b  mov eax, dword ptr fs:[0] 
005c2d31  push eax 
005c2d32  mov dword ptr fs:[0], esp 
005c2d39  sub esp, 0x3c0 
005c2d3f  push ebx 
005c2d40  push esi 
005c2d41  mov esi, dword ptr [ebp + 8] 
005c2d44  push edi 
005c2d45  mov eax, esi 
005c2d47  and esi, 0xfffffffe 
005c2d4a  mov ecx, dword ptr [esi] 
005c2d4c  mov dword ptr [ebp - 0xc], esp 
005c2d4f  and eax, 1 
005c2d52  mov dword ptr [ebp - 8], 0x401ff8 
005c2d59  push esi 
005c2d5a  mov dword ptr [ebp - 4], eax 
005c2d5d  mov dword ptr [ebp + 8], esi 
005c2d60  call dword ptr [ecx + 4] 
005c2d63  mov cx, word ptr [0x5e0088] 
005c2d6a  xor ebx, ebx 
005c2d6c  xor eax, eax 
005c2d6e  xor edi, edi 
005c2d70  cmp cx, 0x400 
005c2d75  mov dword ptr [ebp - 0x1c], ebx 
005c2d78  mov dword ptr [ebp - 0x24], ebx 
005c2d7b  mov dword ptr [ebp - 0x34], ebx 
005c2d7e  mov dword ptr [ebp - 0x44], ebx 
005c2d81  mov dword ptr [ebp - 0x58], ebx 
005c2d84  mov dword ptr [ebp - 0x5c], ebx 
005c2d87  mov dword ptr [ebp - 0x60], ebx 
005c2d8a  mov dword ptr [ebp - 0x64], ebx 
005c2d8d  mov dword ptr [ebp - 0x68], ebx 
005c2d90  mov dword ptr [ebp - 0x6c], ebx 
005c2d93  mov dword ptr [ebp - 0x70], ebx 
005c2d96  mov dword ptr [ebp - 0x74], ebx 
005c2d99  mov dword ptr [ebp - 0x78], ebx 
005c2d9c  mov dword ptr [ebp - 0x7c], ebx 
005c2d9f  mov dword ptr [ebp - 0x80], ebx 
005c2da2  mov dword ptr [ebp - 0x84], ebx 
005c2da8  mov dword ptr [ebp - 0x94], ebx 
005c2dae  mov dword ptr [ebp - 0xa4], ebx 
005c2db4  mov dword ptr [ebp - 0xb4], ebx 
005c2dba  mov dword ptr [ebp - 0xc4], ebx 
005c2dc0  mov dword ptr [ebp - 0xd4], ebx 
005c2dc6  mov dword ptr [ebp - 0xe4], ebx 
005c2dcc  mov dword ptr [ebp - 0xf4], ebx 
005c2dd2  mov dword ptr [ebp - 0x104], ebx 
005c2dd8  mov dword ptr [ebp - 0x108], ebx 
005c2dde  mov dword ptr [ebp - 0x138], ebx 
005c2de4  mov dword ptr [ebp - 0x148], ebx 
005c2dea  jl 0x5c30b3 
005c2df0  lea edx, [ebp - 0x108] 
005c2df6  push edx 
005c2df7  sub esp, 0x10 
005c2dfa  mov edi, dword ptr [esi] 
005c2dfc  mov edx, esp 
005c2dfe  mov ecx, 3 
005c2e03  mov dword ptr [edx], ecx 
005c2e05  mov dword ptr [ebp - 0xec], ecx 
005c2e0b  mov dword ptr [ebp - 0xf4], ecx 
005c2e11  mov dword ptr [ebp - 0x104], ecx 
005c2e17  mov ecx, dword ptr [ebp - 0x100] 
005c2e1d  mov dword ptr [edx + 4], ecx 
005c2e20  mov eax, 1 
005c2e25  mov dword ptr [edx + 8], eax 
005c2e28  mov dword ptr [ebp - 0xfc], eax 
005c2e2e  mov eax, dword ptr [ebp - 0xf8] 
005c2e34  mov dword ptr [edx + 0xc], eax 
005c2e37  mov edx, dword ptr [ebp - 0xf4] 
005c2e3d  mov eax, dword ptr [ebp - 0xf0] 
005c2e43  sub esp, 0x10 
005c2e46  mov ecx, esp 
005c2e48  mov dword ptr [ecx], edx 
005c2e4a  mov edx, dword ptr [ebp - 0xec] 
005c2e50  mov dword ptr [ecx + 4], eax 
005c2e53  mov eax, dword ptr [ebp - 0xe8] 
005c2e59  mov dword ptr [ecx + 8], edx 
005c2e5c  mov dword ptr [ecx + 0xc], eax 
005c2e5f  lea ecx, [ebp - 0xe4] 
005c2e65  push ecx 
005c2e66  push 0x5e01a0 
005c2e6b  lea edx, [ebp - 0x94] 
005c2e71  push edx 
005c2e72  mov dword ptr [ebp - 0xdc], 0x15e 
005c2e7c  mov dword ptr [ebp - 0xe4], 2 
005c2e86  call dword ptr [0x5ea4b0] __vbaVarAdd
005c2e8c  push eax 
005c2e8d  call dword ptr [0x5ea3e0] __vbaR4Var
005c2e93  push ecx 
005c2e94  fstp dword ptr [esp] 
005c2e97  push esi 
005c2e98  call dword ptr [edi + 0x2dc] 
005c2e9e  cmp eax, ebx 
005c2ea0  jge 0x5c2eb4 
005c2ea2  push 0x2dc 
005c2ea7  push 0x40cc6c 
005c2eac  push esi 
005c2ead  push eax 
005c2eae  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c2eb4  fld dword ptr [ebp - 0x108] 
005c2eba  call dword ptr [0x5ea4c0] __vbaFpI2
005c2ec0  lea ecx, [ebp - 0x94] 
005c2ec6  mov dword ptr [ebp - 0x24], eax 
005c2ec9  call dword ptr [0x5ea2d8] __vbaFreeVar
005c2ecf  fild dword ptr [0x5e01b0] 
005c2ed5  lea edi, [ebp - 0x108] 
005c2edb  push edi 
005c2edc  sub esp, 0x10 
005c2edf  fstp dword ptr [ebp - 0x2d8] 
005c2ee5  mov edx, dword ptr [esi] 
005c2ee7  mov ecx, 3 
005c2eec  mov dword ptr [ebp - 0xdc], ecx 
005c2ef2  mov dword ptr [ebp - 0xe4], ecx 
005c2ef8  mov dword ptr [ebp - 0xf4], ecx 
005c2efe  mov edi, esp 
005c2f00  mov dword ptr [edi], ecx 
005c2f02  mov ecx, dword ptr [ebp - 0xf0] 
005c2f08  mov dword ptr [edi + 4], ecx 
005c2f0b  mov eax, 1 
005c2f10  mov dword ptr [edi + 8], eax 
005c2f13  mov dword ptr [ebp - 0xec], eax 
005c2f19  mov eax, dword ptr [ebp - 0xe8] 
005c2f1f  mov dword ptr [edi + 0xc], eax 
005c2f22  mov eax, dword ptr [ebp - 0xe4] 
005c2f28  sub esp, 0x10 
005c2f2b  mov ecx, esp 
005c2f2d  mov dword ptr [ecx], eax 
005c2f2f  mov eax, dword ptr [ebp - 0xe0] 
005c2f35  mov dword ptr [ecx + 4], eax 
005c2f38  mov eax, dword ptr [ebp - 0xdc] 
005c2f3e  mov dword ptr [ecx + 8], eax 
005c2f41  mov eax, dword ptr [ebp - 0xd8] 
005c2f47  mov dword ptr [ecx + 0xc], eax 
005c2f4a  mov ecx, dword ptr [ebp - 0x2d8] 
005c2f50  push ecx 
005c2f51  push esi 
005c2f52  call dword ptr [edx + 0x2e0] 
005c2f58  cmp eax, ebx 
005c2f5a  jge 0x5c2f6e 
005c2f5c  push 0x2e0 
005c2f61  push 0x40cc6c 
005c2f66  push esi 
005c2f67  push eax 
005c2f68  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c2f6e  fld dword ptr [ebp - 0x108] 
005c2f74  fnstsw ax 
005c2f76  test al, 0xd 
005c2f78  jne 0x5c9e19 
005c2f7e  call dword ptr [0x5ea4c0] __vbaFpI2
005c2f84  mov edx, dword ptr [esi] 
005c2f86  lea edi, [ebp - 0x108] 
005c2f8c  push edi 
005c2f8d  sub esp, 0x10 
005c2f90  mov ecx, 3 
005c2f95  mov dword ptr [ebp - 0xdc], ecx 
005c2f9b  mov dword ptr [ebp - 0xe4], ecx 
005c2fa1  mov edi, esp 
005c2fa3  mov dword ptr [edi], ecx 
005c2fa5  mov dword ptr [ebp - 0xf4], ecx 
005c2fab  mov ecx, dword ptr [ebp - 0xf0] 
005c2fb1  mov dword ptr [ebp - 0x1c], eax 
005c2fb4  mov dword ptr [edi + 4], ecx 
005c2fb7  mov eax, 1 
005c2fbc  mov dword ptr [edi + 8], eax 
005c2fbf  mov dword ptr [ebp - 0xec], eax 
005c2fc5  mov eax, dword ptr [ebp - 0xe8] 
005c2fcb  mov dword ptr [edi + 0xc], eax 
005c2fce  mov eax, dword ptr [ebp - 0xe4] 
005c2fd4  sub esp, 0x10 
005c2fd7  mov ecx, esp 
005c2fd9  mov dword ptr [ecx], eax 
005c2fdb  mov eax, dword ptr [ebp - 0xe0] 
005c2fe1  mov dword ptr [ecx + 4], eax 
005c2fe4  mov eax, dword ptr [ebp - 0xdc] 
005c2fea  mov dword ptr [ecx + 8], eax 
005c2fed  mov eax, dword ptr [ebp - 0xd8] 
005c2ff3  push 0x44288000 
005c2ff8  push esi 
005c2ff9  mov dword ptr [ecx + 0xc], eax 
005c2ffc  call dword ptr [edx + 0x2dc] 
005c3002  cmp eax, ebx 
005c3004  jge 0x5c3018 
005c3006  push 0x2dc 
005c300b  push 0x40cc6c 
005c3010  push esi 
005c3011  push eax 
005c3012  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3018  fld dword ptr [ebp - 0x108] 
005c301e  call dword ptr [0x5ea4c0] __vbaFpI2
005c3024  mov ecx, dword ptr [esi] 
005c3026  lea edx, [ebp - 0x108] 
005c302c  push edx 
005c302d  sub esp, 0x10 
005c3030  mov edx, esp 
005c3032  mov edi, eax 
005c3034  mov eax, 3 
005c3039  mov dword ptr [edx], eax 
005c303b  mov dword ptr [ebp - 0xf4], eax 
005c3041  mov dword ptr [ebp - 0xdc], eax 
005c3047  mov dword ptr [ebp - 0xe4], eax 
005c304d  mov eax, dword ptr [ebp - 0xf0] 
005c3053  mov dword ptr [edx + 4], eax 
005c3056  mov dword ptr [ebp - 0xec], 1 
005c3060  mov eax, dword ptr [ebp - 0xec] 
005c3066  mov dword ptr [edx + 8], eax 
005c3069  mov eax, dword ptr [ebp - 0xe8] 
005c306f  mov dword ptr [edx + 0xc], eax 
005c3072  mov eax, dword ptr [ebp - 0xe4] 
005c3078  sub esp, 0x10 
005c307b  mov edx, esp 
005c307d  mov dword ptr [edx], eax 
005c307f  mov eax, dword ptr [ebp - 0xe0] 
005c3085  mov dword ptr [edx + 4], eax 
005c3088  mov eax, dword ptr [ebp - 0xdc] 
005c308e  mov dword ptr [edx + 8], eax 
005c3091  mov eax, dword ptr [ebp - 0xd8] 
005c3097  push 0x441fc000 
005c309c  push esi 
005c309d  mov dword ptr [edx + 0xc], eax 
005c30a0  call dword ptr [ecx + 0x2e0] 
005c30a6  cmp eax, ebx 
005c30a8  jge 0x5c3380 
005c30ae  jmp 0x5c336e 
005c30b3  cmp cx, 0x320 
005c30b8  jne 0x5c338c 
005c30be  lea edx, [ebp - 0x108] 
005c30c4  push edx 
005c30c5  sub esp, 0x10 
005c30c8  mov edi, dword ptr [esi] 
005c30ca  mov edx, esp 
005c30cc  mov ecx, 3 
005c30d1  mov dword ptr [edx], ecx 
005c30d3  mov dword ptr [ebp - 0xec], ecx 
005c30d9  mov dword ptr [ebp - 0xf4], ecx 
005c30df  mov dword ptr [ebp - 0x104], ecx 
005c30e5  mov ecx, dword ptr [ebp - 0x100] 
005c30eb  mov dword ptr [edx + 4], ecx 
005c30ee  mov eax, 1 
005c30f3  mov dword ptr [edx + 8], eax 
005c30f6  mov dword ptr [ebp - 0xfc], eax 
005c30fc  mov eax, dword ptr [ebp - 0xf8] 
005c3102  mov dword ptr [edx + 0xc], eax 
005c3105  mov edx, dword ptr [ebp - 0xf4] 
005c310b  mov eax, dword ptr [ebp - 0xf0] 
005c3111  sub esp, 0x10 
005c3114  mov ecx, esp 
005c3116  mov dword ptr [ecx], edx 
005c3118  mov edx, dword ptr [ebp - 0xec] 
005c311e  mov dword ptr [ecx + 4], eax 
005c3121  mov eax, dword ptr [ebp - 0xe8] 
005c3127  mov dword ptr [ecx + 8], edx 
005c312a  mov dword ptr [ecx + 0xc], eax 
005c312d  lea ecx, [ebp - 0xe4] 
005c3133  push ecx 
005c3134  push 0x5e01a0 
005c3139  lea edx, [ebp - 0x94] 
005c313f  push edx 
005c3140  mov dword ptr [ebp - 0xdc], 0x111 
005c314a  mov dword ptr [ebp - 0xe4], 2 
005c3154  call dword ptr [0x5ea4b0] __vbaVarAdd
005c315a  push eax 
005c315b  call dword ptr [0x5ea3e0] __vbaR4Var
005c3161  push ecx 
005c3162  fstp dword ptr [esp] 
005c3165  push esi 
005c3166  call dword ptr [edi + 0x2dc] 
005c316c  cmp eax, ebx 
005c316e  jge 0x5c3182 
005c3170  push 0x2dc 
005c3175  push 0x40cc6c 
005c317a  push esi 
005c317b  push eax 
005c317c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3182  fld dword ptr [ebp - 0x108] 
005c3188  call dword ptr [0x5ea4c0] __vbaFpI2
005c318e  lea ecx, [ebp - 0x94] 
005c3194  mov dword ptr [ebp - 0x24], eax 
005c3197  call dword ptr [0x5ea2d8] __vbaFreeVar
005c319d  fild dword ptr [0x5e01b0] 
005c31a3  lea edi, [ebp - 0x108] 
005c31a9  push edi 
005c31aa  sub esp, 0x10 
005c31ad  fstp dword ptr [ebp - 0x2dc] 
005c31b3  mov edx, dword ptr [esi] 
005c31b5  mov ecx, 3 
005c31ba  mov dword ptr [ebp - 0xdc], ecx 
005c31c0  mov dword ptr [ebp - 0xe4], ecx 
005c31c6  mov dword ptr [ebp - 0xf4], ecx 
005c31cc  mov edi, esp 
005c31ce  mov dword ptr [edi], ecx 
005c31d0  mov ecx, dword ptr [ebp - 0xf0] 
005c31d6  mov dword ptr [edi + 4], ecx 
005c31d9  mov eax, 1 
005c31de  mov dword ptr [edi + 8], eax 
005c31e1  mov dword ptr [ebp - 0xec], eax 
005c31e7  mov eax, dword ptr [ebp - 0xe8] 
005c31ed  mov dword ptr [edi + 0xc], eax 
005c31f0  mov eax, dword ptr [ebp - 0xe4] 
005c31f6  sub esp, 0x10 
005c31f9  mov ecx, esp 
005c31fb  mov dword ptr [ecx], eax 
005c31fd  mov eax, dword ptr [ebp - 0xe0] 
005c3203  mov dword ptr [ecx + 4], eax 
005c3206  mov eax, dword ptr [ebp - 0xdc] 
005c320c  mov dword ptr [ecx + 8], eax 
005c320f  mov eax, dword ptr [ebp - 0xd8] 
005c3215  mov dword ptr [ecx + 0xc], eax 
005c3218  mov ecx, dword ptr [ebp - 0x2dc] 
005c321e  push ecx 
005c321f  push esi 
005c3220  call dword ptr [edx + 0x2e0] 
005c3226  cmp eax, ebx 
005c3228  jge 0x5c323c 
005c322a  push 0x2e0 
005c322f  push 0x40cc6c 
005c3234  push esi 
005c3235  push eax 
005c3236  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c323c  fld dword ptr [ebp - 0x108] 
005c3242  call dword ptr [0x5ea4c0] __vbaFpI2
005c3248  mov edx, dword ptr [esi] 
005c324a  lea edi, [ebp - 0x108] 
005c3250  push edi 
005c3251  sub esp, 0x10 
005c3254  mov ecx, 3 
005c3259  mov dword ptr [ebp - 0xdc], ecx 
005c325f  mov dword ptr [ebp - 0xe4], ecx 
005c3265  mov edi, esp 
005c3267  mov dword ptr [edi], ecx 
005c3269  mov dword ptr [ebp - 0xf4], ecx 
005c326f  mov ecx, dword ptr [ebp - 0xf0] 
005c3275  mov dword ptr [ebp - 0x1c], eax 
005c3278  mov dword ptr [edi + 4], ecx 
005c327b  mov eax, 1 
005c3280  mov dword ptr [edi + 8], eax 
005c3283  mov dword ptr [ebp - 0xec], eax 
005c3289  mov eax, dword ptr [ebp - 0xe8] 
005c328f  mov dword ptr [edi + 0xc], eax 
005c3292  mov eax, dword ptr [ebp - 0xe4] 
005c3298  sub esp, 0x10 
005c329b  mov ecx, esp 
005c329d  mov dword ptr [ecx], eax 
005c329f  mov eax, dword ptr [ebp - 0xe0] 
005c32a5  mov dword ptr [ecx + 4], eax 
005c32a8  mov eax, dword ptr [ebp - 0xdc] 
005c32ae  mov dword ptr [ecx + 8], eax 
005c32b1  mov eax, dword ptr [ebp - 0xd8] 
005c32b7  push 0x4403c000 
005c32bc  push esi 
005c32bd  mov dword ptr [ecx + 0xc], eax 
005c32c0  call dword ptr [edx + 0x2dc] 
005c32c6  cmp eax, ebx 
005c32c8  jge 0x5c32dc 
005c32ca  push 0x2dc 
005c32cf  push 0x40cc6c 
005c32d4  push esi 
005c32d5  push eax 
005c32d6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c32dc  fld dword ptr [ebp - 0x108] 
005c32e2  call dword ptr [0x5ea4c0] __vbaFpI2
005c32e8  mov ecx, dword ptr [esi] 
005c32ea  lea edx, [ebp - 0x108] 
005c32f0  push edx 
005c32f1  sub esp, 0x10 
005c32f4  mov edx, esp 
005c32f6  mov edi, eax 
005c32f8  mov eax, 3 
005c32fd  mov dword ptr [edx], eax 
005c32ff  mov dword ptr [ebp - 0xf4], eax 
005c3305  mov dword ptr [ebp - 0xdc], eax 
005c330b  mov dword ptr [ebp - 0xe4], eax 
005c3311  mov eax, dword ptr [ebp - 0xf0] 
005c3317  mov dword ptr [edx + 4], eax 
005c331a  mov dword ptr [ebp - 0xec], 1 
005c3324  mov eax, dword ptr [ebp - 0xec] 
005c332a  mov dword ptr [edx + 8], eax 
005c332d  mov eax, dword ptr [ebp - 0xe8] 
005c3333  mov dword ptr [edx + 0xc], eax 
005c3336  mov eax, dword ptr [ebp - 0xe4] 
005c333c  sub esp, 0x10 
005c333f  mov edx, esp 
005c3341  mov dword ptr [edx], eax 
005c3343  mov eax, dword ptr [ebp - 0xe0] 
005c3349  mov dword ptr [edx + 4], eax 
005c334c  mov eax, dword ptr [ebp - 0xdc] 
005c3352  mov dword ptr [edx + 8], eax 
005c3355  mov eax, dword ptr [ebp - 0xd8] 
005c335b  push 0x43f98000 
005c3360  push esi 
005c3361  mov dword ptr [edx + 0xc], eax 
005c3364  call dword ptr [ecx + 0x2e0] 
005c336a  cmp eax, ebx 
005c336c  jge 0x5c3380 
005c336e  push 0x2e0 
005c3373  push 0x40cc6c 
005c3378  push esi 
005c3379  push eax 
005c337a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3380  fld dword ptr [ebp - 0x108] 
005c3386  call dword ptr [0x5ea4c0] __vbaFpI2
005c338c  mov word ptr [ebp - 0xfc], ax 
005c3393  sub esp, 0x10 
005c3396  mov ecx, 2 
005c339b  mov eax, ecx 
005c339d  mov dword ptr [ebp - 0x104], eax 
005c33a3  mov word ptr [ebp - 0xec], di 
005c33aa  mov dx, word ptr [ebp - 0x1c] 
005c33ae  mov edi, esp 
005c33b0  mov dword ptr [edi], eax 
005c33b2  mov eax, dword ptr [ebp - 0x100] 
005c33b8  mov dword ptr [edi + 4], eax 
005c33bb  mov eax, dword ptr [ebp - 0xfc] 
005c33c1  mov dword ptr [edi + 8], eax 
005c33c4  mov eax, dword ptr [ebp - 0xf8] 
005c33ca  mov dword ptr [edi + 0xc], eax 
005c33cd  mov dword ptr [ebp - 0xf4], ecx 
005c33d3  mov dword ptr [ebp - 0xe4], ecx 
005c33d9  sub esp, 0x10 
005c33dc  mov eax, esp 
005c33de  mov dword ptr [eax], ecx 
005c33e0  mov ecx, dword ptr [ebp - 0xf0] 
005c33e6  mov dword ptr [eax + 4], ecx 
005c33e9  mov ecx, dword ptr [ebp - 0xec] 
005c33ef  mov dword ptr [eax + 8], ecx 
005c33f2  mov ecx, dword ptr [ebp - 0xe8] 
005c33f8  mov dword ptr [eax + 0xc], ecx 
005c33fb  mov ecx, dword ptr [ebp - 0xe4] 
005c3401  sub esp, 0x10 
005c3404  mov eax, esp 
005c3406  mov dword ptr [eax], ecx 
005c3408  mov ecx, dword ptr [ebp - 0xe0] 
005c340e  mov dword ptr [eax + 4], ecx 
005c3411  mov word ptr [ebp - 0xdc], dx 
005c3418  mov ecx, dword ptr [ebp - 0xdc] 
005c341e  mov edx, dword ptr [esi] 
005c3420  mov dword ptr [eax + 8], ecx 
005c3423  mov ecx, dword ptr [ebp - 0xd8] 
005c3429  mov dword ptr [eax + 0xc], ecx 
005c342c  movsx eax, word ptr [ebp - 0x24] 
005c3430  mov dword ptr [ebp - 0x2e0], eax 
005c3436  fild dword ptr [ebp - 0x2e0] 
005c343c  fstp dword ptr [ebp - 0x2e4] 
005c3442  mov ecx, dword ptr [ebp - 0x2e4] 
005c3448  push ecx 
005c3449  push esi 
005c344a  call dword ptr [edx + 0x2a4] 
005c3450  cmp eax, ebx 
005c3452  jge 0x5c3466 
005c3454  push 0x2a4 
005c3459  push 0x40cc6c 
005c345e  push esi 
005c345f  push eax 
005c3460  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3466  push 0x40c8f8 
005c346b  push esi 
005c346c  call dword ptr [0x5ea4ec] __vbaCastObj
005c3472  mov edi, dword ptr [0x5ea358] 
005c3478  push eax 
005c3479  lea edx, [ebp - 0x6c] 
005c347c  push edx 
005c347d  call edi 
005c347f  lea eax, [ebp - 0x6c] 
005c3482  push eax 
005c3483  lea ecx, [ebp - 0x94] 
005c3489  push ecx 
005c348a  call 0x5acab0 
005c348f  lea ecx, [ebp - 0x6c] 
005c3492  call dword ptr [0x5ea514] __vbaFreeObj
005c3498  lea ecx, [ebp - 0x94] 
005c349e  call dword ptr [0x5ea2d8] __vbaFreeVar
005c34a4  cmp dword ptr [0x5e136c], ebx 
005c34aa  jne 0x5c34bc 
005c34ac  push 0x5e136c 
005c34b1  push 0x40c8e8 
005c34b6  call dword ptr [0x5ea460] __vbaNew2
005c34bc  mov ebx, dword ptr [0x5e136c] 
005c34c2  xor edx, edx 
005c34c4  mov dx, word ptr [0x5e0088] 
005c34cb  push 0x412b78 
005c34d0  mov dword ptr [ebp - 0x10c], ebx 
005c34d6  push edx 
005c34d7  call dword ptr [0x5ea2b8] __vbaStrI2
005c34dd  mov edx, eax 
005c34df  lea ecx, [ebp - 0x5c] 
005c34e2  call dword ptr [0x5ea4e8] __vbaStrMove
005c34e8  push eax 
005c34e9  call dword ptr [0x5ea318] __vbaStrCat
005c34ef  mov dword ptr [ebp - 0x8c], eax 
005c34f5  lea eax, [ebp - 0x6c] 
005c34f8  push eax 
005c34f9  lea ecx, [ebp - 0x34] 
005c34fc  mov dword ptr [ebp - 0x94], 8 
005c3506  mov ebx, dword ptr [ebx] 
005c3508  push ecx 
005c3509  call dword ptr [0x5ea450] __vbaI2Var
005c350f  mov ecx, dword ptr [ebp - 0x90] 
005c3515  mov dword ptr [ebp - 0x2e8], ebx 
005c351b  mov ebx, dword ptr [ebp - 0x10c] 
005c3521  push eax 
005c3522  mov eax, dword ptr [ebp - 0x94] 
005c3528  sub esp, 0x10 
005c352b  mov edx, esp 
005c352d  mov dword ptr [edx], eax 
005c352f  mov eax, dword ptr [ebp - 0x8c] 
005c3535  mov dword ptr [edx + 4], ecx 
005c3538  mov ecx, dword ptr [ebp - 0x88] 
005c353e  mov dword ptr [edx + 8], eax 
005c3541  mov dword ptr [edx + 0xc], ecx 
005c3544  mov edx, dword ptr [ebp - 0x2e8] 
005c354a  push ebx 
005c354b  call dword ptr [edx + 0x34] 
005c354e  test eax, eax 
005c3550  jge 0x5c3561 
005c3552  push 0x34 
005c3554  push 0x40c8d8 
005c3559  push ebx 
005c355a  push eax 
005c355b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3561  mov eax, dword ptr [ebp - 0x6c] 
005c3564  mov ebx, dword ptr [esi] 
005c3566  push eax 
005c3567  lea eax, [ebp - 0x70] 
005c356a  push eax 
005c356b  mov dword ptr [ebp - 0x6c], 0 
005c3572  call edi 
005c3574  push eax 
005c3575  push esi 
005c3576  call dword ptr [ebx + 0x154] 
005c357c  test eax, eax 
005c357e  jge 0x5c3592 
005c3580  push 0x154 
005c3585  push 0x40cc6c 
005c358a  push esi 
005c358b  push eax 
005c358c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3592  lea ecx, [ebp - 0x5c] 
005c3595  call dword ptr [0x5ea510] __vbaFreeStr
005c359b  lea ecx, [ebp - 0x70] 
005c359e  call dword ptr [0x5ea514] __vbaFreeObj
005c35a4  lea ecx, [ebp - 0x94] 
005c35aa  call dword ptr [0x5ea2d8] __vbaFreeVar
005c35b0  mov ecx, dword ptr [esi] 
005c35b2  push esi 
005c35b3  call dword ptr [ecx + 0x320] 
005c35b9  push eax 
005c35ba  lea edx, [ebp - 0x74] 
005c35bd  push edx 
005c35be  call edi 
005c35c0  mov dword ptr [ebp - 0x114], eax 
005c35c6  mov eax, dword ptr [0x5e136c] 
005c35cb  test eax, eax 
005c35cd  jne 0x5c35df 
005c35cf  push 0x5e136c 
005c35d4  push 0x40c8e8 
005c35d9  call dword ptr [0x5ea460] __vbaNew2
005c35df  mov ebx, dword ptr [0x5e136c] 
005c35e5  xor eax, eax 
005c35e7  mov ax, word ptr [0x5e0088] 
005c35ed  push 0x4112e0 
005c35f2  mov dword ptr [ebp - 0x10c], ebx 
005c35f8  push eax 
005c35f9  call dword ptr [0x5ea2b8] __vbaStrI2
005c35ff  mov edx, eax 
005c3601  lea ecx, [ebp - 0x5c] 
005c3604  call dword ptr [0x5ea4e8] __vbaStrMove
005c360a  push eax 
005c360b  call dword ptr [0x5ea318] __vbaStrCat
005c3611  mov edx, eax 
005c3613  lea ecx, [ebp - 0x60] 
005c3616  call dword ptr [0x5ea4e8] __vbaStrMove
005c361c  push eax 
005c361d  push 0x412b9c 
005c3622  call dword ptr [0x5ea318] __vbaStrCat
005c3628  lea ecx, [ebp - 0x6c] 
005c362b  push ecx 
005c362c  lea edx, [ebp - 0x34] 
005c362f  mov dword ptr [ebp - 0x8c], eax 
005c3635  mov dword ptr [ebp - 0x94], 8 
005c363f  mov ebx, dword ptr [ebx] 
005c3641  push edx 
005c3642  call dword ptr [0x5ea450] __vbaI2Var
005c3648  mov ecx, dword ptr [ebp - 0x94] 
005c364e  mov edx, dword ptr [ebp - 0x90] 
005c3654  mov dword ptr [ebp - 0x2ec], ebx 
005c365a  mov ebx, dword ptr [ebp - 0x10c] 
005c3660  push eax 
005c3661  sub esp, 0x10 
005c3664  mov eax, esp 
005c3666  mov dword ptr [eax], ecx 
005c3668  mov ecx, dword ptr [ebp - 0x8c] 
005c366e  mov dword ptr [eax + 4], edx 
005c3671  mov edx, dword ptr [ebp - 0x88] 
005c3677  mov dword ptr [eax + 8], ecx 
005c367a  mov dword ptr [eax + 0xc], edx 
005c367d  mov eax, dword ptr [ebp - 0x2ec] 
005c3683  push ebx 
005c3684  call dword ptr [eax + 0x34] 
005c3687  test eax, eax 
005c3689  jge 0x5c369a 
005c368b  push 0x34 
005c368d  push 0x40c8d8 
005c3692  push ebx 
005c3693  push eax 
005c3694  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c369a  mov eax, dword ptr [ebp - 0x6c] 
005c369d  mov ecx, dword ptr [ebp - 0x114] 
005c36a3  push eax 
005c36a4  lea edx, [ebp - 0x70] 
005c36a7  mov dword ptr [ebp - 0x6c], 0 
005c36ae  mov ebx, dword ptr [ecx] 
005c36b0  push edx 
005c36b1  call edi 
005c36b3  push eax 
005c36b4  mov dword ptr [ebp - 0x2f0], ebx 
005c36ba  mov ebx, dword ptr [ebp - 0x114] 
005c36c0  mov eax, dword ptr [ebp - 0x2f0] 
005c36c6  push ebx 
005c36c7  call dword ptr [eax + 0x64] 
005c36ca  test eax, eax 
005c36cc  jge 0x5c36dd 
005c36ce  push 0x64 
005c36d0  push 0x40d8e0 
005c36d5  push ebx 
005c36d6  push eax 
005c36d7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c36dd  lea ecx, [ebp - 0x60] 
005c36e0  push ecx 
005c36e1  lea edx, [ebp - 0x5c] 
005c36e4  push edx 
005c36e5  mov ebx, 2 
005c36ea  push ebx 
005c36eb  call dword ptr [0x5ea484] __vbaFreeStrList
005c36f1  add esp, 0xc 
005c36f4  lea eax, [ebp - 0x74] 
005c36f7  push eax 
005c36f8  lea ecx, [ebp - 0x70] 
005c36fb  push ecx 
005c36fc  push ebx 
005c36fd  call dword ptr [0x5ea300] __vbaFreeObjList
005c3703  add esp, 0xc 
005c3706  lea ecx, [ebp - 0x94] 
005c370c  call dword ptr [0x5ea2d8] __vbaFreeVar
005c3712  mov eax, 1 
005c3717  mov dword ptr [ebp - 0xdc], eax 
005c371d  mov dword ptr [ebp - 0xfc], eax 
005c3723  lea edx, [ebp - 0xe4] 
005c3729  push edx 
005c372a  lea eax, [ebp - 0xf4] 
005c3730  push eax 
005c3731  lea ecx, [ebp - 0x104] 
005c3737  push ecx 
005c3738  lea edx, [ebp - 0x148] 
005c373e  push edx 
005c373f  lea eax, [ebp - 0x138] 
005c3745  push eax 
005c3746  lea ecx, [ebp - 0x44] 
005c3749  push ecx 
005c374a  mov dword ptr [ebp - 0xe4], ebx 
005c3750  mov dword ptr [ebp - 0xec], 5 
005c375a  mov dword ptr [ebp - 0xf4], ebx 
005c3760  mov dword ptr [ebp - 0x104], ebx 
005c3766  call dword ptr [0x5ea340] __vbaVarForInit
005c376c  test eax, eax 
005c376e  mov eax, dword ptr [0x5e136c] 
005c3773  je 0x5c398a 
005c3779  test eax, eax 
005c377b  jne 0x5c378d 
005c377d  push 0x5e136c 
005c3782  push 0x40c8e8 
005c3787  call dword ptr [0x5ea460] __vbaNew2
005c378d  mov edx, dword ptr [0x5e136c] 
005c3793  xor eax, eax 
005c3795  mov ax, word ptr [0x5e0088] 
005c379b  push 0x40c93c 
005c37a0  mov dword ptr [ebp - 0x10c], edx 
005c37a6  push eax 
005c37a7  call dword ptr [0x5ea2b8] __vbaStrI2
005c37ad  mov ebx, dword ptr [0x5ea4e8] 
005c37b3  mov edx, eax 
005c37b5  lea ecx, [ebp - 0x5c] 
005c37b8  call ebx 
005c37ba  push eax 
005c37bb  call dword ptr [0x5ea318] __vbaStrCat
005c37c1  mov edx, eax 
005c37c3  lea ecx, [ebp - 0x60] 
005c37c6  call ebx 
005c37c8  push eax 
005c37c9  push 0x412bb0 
005c37ce  call dword ptr [0x5ea318] __vbaStrCat
005c37d4  mov edx, eax 
005c37d6  lea ecx, [ebp - 0x64] 
005c37d9  call ebx 
005c37db  push eax 
005c37dc  lea ecx, [ebp - 0x44] 
005c37df  push ecx 
005c37e0  call dword ptr [0x5ea308] __vbaStrErrVarCopy
005c37e6  mov edx, eax 
005c37e8  lea ecx, [ebp - 0x68] 
005c37eb  call ebx 
005c37ed  push eax 
005c37ee  call dword ptr [0x5ea318] __vbaStrCat
005c37f4  mov edx, dword ptr [ebp - 0x10c] 
005c37fa  mov dword ptr [ebp - 0x8c], eax 
005c3800  lea eax, [ebp - 0x6c] 
005c3803  push eax 
005c3804  lea ecx, [ebp - 0x34] 
005c3807  mov dword ptr [ebp - 0x94], 8 
005c3811  mov ebx, dword ptr [edx] 
005c3813  push ecx 
005c3814  call dword ptr [0x5ea450] __vbaI2Var
005c381a  mov ecx, dword ptr [ebp - 0x90] 
005c3820  mov dword ptr [ebp - 0x2f4], ebx 
005c3826  mov ebx, dword ptr [ebp - 0x10c] 
005c382c  push eax 
005c382d  mov eax, dword ptr [ebp - 0x94] 
005c3833  sub esp, 0x10 
005c3836  mov edx, esp 
005c3838  mov dword ptr [edx], eax 
005c383a  mov eax, dword ptr [ebp - 0x8c] 
005c3840  mov dword ptr [edx + 4], ecx 
005c3843  mov ecx, dword ptr [ebp - 0x88] 
005c3849  mov dword ptr [edx + 8], eax 
005c384c  mov dword ptr [edx + 0xc], ecx 
005c384f  mov edx, dword ptr [ebp - 0x2f4] 
005c3855  push ebx 
005c3856  call dword ptr [edx + 0x34] 
005c3859  test eax, eax 
005c385b  jge 0x5c386c 
005c385d  push 0x34 
005c385f  push 0x40c8d8 
005c3864  push ebx 
005c3865  push eax 
005c3866  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c386c  mov eax, dword ptr [esi] 
005c386e  push 0x40c928 
005c3873  push 0 
005c3875  push 4 
005c3877  push esi 
005c3878  call dword ptr [eax + 0x358] 
005c387e  push eax 
005c387f  lea ecx, [ebp - 0x70] 
005c3882  push ecx 
005c3883  call edi 
005c3885  push eax 
005c3886  lea edx, [ebp - 0xa4] 
005c388c  push edx 
005c388d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c3893  add esp, 0x10 
005c3896  push eax 
005c3897  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c389d  push eax 
005c389e  lea eax, [ebp - 0x74] 
005c38a1  push eax 
005c38a2  call edi 
005c38a4  mov ebx, eax 
005c38a6  mov eax, dword ptr [ebp - 0x6c] 
005c38a9  mov dword ptr [ebp - 0xbc], eax 
005c38af  lea edx, [ebp - 0x78] 
005c38b2  push edx 
005c38b3  lea eax, [ebp - 0xc4] 
005c38b9  push eax 
005c38ba  lea edx, [ebp - 0xb4] 
005c38c0  push edx 
005c38c1  lea eax, [ebp - 0x44] 
005c38c4  push eax 
005c38c5  mov dword ptr [ebp - 0x6c], 0 
005c38cc  mov dword ptr [ebp - 0xc4], 9 
005c38d6  mov dword ptr [ebp - 0xac], 0x80020004 
005c38e0  mov dword ptr [ebp - 0xb4], 0xa 
005c38ea  mov ecx, dword ptr [ebx] 
005c38ec  push ebx 
005c38ed  call dword ptr [ecx + 0x2c] 
005c38f0  test eax, eax 
005c38f2  jge 0x5c3903 
005c38f4  push 0x2c 
005c38f6  push 0x40c928 
005c38fb  push ebx 
005c38fc  push eax 
005c38fd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3903  mov eax, dword ptr [ebp - 0x78] 
005c3906  push eax 
005c3907  lea ecx, [ebp - 0x58] 
005c390a  push ecx 
005c390b  mov dword ptr [ebp - 0x78], 0 
005c3912  call dword ptr [0x5ea478] __vbaVarSetObj
005c3918  lea edx, [ebp - 0x68] 
005c391b  push edx 
005c391c  lea eax, [ebp - 0x64] 
005c391f  push eax 
005c3920  lea ecx, [ebp - 0x60] 
005c3923  push ecx 
005c3924  lea edx, [ebp - 0x5c] 
005c3927  push edx 
005c3928  push 4 
005c392a  call dword ptr [0x5ea484] __vbaFreeStrList
005c3930  add esp, 0x14 
005c3933  lea eax, [ebp - 0x74] 
005c3936  push eax 
005c3937  lea ecx, [ebp - 0x70] 
005c393a  push ecx 
005c393b  push 2 
005c393d  call dword ptr [0x5ea300] __vbaFreeObjList
005c3943  add esp, 0xc 
005c3946  lea edx, [ebp - 0xc4] 
005c394c  push edx 
005c394d  lea eax, [ebp - 0xb4] 
005c3953  push eax 
005c3954  lea ecx, [ebp - 0xa4] 
005c395a  push ecx 
005c395b  lea edx, [ebp - 0x94] 
005c3961  push edx 
005c3962  push 4 
005c3964  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c396a  add esp, 0x14 
005c396d  lea eax, [ebp - 0x148] 
005c3973  push eax 
005c3974  lea ecx, [ebp - 0x138] 
005c397a  push ecx 
005c397b  lea edx, [ebp - 0x44] 
005c397e  push edx 
005c397f  call dword ptr [0x5ea508] __vbaVarForNext
005c3985  jmp 0x5c376c 
005c398a  test eax, eax 
005c398c  jne 0x5c399e 
005c398e  push 0x5e136c 
005c3993  push 0x40c8e8 
005c3998  call dword ptr [0x5ea460] __vbaNew2
005c399e  mov ebx, dword ptr [0x5e136c] 
005c39a4  xor eax, eax 
005c39a6  mov ax, word ptr [0x5e0088] 
005c39ac  push 0x40c93c 
005c39b1  mov dword ptr [ebp - 0x10c], ebx 
005c39b7  push eax 
005c39b8  call dword ptr [0x5ea2b8] __vbaStrI2
005c39be  mov edx, eax 
005c39c0  lea ecx, [ebp - 0x5c] 
005c39c3  call dword ptr [0x5ea4e8] __vbaStrMove
005c39c9  push eax 
005c39ca  call dword ptr [0x5ea318] __vbaStrCat
005c39d0  mov edx, eax 
005c39d2  lea ecx, [ebp - 0x60] 
005c39d5  call dword ptr [0x5ea4e8] __vbaStrMove
005c39db  push eax 
005c39dc  push 0x412bc4 
005c39e1  call dword ptr [0x5ea318] __vbaStrCat
005c39e7  lea ecx, [ebp - 0x6c] 
005c39ea  push ecx 
005c39eb  lea edx, [ebp - 0x34] 
005c39ee  mov dword ptr [ebp - 0x8c], eax 
005c39f4  mov dword ptr [ebp - 0x94], 8 
005c39fe  mov ebx, dword ptr [ebx] 
005c3a00  push edx 
005c3a01  call dword ptr [0x5ea450] __vbaI2Var
005c3a07  mov ecx, dword ptr [ebp - 0x94] 
005c3a0d  mov edx, dword ptr [ebp - 0x90] 
005c3a13  mov dword ptr [ebp - 0x2f8], ebx 
005c3a19  mov ebx, dword ptr [ebp - 0x10c] 
005c3a1f  push eax 
005c3a20  sub esp, 0x10 
005c3a23  mov eax, esp 
005c3a25  mov dword ptr [eax], ecx 
005c3a27  mov ecx, dword ptr [ebp - 0x8c] 
005c3a2d  mov dword ptr [eax + 4], edx 
005c3a30  mov edx, dword ptr [ebp - 0x88] 
005c3a36  mov dword ptr [eax + 8], ecx 
005c3a39  mov dword ptr [eax + 0xc], edx 
005c3a3c  mov eax, dword ptr [ebp - 0x2f8] 
005c3a42  push ebx 
005c3a43  call dword ptr [eax + 0x34] 
005c3a46  test eax, eax 
005c3a48  jge 0x5c3a59 
005c3a4a  push 0x34 
005c3a4c  push 0x40c8d8 
005c3a51  push ebx 
005c3a52  push eax 
005c3a53  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3a59  mov ecx, dword ptr [esi] 
005c3a5b  push 0x40c928 
005c3a60  push 0 
005c3a62  push 4 
005c3a64  push esi 
005c3a65  call dword ptr [ecx + 0x358] 
005c3a6b  push eax 
005c3a6c  lea edx, [ebp - 0x70] 
005c3a6f  push edx 
005c3a70  call edi 
005c3a72  push eax 
005c3a73  lea eax, [ebp - 0xa4] 
005c3a79  push eax 
005c3a7a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c3a80  add esp, 0x10 
005c3a83  push eax 
005c3a84  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c3a8a  push eax 
005c3a8b  lea ecx, [ebp - 0x74] 
005c3a8e  push ecx 
005c3a8f  call edi 
005c3a91  mov ebx, eax 
005c3a93  mov eax, dword ptr [ebp - 0x6c] 
005c3a96  mov dword ptr [ebp - 0xcc], eax 
005c3a9c  lea eax, [ebp - 0x78] 
005c3a9f  push eax 
005c3aa0  lea ecx, [ebp - 0xd4] 
005c3aa6  push ecx 
005c3aa7  lea eax, [ebp - 0xc4] 
005c3aad  push eax 
005c3aae  lea ecx, [ebp - 0xb4] 
005c3ab4  push ecx 
005c3ab5  mov dword ptr [ebp - 0x6c], 0 
005c3abc  mov dword ptr [ebp - 0xd4], 9 
005c3ac6  mov dword ptr [ebp - 0xbc], 0x80020004 
005c3ad0  mov dword ptr [ebp - 0xc4], 0xa 
005c3ada  mov dword ptr [ebp - 0xac], 6 
005c3ae4  mov dword ptr [ebp - 0xb4], 2 
005c3aee  mov edx, dword ptr [ebx] 
005c3af0  push ebx 
005c3af1  call dword ptr [edx + 0x2c] 
005c3af4  test eax, eax 
005c3af6  jge 0x5c3b07 
005c3af8  push 0x2c 
005c3afa  push 0x40c928 
005c3aff  push ebx 
005c3b00  push eax 
005c3b01  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3b07  mov eax, dword ptr [ebp - 0x78] 
005c3b0a  push eax 
005c3b0b  lea edx, [ebp - 0x58] 
005c3b0e  push edx 
005c3b0f  mov dword ptr [ebp - 0x78], 0 
005c3b16  call dword ptr [0x5ea478] __vbaVarSetObj
005c3b1c  lea eax, [ebp - 0x60] 
005c3b1f  push eax 
005c3b20  lea ecx, [ebp - 0x5c] 
005c3b23  push ecx 
005c3b24  push 2 
005c3b26  call dword ptr [0x5ea484] __vbaFreeStrList
005c3b2c  add esp, 0xc 
005c3b2f  lea edx, [ebp - 0x74] 
005c3b32  push edx 
005c3b33  lea eax, [ebp - 0x70] 
005c3b36  push eax 
005c3b37  push 2 
005c3b39  call dword ptr [0x5ea300] __vbaFreeObjList
005c3b3f  add esp, 0xc 
005c3b42  lea ecx, [ebp - 0xd4] 
005c3b48  push ecx 
005c3b49  lea edx, [ebp - 0xc4] 
005c3b4f  push edx 
005c3b50  lea eax, [ebp - 0xb4] 
005c3b56  push eax 
005c3b57  lea ecx, [ebp - 0xa4] 
005c3b5d  push ecx 
005c3b5e  lea edx, [ebp - 0x94] 
005c3b64  push edx 
005c3b65  push 5 
005c3b67  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c3b6d  mov eax, dword ptr [0x5e136c] 
005c3b72  add esp, 0x18 
005c3b75  test eax, eax 
005c3b77  jne 0x5c3b89 
005c3b79  push 0x5e136c 
005c3b7e  push 0x40c8e8 
005c3b83  call dword ptr [0x5ea460] __vbaNew2
005c3b89  mov ebx, dword ptr [0x5e136c] 
005c3b8f  xor eax, eax 
005c3b91  mov ax, word ptr [0x5e0088] 
005c3b97  push 0x40c93c 
005c3b9c  mov dword ptr [ebp - 0x10c], ebx 
005c3ba2  push eax 
005c3ba3  call dword ptr [0x5ea2b8] __vbaStrI2
005c3ba9  mov edx, eax 
005c3bab  lea ecx, [ebp - 0x5c] 
005c3bae  call dword ptr [0x5ea4e8] __vbaStrMove
005c3bb4  push eax 
005c3bb5  call dword ptr [0x5ea318] __vbaStrCat
005c3bbb  mov edx, eax 
005c3bbd  lea ecx, [ebp - 0x60] 
005c3bc0  call dword ptr [0x5ea4e8] __vbaStrMove
005c3bc6  push eax 
005c3bc7  push 0x412be4 
005c3bcc  call dword ptr [0x5ea318] __vbaStrCat
005c3bd2  lea ecx, [ebp - 0x6c] 
005c3bd5  push ecx 
005c3bd6  lea edx, [ebp - 0x34] 
005c3bd9  mov dword ptr [ebp - 0x8c], eax 
005c3bdf  mov dword ptr [ebp - 0x94], 8 
005c3be9  mov ebx, dword ptr [ebx] 
005c3beb  push edx 
005c3bec  call dword ptr [0x5ea450] __vbaI2Var
005c3bf2  mov ecx, dword ptr [ebp - 0x94] 
005c3bf8  mov edx, dword ptr [ebp - 0x90] 
005c3bfe  mov dword ptr [ebp - 0x2fc], ebx 
005c3c04  mov ebx, dword ptr [ebp - 0x10c] 
005c3c0a  push eax 
005c3c0b  sub esp, 0x10 
005c3c0e  mov eax, esp 
005c3c10  mov dword ptr [eax], ecx 
005c3c12  mov ecx, dword ptr [ebp - 0x8c] 
005c3c18  mov dword ptr [eax + 4], edx 
005c3c1b  mov edx, dword ptr [ebp - 0x88] 
005c3c21  mov dword ptr [eax + 8], ecx 
005c3c24  mov dword ptr [eax + 0xc], edx 
005c3c27  mov eax, dword ptr [ebp - 0x2fc] 
005c3c2d  push ebx 
005c3c2e  call dword ptr [eax + 0x34] 
005c3c31  test eax, eax 
005c3c33  jge 0x5c3c44 
005c3c35  push 0x34 
005c3c37  push 0x40c8d8 
005c3c3c  push ebx 
005c3c3d  push eax 
005c3c3e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3c44  mov ecx, dword ptr [esi] 
005c3c46  push 0x40c928 
005c3c4b  push 0 
005c3c4d  push 4 
005c3c4f  push esi 
005c3c50  call dword ptr [ecx + 0x358] 
005c3c56  push eax 
005c3c57  lea edx, [ebp - 0x70] 
005c3c5a  push edx 
005c3c5b  call edi 
005c3c5d  push eax 
005c3c5e  lea eax, [ebp - 0xa4] 
005c3c64  push eax 
005c3c65  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c3c6b  add esp, 0x10 
005c3c6e  push eax 
005c3c6f  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c3c75  push eax 
005c3c76  lea ecx, [ebp - 0x74] 
005c3c79  push ecx 
005c3c7a  call edi 
005c3c7c  mov ebx, eax 
005c3c7e  mov eax, dword ptr [ebp - 0x6c] 
005c3c81  mov dword ptr [ebp - 0xcc], eax 
005c3c87  lea eax, [ebp - 0x78] 
005c3c8a  push eax 
005c3c8b  lea ecx, [ebp - 0xd4] 
005c3c91  push ecx 
005c3c92  lea eax, [ebp - 0xc4] 
005c3c98  push eax 
005c3c99  lea ecx, [ebp - 0xb4] 
005c3c9f  push ecx 
005c3ca0  mov dword ptr [ebp - 0x6c], 0 
005c3ca7  mov dword ptr [ebp - 0xd4], 9 
005c3cb1  mov dword ptr [ebp - 0xbc], 0x80020004 
005c3cbb  mov dword ptr [ebp - 0xc4], 0xa 
005c3cc5  mov dword ptr [ebp - 0xac], 7 
005c3ccf  mov dword ptr [ebp - 0xb4], 2 
005c3cd9  mov edx, dword ptr [ebx] 
005c3cdb  push ebx 
005c3cdc  call dword ptr [edx + 0x2c] 
005c3cdf  test eax, eax 
005c3ce1  jge 0x5c3cf2 
005c3ce3  push 0x2c 
005c3ce5  push 0x40c928 
005c3cea  push ebx 
005c3ceb  push eax 
005c3cec  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3cf2  mov eax, dword ptr [ebp - 0x78] 
005c3cf5  push eax 
005c3cf6  lea edx, [ebp - 0x58] 
005c3cf9  push edx 
005c3cfa  mov dword ptr [ebp - 0x78], 0 
005c3d01  call dword ptr [0x5ea478] __vbaVarSetObj
005c3d07  lea eax, [ebp - 0x60] 
005c3d0a  push eax 
005c3d0b  lea ecx, [ebp - 0x5c] 
005c3d0e  push ecx 
005c3d0f  push 2 
005c3d11  call dword ptr [0x5ea484] __vbaFreeStrList
005c3d17  add esp, 0xc 
005c3d1a  lea edx, [ebp - 0x74] 
005c3d1d  push edx 
005c3d1e  lea eax, [ebp - 0x70] 
005c3d21  push eax 
005c3d22  push 2 
005c3d24  call dword ptr [0x5ea300] __vbaFreeObjList
005c3d2a  add esp, 0xc 
005c3d2d  lea ecx, [ebp - 0xd4] 
005c3d33  push ecx 
005c3d34  lea edx, [ebp - 0xc4] 
005c3d3a  push edx 
005c3d3b  lea eax, [ebp - 0xb4] 
005c3d41  push eax 
005c3d42  lea ecx, [ebp - 0xa4] 
005c3d48  push ecx 
005c3d49  lea edx, [ebp - 0x94] 
005c3d4f  push edx 
005c3d50  push 5 
005c3d52  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c3d58  mov eax, dword ptr [0x5e136c] 
005c3d5d  add esp, 0x18 
005c3d60  test eax, eax 
005c3d62  jne 0x5c3d74 
005c3d64  push 0x5e136c 
005c3d69  push 0x40c8e8 
005c3d6e  call dword ptr [0x5ea460] __vbaNew2
005c3d74  mov ebx, dword ptr [0x5e136c] 
005c3d7a  xor eax, eax 
005c3d7c  mov ax, word ptr [0x5e0088] 
005c3d82  push 0x40c93c 
005c3d87  mov dword ptr [ebp - 0x10c], ebx 
005c3d8d  push eax 
005c3d8e  call dword ptr [0x5ea2b8] __vbaStrI2
005c3d94  mov edx, eax 
005c3d96  lea ecx, [ebp - 0x5c] 
005c3d99  call dword ptr [0x5ea4e8] __vbaStrMove
005c3d9f  push eax 
005c3da0  call dword ptr [0x5ea318] __vbaStrCat
005c3da6  mov edx, eax 
005c3da8  lea ecx, [ebp - 0x60] 
005c3dab  call dword ptr [0x5ea4e8] __vbaStrMove
005c3db1  push eax 
005c3db2  push 0x412c04 
005c3db7  call dword ptr [0x5ea318] __vbaStrCat
005c3dbd  lea ecx, [ebp - 0x6c] 
005c3dc0  push ecx 
005c3dc1  lea edx, [ebp - 0x34] 
005c3dc4  mov dword ptr [ebp - 0x8c], eax 
005c3dca  mov dword ptr [ebp - 0x94], 8 
005c3dd4  mov ebx, dword ptr [ebx] 
005c3dd6  push edx 
005c3dd7  call dword ptr [0x5ea450] __vbaI2Var
005c3ddd  mov ecx, dword ptr [ebp - 0x94] 
005c3de3  mov edx, dword ptr [ebp - 0x90] 
005c3de9  mov dword ptr [ebp - 0x300], ebx 
005c3def  mov ebx, dword ptr [ebp - 0x10c] 
005c3df5  push eax 
005c3df6  sub esp, 0x10 
005c3df9  mov eax, esp 
005c3dfb  mov dword ptr [eax], ecx 
005c3dfd  mov ecx, dword ptr [ebp - 0x8c] 
005c3e03  mov dword ptr [eax + 4], edx 
005c3e06  mov edx, dword ptr [ebp - 0x88] 
005c3e0c  mov dword ptr [eax + 8], ecx 
005c3e0f  mov dword ptr [eax + 0xc], edx 
005c3e12  mov eax, dword ptr [ebp - 0x300] 
005c3e18  push ebx 
005c3e19  call dword ptr [eax + 0x34] 
005c3e1c  test eax, eax 
005c3e1e  jge 0x5c3e2f 
005c3e20  push 0x34 
005c3e22  push 0x40c8d8 
005c3e27  push ebx 
005c3e28  push eax 
005c3e29  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3e2f  mov ecx, dword ptr [esi] 
005c3e31  push 0x40c928 
005c3e36  push 0 
005c3e38  push 4 
005c3e3a  push esi 
005c3e3b  call dword ptr [ecx + 0x36c] 
005c3e41  push eax 
005c3e42  lea edx, [ebp - 0x70] 
005c3e45  push edx 
005c3e46  call edi 
005c3e48  push eax 
005c3e49  lea eax, [ebp - 0xa4] 
005c3e4f  push eax 
005c3e50  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c3e56  add esp, 0x10 
005c3e59  push eax 
005c3e5a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c3e60  push eax 
005c3e61  lea ecx, [ebp - 0x74] 
005c3e64  push ecx 
005c3e65  call edi 
005c3e67  mov ebx, eax 
005c3e69  mov eax, dword ptr [ebp - 0x6c] 
005c3e6c  mov dword ptr [ebp - 0xcc], eax 
005c3e72  lea eax, [ebp - 0x78] 
005c3e75  push eax 
005c3e76  lea ecx, [ebp - 0xd4] 
005c3e7c  push ecx 
005c3e7d  lea eax, [ebp - 0xc4] 
005c3e83  push eax 
005c3e84  lea ecx, [ebp - 0xb4] 
005c3e8a  push ecx 
005c3e8b  mov dword ptr [ebp - 0x6c], 0 
005c3e92  mov dword ptr [ebp - 0xd4], 9 
005c3e9c  mov dword ptr [ebp - 0xbc], 0x80020004 
005c3ea6  mov dword ptr [ebp - 0xc4], 0xa 
005c3eb0  mov dword ptr [ebp - 0xac], 1 
005c3eba  mov dword ptr [ebp - 0xb4], 2 
005c3ec4  mov edx, dword ptr [ebx] 
005c3ec6  push ebx 
005c3ec7  call dword ptr [edx + 0x2c] 
005c3eca  test eax, eax 
005c3ecc  jge 0x5c3edd 
005c3ece  push 0x2c 
005c3ed0  push 0x40c928 
005c3ed5  push ebx 
005c3ed6  push eax 
005c3ed7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c3edd  mov eax, dword ptr [ebp - 0x78] 
005c3ee0  push eax 
005c3ee1  lea edx, [ebp - 0x58] 
005c3ee4  push edx 
005c3ee5  mov dword ptr [ebp - 0x78], 0 
005c3eec  call dword ptr [0x5ea478] __vbaVarSetObj
005c3ef2  lea eax, [ebp - 0x60] 
005c3ef5  push eax 
005c3ef6  lea ecx, [ebp - 0x5c] 
005c3ef9  push ecx 
005c3efa  push 2 
005c3efc  call dword ptr [0x5ea484] __vbaFreeStrList
005c3f02  add esp, 0xc 
005c3f05  lea edx, [ebp - 0x74] 
005c3f08  push edx 
005c3f09  lea eax, [ebp - 0x70] 
005c3f0c  push eax 
005c3f0d  push 2 
005c3f0f  call dword ptr [0x5ea300] __vbaFreeObjList
005c3f15  add esp, 0xc 
005c3f18  lea ecx, [ebp - 0xd4] 
005c3f1e  push ecx 
005c3f1f  lea edx, [ebp - 0xc4] 
005c3f25  push edx 
005c3f26  lea eax, [ebp - 0xb4] 
005c3f2c  push eax 
005c3f2d  lea ecx, [ebp - 0xa4] 
005c3f33  push ecx 
005c3f34  lea edx, [ebp - 0x94] 
005c3f3a  push edx 
005c3f3b  push 5 
005c3f3d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c3f43  mov eax, dword ptr [0x5e136c] 
005c3f48  add esp, 0x18 
005c3f4b  test eax, eax 
005c3f4d  jne 0x5c3f5f 
005c3f4f  push 0x5e136c 
005c3f54  push 0x40c8e8 
005c3f59  call dword ptr [0x5ea460] __vbaNew2
005c3f5f  mov ebx, dword ptr [0x5e136c] 
005c3f65  xor eax, eax 
005c3f67  mov ax, word ptr [0x5e0088] 
005c3f6d  push 0x40c93c 
005c3f72  mov dword ptr [ebp - 0x10c], ebx 
005c3f78  push eax 
005c3f79  call dword ptr [0x5ea2b8] __vbaStrI2
005c3f7f  mov edx, eax 
005c3f81  lea ecx, [ebp - 0x5c] 
005c3f84  call dword ptr [0x5ea4e8] __vbaStrMove
005c3f8a  push eax 
005c3f8b  call dword ptr [0x5ea318] __vbaStrCat
005c3f91  mov edx, eax 
005c3f93  lea ecx, [ebp - 0x60] 
005c3f96  call dword ptr [0x5ea4e8] __vbaStrMove
005c3f9c  push eax 
005c3f9d  push 0x412c28 
005c3fa2  call dword ptr [0x5ea318] __vbaStrCat
005c3fa8  lea ecx, [ebp - 0x6c] 
005c3fab  push ecx 
005c3fac  lea edx, [ebp - 0x34] 
005c3faf  mov dword ptr [ebp - 0x8c], eax 
005c3fb5  mov dword ptr [ebp - 0x94], 8 
005c3fbf  mov ebx, dword ptr [ebx] 
005c3fc1  push edx 
005c3fc2  call dword ptr [0x5ea450] __vbaI2Var
005c3fc8  mov ecx, dword ptr [ebp - 0x94] 
005c3fce  mov edx, dword ptr [ebp - 0x90] 
005c3fd4  mov dword ptr [ebp - 0x304], ebx 
005c3fda  mov ebx, dword ptr [ebp - 0x10c] 
005c3fe0  push eax 
005c3fe1  sub esp, 0x10 
005c3fe4  mov eax, esp 
005c3fe6  mov dword ptr [eax], ecx 
005c3fe8  mov ecx, dword ptr [ebp - 0x8c] 
005c3fee  mov dword ptr [eax + 4], edx 
005c3ff1  mov edx, dword ptr [ebp - 0x88] 
005c3ff7  mov dword ptr [eax + 8], ecx 
005c3ffa  mov dword ptr [eax + 0xc], edx 
005c3ffd  mov eax, dword ptr [ebp - 0x304] 
005c4003  push ebx 
005c4004  call dword ptr [eax + 0x34] 
005c4007  test eax, eax 
005c4009  jge 0x5c401a 
005c400b  push 0x34 
005c400d  push 0x40c8d8 
005c4012  push ebx 
005c4013  push eax 
005c4014  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c401a  mov ecx, dword ptr [esi] 
005c401c  push 0x40c928 
005c4021  push 0 
005c4023  push 4 
005c4025  push esi 
005c4026  call dword ptr [ecx + 0x36c] 
005c402c  push eax 
005c402d  lea edx, [ebp - 0x70] 
005c4030  push edx 
005c4031  call edi 
005c4033  push eax 
005c4034  lea eax, [ebp - 0xa4] 
005c403a  push eax 
005c403b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c4041  add esp, 0x10 
005c4044  push eax 
005c4045  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c404b  push eax 
005c404c  lea ecx, [ebp - 0x74] 
005c404f  push ecx 
005c4050  call edi 
005c4052  mov ebx, eax 
005c4054  mov eax, dword ptr [ebp - 0x6c] 
005c4057  mov dword ptr [ebp - 0xcc], eax 
005c405d  mov eax, 2 
005c4062  mov dword ptr [ebp - 0xac], eax 
005c4068  mov dword ptr [ebp - 0xb4], eax 
005c406e  lea eax, [ebp - 0x78] 
005c4071  push eax 
005c4072  lea ecx, [ebp - 0xd4] 
005c4078  push ecx 
005c4079  lea eax, [ebp - 0xc4] 
005c407f  push eax 
005c4080  lea ecx, [ebp - 0xb4] 
005c4086  push ecx 
005c4087  mov dword ptr [ebp - 0x6c], 0 
005c408e  mov dword ptr [ebp - 0xd4], 9 
005c4098  mov dword ptr [ebp - 0xbc], 0x80020004 
005c40a2  mov dword ptr [ebp - 0xc4], 0xa 
005c40ac  mov edx, dword ptr [ebx] 
005c40ae  push ebx 
005c40af  call dword ptr [edx + 0x2c] 
005c40b2  test eax, eax 
005c40b4  jge 0x5c40c5 
005c40b6  push 0x2c 
005c40b8  push 0x40c928 
005c40bd  push ebx 
005c40be  push eax 
005c40bf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c40c5  mov eax, dword ptr [ebp - 0x78] 
005c40c8  push eax 
005c40c9  lea edx, [ebp - 0x58] 
005c40cc  push edx 
005c40cd  mov dword ptr [ebp - 0x78], 0 
005c40d4  call dword ptr [0x5ea478] __vbaVarSetObj
005c40da  lea eax, [ebp - 0x60] 
005c40dd  push eax 
005c40de  lea ecx, [ebp - 0x5c] 
005c40e1  push ecx 
005c40e2  push 2 
005c40e4  call dword ptr [0x5ea484] __vbaFreeStrList
005c40ea  add esp, 0xc 
005c40ed  lea edx, [ebp - 0x74] 
005c40f0  push edx 
005c40f1  lea eax, [ebp - 0x70] 
005c40f4  push eax 
005c40f5  push 2 
005c40f7  call dword ptr [0x5ea300] __vbaFreeObjList
005c40fd  add esp, 0xc 
005c4100  lea ecx, [ebp - 0xd4] 
005c4106  push ecx 
005c4107  lea edx, [ebp - 0xc4] 
005c410d  push edx 
005c410e  lea eax, [ebp - 0xb4] 
005c4114  push eax 
005c4115  lea ecx, [ebp - 0xa4] 
005c411b  push ecx 
005c411c  lea edx, [ebp - 0x94] 
005c4122  push edx 
005c4123  push 5 
005c4125  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c412b  mov eax, dword ptr [0x5e136c] 
005c4130  add esp, 0x18 
005c4133  test eax, eax 
005c4135  jne 0x5c4147 
005c4137  push 0x5e136c 
005c413c  push 0x40c8e8 
005c4141  call dword ptr [0x5ea460] __vbaNew2
005c4147  mov ebx, dword ptr [0x5e136c] 
005c414d  xor eax, eax 
005c414f  mov ax, word ptr [0x5e0088] 
005c4155  push 0x40c93c 
005c415a  mov dword ptr [ebp - 0x10c], ebx 
005c4160  push eax 
005c4161  call dword ptr [0x5ea2b8] __vbaStrI2
005c4167  mov edx, eax 
005c4169  lea ecx, [ebp - 0x5c] 
005c416c  call dword ptr [0x5ea4e8] __vbaStrMove
005c4172  push eax 
005c4173  call dword ptr [0x5ea318] __vbaStrCat
005c4179  mov edx, eax 
005c417b  lea ecx, [ebp - 0x60] 
005c417e  call dword ptr [0x5ea4e8] __vbaStrMove
005c4184  push eax 
005c4185  push 0x412a70 
005c418a  call dword ptr [0x5ea318] __vbaStrCat
005c4190  lea ecx, [ebp - 0x6c] 
005c4193  push ecx 
005c4194  lea edx, [ebp - 0x34] 
005c4197  mov dword ptr [ebp - 0x8c], eax 
005c419d  mov dword ptr [ebp - 0x94], 8 
005c41a7  mov ebx, dword ptr [ebx] 
005c41a9  push edx 
005c41aa  call dword ptr [0x5ea450] __vbaI2Var
005c41b0  mov ecx, dword ptr [ebp - 0x94] 
005c41b6  mov edx, dword ptr [ebp - 0x90] 
005c41bc  mov dword ptr [ebp - 0x308], ebx 
005c41c2  mov ebx, dword ptr [ebp - 0x10c] 
005c41c8  push eax 
005c41c9  sub esp, 0x10 
005c41cc  mov eax, esp 
005c41ce  mov dword ptr [eax], ecx 
005c41d0  mov ecx, dword ptr [ebp - 0x8c] 
005c41d6  mov dword ptr [eax + 4], edx 
005c41d9  mov edx, dword ptr [ebp - 0x88] 
005c41df  mov dword ptr [eax + 8], ecx 
005c41e2  mov dword ptr [eax + 0xc], edx 
005c41e5  mov eax, dword ptr [ebp - 0x308] 
005c41eb  push ebx 
005c41ec  call dword ptr [eax + 0x34] 
005c41ef  test eax, eax 
005c41f1  jge 0x5c4202 
005c41f3  push 0x34 
005c41f5  push 0x40c8d8 
005c41fa  push ebx 
005c41fb  push eax 
005c41fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4202  mov ecx, dword ptr [esi] 
005c4204  push 0x40c928 
005c4209  push 0 
005c420b  push 4 
005c420d  push esi 
005c420e  call dword ptr [ecx + 0x36c] 
005c4214  push eax 
005c4215  lea edx, [ebp - 0x70] 
005c4218  push edx 
005c4219  call edi 
005c421b  push eax 
005c421c  lea eax, [ebp - 0xa4] 
005c4222  push eax 
005c4223  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c4229  add esp, 0x10 
005c422c  push eax 
005c422d  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c4233  push eax 
005c4234  lea ecx, [ebp - 0x74] 
005c4237  push ecx 
005c4238  call edi 
005c423a  mov ebx, eax 
005c423c  mov eax, dword ptr [ebp - 0x6c] 
005c423f  mov dword ptr [ebp - 0xcc], eax 
005c4245  lea eax, [ebp - 0x78] 
005c4248  push eax 
005c4249  lea ecx, [ebp - 0xd4] 
005c424f  push ecx 
005c4250  lea eax, [ebp - 0xc4] 
005c4256  push eax 
005c4257  lea ecx, [ebp - 0xb4] 
005c425d  push ecx 
005c425e  mov dword ptr [ebp - 0x6c], 0 
005c4265  mov dword ptr [ebp - 0xd4], 9 
005c426f  mov dword ptr [ebp - 0xbc], 0x80020004 
005c4279  mov dword ptr [ebp - 0xc4], 0xa 
005c4283  mov dword ptr [ebp - 0xac], 3 
005c428d  mov dword ptr [ebp - 0xb4], 2 
005c4297  mov edx, dword ptr [ebx] 
005c4299  push ebx 
005c429a  call dword ptr [edx + 0x2c] 
005c429d  test eax, eax 
005c429f  jge 0x5c42b0 
005c42a1  push 0x2c 
005c42a3  push 0x40c928 
005c42a8  push ebx 
005c42a9  push eax 
005c42aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c42b0  mov eax, dword ptr [ebp - 0x78] 
005c42b3  push eax 
005c42b4  lea edx, [ebp - 0x58] 
005c42b7  push edx 
005c42b8  mov dword ptr [ebp - 0x78], 0 
005c42bf  call dword ptr [0x5ea478] __vbaVarSetObj
005c42c5  lea eax, [ebp - 0x60] 
005c42c8  push eax 
005c42c9  lea ecx, [ebp - 0x5c] 
005c42cc  push ecx 
005c42cd  push 2 
005c42cf  call dword ptr [0x5ea484] __vbaFreeStrList
005c42d5  add esp, 0xc 
005c42d8  lea edx, [ebp - 0x74] 
005c42db  push edx 
005c42dc  lea eax, [ebp - 0x70] 
005c42df  push eax 
005c42e0  push 2 
005c42e2  call dword ptr [0x5ea300] __vbaFreeObjList
005c42e8  add esp, 0xc 
005c42eb  lea ecx, [ebp - 0xd4] 
005c42f1  push ecx 
005c42f2  lea edx, [ebp - 0xc4] 
005c42f8  push edx 
005c42f9  lea eax, [ebp - 0xb4] 
005c42ff  push eax 
005c4300  lea ecx, [ebp - 0xa4] 
005c4306  push ecx 
005c4307  lea edx, [ebp - 0x94] 
005c430d  push edx 
005c430e  push 5 
005c4310  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c4316  mov eax, dword ptr [0x5e136c] 
005c431b  add esp, 0x18 
005c431e  test eax, eax 
005c4320  jne 0x5c4332 
005c4322  push 0x5e136c 
005c4327  push 0x40c8e8 
005c432c  call dword ptr [0x5ea460] __vbaNew2
005c4332  mov ebx, dword ptr [0x5e136c] 
005c4338  xor eax, eax 
005c433a  mov ax, word ptr [0x5e0088] 
005c4340  push 0x40c93c 
005c4345  mov dword ptr [ebp - 0x10c], ebx 
005c434b  push eax 
005c434c  call dword ptr [0x5ea2b8] __vbaStrI2
005c4352  mov edx, eax 
005c4354  lea ecx, [ebp - 0x5c] 
005c4357  call dword ptr [0x5ea4e8] __vbaStrMove
005c435d  push eax 
005c435e  call dword ptr [0x5ea318] __vbaStrCat
005c4364  mov edx, eax 
005c4366  lea ecx, [ebp - 0x60] 
005c4369  call dword ptr [0x5ea4e8] __vbaStrMove
005c436f  push eax 
005c4370  push 0x412898 
005c4375  call dword ptr [0x5ea318] __vbaStrCat
005c437b  lea ecx, [ebp - 0x6c] 
005c437e  push ecx 
005c437f  lea edx, [ebp - 0x34] 
005c4382  mov dword ptr [ebp - 0x8c], eax 
005c4388  mov dword ptr [ebp - 0x94], 8 
005c4392  mov ebx, dword ptr [ebx] 
005c4394  push edx 
005c4395  call dword ptr [0x5ea450] __vbaI2Var
005c439b  mov ecx, dword ptr [ebp - 0x94] 
005c43a1  mov edx, dword ptr [ebp - 0x90] 
005c43a7  mov dword ptr [ebp - 0x30c], ebx 
005c43ad  mov ebx, dword ptr [ebp - 0x10c] 
005c43b3  push eax 
005c43b4  sub esp, 0x10 
005c43b7  mov eax, esp 
005c43b9  mov dword ptr [eax], ecx 
005c43bb  mov ecx, dword ptr [ebp - 0x8c] 
005c43c1  mov dword ptr [eax + 4], edx 
005c43c4  mov edx, dword ptr [ebp - 0x88] 
005c43ca  mov dword ptr [eax + 8], ecx 
005c43cd  mov dword ptr [eax + 0xc], edx 
005c43d0  mov eax, dword ptr [ebp - 0x30c] 
005c43d6  push ebx 
005c43d7  call dword ptr [eax + 0x34] 
005c43da  test eax, eax 
005c43dc  jge 0x5c43ed 
005c43de  push 0x34 
005c43e0  push 0x40c8d8 
005c43e5  push ebx 
005c43e6  push eax 
005c43e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c43ed  mov ecx, dword ptr [esi] 
005c43ef  push 0x40c928 
005c43f4  push 0 
005c43f6  push 4 
005c43f8  push esi 
005c43f9  call dword ptr [ecx + 0x36c] 
005c43ff  push eax 
005c4400  lea edx, [ebp - 0x70] 
005c4403  push edx 
005c4404  call edi 
005c4406  push eax 
005c4407  lea eax, [ebp - 0xa4] 
005c440d  push eax 
005c440e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c4414  add esp, 0x10 
005c4417  push eax 
005c4418  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c441e  push eax 
005c441f  lea ecx, [ebp - 0x74] 
005c4422  push ecx 
005c4423  call edi 
005c4425  mov ebx, eax 
005c4427  mov eax, dword ptr [ebp - 0x6c] 
005c442a  mov dword ptr [ebp - 0xcc], eax 
005c4430  lea eax, [ebp - 0x78] 
005c4433  push eax 
005c4434  lea ecx, [ebp - 0xd4] 
005c443a  push ecx 
005c443b  lea eax, [ebp - 0xc4] 
005c4441  push eax 
005c4442  lea ecx, [ebp - 0xb4] 
005c4448  push ecx 
005c4449  mov dword ptr [ebp - 0x6c], 0 
005c4450  mov dword ptr [ebp - 0xd4], 9 
005c445a  mov dword ptr [ebp - 0xbc], 0x80020004 
005c4464  mov dword ptr [ebp - 0xc4], 0xa 
005c446e  mov dword ptr [ebp - 0xac], 4 
005c4478  mov dword ptr [ebp - 0xb4], 2 
005c4482  mov edx, dword ptr [ebx] 
005c4484  push ebx 
005c4485  call dword ptr [edx + 0x2c] 
005c4488  test eax, eax 
005c448a  jge 0x5c449b 
005c448c  push 0x2c 
005c448e  push 0x40c928 
005c4493  push ebx 
005c4494  push eax 
005c4495  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c449b  mov eax, dword ptr [ebp - 0x78] 
005c449e  push eax 
005c449f  lea edx, [ebp - 0x58] 
005c44a2  push edx 
005c44a3  mov dword ptr [ebp - 0x78], 0 
005c44aa  call dword ptr [0x5ea478] __vbaVarSetObj
005c44b0  lea eax, [ebp - 0x60] 
005c44b3  push eax 
005c44b4  lea ecx, [ebp - 0x5c] 
005c44b7  push ecx 
005c44b8  push 2 
005c44ba  call dword ptr [0x5ea484] __vbaFreeStrList
005c44c0  add esp, 0xc 
005c44c3  lea edx, [ebp - 0x74] 
005c44c6  push edx 
005c44c7  lea eax, [ebp - 0x70] 
005c44ca  push eax 
005c44cb  push 2 
005c44cd  call dword ptr [0x5ea300] __vbaFreeObjList
005c44d3  add esp, 0xc 
005c44d6  lea ecx, [ebp - 0xd4] 
005c44dc  push ecx 
005c44dd  lea edx, [ebp - 0xc4] 
005c44e3  push edx 
005c44e4  lea eax, [ebp - 0xb4] 
005c44ea  push eax 
005c44eb  lea ecx, [ebp - 0xa4] 
005c44f1  push ecx 
005c44f2  lea edx, [ebp - 0x94] 
005c44f8  push edx 
005c44f9  push 5 
005c44fb  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c4501  mov eax, dword ptr [0x5e136c] 
005c4506  add esp, 0x18 
005c4509  test eax, eax 
005c450b  jne 0x5c451d 
005c450d  push 0x5e136c 
005c4512  push 0x40c8e8 
005c4517  call dword ptr [0x5ea460] __vbaNew2
005c451d  mov ebx, dword ptr [0x5e136c] 
005c4523  xor eax, eax 
005c4525  mov ax, word ptr [0x5e0088] 
005c452b  push 0x40c93c 
005c4530  mov dword ptr [ebp - 0x10c], ebx 
005c4536  push eax 
005c4537  call dword ptr [0x5ea2b8] __vbaStrI2
005c453d  mov edx, eax 
005c453f  lea ecx, [ebp - 0x5c] 
005c4542  call dword ptr [0x5ea4e8] __vbaStrMove
005c4548  push eax 
005c4549  call dword ptr [0x5ea318] __vbaStrCat
005c454f  mov edx, eax 
005c4551  lea ecx, [ebp - 0x60] 
005c4554  call dword ptr [0x5ea4e8] __vbaStrMove
005c455a  push eax 
005c455b  push 0x4126c0 
005c4560  call dword ptr [0x5ea318] __vbaStrCat
005c4566  lea ecx, [ebp - 0x6c] 
005c4569  push ecx 
005c456a  lea edx, [ebp - 0x34] 
005c456d  mov dword ptr [ebp - 0x8c], eax 
005c4573  mov dword ptr [ebp - 0x94], 8 
005c457d  mov ebx, dword ptr [ebx] 
005c457f  push edx 
005c4580  call dword ptr [0x5ea450] __vbaI2Var
005c4586  mov ecx, dword ptr [ebp - 0x94] 
005c458c  mov edx, dword ptr [ebp - 0x90] 
005c4592  mov dword ptr [ebp - 0x310], ebx 
005c4598  mov ebx, dword ptr [ebp - 0x10c] 
005c459e  push eax 
005c459f  sub esp, 0x10 
005c45a2  mov eax, esp 
005c45a4  mov dword ptr [eax], ecx 
005c45a6  mov ecx, dword ptr [ebp - 0x8c] 
005c45ac  mov dword ptr [eax + 4], edx 
005c45af  mov edx, dword ptr [ebp - 0x88] 
005c45b5  mov dword ptr [eax + 8], ecx 
005c45b8  mov dword ptr [eax + 0xc], edx 
005c45bb  mov eax, dword ptr [ebp - 0x310] 
005c45c1  push ebx 
005c45c2  call dword ptr [eax + 0x34] 
005c45c5  test eax, eax 
005c45c7  jge 0x5c45d8 
005c45c9  push 0x34 
005c45cb  push 0x40c8d8 
005c45d0  push ebx 
005c45d1  push eax 
005c45d2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c45d8  mov ecx, dword ptr [esi] 
005c45da  push 0x40c928 
005c45df  push 0 
005c45e1  push 4 
005c45e3  push esi 
005c45e4  call dword ptr [ecx + 0x36c] 
005c45ea  push eax 
005c45eb  lea edx, [ebp - 0x70] 
005c45ee  push edx 
005c45ef  call edi 
005c45f1  push eax 
005c45f2  lea eax, [ebp - 0xa4] 
005c45f8  push eax 
005c45f9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c45ff  add esp, 0x10 
005c4602  push eax 
005c4603  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c4609  push eax 
005c460a  lea ecx, [ebp - 0x74] 
005c460d  push ecx 
005c460e  call edi 
005c4610  mov ebx, eax 
005c4612  mov eax, dword ptr [ebp - 0x6c] 
005c4615  mov dword ptr [ebp - 0xcc], eax 
005c461b  lea eax, [ebp - 0x78] 
005c461e  push eax 
005c461f  lea ecx, [ebp - 0xd4] 
005c4625  push ecx 
005c4626  lea eax, [ebp - 0xc4] 
005c462c  push eax 
005c462d  lea ecx, [ebp - 0xb4] 
005c4633  push ecx 
005c4634  mov dword ptr [ebp - 0x6c], 0 
005c463b  mov dword ptr [ebp - 0xd4], 9 
005c4645  mov dword ptr [ebp - 0xbc], 0x80020004 
005c464f  mov dword ptr [ebp - 0xc4], 0xa 
005c4659  mov dword ptr [ebp - 0xac], 5 
005c4663  mov dword ptr [ebp - 0xb4], 2 
005c466d  mov edx, dword ptr [ebx] 
005c466f  push ebx 
005c4670  call dword ptr [edx + 0x2c] 
005c4673  test eax, eax 
005c4675  jge 0x5c4686 
005c4677  push 0x2c 
005c4679  push 0x40c928 
005c467e  push ebx 
005c467f  push eax 
005c4680  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4686  mov eax, dword ptr [ebp - 0x78] 
005c4689  push eax 
005c468a  lea edx, [ebp - 0x58] 
005c468d  push edx 
005c468e  mov dword ptr [ebp - 0x78], 0 
005c4695  call dword ptr [0x5ea478] __vbaVarSetObj
005c469b  lea eax, [ebp - 0x60] 
005c469e  push eax 
005c469f  lea ecx, [ebp - 0x5c] 
005c46a2  push ecx 
005c46a3  push 2 
005c46a5  call dword ptr [0x5ea484] __vbaFreeStrList
005c46ab  add esp, 0xc 
005c46ae  lea edx, [ebp - 0x74] 
005c46b1  push edx 
005c46b2  lea eax, [ebp - 0x70] 
005c46b5  push eax 
005c46b6  push 2 
005c46b8  call dword ptr [0x5ea300] __vbaFreeObjList
005c46be  add esp, 0xc 
005c46c1  lea ecx, [ebp - 0xd4] 
005c46c7  push ecx 
005c46c8  lea edx, [ebp - 0xc4] 
005c46ce  push edx 
005c46cf  lea eax, [ebp - 0xb4] 
005c46d5  push eax 
005c46d6  lea ecx, [ebp - 0xa4] 
005c46dc  push ecx 
005c46dd  lea edx, [ebp - 0x94] 
005c46e3  push edx 
005c46e4  push 5 
005c46e6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c46ec  mov eax, dword ptr [0x5e136c] 
005c46f1  add esp, 0x18 
005c46f4  test eax, eax 
005c46f6  jne 0x5c4708 
005c46f8  push 0x5e136c 
005c46fd  push 0x40c8e8 
005c4702  call dword ptr [0x5ea460] __vbaNew2
005c4708  mov ebx, dword ptr [0x5e136c] 
005c470e  xor eax, eax 
005c4710  mov ax, word ptr [0x5e0088] 
005c4716  push 0x40c93c 
005c471b  mov dword ptr [ebp - 0x10c], ebx 
005c4721  push eax 
005c4722  call dword ptr [0x5ea2b8] __vbaStrI2
005c4728  mov edx, eax 
005c472a  lea ecx, [ebp - 0x5c] 
005c472d  call dword ptr [0x5ea4e8] __vbaStrMove
005c4733  push eax 
005c4734  call dword ptr [0x5ea318] __vbaStrCat
005c473a  mov edx, eax 
005c473c  lea ecx, [ebp - 0x60] 
005c473f  call dword ptr [0x5ea4e8] __vbaStrMove
005c4745  push eax 
005c4746  push 0x4124f0 
005c474b  call dword ptr [0x5ea318] __vbaStrCat
005c4751  lea ecx, [ebp - 0x6c] 
005c4754  push ecx 
005c4755  lea edx, [ebp - 0x34] 
005c4758  mov dword ptr [ebp - 0x8c], eax 
005c475e  mov dword ptr [ebp - 0x94], 8 
005c4768  mov ebx, dword ptr [ebx] 
005c476a  push edx 
005c476b  call dword ptr [0x5ea450] __vbaI2Var
005c4771  mov ecx, dword ptr [ebp - 0x94] 
005c4777  mov edx, dword ptr [ebp - 0x90] 
005c477d  mov dword ptr [ebp - 0x314], ebx 
005c4783  mov ebx, dword ptr [ebp - 0x10c] 
005c4789  push eax 
005c478a  sub esp, 0x10 
005c478d  mov eax, esp 
005c478f  mov dword ptr [eax], ecx 
005c4791  mov ecx, dword ptr [ebp - 0x8c] 
005c4797  mov dword ptr [eax + 4], edx 
005c479a  mov edx, dword ptr [ebp - 0x88] 
005c47a0  mov dword ptr [eax + 8], ecx 
005c47a3  mov dword ptr [eax + 0xc], edx 
005c47a6  mov eax, dword ptr [ebp - 0x314] 
005c47ac  push ebx 
005c47ad  call dword ptr [eax + 0x34] 
005c47b0  test eax, eax 
005c47b2  jge 0x5c47c3 
005c47b4  push 0x34 
005c47b6  push 0x40c8d8 
005c47bb  push ebx 
005c47bc  push eax 
005c47bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c47c3  mov ecx, dword ptr [esi] 
005c47c5  push 0x40c928 
005c47ca  push 0 
005c47cc  push 4 
005c47ce  push esi 
005c47cf  call dword ptr [ecx + 0x36c] 
005c47d5  push eax 
005c47d6  lea edx, [ebp - 0x70] 
005c47d9  push edx 
005c47da  call edi 
005c47dc  push eax 
005c47dd  lea eax, [ebp - 0xa4] 
005c47e3  push eax 
005c47e4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c47ea  add esp, 0x10 
005c47ed  push eax 
005c47ee  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c47f4  push eax 
005c47f5  lea ecx, [ebp - 0x74] 
005c47f8  push ecx 
005c47f9  call edi 
005c47fb  mov ebx, eax 
005c47fd  mov eax, dword ptr [ebp - 0x6c] 
005c4800  mov dword ptr [ebp - 0xcc], eax 
005c4806  lea eax, [ebp - 0x78] 
005c4809  push eax 
005c480a  lea ecx, [ebp - 0xd4] 
005c4810  push ecx 
005c4811  lea eax, [ebp - 0xc4] 
005c4817  push eax 
005c4818  lea ecx, [ebp - 0xb4] 
005c481e  push ecx 
005c481f  mov dword ptr [ebp - 0x6c], 0 
005c4826  mov dword ptr [ebp - 0xd4], 9 
005c4830  mov dword ptr [ebp - 0xbc], 0x80020004 
005c483a  mov dword ptr [ebp - 0xc4], 0xa 
005c4844  mov dword ptr [ebp - 0xac], 6 
005c484e  mov dword ptr [ebp - 0xb4], 2 
005c4858  mov edx, dword ptr [ebx] 
005c485a  push ebx 
005c485b  call dword ptr [edx + 0x2c] 
005c485e  test eax, eax 
005c4860  jge 0x5c4871 
005c4862  push 0x2c 
005c4864  push 0x40c928 
005c4869  push ebx 
005c486a  push eax 
005c486b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4871  mov eax, dword ptr [ebp - 0x78] 
005c4874  push eax 
005c4875  lea edx, [ebp - 0x58] 
005c4878  push edx 
005c4879  mov dword ptr [ebp - 0x78], 0 
005c4880  call dword ptr [0x5ea478] __vbaVarSetObj
005c4886  lea eax, [ebp - 0x60] 
005c4889  push eax 
005c488a  lea ecx, [ebp - 0x5c] 
005c488d  push ecx 
005c488e  push 2 
005c4890  call dword ptr [0x5ea484] __vbaFreeStrList
005c4896  add esp, 0xc 
005c4899  lea edx, [ebp - 0x74] 
005c489c  push edx 
005c489d  lea eax, [ebp - 0x70] 
005c48a0  push eax 
005c48a1  push 2 
005c48a3  call dword ptr [0x5ea300] __vbaFreeObjList
005c48a9  add esp, 0xc 
005c48ac  lea ecx, [ebp - 0xd4] 
005c48b2  push ecx 
005c48b3  lea edx, [ebp - 0xc4] 
005c48b9  push edx 
005c48ba  lea eax, [ebp - 0xb4] 
005c48c0  push eax 
005c48c1  lea ecx, [ebp - 0xa4] 
005c48c7  push ecx 
005c48c8  lea edx, [ebp - 0x94] 
005c48ce  push edx 
005c48cf  push 5 
005c48d1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c48d7  mov eax, dword ptr [0x5e136c] 
005c48dc  add esp, 0x18 
005c48df  test eax, eax 
005c48e1  jne 0x5c48f3 
005c48e3  push 0x5e136c 
005c48e8  push 0x40c8e8 
005c48ed  call dword ptr [0x5ea460] __vbaNew2
005c48f3  mov ebx, dword ptr [0x5e136c] 
005c48f9  xor eax, eax 
005c48fb  mov ax, word ptr [0x5e0088] 
005c4901  push 0x40c93c 
005c4906  mov dword ptr [ebp - 0x10c], ebx 
005c490c  push eax 
005c490d  call dword ptr [0x5ea2b8] __vbaStrI2
005c4913  mov edx, eax 
005c4915  lea ecx, [ebp - 0x5c] 
005c4918  call dword ptr [0x5ea4e8] __vbaStrMove
005c491e  push eax 
005c491f  call dword ptr [0x5ea318] __vbaStrCat
005c4925  mov edx, eax 
005c4927  lea ecx, [ebp - 0x60] 
005c492a  call dword ptr [0x5ea4e8] __vbaStrMove
005c4930  push eax 
005c4931  push 0x412c58 
005c4936  call dword ptr [0x5ea318] __vbaStrCat
005c493c  lea ecx, [ebp - 0x6c] 
005c493f  push ecx 
005c4940  lea edx, [ebp - 0x34] 
005c4943  mov dword ptr [ebp - 0x8c], eax 
005c4949  mov dword ptr [ebp - 0x94], 8 
005c4953  mov ebx, dword ptr [ebx] 
005c4955  push edx 
005c4956  call dword ptr [0x5ea450] __vbaI2Var
005c495c  mov ecx, dword ptr [ebp - 0x94] 
005c4962  mov edx, dword ptr [ebp - 0x90] 
005c4968  mov dword ptr [ebp - 0x318], ebx 
005c496e  mov ebx, dword ptr [ebp - 0x10c] 
005c4974  push eax 
005c4975  sub esp, 0x10 
005c4978  mov eax, esp 
005c497a  mov dword ptr [eax], ecx 
005c497c  mov ecx, dword ptr [ebp - 0x8c] 
005c4982  mov dword ptr [eax + 4], edx 
005c4985  mov edx, dword ptr [ebp - 0x88] 
005c498b  mov dword ptr [eax + 8], ecx 
005c498e  mov dword ptr [eax + 0xc], edx 
005c4991  mov eax, dword ptr [ebp - 0x318] 
005c4997  push ebx 
005c4998  call dword ptr [eax + 0x34] 
005c499b  test eax, eax 
005c499d  jge 0x5c49ae 
005c499f  push 0x34 
005c49a1  push 0x40c8d8 
005c49a6  push ebx 
005c49a7  push eax 
005c49a8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c49ae  mov ecx, dword ptr [esi] 
005c49b0  push 0x40c928 
005c49b5  push 0 
005c49b7  push 4 
005c49b9  push esi 
005c49ba  call dword ptr [ecx + 0x36c] 
005c49c0  push eax 
005c49c1  lea edx, [ebp - 0x70] 
005c49c4  push edx 
005c49c5  call edi 
005c49c7  push eax 
005c49c8  lea eax, [ebp - 0xa4] 
005c49ce  push eax 
005c49cf  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c49d5  add esp, 0x10 
005c49d8  push eax 
005c49d9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c49df  push eax 
005c49e0  lea ecx, [ebp - 0x74] 
005c49e3  push ecx 
005c49e4  call edi 
005c49e6  mov ebx, eax 
005c49e8  mov eax, dword ptr [ebp - 0x6c] 
005c49eb  mov dword ptr [ebp - 0xcc], eax 
005c49f1  lea eax, [ebp - 0x78] 
005c49f4  push eax 
005c49f5  lea ecx, [ebp - 0xd4] 
005c49fb  push ecx 
005c49fc  lea eax, [ebp - 0xc4] 
005c4a02  push eax 
005c4a03  lea ecx, [ebp - 0xb4] 
005c4a09  push ecx 
005c4a0a  mov dword ptr [ebp - 0x6c], 0 
005c4a11  mov dword ptr [ebp - 0xd4], 9 
005c4a1b  mov dword ptr [ebp - 0xbc], 0x80020004 
005c4a25  mov dword ptr [ebp - 0xc4], 0xa 
005c4a2f  mov dword ptr [ebp - 0xac], 7 
005c4a39  mov dword ptr [ebp - 0xb4], 2 
005c4a43  mov edx, dword ptr [ebx] 
005c4a45  push ebx 
005c4a46  call dword ptr [edx + 0x2c] 
005c4a49  test eax, eax 
005c4a4b  jge 0x5c4a5c 
005c4a4d  push 0x2c 
005c4a4f  push 0x40c928 
005c4a54  push ebx 
005c4a55  push eax 
005c4a56  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4a5c  mov eax, dword ptr [ebp - 0x78] 
005c4a5f  push eax 
005c4a60  lea edx, [ebp - 0x58] 
005c4a63  push edx 
005c4a64  mov dword ptr [ebp - 0x78], 0 
005c4a6b  call dword ptr [0x5ea478] __vbaVarSetObj
005c4a71  lea eax, [ebp - 0x60] 
005c4a74  push eax 
005c4a75  lea ecx, [ebp - 0x5c] 
005c4a78  push ecx 
005c4a79  push 2 
005c4a7b  call dword ptr [0x5ea484] __vbaFreeStrList
005c4a81  add esp, 0xc 
005c4a84  lea edx, [ebp - 0x74] 
005c4a87  push edx 
005c4a88  lea eax, [ebp - 0x70] 
005c4a8b  push eax 
005c4a8c  push 2 
005c4a8e  call dword ptr [0x5ea300] __vbaFreeObjList
005c4a94  add esp, 0xc 
005c4a97  lea ecx, [ebp - 0xd4] 
005c4a9d  push ecx 
005c4a9e  lea edx, [ebp - 0xc4] 
005c4aa4  push edx 
005c4aa5  lea eax, [ebp - 0xb4] 
005c4aab  push eax 
005c4aac  lea ecx, [ebp - 0xa4] 
005c4ab2  push ecx 
005c4ab3  lea edx, [ebp - 0x94] 
005c4ab9  push edx 
005c4aba  push 5 
005c4abc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c4ac2  mov eax, dword ptr [0x5e136c] 
005c4ac7  add esp, 0x18 
005c4aca  test eax, eax 
005c4acc  jne 0x5c4ade 
005c4ace  push 0x5e136c 
005c4ad3  push 0x40c8e8 
005c4ad8  call dword ptr [0x5ea460] __vbaNew2
005c4ade  mov ebx, dword ptr [0x5e136c] 
005c4ae4  xor eax, eax 
005c4ae6  mov ax, word ptr [0x5e0088] 
005c4aec  push 0x40c93c 
005c4af1  mov dword ptr [ebp - 0x10c], ebx 
005c4af7  push eax 
005c4af8  call dword ptr [0x5ea2b8] __vbaStrI2
005c4afe  mov edx, eax 
005c4b00  lea ecx, [ebp - 0x5c] 
005c4b03  call dword ptr [0x5ea4e8] __vbaStrMove
005c4b09  push eax 
005c4b0a  call dword ptr [0x5ea318] __vbaStrCat
005c4b10  mov edx, eax 
005c4b12  lea ecx, [ebp - 0x60] 
005c4b15  call dword ptr [0x5ea4e8] __vbaStrMove
005c4b1b  push eax 
005c4b1c  push 0x412c7c 
005c4b21  call dword ptr [0x5ea318] __vbaStrCat
005c4b27  lea ecx, [ebp - 0x6c] 
005c4b2a  push ecx 
005c4b2b  lea edx, [ebp - 0x34] 
005c4b2e  mov dword ptr [ebp - 0x8c], eax 
005c4b34  mov dword ptr [ebp - 0x94], 8 
005c4b3e  mov ebx, dword ptr [ebx] 
005c4b40  push edx 
005c4b41  call dword ptr [0x5ea450] __vbaI2Var
005c4b47  mov ecx, dword ptr [ebp - 0x94] 
005c4b4d  mov edx, dword ptr [ebp - 0x90] 
005c4b53  mov dword ptr [ebp - 0x31c], ebx 
005c4b59  mov ebx, dword ptr [ebp - 0x10c] 
005c4b5f  push eax 
005c4b60  sub esp, 0x10 
005c4b63  mov eax, esp 
005c4b65  mov dword ptr [eax], ecx 
005c4b67  mov ecx, dword ptr [ebp - 0x8c] 
005c4b6d  mov dword ptr [eax + 4], edx 
005c4b70  mov edx, dword ptr [ebp - 0x88] 
005c4b76  mov dword ptr [eax + 8], ecx 
005c4b79  mov dword ptr [eax + 0xc], edx 
005c4b7c  mov eax, dword ptr [ebp - 0x31c] 
005c4b82  push ebx 
005c4b83  call dword ptr [eax + 0x34] 
005c4b86  test eax, eax 
005c4b88  jge 0x5c4b99 
005c4b8a  push 0x34 
005c4b8c  push 0x40c8d8 
005c4b91  push ebx 
005c4b92  push eax 
005c4b93  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4b99  mov ecx, dword ptr [esi] 
005c4b9b  push 0x40c928 
005c4ba0  push 0 
005c4ba2  push 4 
005c4ba4  push esi 
005c4ba5  call dword ptr [ecx + 0x36c] 
005c4bab  push eax 
005c4bac  lea edx, [ebp - 0x70] 
005c4baf  push edx 
005c4bb0  call edi 
005c4bb2  push eax 
005c4bb3  lea eax, [ebp - 0xa4] 
005c4bb9  push eax 
005c4bba  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c4bc0  add esp, 0x10 
005c4bc3  push eax 
005c4bc4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c4bca  push eax 
005c4bcb  lea ecx, [ebp - 0x74] 
005c4bce  push ecx 
005c4bcf  call edi 
005c4bd1  mov ebx, eax 
005c4bd3  mov eax, dword ptr [ebp - 0x6c] 
005c4bd6  mov dword ptr [ebp - 0xcc], eax 
005c4bdc  lea eax, [ebp - 0x78] 
005c4bdf  push eax 
005c4be0  lea ecx, [ebp - 0xd4] 
005c4be6  push ecx 
005c4be7  lea eax, [ebp - 0xc4] 
005c4bed  push eax 
005c4bee  lea ecx, [ebp - 0xb4] 
005c4bf4  push ecx 
005c4bf5  mov dword ptr [ebp - 0x6c], 0 
005c4bfc  mov dword ptr [ebp - 0xd4], 9 
005c4c06  mov dword ptr [ebp - 0xbc], 0x80020004 
005c4c10  mov dword ptr [ebp - 0xc4], 0xa 
005c4c1a  mov dword ptr [ebp - 0xac], 8 
005c4c24  mov dword ptr [ebp - 0xb4], 2 
005c4c2e  mov edx, dword ptr [ebx] 
005c4c30  push ebx 
005c4c31  call dword ptr [edx + 0x2c] 
005c4c34  test eax, eax 
005c4c36  jge 0x5c4c47 
005c4c38  push 0x2c 
005c4c3a  push 0x40c928 
005c4c3f  push ebx 
005c4c40  push eax 
005c4c41  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4c47  mov eax, dword ptr [ebp - 0x78] 
005c4c4a  push eax 
005c4c4b  lea edx, [ebp - 0x58] 
005c4c4e  push edx 
005c4c4f  mov dword ptr [ebp - 0x78], 0 
005c4c56  call dword ptr [0x5ea478] __vbaVarSetObj
005c4c5c  lea eax, [ebp - 0x60] 
005c4c5f  push eax 
005c4c60  lea ecx, [ebp - 0x5c] 
005c4c63  push ecx 
005c4c64  push 2 
005c4c66  call dword ptr [0x5ea484] __vbaFreeStrList
005c4c6c  add esp, 0xc 
005c4c6f  lea edx, [ebp - 0x74] 
005c4c72  push edx 
005c4c73  lea eax, [ebp - 0x70] 
005c4c76  push eax 
005c4c77  push 2 
005c4c79  call dword ptr [0x5ea300] __vbaFreeObjList
005c4c7f  add esp, 0xc 
005c4c82  lea ecx, [ebp - 0xd4] 
005c4c88  push ecx 
005c4c89  lea edx, [ebp - 0xc4] 
005c4c8f  push edx 
005c4c90  lea eax, [ebp - 0xb4] 
005c4c96  push eax 
005c4c97  lea ecx, [ebp - 0xa4] 
005c4c9d  push ecx 
005c4c9e  lea edx, [ebp - 0x94] 
005c4ca4  push edx 
005c4ca5  push 5 
005c4ca7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c4cad  mov eax, dword ptr [0x5e136c] 
005c4cb2  add esp, 0x18 
005c4cb5  test eax, eax 
005c4cb7  jne 0x5c4cc9 
005c4cb9  push 0x5e136c 
005c4cbe  push 0x40c8e8 
005c4cc3  call dword ptr [0x5ea460] __vbaNew2
005c4cc9  mov ebx, dword ptr [0x5e136c] 
005c4ccf  xor eax, eax 
005c4cd1  mov ax, word ptr [0x5e0088] 
005c4cd7  push 0x40c93c 
005c4cdc  mov dword ptr [ebp - 0x10c], ebx 
005c4ce2  push eax 
005c4ce3  call dword ptr [0x5ea2b8] __vbaStrI2
005c4ce9  mov edx, eax 
005c4ceb  lea ecx, [ebp - 0x5c] 
005c4cee  call dword ptr [0x5ea4e8] __vbaStrMove
005c4cf4  push eax 
005c4cf5  call dword ptr [0x5ea318] __vbaStrCat
005c4cfb  mov edx, eax 
005c4cfd  lea ecx, [ebp - 0x60] 
005c4d00  call dword ptr [0x5ea4e8] __vbaStrMove
005c4d06  push eax 
005c4d07  push 0x412ca0 
005c4d0c  call dword ptr [0x5ea318] __vbaStrCat
005c4d12  lea ecx, [ebp - 0x6c] 
005c4d15  push ecx 
005c4d16  lea edx, [ebp - 0x34] 
005c4d19  mov dword ptr [ebp - 0x8c], eax 
005c4d1f  mov dword ptr [ebp - 0x94], 8 
005c4d29  mov ebx, dword ptr [ebx] 
005c4d2b  push edx 
005c4d2c  call dword ptr [0x5ea450] __vbaI2Var
005c4d32  mov ecx, dword ptr [ebp - 0x94] 
005c4d38  mov edx, dword ptr [ebp - 0x90] 
005c4d3e  mov dword ptr [ebp - 0x320], ebx 
005c4d44  mov ebx, dword ptr [ebp - 0x10c] 
005c4d4a  push eax 
005c4d4b  sub esp, 0x10 
005c4d4e  mov eax, esp 
005c4d50  mov dword ptr [eax], ecx 
005c4d52  mov ecx, dword ptr [ebp - 0x8c] 
005c4d58  mov dword ptr [eax + 4], edx 
005c4d5b  mov edx, dword ptr [ebp - 0x88] 
005c4d61  mov dword ptr [eax + 8], ecx 
005c4d64  mov dword ptr [eax + 0xc], edx 
005c4d67  mov eax, dword ptr [ebp - 0x320] 
005c4d6d  push ebx 
005c4d6e  call dword ptr [eax + 0x34] 
005c4d71  test eax, eax 
005c4d73  jge 0x5c4d84 
005c4d75  push 0x34 
005c4d77  push 0x40c8d8 
005c4d7c  push ebx 
005c4d7d  push eax 
005c4d7e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4d84  mov ecx, dword ptr [esi] 
005c4d86  push 0x40c928 
005c4d8b  push 0 
005c4d8d  push 4 
005c4d8f  push esi 
005c4d90  call dword ptr [ecx + 0x36c] 
005c4d96  push eax 
005c4d97  lea edx, [ebp - 0x70] 
005c4d9a  push edx 
005c4d9b  call edi 
005c4d9d  push eax 
005c4d9e  lea eax, [ebp - 0xa4] 
005c4da4  push eax 
005c4da5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c4dab  add esp, 0x10 
005c4dae  push eax 
005c4daf  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c4db5  push eax 
005c4db6  lea ecx, [ebp - 0x74] 
005c4db9  push ecx 
005c4dba  call edi 
005c4dbc  mov ebx, eax 
005c4dbe  mov eax, dword ptr [ebp - 0x6c] 
005c4dc1  mov dword ptr [ebp - 0xcc], eax 
005c4dc7  mov eax, 9 
005c4dcc  mov dword ptr [ebp - 0xd4], eax 
005c4dd2  mov dword ptr [ebp - 0xac], eax 
005c4dd8  lea eax, [ebp - 0x78] 
005c4ddb  push eax 
005c4ddc  lea ecx, [ebp - 0xd4] 
005c4de2  push ecx 
005c4de3  lea eax, [ebp - 0xc4] 
005c4de9  push eax 
005c4dea  lea ecx, [ebp - 0xb4] 
005c4df0  push ecx 
005c4df1  mov dword ptr [ebp - 0x6c], 0 
005c4df8  mov dword ptr [ebp - 0xbc], 0x80020004 
005c4e02  mov dword ptr [ebp - 0xc4], 0xa 
005c4e0c  mov dword ptr [ebp - 0xb4], 2 
005c4e16  mov edx, dword ptr [ebx] 
005c4e18  push ebx 
005c4e19  call dword ptr [edx + 0x2c] 
005c4e1c  test eax, eax 
005c4e1e  jge 0x5c4e2f 
005c4e20  push 0x2c 
005c4e22  push 0x40c928 
005c4e27  push ebx 
005c4e28  push eax 
005c4e29  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4e2f  mov eax, dword ptr [ebp - 0x78] 
005c4e32  push eax 
005c4e33  lea edx, [ebp - 0x58] 
005c4e36  push edx 
005c4e37  mov dword ptr [ebp - 0x78], 0 
005c4e3e  call dword ptr [0x5ea478] __vbaVarSetObj
005c4e44  lea eax, [ebp - 0x60] 
005c4e47  push eax 
005c4e48  lea ecx, [ebp - 0x5c] 
005c4e4b  push ecx 
005c4e4c  push 2 
005c4e4e  call dword ptr [0x5ea484] __vbaFreeStrList
005c4e54  add esp, 0xc 
005c4e57  lea edx, [ebp - 0x74] 
005c4e5a  push edx 
005c4e5b  lea eax, [ebp - 0x70] 
005c4e5e  push eax 
005c4e5f  push 2 
005c4e61  call dword ptr [0x5ea300] __vbaFreeObjList
005c4e67  add esp, 0xc 
005c4e6a  lea ecx, [ebp - 0xd4] 
005c4e70  push ecx 
005c4e71  lea edx, [ebp - 0xc4] 
005c4e77  push edx 
005c4e78  lea eax, [ebp - 0xb4] 
005c4e7e  push eax 
005c4e7f  lea ecx, [ebp - 0xa4] 
005c4e85  push ecx 
005c4e86  lea edx, [ebp - 0x94] 
005c4e8c  push edx 
005c4e8d  push 5 
005c4e8f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c4e95  mov eax, dword ptr [0x5e136c] 
005c4e9a  add esp, 0x18 
005c4e9d  test eax, eax 
005c4e9f  jne 0x5c4eb1 
005c4ea1  push 0x5e136c 
005c4ea6  push 0x40c8e8 
005c4eab  call dword ptr [0x5ea460] __vbaNew2
005c4eb1  mov ebx, dword ptr [0x5e136c] 
005c4eb7  xor eax, eax 
005c4eb9  mov ax, word ptr [0x5e0088] 
005c4ebf  push 0x40c93c 
005c4ec4  mov dword ptr [ebp - 0x10c], ebx 
005c4eca  push eax 
005c4ecb  call dword ptr [0x5ea2b8] __vbaStrI2
005c4ed1  mov edx, eax 
005c4ed3  lea ecx, [ebp - 0x5c] 
005c4ed6  call dword ptr [0x5ea4e8] __vbaStrMove
005c4edc  push eax 
005c4edd  call dword ptr [0x5ea318] __vbaStrCat
005c4ee3  mov edx, eax 
005c4ee5  lea ecx, [ebp - 0x60] 
005c4ee8  call dword ptr [0x5ea4e8] __vbaStrMove
005c4eee  push eax 
005c4eef  push 0x412cc4 
005c4ef4  call dword ptr [0x5ea318] __vbaStrCat
005c4efa  lea ecx, [ebp - 0x6c] 
005c4efd  push ecx 
005c4efe  lea edx, [ebp - 0x34] 
005c4f01  mov dword ptr [ebp - 0x8c], eax 
005c4f07  mov dword ptr [ebp - 0x94], 8 
005c4f11  mov ebx, dword ptr [ebx] 
005c4f13  push edx 
005c4f14  call dword ptr [0x5ea450] __vbaI2Var
005c4f1a  mov ecx, dword ptr [ebp - 0x94] 
005c4f20  mov edx, dword ptr [ebp - 0x90] 
005c4f26  mov dword ptr [ebp - 0x324], ebx 
005c4f2c  mov ebx, dword ptr [ebp - 0x10c] 
005c4f32  push eax 
005c4f33  sub esp, 0x10 
005c4f36  mov eax, esp 
005c4f38  mov dword ptr [eax], ecx 
005c4f3a  mov ecx, dword ptr [ebp - 0x8c] 
005c4f40  mov dword ptr [eax + 4], edx 
005c4f43  mov edx, dword ptr [ebp - 0x88] 
005c4f49  mov dword ptr [eax + 8], ecx 
005c4f4c  mov dword ptr [eax + 0xc], edx 
005c4f4f  mov eax, dword ptr [ebp - 0x324] 
005c4f55  push ebx 
005c4f56  call dword ptr [eax + 0x34] 
005c4f59  test eax, eax 
005c4f5b  jge 0x5c4f6c 
005c4f5d  push 0x34 
005c4f5f  push 0x40c8d8 
005c4f64  push ebx 
005c4f65  push eax 
005c4f66  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c4f6c  mov ecx, dword ptr [esi] 
005c4f6e  push 0x40c928 
005c4f73  push 0 
005c4f75  push 4 
005c4f77  push esi 
005c4f78  call dword ptr [ecx + 0x36c] 
005c4f7e  push eax 
005c4f7f  lea edx, [ebp - 0x70] 
005c4f82  push edx 
005c4f83  call edi 
005c4f85  push eax 
005c4f86  lea eax, [ebp - 0xa4] 
005c4f8c  push eax 
005c4f8d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c4f93  add esp, 0x10 
005c4f96  push eax 
005c4f97  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c4f9d  push eax 
005c4f9e  lea ecx, [ebp - 0x74] 
005c4fa1  push ecx 
005c4fa2  call edi 
005c4fa4  mov ebx, eax 
005c4fa6  mov eax, dword ptr [ebp - 0x6c] 
005c4fa9  mov dword ptr [ebp - 0xcc], eax 
005c4faf  mov eax, 0xa 
005c4fb4  mov dword ptr [ebp - 0xc4], eax 
005c4fba  mov dword ptr [ebp - 0xac], eax 
005c4fc0  lea eax, [ebp - 0x78] 
005c4fc3  push eax 
005c4fc4  lea ecx, [ebp - 0xd4] 
005c4fca  push ecx 
005c4fcb  lea eax, [ebp - 0xc4] 
005c4fd1  push eax 
005c4fd2  lea ecx, [ebp - 0xb4] 
005c4fd8  push ecx 
005c4fd9  mov dword ptr [ebp - 0x6c], 0 
005c4fe0  mov dword ptr [ebp - 0xd4], 9 
005c4fea  mov dword ptr [ebp - 0xbc], 0x80020004 
005c4ff4  mov dword ptr [ebp - 0xb4], 2 
005c4ffe  mov edx, dword ptr [ebx] 
005c5000  push ebx 
005c5001  call dword ptr [edx + 0x2c] 
005c5004  test eax, eax 
005c5006  jge 0x5c5017 
005c5008  push 0x2c 
005c500a  push 0x40c928 
005c500f  push ebx 
005c5010  push eax 
005c5011  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5017  mov eax, dword ptr [ebp - 0x78] 
005c501a  push eax 
005c501b  lea edx, [ebp - 0x58] 
005c501e  push edx 
005c501f  mov dword ptr [ebp - 0x78], 0 
005c5026  call dword ptr [0x5ea478] __vbaVarSetObj
005c502c  lea eax, [ebp - 0x60] 
005c502f  push eax 
005c5030  lea ecx, [ebp - 0x5c] 
005c5033  push ecx 
005c5034  push 2 
005c5036  call dword ptr [0x5ea484] __vbaFreeStrList
005c503c  add esp, 0xc 
005c503f  lea edx, [ebp - 0x74] 
005c5042  push edx 
005c5043  lea eax, [ebp - 0x70] 
005c5046  push eax 
005c5047  push 2 
005c5049  call dword ptr [0x5ea300] __vbaFreeObjList
005c504f  add esp, 0xc 
005c5052  lea ecx, [ebp - 0xd4] 
005c5058  push ecx 
005c5059  lea edx, [ebp - 0xc4] 
005c505f  push edx 
005c5060  lea eax, [ebp - 0xb4] 
005c5066  push eax 
005c5067  lea ecx, [ebp - 0xa4] 
005c506d  push ecx 
005c506e  lea edx, [ebp - 0x94] 
005c5074  push edx 
005c5075  push 5 
005c5077  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c507d  mov eax, dword ptr [0x5e136c] 
005c5082  add esp, 0x18 
005c5085  test eax, eax 
005c5087  jne 0x5c5099 
005c5089  push 0x5e136c 
005c508e  push 0x40c8e8 
005c5093  call dword ptr [0x5ea460] __vbaNew2
005c5099  mov ebx, dword ptr [0x5e136c] 
005c509f  xor eax, eax 
005c50a1  mov ax, word ptr [0x5e0088] 
005c50a7  push 0x40c93c 
005c50ac  mov dword ptr [ebp - 0x10c], ebx 
005c50b2  push eax 
005c50b3  call dword ptr [0x5ea2b8] __vbaStrI2
005c50b9  mov edx, eax 
005c50bb  lea ecx, [ebp - 0x5c] 
005c50be  call dword ptr [0x5ea4e8] __vbaStrMove
005c50c4  push eax 
005c50c5  call dword ptr [0x5ea318] __vbaStrCat
005c50cb  mov edx, eax 
005c50cd  lea ecx, [ebp - 0x60] 
005c50d0  call dword ptr [0x5ea4e8] __vbaStrMove
005c50d6  push eax 
005c50d7  push 0x412ce4 
005c50dc  call dword ptr [0x5ea318] __vbaStrCat
005c50e2  lea ecx, [ebp - 0x6c] 
005c50e5  push ecx 
005c50e6  lea edx, [ebp - 0x34] 
005c50e9  mov dword ptr [ebp - 0x8c], eax 
005c50ef  mov dword ptr [ebp - 0x94], 8 
005c50f9  mov ebx, dword ptr [ebx] 
005c50fb  push edx 
005c50fc  call dword ptr [0x5ea450] __vbaI2Var
005c5102  mov ecx, dword ptr [ebp - 0x94] 
005c5108  mov edx, dword ptr [ebp - 0x90] 
005c510e  mov dword ptr [ebp - 0x328], ebx 
005c5114  mov ebx, dword ptr [ebp - 0x10c] 
005c511a  push eax 
005c511b  sub esp, 0x10 
005c511e  mov eax, esp 
005c5120  mov dword ptr [eax], ecx 
005c5122  mov ecx, dword ptr [ebp - 0x8c] 
005c5128  mov dword ptr [eax + 4], edx 
005c512b  mov edx, dword ptr [ebp - 0x88] 
005c5131  mov dword ptr [eax + 8], ecx 
005c5134  mov dword ptr [eax + 0xc], edx 
005c5137  mov eax, dword ptr [ebp - 0x328] 
005c513d  push ebx 
005c513e  call dword ptr [eax + 0x34] 
005c5141  test eax, eax 
005c5143  jge 0x5c5154 
005c5145  push 0x34 
005c5147  push 0x40c8d8 
005c514c  push ebx 
005c514d  push eax 
005c514e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5154  mov ecx, dword ptr [esi] 
005c5156  push 0x40c928 
005c515b  push 0 
005c515d  push 4 
005c515f  push esi 
005c5160  call dword ptr [ecx + 0x36c] 
005c5166  push eax 
005c5167  lea edx, [ebp - 0x70] 
005c516a  push edx 
005c516b  call edi 
005c516d  push eax 
005c516e  lea eax, [ebp - 0xa4] 
005c5174  push eax 
005c5175  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c517b  add esp, 0x10 
005c517e  push eax 
005c517f  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c5185  push eax 
005c5186  lea ecx, [ebp - 0x74] 
005c5189  push ecx 
005c518a  call edi 
005c518c  mov ebx, eax 
005c518e  mov eax, dword ptr [ebp - 0x6c] 
005c5191  mov dword ptr [ebp - 0xcc], eax 
005c5197  lea eax, [ebp - 0x78] 
005c519a  push eax 
005c519b  lea ecx, [ebp - 0xd4] 
005c51a1  push ecx 
005c51a2  lea eax, [ebp - 0xc4] 
005c51a8  push eax 
005c51a9  lea ecx, [ebp - 0xb4] 
005c51af  push ecx 
005c51b0  mov dword ptr [ebp - 0x6c], 0 
005c51b7  mov dword ptr [ebp - 0xd4], 9 
005c51c1  mov dword ptr [ebp - 0xbc], 0x80020004 
005c51cb  mov dword ptr [ebp - 0xc4], 0xa 
005c51d5  mov dword ptr [ebp - 0xac], 0xb 
005c51df  mov dword ptr [ebp - 0xb4], 2 
005c51e9  mov edx, dword ptr [ebx] 
005c51eb  push ebx 
005c51ec  call dword ptr [edx + 0x2c] 
005c51ef  test eax, eax 
005c51f1  jge 0x5c5202 
005c51f3  push 0x2c 
005c51f5  push 0x40c928 
005c51fa  push ebx 
005c51fb  push eax 
005c51fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5202  mov eax, dword ptr [ebp - 0x78] 
005c5205  push eax 
005c5206  lea edx, [ebp - 0x58] 
005c5209  push edx 
005c520a  mov dword ptr [ebp - 0x78], 0 
005c5211  call dword ptr [0x5ea478] __vbaVarSetObj
005c5217  lea eax, [ebp - 0x60] 
005c521a  push eax 
005c521b  lea ecx, [ebp - 0x5c] 
005c521e  push ecx 
005c521f  push 2 
005c5221  call dword ptr [0x5ea484] __vbaFreeStrList
005c5227  add esp, 0xc 
005c522a  lea edx, [ebp - 0x74] 
005c522d  push edx 
005c522e  lea eax, [ebp - 0x70] 
005c5231  push eax 
005c5232  push 2 
005c5234  call dword ptr [0x5ea300] __vbaFreeObjList
005c523a  add esp, 0xc 
005c523d  lea ecx, [ebp - 0xd4] 
005c5243  push ecx 
005c5244  lea edx, [ebp - 0xc4] 
005c524a  push edx 
005c524b  lea eax, [ebp - 0xb4] 
005c5251  push eax 
005c5252  lea ecx, [ebp - 0xa4] 
005c5258  push ecx 
005c5259  lea edx, [ebp - 0x94] 
005c525f  push edx 
005c5260  push 5 
005c5262  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c5268  mov eax, dword ptr [0x5e136c] 
005c526d  add esp, 0x18 
005c5270  test eax, eax 
005c5272  jne 0x5c5284 
005c5274  push 0x5e136c 
005c5279  push 0x40c8e8 
005c527e  call dword ptr [0x5ea460] __vbaNew2
005c5284  mov ebx, dword ptr [0x5e136c] 
005c528a  xor eax, eax 
005c528c  mov ax, word ptr [0x5e0088] 
005c5292  push 0x40c93c 
005c5297  mov dword ptr [ebp - 0x10c], ebx 
005c529d  push eax 
005c529e  call dword ptr [0x5ea2b8] __vbaStrI2
005c52a4  mov edx, eax 
005c52a6  lea ecx, [ebp - 0x5c] 
005c52a9  call dword ptr [0x5ea4e8] __vbaStrMove
005c52af  push eax 
005c52b0  call dword ptr [0x5ea318] __vbaStrCat
005c52b6  mov edx, eax 
005c52b8  lea ecx, [ebp - 0x60] 
005c52bb  call dword ptr [0x5ea4e8] __vbaStrMove
005c52c1  push eax 
005c52c2  push 0x412d08 
005c52c7  call dword ptr [0x5ea318] __vbaStrCat
005c52cd  lea ecx, [ebp - 0x6c] 
005c52d0  push ecx 
005c52d1  lea edx, [ebp - 0x34] 
005c52d4  mov dword ptr [ebp - 0x8c], eax 
005c52da  mov dword ptr [ebp - 0x94], 8 
005c52e4  mov ebx, dword ptr [ebx] 
005c52e6  push edx 
005c52e7  call dword ptr [0x5ea450] __vbaI2Var
005c52ed  mov ecx, dword ptr [ebp - 0x94] 
005c52f3  mov edx, dword ptr [ebp - 0x90] 
005c52f9  mov dword ptr [ebp - 0x32c], ebx 
005c52ff  mov ebx, dword ptr [ebp - 0x10c] 
005c5305  push eax 
005c5306  sub esp, 0x10 
005c5309  mov eax, esp 
005c530b  mov dword ptr [eax], ecx 
005c530d  mov ecx, dword ptr [ebp - 0x8c] 
005c5313  mov dword ptr [eax + 4], edx 
005c5316  mov edx, dword ptr [ebp - 0x88] 
005c531c  mov dword ptr [eax + 8], ecx 
005c531f  mov dword ptr [eax + 0xc], edx 
005c5322  mov eax, dword ptr [ebp - 0x32c] 
005c5328  push ebx 
005c5329  call dword ptr [eax + 0x34] 
005c532c  test eax, eax 
005c532e  jge 0x5c533f 
005c5330  push 0x34 
005c5332  push 0x40c8d8 
005c5337  push ebx 
005c5338  push eax 
005c5339  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c533f  mov ecx, dword ptr [esi] 
005c5341  push 0x40c928 
005c5346  push 0 
005c5348  push 4 
005c534a  push esi 
005c534b  call dword ptr [ecx + 0x36c] 
005c5351  push eax 
005c5352  lea edx, [ebp - 0x70] 
005c5355  push edx 
005c5356  call edi 
005c5358  push eax 
005c5359  lea eax, [ebp - 0xa4] 
005c535f  push eax 
005c5360  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c5366  add esp, 0x10 
005c5369  push eax 
005c536a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c5370  push eax 
005c5371  lea ecx, [ebp - 0x74] 
005c5374  push ecx 
005c5375  call edi 
005c5377  mov ebx, eax 
005c5379  mov eax, dword ptr [ebp - 0x6c] 
005c537c  mov dword ptr [ebp - 0xcc], eax 
005c5382  lea eax, [ebp - 0x78] 
005c5385  push eax 
005c5386  lea ecx, [ebp - 0xd4] 
005c538c  push ecx 
005c538d  lea eax, [ebp - 0xc4] 
005c5393  push eax 
005c5394  lea ecx, [ebp - 0xb4] 
005c539a  push ecx 
005c539b  mov dword ptr [ebp - 0x6c], 0 
005c53a2  mov dword ptr [ebp - 0xd4], 9 
005c53ac  mov dword ptr [ebp - 0xbc], 0x80020004 
005c53b6  mov dword ptr [ebp - 0xc4], 0xa 
005c53c0  mov dword ptr [ebp - 0xac], 0xc 
005c53ca  mov dword ptr [ebp - 0xb4], 2 
005c53d4  mov edx, dword ptr [ebx] 
005c53d6  push ebx 
005c53d7  call dword ptr [edx + 0x2c] 
005c53da  test eax, eax 
005c53dc  jge 0x5c53ed 
005c53de  push 0x2c 
005c53e0  push 0x40c928 
005c53e5  push ebx 
005c53e6  push eax 
005c53e7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c53ed  mov eax, dword ptr [ebp - 0x78] 
005c53f0  push eax 
005c53f1  lea edx, [ebp - 0x58] 
005c53f4  push edx 
005c53f5  mov dword ptr [ebp - 0x78], 0 
005c53fc  call dword ptr [0x5ea478] __vbaVarSetObj
005c5402  lea eax, [ebp - 0x60] 
005c5405  push eax 
005c5406  lea ecx, [ebp - 0x5c] 
005c5409  push ecx 
005c540a  push 2 
005c540c  call dword ptr [0x5ea484] __vbaFreeStrList
005c5412  add esp, 0xc 
005c5415  lea edx, [ebp - 0x74] 
005c5418  push edx 
005c5419  lea eax, [ebp - 0x70] 
005c541c  push eax 
005c541d  push 2 
005c541f  call dword ptr [0x5ea300] __vbaFreeObjList
005c5425  add esp, 0xc 
005c5428  lea ecx, [ebp - 0xd4] 
005c542e  push ecx 
005c542f  lea edx, [ebp - 0xc4] 
005c5435  push edx 
005c5436  lea eax, [ebp - 0xb4] 
005c543c  push eax 
005c543d  lea ecx, [ebp - 0xa4] 
005c5443  push ecx 
005c5444  lea edx, [ebp - 0x94] 
005c544a  push edx 
005c544b  push 5 
005c544d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c5453  mov eax, dword ptr [0x5e136c] 
005c5458  add esp, 0x18 
005c545b  test eax, eax 
005c545d  jne 0x5c546f 
005c545f  push 0x5e136c 
005c5464  push 0x40c8e8 
005c5469  call dword ptr [0x5ea460] __vbaNew2
005c546f  mov ebx, dword ptr [0x5e136c] 
005c5475  xor eax, eax 
005c5477  mov ax, word ptr [0x5e0088] 
005c547d  push 0x40c93c 
005c5482  mov dword ptr [ebp - 0x10c], ebx 
005c5488  push eax 
005c5489  call dword ptr [0x5ea2b8] __vbaStrI2
005c548f  mov edx, eax 
005c5491  lea ecx, [ebp - 0x5c] 
005c5494  call dword ptr [0x5ea4e8] __vbaStrMove
005c549a  push eax 
005c549b  call dword ptr [0x5ea318] __vbaStrCat
005c54a1  mov edx, eax 
005c54a3  lea ecx, [ebp - 0x60] 
005c54a6  call dword ptr [0x5ea4e8] __vbaStrMove
005c54ac  push eax 
005c54ad  push 0x412d2c 
005c54b2  call dword ptr [0x5ea318] __vbaStrCat
005c54b8  lea ecx, [ebp - 0x6c] 
005c54bb  push ecx 
005c54bc  lea edx, [ebp - 0x34] 
005c54bf  mov dword ptr [ebp - 0x8c], eax 
005c54c5  mov dword ptr [ebp - 0x94], 8 
005c54cf  mov ebx, dword ptr [ebx] 
005c54d1  push edx 
005c54d2  call dword ptr [0x5ea450] __vbaI2Var
005c54d8  mov ecx, dword ptr [ebp - 0x94] 
005c54de  mov edx, dword ptr [ebp - 0x90] 
005c54e4  mov dword ptr [ebp - 0x330], ebx 
005c54ea  mov ebx, dword ptr [ebp - 0x10c] 
005c54f0  push eax 
005c54f1  sub esp, 0x10 
005c54f4  mov eax, esp 
005c54f6  mov dword ptr [eax], ecx 
005c54f8  mov ecx, dword ptr [ebp - 0x8c] 
005c54fe  mov dword ptr [eax + 4], edx 
005c5501  mov edx, dword ptr [ebp - 0x88] 
005c5507  mov dword ptr [eax + 8], ecx 
005c550a  mov dword ptr [eax + 0xc], edx 
005c550d  mov eax, dword ptr [ebp - 0x330] 
005c5513  push ebx 
005c5514  call dword ptr [eax + 0x34] 
005c5517  test eax, eax 
005c5519  jge 0x5c552a 
005c551b  push 0x34 
005c551d  push 0x40c8d8 
005c5522  push ebx 
005c5523  push eax 
005c5524  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c552a  mov ecx, dword ptr [esi] 
005c552c  push 0x40c928 
005c5531  push 0 
005c5533  push 4 
005c5535  push esi 
005c5536  call dword ptr [ecx + 0x36c] 
005c553c  push eax 
005c553d  lea edx, [ebp - 0x70] 
005c5540  push edx 
005c5541  call edi 
005c5543  push eax 
005c5544  lea eax, [ebp - 0xa4] 
005c554a  push eax 
005c554b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c5551  add esp, 0x10 
005c5554  push eax 
005c5555  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c555b  push eax 
005c555c  lea ecx, [ebp - 0x74] 
005c555f  push ecx 
005c5560  call edi 
005c5562  mov ebx, eax 
005c5564  mov eax, dword ptr [ebp - 0x6c] 
005c5567  mov dword ptr [ebp - 0xcc], eax 
005c556d  lea eax, [ebp - 0x78] 
005c5570  push eax 
005c5571  lea ecx, [ebp - 0xd4] 
005c5577  push ecx 
005c5578  lea eax, [ebp - 0xc4] 
005c557e  push eax 
005c557f  lea ecx, [ebp - 0xb4] 
005c5585  push ecx 
005c5586  mov dword ptr [ebp - 0x6c], 0 
005c558d  mov dword ptr [ebp - 0xd4], 9 
005c5597  mov dword ptr [ebp - 0xbc], 0x80020004 
005c55a1  mov dword ptr [ebp - 0xc4], 0xa 
005c55ab  mov dword ptr [ebp - 0xac], 0xd 
005c55b5  mov dword ptr [ebp - 0xb4], 2 
005c55bf  mov edx, dword ptr [ebx] 
005c55c1  push ebx 
005c55c2  call dword ptr [edx + 0x2c] 
005c55c5  test eax, eax 
005c55c7  jge 0x5c55d8 
005c55c9  push 0x2c 
005c55cb  push 0x40c928 
005c55d0  push ebx 
005c55d1  push eax 
005c55d2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c55d8  mov eax, dword ptr [ebp - 0x78] 
005c55db  push eax 
005c55dc  lea edx, [ebp - 0x58] 
005c55df  push edx 
005c55e0  mov dword ptr [ebp - 0x78], 0 
005c55e7  call dword ptr [0x5ea478] __vbaVarSetObj
005c55ed  lea eax, [ebp - 0x60] 
005c55f0  push eax 
005c55f1  lea ecx, [ebp - 0x5c] 
005c55f4  push ecx 
005c55f5  push 2 
005c55f7  call dword ptr [0x5ea484] __vbaFreeStrList
005c55fd  add esp, 0xc 
005c5600  lea edx, [ebp - 0x74] 
005c5603  push edx 
005c5604  lea eax, [ebp - 0x70] 
005c5607  push eax 
005c5608  push 2 
005c560a  call dword ptr [0x5ea300] __vbaFreeObjList
005c5610  add esp, 0xc 
005c5613  lea ecx, [ebp - 0xd4] 
005c5619  push ecx 
005c561a  lea edx, [ebp - 0xc4] 
005c5620  push edx 
005c5621  lea eax, [ebp - 0xb4] 
005c5627  push eax 
005c5628  lea ecx, [ebp - 0xa4] 
005c562e  push ecx 
005c562f  lea edx, [ebp - 0x94] 
005c5635  push edx 
005c5636  push 5 
005c5638  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c563e  mov eax, dword ptr [0x5e136c] 
005c5643  add esp, 0x18 
005c5646  test eax, eax 
005c5648  jne 0x5c565a 
005c564a  push 0x5e136c 
005c564f  push 0x40c8e8 
005c5654  call dword ptr [0x5ea460] __vbaNew2
005c565a  mov ebx, dword ptr [0x5e136c] 
005c5660  xor eax, eax 
005c5662  mov ax, word ptr [0x5e0088] 
005c5668  push 0x40c93c 
005c566d  mov dword ptr [ebp - 0x10c], ebx 
005c5673  push eax 
005c5674  call dword ptr [0x5ea2b8] __vbaStrI2
005c567a  mov edx, eax 
005c567c  lea ecx, [ebp - 0x5c] 
005c567f  call dword ptr [0x5ea4e8] __vbaStrMove
005c5685  push eax 
005c5686  call dword ptr [0x5ea318] __vbaStrCat
005c568c  mov edx, eax 
005c568e  lea ecx, [ebp - 0x60] 
005c5691  call dword ptr [0x5ea4e8] __vbaStrMove
005c5697  push eax 
005c5698  push 0x412d50 
005c569d  call dword ptr [0x5ea318] __vbaStrCat
005c56a3  lea ecx, [ebp - 0x6c] 
005c56a6  push ecx 
005c56a7  lea edx, [ebp - 0x34] 
005c56aa  mov dword ptr [ebp - 0x8c], eax 
005c56b0  mov dword ptr [ebp - 0x94], 8 
005c56ba  mov ebx, dword ptr [ebx] 
005c56bc  push edx 
005c56bd  call dword ptr [0x5ea450] __vbaI2Var
005c56c3  mov ecx, dword ptr [ebp - 0x94] 
005c56c9  mov edx, dword ptr [ebp - 0x90] 
005c56cf  mov dword ptr [ebp - 0x334], ebx 
005c56d5  mov ebx, dword ptr [ebp - 0x10c] 
005c56db  push eax 
005c56dc  sub esp, 0x10 
005c56df  mov eax, esp 
005c56e1  mov dword ptr [eax], ecx 
005c56e3  mov ecx, dword ptr [ebp - 0x8c] 
005c56e9  mov dword ptr [eax + 4], edx 
005c56ec  mov edx, dword ptr [ebp - 0x88] 
005c56f2  mov dword ptr [eax + 8], ecx 
005c56f5  mov dword ptr [eax + 0xc], edx 
005c56f8  mov eax, dword ptr [ebp - 0x334] 
005c56fe  push ebx 
005c56ff  call dword ptr [eax + 0x34] 
005c5702  test eax, eax 
005c5704  jge 0x5c5715 
005c5706  push 0x34 
005c5708  push 0x40c8d8 
005c570d  push ebx 
005c570e  push eax 
005c570f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5715  mov ecx, dword ptr [esi] 
005c5717  push 0x40c928 
005c571c  push 0 
005c571e  push 4 
005c5720  push esi 
005c5721  call dword ptr [ecx + 0x36c] 
005c5727  push eax 
005c5728  lea edx, [ebp - 0x70] 
005c572b  push edx 
005c572c  call edi 
005c572e  push eax 
005c572f  lea eax, [ebp - 0xa4] 
005c5735  push eax 
005c5736  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c573c  add esp, 0x10 
005c573f  push eax 
005c5740  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c5746  push eax 
005c5747  lea ecx, [ebp - 0x74] 
005c574a  push ecx 
005c574b  call edi 
005c574d  mov ebx, eax 
005c574f  mov eax, dword ptr [ebp - 0x6c] 
005c5752  mov dword ptr [ebp - 0xcc], eax 
005c5758  lea eax, [ebp - 0x78] 
005c575b  push eax 
005c575c  lea ecx, [ebp - 0xd4] 
005c5762  push ecx 
005c5763  lea eax, [ebp - 0xc4] 
005c5769  push eax 
005c576a  lea ecx, [ebp - 0xb4] 
005c5770  push ecx 
005c5771  mov dword ptr [ebp - 0x6c], 0 
005c5778  mov dword ptr [ebp - 0xd4], 9 
005c5782  mov dword ptr [ebp - 0xbc], 0x80020004 
005c578c  mov dword ptr [ebp - 0xc4], 0xa 
005c5796  mov dword ptr [ebp - 0xac], 0xe 
005c57a0  mov dword ptr [ebp - 0xb4], 2 
005c57aa  mov edx, dword ptr [ebx] 
005c57ac  push ebx 
005c57ad  call dword ptr [edx + 0x2c] 
005c57b0  test eax, eax 
005c57b2  jge 0x5c57c3 
005c57b4  push 0x2c 
005c57b6  push 0x40c928 
005c57bb  push ebx 
005c57bc  push eax 
005c57bd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c57c3  mov eax, dword ptr [ebp - 0x78] 
005c57c6  push eax 
005c57c7  lea edx, [ebp - 0x58] 
005c57ca  push edx 
005c57cb  mov dword ptr [ebp - 0x78], 0 
005c57d2  call dword ptr [0x5ea478] __vbaVarSetObj
005c57d8  lea eax, [ebp - 0x60] 
005c57db  push eax 
005c57dc  lea ecx, [ebp - 0x5c] 
005c57df  push ecx 
005c57e0  push 2 
005c57e2  call dword ptr [0x5ea484] __vbaFreeStrList
005c57e8  add esp, 0xc 
005c57eb  lea edx, [ebp - 0x74] 
005c57ee  push edx 
005c57ef  lea eax, [ebp - 0x70] 
005c57f2  push eax 
005c57f3  push 2 
005c57f5  call dword ptr [0x5ea300] __vbaFreeObjList
005c57fb  add esp, 0xc 
005c57fe  lea ecx, [ebp - 0xd4] 
005c5804  push ecx 
005c5805  lea edx, [ebp - 0xc4] 
005c580b  push edx 
005c580c  lea eax, [ebp - 0xb4] 
005c5812  push eax 
005c5813  lea ecx, [ebp - 0xa4] 
005c5819  push ecx 
005c581a  lea edx, [ebp - 0x94] 
005c5820  push edx 
005c5821  push 5 
005c5823  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c5829  mov eax, dword ptr [0x5e136c] 
005c582e  add esp, 0x18 
005c5831  test eax, eax 
005c5833  jne 0x5c5845 
005c5835  push 0x5e136c 
005c583a  push 0x40c8e8 
005c583f  call dword ptr [0x5ea460] __vbaNew2
005c5845  mov ebx, dword ptr [0x5e136c] 
005c584b  xor eax, eax 
005c584d  mov ax, word ptr [0x5e0088] 
005c5853  push 0x40c93c 
005c5858  mov dword ptr [ebp - 0x10c], ebx 
005c585e  push eax 
005c585f  call dword ptr [0x5ea2b8] __vbaStrI2
005c5865  mov edx, eax 
005c5867  lea ecx, [ebp - 0x5c] 
005c586a  call dword ptr [0x5ea4e8] __vbaStrMove
005c5870  push eax 
005c5871  call dword ptr [0x5ea318] __vbaStrCat
005c5877  mov edx, eax 
005c5879  lea ecx, [ebp - 0x60] 
005c587c  call dword ptr [0x5ea4e8] __vbaStrMove
005c5882  push eax 
005c5883  push 0x412d70 
005c5888  call dword ptr [0x5ea318] __vbaStrCat
005c588e  lea ecx, [ebp - 0x6c] 
005c5891  push ecx 
005c5892  lea edx, [ebp - 0x34] 
005c5895  mov dword ptr [ebp - 0x8c], eax 
005c589b  mov dword ptr [ebp - 0x94], 8 
005c58a5  mov ebx, dword ptr [ebx] 
005c58a7  push edx 
005c58a8  call dword ptr [0x5ea450] __vbaI2Var
005c58ae  mov ecx, dword ptr [ebp - 0x94] 
005c58b4  mov edx, dword ptr [ebp - 0x90] 
005c58ba  mov dword ptr [ebp - 0x338], ebx 
005c58c0  mov ebx, dword ptr [ebp - 0x10c] 
005c58c6  push eax 
005c58c7  sub esp, 0x10 
005c58ca  mov eax, esp 
005c58cc  mov dword ptr [eax], ecx 
005c58ce  mov ecx, dword ptr [ebp - 0x8c] 
005c58d4  mov dword ptr [eax + 4], edx 
005c58d7  mov edx, dword ptr [ebp - 0x88] 
005c58dd  mov dword ptr [eax + 8], ecx 
005c58e0  mov dword ptr [eax + 0xc], edx 
005c58e3  mov eax, dword ptr [ebp - 0x338] 
005c58e9  push ebx 
005c58ea  call dword ptr [eax + 0x34] 
005c58ed  test eax, eax 
005c58ef  jge 0x5c5900 
005c58f1  push 0x34 
005c58f3  push 0x40c8d8 
005c58f8  push ebx 
005c58f9  push eax 
005c58fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5900  mov ecx, dword ptr [esi] 
005c5902  push 0x40c928 
005c5907  push 0 
005c5909  push 4 
005c590b  push esi 
005c590c  call dword ptr [ecx + 0x36c] 
005c5912  push eax 
005c5913  lea edx, [ebp - 0x70] 
005c5916  push edx 
005c5917  call edi 
005c5919  push eax 
005c591a  lea eax, [ebp - 0xa4] 
005c5920  push eax 
005c5921  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c5927  add esp, 0x10 
005c592a  push eax 
005c592b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c5931  push eax 
005c5932  lea ecx, [ebp - 0x74] 
005c5935  push ecx 
005c5936  call edi 
005c5938  mov ebx, eax 
005c593a  mov eax, dword ptr [ebp - 0x6c] 
005c593d  mov dword ptr [ebp - 0xcc], eax 
005c5943  lea eax, [ebp - 0x78] 
005c5946  push eax 
005c5947  lea ecx, [ebp - 0xd4] 
005c594d  push ecx 
005c594e  lea eax, [ebp - 0xc4] 
005c5954  push eax 
005c5955  lea ecx, [ebp - 0xb4] 
005c595b  push ecx 
005c595c  mov dword ptr [ebp - 0x6c], 0 
005c5963  mov dword ptr [ebp - 0xd4], 9 
005c596d  mov dword ptr [ebp - 0xbc], 0x80020004 
005c5977  mov dword ptr [ebp - 0xc4], 0xa 
005c5981  mov dword ptr [ebp - 0xac], 0xf 
005c598b  mov dword ptr [ebp - 0xb4], 2 
005c5995  mov edx, dword ptr [ebx] 
005c5997  push ebx 
005c5998  call dword ptr [edx + 0x2c] 
005c599b  test eax, eax 
005c599d  jge 0x5c59ae 
005c599f  push 0x2c 
005c59a1  push 0x40c928 
005c59a6  push ebx 
005c59a7  push eax 
005c59a8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c59ae  mov eax, dword ptr [ebp - 0x78] 
005c59b1  push eax 
005c59b2  lea edx, [ebp - 0x58] 
005c59b5  push edx 
005c59b6  mov dword ptr [ebp - 0x78], 0 
005c59bd  call dword ptr [0x5ea478] __vbaVarSetObj
005c59c3  lea eax, [ebp - 0x60] 
005c59c6  push eax 
005c59c7  lea ecx, [ebp - 0x5c] 
005c59ca  push ecx 
005c59cb  push 2 
005c59cd  call dword ptr [0x5ea484] __vbaFreeStrList
005c59d3  add esp, 0xc 
005c59d6  lea edx, [ebp - 0x74] 
005c59d9  push edx 
005c59da  lea eax, [ebp - 0x70] 
005c59dd  push eax 
005c59de  push 2 
005c59e0  call dword ptr [0x5ea300] __vbaFreeObjList
005c59e6  add esp, 0xc 
005c59e9  lea ecx, [ebp - 0xd4] 
005c59ef  push ecx 
005c59f0  lea edx, [ebp - 0xc4] 
005c59f6  push edx 
005c59f7  lea eax, [ebp - 0xb4] 
005c59fd  push eax 
005c59fe  lea ecx, [ebp - 0xa4] 
005c5a04  push ecx 
005c5a05  lea edx, [ebp - 0x94] 
005c5a0b  push edx 
005c5a0c  push 5 
005c5a0e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c5a14  mov eax, dword ptr [0x5e136c] 
005c5a19  add esp, 0x18 
005c5a1c  test eax, eax 
005c5a1e  jne 0x5c5a30 
005c5a20  push 0x5e136c 
005c5a25  push 0x40c8e8 
005c5a2a  call dword ptr [0x5ea460] __vbaNew2
005c5a30  mov ebx, dword ptr [0x5e136c] 
005c5a36  xor eax, eax 
005c5a38  mov ax, word ptr [0x5e0088] 
005c5a3e  push 0x40c93c 
005c5a43  mov dword ptr [ebp - 0x10c], ebx 
005c5a49  push eax 
005c5a4a  call dword ptr [0x5ea2b8] __vbaStrI2
005c5a50  mov edx, eax 
005c5a52  lea ecx, [ebp - 0x5c] 
005c5a55  call dword ptr [0x5ea4e8] __vbaStrMove
005c5a5b  push eax 
005c5a5c  call dword ptr [0x5ea318] __vbaStrCat
005c5a62  mov edx, eax 
005c5a64  lea ecx, [ebp - 0x60] 
005c5a67  call dword ptr [0x5ea4e8] __vbaStrMove
005c5a6d  push eax 
005c5a6e  push 0x412d94 
005c5a73  call dword ptr [0x5ea318] __vbaStrCat
005c5a79  lea ecx, [ebp - 0x6c] 
005c5a7c  push ecx 
005c5a7d  lea edx, [ebp - 0x34] 
005c5a80  mov dword ptr [ebp - 0x8c], eax 
005c5a86  mov dword ptr [ebp - 0x94], 8 
005c5a90  mov ebx, dword ptr [ebx] 
005c5a92  push edx 
005c5a93  call dword ptr [0x5ea450] __vbaI2Var
005c5a99  mov ecx, dword ptr [ebp - 0x94] 
005c5a9f  mov edx, dword ptr [ebp - 0x90] 
005c5aa5  mov dword ptr [ebp - 0x33c], ebx 
005c5aab  mov ebx, dword ptr [ebp - 0x10c] 
005c5ab1  push eax 
005c5ab2  sub esp, 0x10 
005c5ab5  mov eax, esp 
005c5ab7  mov dword ptr [eax], ecx 
005c5ab9  mov ecx, dword ptr [ebp - 0x8c] 
005c5abf  mov dword ptr [eax + 4], edx 
005c5ac2  mov edx, dword ptr [ebp - 0x88] 
005c5ac8  mov dword ptr [eax + 8], ecx 
005c5acb  mov dword ptr [eax + 0xc], edx 
005c5ace  mov eax, dword ptr [ebp - 0x33c] 
005c5ad4  push ebx 
005c5ad5  call dword ptr [eax + 0x34] 
005c5ad8  test eax, eax 
005c5ada  jge 0x5c5aeb 
005c5adc  push 0x34 
005c5ade  push 0x40c8d8 
005c5ae3  push ebx 
005c5ae4  push eax 
005c5ae5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5aeb  mov ecx, dword ptr [esi] 
005c5aed  push 0x40c928 
005c5af2  push 0 
005c5af4  push 4 
005c5af6  push esi 
005c5af7  call dword ptr [ecx + 0x36c] 
005c5afd  push eax 
005c5afe  lea edx, [ebp - 0x70] 
005c5b01  push edx 
005c5b02  call edi 
005c5b04  push eax 
005c5b05  lea eax, [ebp - 0xa4] 
005c5b0b  push eax 
005c5b0c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c5b12  add esp, 0x10 
005c5b15  push eax 
005c5b16  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c5b1c  push eax 
005c5b1d  lea ecx, [ebp - 0x74] 
005c5b20  push ecx 
005c5b21  call edi 
005c5b23  mov ebx, eax 
005c5b25  mov eax, dword ptr [ebp - 0x6c] 
005c5b28  mov dword ptr [ebp - 0xcc], eax 
005c5b2e  lea eax, [ebp - 0x78] 
005c5b31  push eax 
005c5b32  lea ecx, [ebp - 0xd4] 
005c5b38  push ecx 
005c5b39  lea eax, [ebp - 0xc4] 
005c5b3f  push eax 
005c5b40  lea ecx, [ebp - 0xb4] 
005c5b46  push ecx 
005c5b47  mov dword ptr [ebp - 0x6c], 0 
005c5b4e  mov dword ptr [ebp - 0xd4], 9 
005c5b58  mov dword ptr [ebp - 0xbc], 0x80020004 
005c5b62  mov dword ptr [ebp - 0xc4], 0xa 
005c5b6c  mov dword ptr [ebp - 0xac], 0x10 
005c5b76  mov dword ptr [ebp - 0xb4], 2 
005c5b80  mov edx, dword ptr [ebx] 
005c5b82  push ebx 
005c5b83  call dword ptr [edx + 0x2c] 
005c5b86  test eax, eax 
005c5b88  jge 0x5c5b99 
005c5b8a  push 0x2c 
005c5b8c  push 0x40c928 
005c5b91  push ebx 
005c5b92  push eax 
005c5b93  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5b99  mov eax, dword ptr [ebp - 0x78] 
005c5b9c  push eax 
005c5b9d  lea edx, [ebp - 0x58] 
005c5ba0  push edx 
005c5ba1  mov dword ptr [ebp - 0x78], 0 
005c5ba8  call dword ptr [0x5ea478] __vbaVarSetObj
005c5bae  lea eax, [ebp - 0x60] 
005c5bb1  push eax 
005c5bb2  lea ecx, [ebp - 0x5c] 
005c5bb5  push ecx 
005c5bb6  push 2 
005c5bb8  call dword ptr [0x5ea484] __vbaFreeStrList
005c5bbe  add esp, 0xc 
005c5bc1  lea edx, [ebp - 0x74] 
005c5bc4  push edx 
005c5bc5  lea eax, [ebp - 0x70] 
005c5bc8  push eax 
005c5bc9  push 2 
005c5bcb  call dword ptr [0x5ea300] __vbaFreeObjList
005c5bd1  add esp, 0xc 
005c5bd4  lea ecx, [ebp - 0xd4] 
005c5bda  push ecx 
005c5bdb  lea edx, [ebp - 0xc4] 
005c5be1  push edx 
005c5be2  lea eax, [ebp - 0xb4] 
005c5be8  push eax 
005c5be9  lea ecx, [ebp - 0xa4] 
005c5bef  push ecx 
005c5bf0  lea edx, [ebp - 0x94] 
005c5bf6  push edx 
005c5bf7  push 5 
005c5bf9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c5bff  mov eax, dword ptr [esi] 
005c5c01  add esp, 0x18 
005c5c04  push esi 
005c5c05  call dword ptr [eax + 0x330] 
005c5c0b  push eax 
005c5c0c  lea ecx, [ebp - 0x80] 
005c5c0f  push ecx 
005c5c10  call edi 
005c5c12  mov edx, dword ptr [esi] 
005c5c14  push 0x40c928 
005c5c19  push 0 
005c5c1b  push 4 
005c5c1d  push esi 
005c5c1e  mov dword ptr [ebp - 0x11c], eax 
005c5c24  call dword ptr [edx + 0x36c] 
005c5c2a  push eax 
005c5c2b  lea eax, [ebp - 0x6c] 
005c5c2e  push eax 
005c5c2f  call edi 
005c5c31  push eax 
005c5c32  lea ecx, [ebp - 0x94] 
005c5c38  push ecx 
005c5c39  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c5c3f  add esp, 0x10 
005c5c42  push eax 
005c5c43  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c5c49  push eax 
005c5c4a  lea edx, [ebp - 0x70] 
005c5c4d  push edx 
005c5c4e  call edi 
005c5c50  lea ecx, [ebp - 0x74] 
005c5c53  push ecx 
005c5c54  lea edx, [ebp - 0xa4] 
005c5c5a  mov ebx, eax 
005c5c5c  push edx 
005c5c5d  mov dword ptr [ebp - 0x9c], 1 
005c5c67  mov dword ptr [ebp - 0xa4], 2 
005c5c71  mov eax, dword ptr [ebx] 
005c5c73  push ebx 
005c5c74  call dword ptr [eax + 0x24] 
005c5c77  test eax, eax 
005c5c79  jge 0x5c5c8a 
005c5c7b  push 0x24 
005c5c7d  push 0x40c928 
005c5c82  push ebx 
005c5c83  push eax 
005c5c84  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5c8a  mov eax, dword ptr [ebp - 0x74] 
005c5c8d  mov ecx, dword ptr [eax] 
005c5c8f  lea edx, [ebp - 0x78] 
005c5c92  push edx 
005c5c93  push eax 
005c5c94  mov ebx, eax 
005c5c96  call dword ptr [ecx + 0x34] 
005c5c99  test eax, eax 
005c5c9b  jge 0x5c5cac 
005c5c9d  push 0x34 
005c5c9f  push 0x40c970 
005c5ca4  push ebx 
005c5ca5  push eax 
005c5ca6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5cac  mov eax, dword ptr [ebp - 0x78] 
005c5caf  mov ecx, dword ptr [ebp - 0x11c] 
005c5cb5  push eax 
005c5cb6  lea edx, [ebp - 0x7c] 
005c5cb9  mov dword ptr [ebp - 0x78], 0 
005c5cc0  mov ebx, dword ptr [ecx] 
005c5cc2  push edx 
005c5cc3  call edi 
005c5cc5  push eax 
005c5cc6  mov dword ptr [ebp - 0x340], ebx 
005c5ccc  mov ebx, dword ptr [ebp - 0x11c] 
005c5cd2  mov eax, dword ptr [ebp - 0x340] 
005c5cd8  push ebx 
005c5cd9  call dword ptr [eax + 0x64] 
005c5cdc  test eax, eax 
005c5cde  jge 0x5c5cef 
005c5ce0  push 0x64 
005c5ce2  push 0x40d8e0 
005c5ce7  push ebx 
005c5ce8  push eax 
005c5ce9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5cef  lea ecx, [ebp - 0x80] 
005c5cf2  push ecx 
005c5cf3  lea edx, [ebp - 0x7c] 
005c5cf6  push edx 
005c5cf7  lea eax, [ebp - 0x74] 
005c5cfa  push eax 
005c5cfb  lea ecx, [ebp - 0x70] 
005c5cfe  push ecx 
005c5cff  lea edx, [ebp - 0x6c] 
005c5d02  push edx 
005c5d03  push 5 
005c5d05  call dword ptr [0x5ea300] __vbaFreeObjList
005c5d0b  add esp, 0x18 
005c5d0e  lea eax, [ebp - 0xa4] 
005c5d14  push eax 
005c5d15  lea ecx, [ebp - 0x94] 
005c5d1b  push ecx 
005c5d1c  push 2 
005c5d1e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c5d24  mov eax, dword ptr [0x5e136c] 
005c5d29  add esp, 0xc 
005c5d2c  test eax, eax 
005c5d2e  jne 0x5c5d40 
005c5d30  push 0x5e136c 
005c5d35  push 0x40c8e8 
005c5d3a  call dword ptr [0x5ea460] __vbaNew2
005c5d40  mov ebx, dword ptr [0x5e136c] 
005c5d46  xor edx, edx 
005c5d48  mov dx, word ptr [0x5e0088] 
005c5d4f  push 0x40c93c 
005c5d54  mov dword ptr [ebp - 0x10c], ebx 
005c5d5a  push edx 
005c5d5b  call dword ptr [0x5ea2b8] __vbaStrI2
005c5d61  mov edx, eax 
005c5d63  lea ecx, [ebp - 0x5c] 
005c5d66  call dword ptr [0x5ea4e8] __vbaStrMove
005c5d6c  push eax 
005c5d6d  call dword ptr [0x5ea318] __vbaStrCat
005c5d73  mov edx, eax 
005c5d75  lea ecx, [ebp - 0x60] 
005c5d78  call dword ptr [0x5ea4e8] __vbaStrMove
005c5d7e  push eax 
005c5d7f  push 0x412db8 
005c5d84  call dword ptr [0x5ea318] __vbaStrCat
005c5d8a  mov dword ptr [ebp - 0x8c], eax 
005c5d90  lea eax, [ebp - 0x6c] 
005c5d93  push eax 
005c5d94  lea ecx, [ebp - 0x34] 
005c5d97  mov dword ptr [ebp - 0x94], 8 
005c5da1  mov ebx, dword ptr [ebx] 
005c5da3  push ecx 
005c5da4  call dword ptr [0x5ea450] __vbaI2Var
005c5daa  mov ecx, dword ptr [ebp - 0x90] 
005c5db0  mov dword ptr [ebp - 0x344], ebx 
005c5db6  mov ebx, dword ptr [ebp - 0x10c] 
005c5dbc  push eax 
005c5dbd  mov eax, dword ptr [ebp - 0x94] 
005c5dc3  sub esp, 0x10 
005c5dc6  mov edx, esp 
005c5dc8  mov dword ptr [edx], eax 
005c5dca  mov eax, dword ptr [ebp - 0x8c] 
005c5dd0  mov dword ptr [edx + 4], ecx 
005c5dd3  mov ecx, dword ptr [ebp - 0x88] 
005c5dd9  mov dword ptr [edx + 8], eax 
005c5ddc  mov dword ptr [edx + 0xc], ecx 
005c5ddf  mov edx, dword ptr [ebp - 0x344] 
005c5de5  push ebx 
005c5de6  call dword ptr [edx + 0x34] 
005c5de9  test eax, eax 
005c5deb  jge 0x5c5dfc 
005c5ded  push 0x34 
005c5def  push 0x40c8d8 
005c5df4  push ebx 
005c5df5  push eax 
005c5df6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5dfc  mov eax, dword ptr [esi] 
005c5dfe  push 0x40c928 
005c5e03  push 0 
005c5e05  push 4 
005c5e07  push esi 
005c5e08  call dword ptr [eax + 0x36c] 
005c5e0e  push eax 
005c5e0f  lea ecx, [ebp - 0x70] 
005c5e12  push ecx 
005c5e13  call edi 
005c5e15  push eax 
005c5e16  lea edx, [ebp - 0xa4] 
005c5e1c  push edx 
005c5e1d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c5e23  add esp, 0x10 
005c5e26  push eax 
005c5e27  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c5e2d  push eax 
005c5e2e  lea eax, [ebp - 0x74] 
005c5e31  push eax 
005c5e32  call edi 
005c5e34  mov ebx, eax 
005c5e36  mov eax, dword ptr [ebp - 0x6c] 
005c5e39  mov dword ptr [ebp - 0xcc], eax 
005c5e3f  lea edx, [ebp - 0x78] 
005c5e42  push edx 
005c5e43  lea eax, [ebp - 0xd4] 
005c5e49  push eax 
005c5e4a  lea edx, [ebp - 0xc4] 
005c5e50  push edx 
005c5e51  lea eax, [ebp - 0xb4] 
005c5e57  push eax 
005c5e58  mov dword ptr [ebp - 0x6c], 0 
005c5e5f  mov dword ptr [ebp - 0xd4], 9 
005c5e69  mov dword ptr [ebp - 0xbc], 0x80020004 
005c5e73  mov dword ptr [ebp - 0xc4], 0xa 
005c5e7d  mov dword ptr [ebp - 0xac], 0x11 
005c5e87  mov dword ptr [ebp - 0xb4], 2 
005c5e91  mov ecx, dword ptr [ebx] 
005c5e93  push ebx 
005c5e94  call dword ptr [ecx + 0x2c] 
005c5e97  test eax, eax 
005c5e99  jge 0x5c5eaa 
005c5e9b  push 0x2c 
005c5e9d  push 0x40c928 
005c5ea2  push ebx 
005c5ea3  push eax 
005c5ea4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5eaa  mov eax, dword ptr [ebp - 0x78] 
005c5ead  push eax 
005c5eae  lea ecx, [ebp - 0x58] 
005c5eb1  push ecx 
005c5eb2  mov dword ptr [ebp - 0x78], 0 
005c5eb9  call dword ptr [0x5ea478] __vbaVarSetObj
005c5ebf  lea edx, [ebp - 0x60] 
005c5ec2  push edx 
005c5ec3  lea eax, [ebp - 0x5c] 
005c5ec6  push eax 
005c5ec7  push 2 
005c5ec9  call dword ptr [0x5ea484] __vbaFreeStrList
005c5ecf  add esp, 0xc 
005c5ed2  lea ecx, [ebp - 0x74] 
005c5ed5  push ecx 
005c5ed6  lea edx, [ebp - 0x70] 
005c5ed9  push edx 
005c5eda  push 2 
005c5edc  call dword ptr [0x5ea300] __vbaFreeObjList
005c5ee2  add esp, 0xc 
005c5ee5  lea eax, [ebp - 0xd4] 
005c5eeb  push eax 
005c5eec  lea ecx, [ebp - 0xc4] 
005c5ef2  push ecx 
005c5ef3  lea edx, [ebp - 0xb4] 
005c5ef9  push edx 
005c5efa  lea eax, [ebp - 0xa4] 
005c5f00  push eax 
005c5f01  lea ecx, [ebp - 0x94] 
005c5f07  push ecx 
005c5f08  push 5 
005c5f0a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c5f10  mov eax, dword ptr [0x5e136c] 
005c5f15  add esp, 0x18 
005c5f18  test eax, eax 
005c5f1a  jne 0x5c5f2c 
005c5f1c  push 0x5e136c 
005c5f21  push 0x40c8e8 
005c5f26  call dword ptr [0x5ea460] __vbaNew2
005c5f2c  mov ebx, dword ptr [0x5e136c] 
005c5f32  xor edx, edx 
005c5f34  mov dx, word ptr [0x5e0088] 
005c5f3b  push 0x40c93c 
005c5f40  mov dword ptr [ebp - 0x10c], ebx 
005c5f46  push edx 
005c5f47  call dword ptr [0x5ea2b8] __vbaStrI2
005c5f4d  mov edx, eax 
005c5f4f  lea ecx, [ebp - 0x5c] 
005c5f52  call dword ptr [0x5ea4e8] __vbaStrMove
005c5f58  push eax 
005c5f59  call dword ptr [0x5ea318] __vbaStrCat
005c5f5f  mov edx, eax 
005c5f61  lea ecx, [ebp - 0x60] 
005c5f64  call dword ptr [0x5ea4e8] __vbaStrMove
005c5f6a  push eax 
005c5f6b  push 0x412dd4 
005c5f70  call dword ptr [0x5ea318] __vbaStrCat
005c5f76  mov dword ptr [ebp - 0x8c], eax 
005c5f7c  lea eax, [ebp - 0x6c] 
005c5f7f  push eax 
005c5f80  lea ecx, [ebp - 0x34] 
005c5f83  mov dword ptr [ebp - 0x94], 8 
005c5f8d  mov ebx, dword ptr [ebx] 
005c5f8f  push ecx 
005c5f90  call dword ptr [0x5ea450] __vbaI2Var
005c5f96  mov ecx, dword ptr [ebp - 0x90] 
005c5f9c  mov dword ptr [ebp - 0x348], ebx 
005c5fa2  mov ebx, dword ptr [ebp - 0x10c] 
005c5fa8  push eax 
005c5fa9  mov eax, dword ptr [ebp - 0x94] 
005c5faf  sub esp, 0x10 
005c5fb2  mov edx, esp 
005c5fb4  mov dword ptr [edx], eax 
005c5fb6  mov eax, dword ptr [ebp - 0x8c] 
005c5fbc  mov dword ptr [edx + 4], ecx 
005c5fbf  mov ecx, dword ptr [ebp - 0x88] 
005c5fc5  mov dword ptr [edx + 8], eax 
005c5fc8  mov dword ptr [edx + 0xc], ecx 
005c5fcb  mov edx, dword ptr [ebp - 0x348] 
005c5fd1  push ebx 
005c5fd2  call dword ptr [edx + 0x34] 
005c5fd5  test eax, eax 
005c5fd7  jge 0x5c5fe8 
005c5fd9  push 0x34 
005c5fdb  push 0x40c8d8 
005c5fe0  push ebx 
005c5fe1  push eax 
005c5fe2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c5fe8  mov eax, dword ptr [esi] 
005c5fea  push 0x40c928 
005c5fef  push 0 
005c5ff1  push 4 
005c5ff3  push esi 
005c5ff4  call dword ptr [eax + 0x36c] 
005c5ffa  push eax 
005c5ffb  lea ecx, [ebp - 0x70] 
005c5ffe  push ecx 
005c5fff  call edi 
005c6001  push eax 
005c6002  lea edx, [ebp - 0xa4] 
005c6008  push edx 
005c6009  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c600f  add esp, 0x10 
005c6012  push eax 
005c6013  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c6019  push eax 
005c601a  lea eax, [ebp - 0x74] 
005c601d  push eax 
005c601e  call edi 
005c6020  mov ebx, eax 
005c6022  mov eax, dword ptr [ebp - 0x6c] 
005c6025  mov dword ptr [ebp - 0xcc], eax 
005c602b  lea edx, [ebp - 0x78] 
005c602e  push edx 
005c602f  lea eax, [ebp - 0xd4] 
005c6035  push eax 
005c6036  lea edx, [ebp - 0xc4] 
005c603c  push edx 
005c603d  lea eax, [ebp - 0xb4] 
005c6043  push eax 
005c6044  mov dword ptr [ebp - 0x6c], 0 
005c604b  mov dword ptr [ebp - 0xd4], 9 
005c6055  mov dword ptr [ebp - 0xbc], 0x80020004 
005c605f  mov dword ptr [ebp - 0xc4], 0xa 
005c6069  mov dword ptr [ebp - 0xac], 0x12 
005c6073  mov dword ptr [ebp - 0xb4], 2 
005c607d  mov ecx, dword ptr [ebx] 
005c607f  push ebx 
005c6080  call dword ptr [ecx + 0x2c] 
005c6083  test eax, eax 
005c6085  jge 0x5c6096 
005c6087  push 0x2c 
005c6089  push 0x40c928 
005c608e  push ebx 
005c608f  push eax 
005c6090  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6096  mov eax, dword ptr [ebp - 0x78] 
005c6099  push eax 
005c609a  lea ecx, [ebp - 0x58] 
005c609d  push ecx 
005c609e  mov dword ptr [ebp - 0x78], 0 
005c60a5  call dword ptr [0x5ea478] __vbaVarSetObj
005c60ab  lea edx, [ebp - 0x60] 
005c60ae  push edx 
005c60af  lea eax, [ebp - 0x5c] 
005c60b2  push eax 
005c60b3  push 2 
005c60b5  call dword ptr [0x5ea484] __vbaFreeStrList
005c60bb  add esp, 0xc 
005c60be  lea ecx, [ebp - 0x74] 
005c60c1  push ecx 
005c60c2  lea edx, [ebp - 0x70] 
005c60c5  push edx 
005c60c6  push 2 
005c60c8  call dword ptr [0x5ea300] __vbaFreeObjList
005c60ce  add esp, 0xc 
005c60d1  lea eax, [ebp - 0xd4] 
005c60d7  push eax 
005c60d8  lea ecx, [ebp - 0xc4] 
005c60de  push ecx 
005c60df  lea edx, [ebp - 0xb4] 
005c60e5  push edx 
005c60e6  lea eax, [ebp - 0xa4] 
005c60ec  push eax 
005c60ed  lea ecx, [ebp - 0x94] 
005c60f3  push ecx 
005c60f4  push 5 
005c60f6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c60fc  mov edx, dword ptr [esi] 
005c60fe  add esp, 0x18 
005c6101  push esi 
005c6102  call dword ptr [edx + 0x33c] 
005c6108  push eax 
005c6109  lea eax, [ebp - 0x80] 
005c610c  push eax 
005c610d  call edi 
005c610f  mov ecx, dword ptr [esi] 
005c6111  push 0x40c928 
005c6116  push 0 
005c6118  push 4 
005c611a  push esi 
005c611b  mov dword ptr [ebp - 0x11c], eax 
005c6121  call dword ptr [ecx + 0x36c] 
005c6127  push eax 
005c6128  lea edx, [ebp - 0x6c] 
005c612b  push edx 
005c612c  call edi 
005c612e  push eax 
005c612f  lea eax, [ebp - 0x94] 
005c6135  push eax 
005c6136  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c613c  add esp, 0x10 
005c613f  push eax 
005c6140  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c6146  push eax 
005c6147  lea ecx, [ebp - 0x70] 
005c614a  push ecx 
005c614b  call edi 
005c614d  mov ebx, eax 
005c614f  lea eax, [ebp - 0x74] 
005c6152  push eax 
005c6153  lea ecx, [ebp - 0xa4] 
005c6159  push ecx 
005c615a  mov dword ptr [ebp - 0x9c], 0x12 
005c6164  mov dword ptr [ebp - 0xa4], 2 
005c616e  mov edx, dword ptr [ebx] 
005c6170  push ebx 
005c6171  call dword ptr [edx + 0x24] 
005c6174  test eax, eax 
005c6176  jge 0x5c6187 
005c6178  push 0x24 
005c617a  push 0x40c928 
005c617f  push ebx 
005c6180  push eax 
005c6181  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6187  mov eax, dword ptr [ebp - 0x74] 
005c618a  mov edx, dword ptr [eax] 
005c618c  lea ecx, [ebp - 0x78] 
005c618f  push ecx 
005c6190  push eax 
005c6191  mov ebx, eax 
005c6193  call dword ptr [edx + 0x34] 
005c6196  test eax, eax 
005c6198  jge 0x5c61a9 
005c619a  push 0x34 
005c619c  push 0x40c970 
005c61a1  push ebx 
005c61a2  push eax 
005c61a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c61a9  mov eax, dword ptr [ebp - 0x78] 
005c61ac  mov edx, dword ptr [ebp - 0x11c] 
005c61b2  push eax 
005c61b3  lea eax, [ebp - 0x7c] 
005c61b6  mov dword ptr [ebp - 0x78], 0 
005c61bd  mov ebx, dword ptr [edx] 
005c61bf  push eax 
005c61c0  call edi 
005c61c2  mov dword ptr [ebp - 0x34c], ebx 
005c61c8  mov ebx, dword ptr [ebp - 0x11c] 
005c61ce  mov ecx, dword ptr [ebp - 0x34c] 
005c61d4  push eax 
005c61d5  push ebx 
005c61d6  call dword ptr [ecx + 0x5c] 
005c61d9  test eax, eax 
005c61db  jge 0x5c61ec 
005c61dd  push 0x5c 
005c61df  push 0x40c980 
005c61e4  push ebx 
005c61e5  push eax 
005c61e6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c61ec  lea edx, [ebp - 0x80] 
005c61ef  push edx 
005c61f0  lea eax, [ebp - 0x7c] 
005c61f3  push eax 
005c61f4  lea ecx, [ebp - 0x74] 
005c61f7  push ecx 
005c61f8  lea edx, [ebp - 0x70] 
005c61fb  push edx 
005c61fc  lea eax, [ebp - 0x6c] 
005c61ff  push eax 
005c6200  push 5 
005c6202  call dword ptr [0x5ea300] __vbaFreeObjList
005c6208  add esp, 0x18 
005c620b  lea ecx, [ebp - 0xa4] 
005c6211  push ecx 
005c6212  lea edx, [ebp - 0x94] 
005c6218  push edx 
005c6219  push 2 
005c621b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c6221  mov eax, dword ptr [0x5e136c] 
005c6226  add esp, 0xc 
005c6229  test eax, eax 
005c622b  jne 0x5c623d 
005c622d  push 0x5e136c 
005c6232  push 0x40c8e8 
005c6237  call dword ptr [0x5ea460] __vbaNew2
005c623d  mov ebx, dword ptr [0x5e136c] 
005c6243  xor eax, eax 
005c6245  mov ax, word ptr [0x5e0088] 
005c624b  push 0x40c93c 
005c6250  mov dword ptr [ebp - 0x10c], ebx 
005c6256  push eax 
005c6257  call dword ptr [0x5ea2b8] __vbaStrI2
005c625d  mov edx, eax 
005c625f  lea ecx, [ebp - 0x5c] 
005c6262  call dword ptr [0x5ea4e8] __vbaStrMove
005c6268  push eax 
005c6269  call dword ptr [0x5ea318] __vbaStrCat
005c626f  mov edx, eax 
005c6271  lea ecx, [ebp - 0x60] 
005c6274  call dword ptr [0x5ea4e8] __vbaStrMove
005c627a  push eax 
005c627b  push 0x412df0 
005c6280  call dword ptr [0x5ea318] __vbaStrCat
005c6286  lea ecx, [ebp - 0x6c] 
005c6289  push ecx 
005c628a  lea edx, [ebp - 0x34] 
005c628d  mov dword ptr [ebp - 0x8c], eax 
005c6293  mov dword ptr [ebp - 0x94], 8 
005c629d  mov ebx, dword ptr [ebx] 
005c629f  push edx 
005c62a0  call dword ptr [0x5ea450] __vbaI2Var
005c62a6  mov ecx, dword ptr [ebp - 0x94] 
005c62ac  mov edx, dword ptr [ebp - 0x90] 
005c62b2  mov dword ptr [ebp - 0x350], ebx 
005c62b8  mov ebx, dword ptr [ebp - 0x10c] 
005c62be  push eax 
005c62bf  sub esp, 0x10 
005c62c2  mov eax, esp 
005c62c4  mov dword ptr [eax], ecx 
005c62c6  mov ecx, dword ptr [ebp - 0x8c] 
005c62cc  mov dword ptr [eax + 4], edx 
005c62cf  mov edx, dword ptr [ebp - 0x88] 
005c62d5  mov dword ptr [eax + 8], ecx 
005c62d8  mov dword ptr [eax + 0xc], edx 
005c62db  mov eax, dword ptr [ebp - 0x350] 
005c62e1  push ebx 
005c62e2  call dword ptr [eax + 0x34] 
005c62e5  test eax, eax 
005c62e7  jge 0x5c62f8 
005c62e9  push 0x34 
005c62eb  push 0x40c8d8 
005c62f0  push ebx 
005c62f1  push eax 
005c62f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c62f8  mov ecx, dword ptr [esi] 
005c62fa  push 0x40c928 
005c62ff  push 0 
005c6301  push 4 
005c6303  push esi 
005c6304  call dword ptr [ecx + 0x36c] 
005c630a  push eax 
005c630b  lea edx, [ebp - 0x70] 
005c630e  push edx 
005c630f  call edi 
005c6311  push eax 
005c6312  lea eax, [ebp - 0xa4] 
005c6318  push eax 
005c6319  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c631f  add esp, 0x10 
005c6322  push eax 
005c6323  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c6329  push eax 
005c632a  lea ecx, [ebp - 0x74] 
005c632d  push ecx 
005c632e  call edi 
005c6330  mov ebx, eax 
005c6332  mov eax, dword ptr [ebp - 0x6c] 
005c6335  mov dword ptr [ebp - 0xcc], eax 
005c633b  lea eax, [ebp - 0x78] 
005c633e  push eax 
005c633f  lea ecx, [ebp - 0xd4] 
005c6345  push ecx 
005c6346  lea eax, [ebp - 0xc4] 
005c634c  push eax 
005c634d  lea ecx, [ebp - 0xb4] 
005c6353  push ecx 
005c6354  mov dword ptr [ebp - 0x6c], 0 
005c635b  mov dword ptr [ebp - 0xd4], 9 
005c6365  mov dword ptr [ebp - 0xbc], 0x80020004 
005c636f  mov dword ptr [ebp - 0xc4], 0xa 
005c6379  mov dword ptr [ebp - 0xac], 0x13 
005c6383  mov dword ptr [ebp - 0xb4], 2 
005c638d  mov edx, dword ptr [ebx] 
005c638f  push ebx 
005c6390  call dword ptr [edx + 0x2c] 
005c6393  test eax, eax 
005c6395  jge 0x5c63a6 
005c6397  push 0x2c 
005c6399  push 0x40c928 
005c639e  push ebx 
005c639f  push eax 
005c63a0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c63a6  mov eax, dword ptr [ebp - 0x78] 
005c63a9  push eax 
005c63aa  lea edx, [ebp - 0x58] 
005c63ad  push edx 
005c63ae  mov dword ptr [ebp - 0x78], 0 
005c63b5  call dword ptr [0x5ea478] __vbaVarSetObj
005c63bb  lea eax, [ebp - 0x60] 
005c63be  push eax 
005c63bf  lea ecx, [ebp - 0x5c] 
005c63c2  push ecx 
005c63c3  push 2 
005c63c5  call dword ptr [0x5ea484] __vbaFreeStrList
005c63cb  add esp, 0xc 
005c63ce  lea edx, [ebp - 0x74] 
005c63d1  push edx 
005c63d2  lea eax, [ebp - 0x70] 
005c63d5  push eax 
005c63d6  push 2 
005c63d8  call dword ptr [0x5ea300] __vbaFreeObjList
005c63de  add esp, 0xc 
005c63e1  lea ecx, [ebp - 0xd4] 
005c63e7  push ecx 
005c63e8  lea edx, [ebp - 0xc4] 
005c63ee  push edx 
005c63ef  lea eax, [ebp - 0xb4] 
005c63f5  push eax 
005c63f6  lea ecx, [ebp - 0xa4] 
005c63fc  push ecx 
005c63fd  lea edx, [ebp - 0x94] 
005c6403  push edx 
005c6404  push 5 
005c6406  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c640c  mov eax, dword ptr [0x5e136c] 
005c6411  add esp, 0x18 
005c6414  test eax, eax 
005c6416  jne 0x5c6428 
005c6418  push 0x5e136c 
005c641d  push 0x40c8e8 
005c6422  call dword ptr [0x5ea460] __vbaNew2
005c6428  mov ebx, dword ptr [0x5e136c] 
005c642e  xor eax, eax 
005c6430  mov ax, word ptr [0x5e0088] 
005c6436  push 0x40c93c 
005c643b  mov dword ptr [ebp - 0x10c], ebx 
005c6441  push eax 
005c6442  call dword ptr [0x5ea2b8] __vbaStrI2
005c6448  mov edx, eax 
005c644a  lea ecx, [ebp - 0x5c] 
005c644d  call dword ptr [0x5ea4e8] __vbaStrMove
005c6453  push eax 
005c6454  call dword ptr [0x5ea318] __vbaStrCat
005c645a  mov edx, eax 
005c645c  lea ecx, [ebp - 0x60] 
005c645f  call dword ptr [0x5ea4e8] __vbaStrMove
005c6465  push eax 
005c6466  push 0x412e20 
005c646b  call dword ptr [0x5ea318] __vbaStrCat
005c6471  lea ecx, [ebp - 0x6c] 
005c6474  push ecx 
005c6475  lea edx, [ebp - 0x34] 
005c6478  mov dword ptr [ebp - 0x8c], eax 
005c647e  mov dword ptr [ebp - 0x94], 8 
005c6488  mov ebx, dword ptr [ebx] 
005c648a  push edx 
005c648b  call dword ptr [0x5ea450] __vbaI2Var
005c6491  mov ecx, dword ptr [ebp - 0x94] 
005c6497  mov edx, dword ptr [ebp - 0x90] 
005c649d  mov dword ptr [ebp - 0x354], ebx 
005c64a3  mov ebx, dword ptr [ebp - 0x10c] 
005c64a9  push eax 
005c64aa  sub esp, 0x10 
005c64ad  mov eax, esp 
005c64af  mov dword ptr [eax], ecx 
005c64b1  mov ecx, dword ptr [ebp - 0x8c] 
005c64b7  mov dword ptr [eax + 4], edx 
005c64ba  mov edx, dword ptr [ebp - 0x88] 
005c64c0  mov dword ptr [eax + 8], ecx 
005c64c3  mov dword ptr [eax + 0xc], edx 
005c64c6  mov eax, dword ptr [ebp - 0x354] 
005c64cc  push ebx 
005c64cd  call dword ptr [eax + 0x34] 
005c64d0  test eax, eax 
005c64d2  jge 0x5c64e3 
005c64d4  push 0x34 
005c64d6  push 0x40c8d8 
005c64db  push ebx 
005c64dc  push eax 
005c64dd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c64e3  mov ecx, dword ptr [esi] 
005c64e5  push 0x40c928 
005c64ea  push 0 
005c64ec  push 4 
005c64ee  push esi 
005c64ef  call dword ptr [ecx + 0x36c] 
005c64f5  push eax 
005c64f6  lea edx, [ebp - 0x70] 
005c64f9  push edx 
005c64fa  call edi 
005c64fc  push eax 
005c64fd  lea eax, [ebp - 0xa4] 
005c6503  push eax 
005c6504  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c650a  add esp, 0x10 
005c650d  push eax 
005c650e  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c6514  push eax 
005c6515  lea ecx, [ebp - 0x74] 
005c6518  push ecx 
005c6519  call edi 
005c651b  mov ebx, eax 
005c651d  mov eax, dword ptr [ebp - 0x6c] 
005c6520  mov dword ptr [ebp - 0xcc], eax 
005c6526  lea eax, [ebp - 0x78] 
005c6529  push eax 
005c652a  lea ecx, [ebp - 0xd4] 
005c6530  push ecx 
005c6531  lea eax, [ebp - 0xc4] 
005c6537  push eax 
005c6538  lea ecx, [ebp - 0xb4] 
005c653e  push ecx 
005c653f  mov dword ptr [ebp - 0x6c], 0 
005c6546  mov dword ptr [ebp - 0xd4], 9 
005c6550  mov dword ptr [ebp - 0xbc], 0x80020004 
005c655a  mov dword ptr [ebp - 0xc4], 0xa 
005c6564  mov dword ptr [ebp - 0xac], 0x14 
005c656e  mov dword ptr [ebp - 0xb4], 2 
005c6578  mov edx, dword ptr [ebx] 
005c657a  push ebx 
005c657b  call dword ptr [edx + 0x2c] 
005c657e  test eax, eax 
005c6580  jge 0x5c6591 
005c6582  push 0x2c 
005c6584  push 0x40c928 
005c6589  push ebx 
005c658a  push eax 
005c658b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6591  mov eax, dword ptr [ebp - 0x78] 
005c6594  push eax 
005c6595  lea edx, [ebp - 0x58] 
005c6598  push edx 
005c6599  mov dword ptr [ebp - 0x78], 0 
005c65a0  call dword ptr [0x5ea478] __vbaVarSetObj
005c65a6  lea eax, [ebp - 0x60] 
005c65a9  push eax 
005c65aa  lea ecx, [ebp - 0x5c] 
005c65ad  push ecx 
005c65ae  push 2 
005c65b0  call dword ptr [0x5ea484] __vbaFreeStrList
005c65b6  add esp, 0xc 
005c65b9  lea edx, [ebp - 0x74] 
005c65bc  push edx 
005c65bd  lea eax, [ebp - 0x70] 
005c65c0  push eax 
005c65c1  push 2 
005c65c3  call dword ptr [0x5ea300] __vbaFreeObjList
005c65c9  add esp, 0xc 
005c65cc  lea ecx, [ebp - 0xd4] 
005c65d2  push ecx 
005c65d3  lea edx, [ebp - 0xc4] 
005c65d9  push edx 
005c65da  lea eax, [ebp - 0xb4] 
005c65e0  push eax 
005c65e1  lea ecx, [ebp - 0xa4] 
005c65e7  push ecx 
005c65e8  lea edx, [ebp - 0x94] 
005c65ee  push edx 
005c65ef  push 5 
005c65f1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c65f7  mov eax, dword ptr [0x5e136c] 
005c65fc  add esp, 0x18 
005c65ff  test eax, eax 
005c6601  jne 0x5c6613 
005c6603  push 0x5e136c 
005c6608  push 0x40c8e8 
005c660d  call dword ptr [0x5ea460] __vbaNew2
005c6613  mov ebx, dword ptr [0x5e136c] 
005c6619  xor eax, eax 
005c661b  mov ax, word ptr [0x5e0088] 
005c6621  push 0x40c93c 
005c6626  mov dword ptr [ebp - 0x10c], ebx 
005c662c  push eax 
005c662d  call dword ptr [0x5ea2b8] __vbaStrI2
005c6633  mov edx, eax 
005c6635  lea ecx, [ebp - 0x5c] 
005c6638  call dword ptr [0x5ea4e8] __vbaStrMove
005c663e  push eax 
005c663f  call dword ptr [0x5ea318] __vbaStrCat
005c6645  mov edx, eax 
005c6647  lea ecx, [ebp - 0x60] 
005c664a  call dword ptr [0x5ea4e8] __vbaStrMove
005c6650  push eax 
005c6651  push 0x412e3c 
005c6656  call dword ptr [0x5ea318] __vbaStrCat
005c665c  lea ecx, [ebp - 0x6c] 
005c665f  push ecx 
005c6660  lea edx, [ebp - 0x34] 
005c6663  mov dword ptr [ebp - 0x8c], eax 
005c6669  mov dword ptr [ebp - 0x94], 8 
005c6673  mov ebx, dword ptr [ebx] 
005c6675  push edx 
005c6676  call dword ptr [0x5ea450] __vbaI2Var
005c667c  mov ecx, dword ptr [ebp - 0x94] 
005c6682  mov edx, dword ptr [ebp - 0x90] 
005c6688  mov dword ptr [ebp - 0x358], ebx 
005c668e  mov ebx, dword ptr [ebp - 0x10c] 
005c6694  push eax 
005c6695  sub esp, 0x10 
005c6698  mov eax, esp 
005c669a  mov dword ptr [eax], ecx 
005c669c  mov ecx, dword ptr [ebp - 0x8c] 
005c66a2  mov dword ptr [eax + 4], edx 
005c66a5  mov edx, dword ptr [ebp - 0x88] 
005c66ab  mov dword ptr [eax + 8], ecx 
005c66ae  mov dword ptr [eax + 0xc], edx 
005c66b1  mov eax, dword ptr [ebp - 0x358] 
005c66b7  push ebx 
005c66b8  call dword ptr [eax + 0x34] 
005c66bb  test eax, eax 
005c66bd  jge 0x5c66ce 
005c66bf  push 0x34 
005c66c1  push 0x40c8d8 
005c66c6  push ebx 
005c66c7  push eax 
005c66c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c66ce  mov ecx, dword ptr [esi] 
005c66d0  push 0x40c928 
005c66d5  push 0 
005c66d7  push 4 
005c66d9  push esi 
005c66da  call dword ptr [ecx + 0x36c] 
005c66e0  push eax 
005c66e1  lea edx, [ebp - 0x70] 
005c66e4  push edx 
005c66e5  call edi 
005c66e7  push eax 
005c66e8  lea eax, [ebp - 0xa4] 
005c66ee  push eax 
005c66ef  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c66f5  add esp, 0x10 
005c66f8  push eax 
005c66f9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c66ff  push eax 
005c6700  lea ecx, [ebp - 0x74] 
005c6703  push ecx 
005c6704  call edi 
005c6706  mov ebx, eax 
005c6708  mov eax, dword ptr [ebp - 0x6c] 
005c670b  mov dword ptr [ebp - 0xcc], eax 
005c6711  lea eax, [ebp - 0x78] 
005c6714  push eax 
005c6715  lea ecx, [ebp - 0xd4] 
005c671b  push ecx 
005c671c  lea eax, [ebp - 0xc4] 
005c6722  push eax 
005c6723  lea ecx, [ebp - 0xb4] 
005c6729  push ecx 
005c672a  mov dword ptr [ebp - 0x6c], 0 
005c6731  mov dword ptr [ebp - 0xd4], 9 
005c673b  mov dword ptr [ebp - 0xbc], 0x80020004 
005c6745  mov dword ptr [ebp - 0xc4], 0xa 
005c674f  mov dword ptr [ebp - 0xac], 0x15 
005c6759  mov dword ptr [ebp - 0xb4], 2 
005c6763  mov edx, dword ptr [ebx] 
005c6765  push ebx 
005c6766  call dword ptr [edx + 0x2c] 
005c6769  test eax, eax 
005c676b  jge 0x5c677c 
005c676d  push 0x2c 
005c676f  push 0x40c928 
005c6774  push ebx 
005c6775  push eax 
005c6776  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c677c  mov eax, dword ptr [ebp - 0x78] 
005c677f  push eax 
005c6780  lea edx, [ebp - 0x58] 
005c6783  push edx 
005c6784  mov dword ptr [ebp - 0x78], 0 
005c678b  call dword ptr [0x5ea478] __vbaVarSetObj
005c6791  lea eax, [ebp - 0x60] 
005c6794  push eax 
005c6795  lea ecx, [ebp - 0x5c] 
005c6798  push ecx 
005c6799  push 2 
005c679b  call dword ptr [0x5ea484] __vbaFreeStrList
005c67a1  add esp, 0xc 
005c67a4  lea edx, [ebp - 0x74] 
005c67a7  push edx 
005c67a8  lea eax, [ebp - 0x70] 
005c67ab  push eax 
005c67ac  push 2 
005c67ae  call dword ptr [0x5ea300] __vbaFreeObjList
005c67b4  add esp, 0xc 
005c67b7  lea ecx, [ebp - 0xd4] 
005c67bd  push ecx 
005c67be  lea edx, [ebp - 0xc4] 
005c67c4  push edx 
005c67c5  lea eax, [ebp - 0xb4] 
005c67cb  push eax 
005c67cc  lea ecx, [ebp - 0xa4] 
005c67d2  push ecx 
005c67d3  lea edx, [ebp - 0x94] 
005c67d9  push edx 
005c67da  push 5 
005c67dc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c67e2  mov eax, dword ptr [0x5e136c] 
005c67e7  add esp, 0x18 
005c67ea  test eax, eax 
005c67ec  jne 0x5c67fe 
005c67ee  push 0x5e136c 
005c67f3  push 0x40c8e8 
005c67f8  call dword ptr [0x5ea460] __vbaNew2
005c67fe  mov ebx, dword ptr [0x5e136c] 
005c6804  xor eax, eax 
005c6806  mov ax, word ptr [0x5e0088] 
005c680c  push 0x40c93c 
005c6811  mov dword ptr [ebp - 0x10c], ebx 
005c6817  push eax 
005c6818  call dword ptr [0x5ea2b8] __vbaStrI2
005c681e  mov edx, eax 
005c6820  lea ecx, [ebp - 0x5c] 
005c6823  call dword ptr [0x5ea4e8] __vbaStrMove
005c6829  push eax 
005c682a  call dword ptr [0x5ea318] __vbaStrCat
005c6830  mov edx, eax 
005c6832  lea ecx, [ebp - 0x60] 
005c6835  call dword ptr [0x5ea4e8] __vbaStrMove
005c683b  push eax 
005c683c  push 0x412e5c 
005c6841  call dword ptr [0x5ea318] __vbaStrCat
005c6847  lea ecx, [ebp - 0x6c] 
005c684a  push ecx 
005c684b  lea edx, [ebp - 0x34] 
005c684e  mov dword ptr [ebp - 0x8c], eax 
005c6854  mov dword ptr [ebp - 0x94], 8 
005c685e  mov ebx, dword ptr [ebx] 
005c6860  push edx 
005c6861  call dword ptr [0x5ea450] __vbaI2Var
005c6867  mov ecx, dword ptr [ebp - 0x94] 
005c686d  mov edx, dword ptr [ebp - 0x90] 
005c6873  mov dword ptr [ebp - 0x35c], ebx 
005c6879  mov ebx, dword ptr [ebp - 0x10c] 
005c687f  push eax 
005c6880  sub esp, 0x10 
005c6883  mov eax, esp 
005c6885  mov dword ptr [eax], ecx 
005c6887  mov ecx, dword ptr [ebp - 0x8c] 
005c688d  mov dword ptr [eax + 4], edx 
005c6890  mov edx, dword ptr [ebp - 0x88] 
005c6896  mov dword ptr [eax + 8], ecx 
005c6899  mov dword ptr [eax + 0xc], edx 
005c689c  mov eax, dword ptr [ebp - 0x35c] 
005c68a2  push ebx 
005c68a3  call dword ptr [eax + 0x34] 
005c68a6  test eax, eax 
005c68a8  jge 0x5c68b9 
005c68aa  push 0x34 
005c68ac  push 0x40c8d8 
005c68b1  push ebx 
005c68b2  push eax 
005c68b3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c68b9  mov ecx, dword ptr [esi] 
005c68bb  push 0x40c928 
005c68c0  push 0 
005c68c2  push 4 
005c68c4  push esi 
005c68c5  call dword ptr [ecx + 0x36c] 
005c68cb  push eax 
005c68cc  lea edx, [ebp - 0x70] 
005c68cf  push edx 
005c68d0  call edi 
005c68d2  push eax 
005c68d3  lea eax, [ebp - 0xa4] 
005c68d9  push eax 
005c68da  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c68e0  add esp, 0x10 
005c68e3  push eax 
005c68e4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c68ea  push eax 
005c68eb  lea ecx, [ebp - 0x74] 
005c68ee  push ecx 
005c68ef  call edi 
005c68f1  mov ebx, eax 
005c68f3  mov eax, dword ptr [ebp - 0x6c] 
005c68f6  mov dword ptr [ebp - 0xcc], eax 
005c68fc  lea eax, [ebp - 0x78] 
005c68ff  push eax 
005c6900  lea ecx, [ebp - 0xd4] 
005c6906  push ecx 
005c6907  lea eax, [ebp - 0xc4] 
005c690d  push eax 
005c690e  lea ecx, [ebp - 0xb4] 
005c6914  push ecx 
005c6915  mov dword ptr [ebp - 0x6c], 0 
005c691c  mov dword ptr [ebp - 0xd4], 9 
005c6926  mov dword ptr [ebp - 0xbc], 0x80020004 
005c6930  mov dword ptr [ebp - 0xc4], 0xa 
005c693a  mov dword ptr [ebp - 0xac], 0x16 
005c6944  mov dword ptr [ebp - 0xb4], 2 
005c694e  mov edx, dword ptr [ebx] 
005c6950  push ebx 
005c6951  call dword ptr [edx + 0x2c] 
005c6954  test eax, eax 
005c6956  jge 0x5c6967 
005c6958  push 0x2c 
005c695a  push 0x40c928 
005c695f  push ebx 
005c6960  push eax 
005c6961  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6967  mov eax, dword ptr [ebp - 0x78] 
005c696a  push eax 
005c696b  lea edx, [ebp - 0x58] 
005c696e  push edx 
005c696f  mov dword ptr [ebp - 0x78], 0 
005c6976  call dword ptr [0x5ea478] __vbaVarSetObj
005c697c  lea eax, [ebp - 0x60] 
005c697f  push eax 
005c6980  lea ecx, [ebp - 0x5c] 
005c6983  push ecx 
005c6984  push 2 
005c6986  call dword ptr [0x5ea484] __vbaFreeStrList
005c698c  add esp, 0xc 
005c698f  lea edx, [ebp - 0x74] 
005c6992  push edx 
005c6993  lea eax, [ebp - 0x70] 
005c6996  push eax 
005c6997  push 2 
005c6999  call dword ptr [0x5ea300] __vbaFreeObjList
005c699f  add esp, 0xc 
005c69a2  lea ecx, [ebp - 0xd4] 
005c69a8  push ecx 
005c69a9  lea edx, [ebp - 0xc4] 
005c69af  push edx 
005c69b0  lea eax, [ebp - 0xb4] 
005c69b6  push eax 
005c69b7  lea ecx, [ebp - 0xa4] 
005c69bd  push ecx 
005c69be  lea edx, [ebp - 0x94] 
005c69c4  push edx 
005c69c5  push 5 
005c69c7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c69cd  mov eax, dword ptr [0x5e136c] 
005c69d2  add esp, 0x18 
005c69d5  test eax, eax 
005c69d7  jne 0x5c69e9 
005c69d9  push 0x5e136c 
005c69de  push 0x40c8e8 
005c69e3  call dword ptr [0x5ea460] __vbaNew2
005c69e9  mov ebx, dword ptr [0x5e136c] 
005c69ef  xor eax, eax 
005c69f1  mov ax, word ptr [0x5e0088] 
005c69f7  push 0x40c93c 
005c69fc  mov dword ptr [ebp - 0x10c], ebx 
005c6a02  push eax 
005c6a03  call dword ptr [0x5ea2b8] __vbaStrI2
005c6a09  mov edx, eax 
005c6a0b  lea ecx, [ebp - 0x5c] 
005c6a0e  call dword ptr [0x5ea4e8] __vbaStrMove
005c6a14  push eax 
005c6a15  call dword ptr [0x5ea318] __vbaStrCat
005c6a1b  mov edx, eax 
005c6a1d  lea ecx, [ebp - 0x60] 
005c6a20  call dword ptr [0x5ea4e8] __vbaStrMove
005c6a26  push eax 
005c6a27  push 0x412e7c 
005c6a2c  call dword ptr [0x5ea318] __vbaStrCat
005c6a32  lea ecx, [ebp - 0x6c] 
005c6a35  push ecx 
005c6a36  lea edx, [ebp - 0x34] 
005c6a39  mov dword ptr [ebp - 0x8c], eax 
005c6a3f  mov dword ptr [ebp - 0x94], 8 
005c6a49  mov ebx, dword ptr [ebx] 
005c6a4b  push edx 
005c6a4c  call dword ptr [0x5ea450] __vbaI2Var
005c6a52  mov ecx, dword ptr [ebp - 0x94] 
005c6a58  mov edx, dword ptr [ebp - 0x90] 
005c6a5e  mov dword ptr [ebp - 0x360], ebx 
005c6a64  mov ebx, dword ptr [ebp - 0x10c] 
005c6a6a  push eax 
005c6a6b  sub esp, 0x10 
005c6a6e  mov eax, esp 
005c6a70  mov dword ptr [eax], ecx 
005c6a72  mov ecx, dword ptr [ebp - 0x8c] 
005c6a78  mov dword ptr [eax + 4], edx 
005c6a7b  mov edx, dword ptr [ebp - 0x88] 
005c6a81  mov dword ptr [eax + 8], ecx 
005c6a84  mov dword ptr [eax + 0xc], edx 
005c6a87  mov eax, dword ptr [ebp - 0x360] 
005c6a8d  push ebx 
005c6a8e  call dword ptr [eax + 0x34] 
005c6a91  test eax, eax 
005c6a93  jge 0x5c6aa4 
005c6a95  push 0x34 
005c6a97  push 0x40c8d8 
005c6a9c  push ebx 
005c6a9d  push eax 
005c6a9e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6aa4  mov ecx, dword ptr [esi] 
005c6aa6  push 0x40c928 
005c6aab  push 0 
005c6aad  push 4 
005c6aaf  push esi 
005c6ab0  call dword ptr [ecx + 0x36c] 
005c6ab6  push eax 
005c6ab7  lea edx, [ebp - 0x70] 
005c6aba  push edx 
005c6abb  call edi 
005c6abd  push eax 
005c6abe  lea eax, [ebp - 0xa4] 
005c6ac4  push eax 
005c6ac5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c6acb  add esp, 0x10 
005c6ace  push eax 
005c6acf  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c6ad5  push eax 
005c6ad6  lea ecx, [ebp - 0x74] 
005c6ad9  push ecx 
005c6ada  call edi 
005c6adc  mov ebx, eax 
005c6ade  mov eax, dword ptr [ebp - 0x6c] 
005c6ae1  mov dword ptr [ebp - 0xcc], eax 
005c6ae7  lea eax, [ebp - 0x78] 
005c6aea  push eax 
005c6aeb  lea ecx, [ebp - 0xd4] 
005c6af1  push ecx 
005c6af2  lea eax, [ebp - 0xc4] 
005c6af8  push eax 
005c6af9  lea ecx, [ebp - 0xb4] 
005c6aff  push ecx 
005c6b00  mov dword ptr [ebp - 0x6c], 0 
005c6b07  mov dword ptr [ebp - 0xd4], 9 
005c6b11  mov dword ptr [ebp - 0xbc], 0x80020004 
005c6b1b  mov dword ptr [ebp - 0xc4], 0xa 
005c6b25  mov dword ptr [ebp - 0xac], 0x17 
005c6b2f  mov dword ptr [ebp - 0xb4], 2 
005c6b39  mov edx, dword ptr [ebx] 
005c6b3b  push ebx 
005c6b3c  call dword ptr [edx + 0x2c] 
005c6b3f  test eax, eax 
005c6b41  jge 0x5c6b52 
005c6b43  push 0x2c 
005c6b45  push 0x40c928 
005c6b4a  push ebx 
005c6b4b  push eax 
005c6b4c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6b52  mov eax, dword ptr [ebp - 0x78] 
005c6b55  push eax 
005c6b56  lea edx, [ebp - 0x58] 
005c6b59  push edx 
005c6b5a  mov dword ptr [ebp - 0x78], 0 
005c6b61  call dword ptr [0x5ea478] __vbaVarSetObj
005c6b67  lea eax, [ebp - 0x60] 
005c6b6a  push eax 
005c6b6b  lea ecx, [ebp - 0x5c] 
005c6b6e  push ecx 
005c6b6f  push 2 
005c6b71  call dword ptr [0x5ea484] __vbaFreeStrList
005c6b77  add esp, 0xc 
005c6b7a  lea edx, [ebp - 0x74] 
005c6b7d  push edx 
005c6b7e  lea eax, [ebp - 0x70] 
005c6b81  push eax 
005c6b82  push 2 
005c6b84  call dword ptr [0x5ea300] __vbaFreeObjList
005c6b8a  add esp, 0xc 
005c6b8d  lea ecx, [ebp - 0xd4] 
005c6b93  push ecx 
005c6b94  lea edx, [ebp - 0xc4] 
005c6b9a  push edx 
005c6b9b  lea eax, [ebp - 0xb4] 
005c6ba1  push eax 
005c6ba2  lea ecx, [ebp - 0xa4] 
005c6ba8  push ecx 
005c6ba9  lea edx, [ebp - 0x94] 
005c6baf  push edx 
005c6bb0  push 5 
005c6bb2  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c6bb8  mov eax, dword ptr [0x5e136c] 
005c6bbd  add esp, 0x18 
005c6bc0  test eax, eax 
005c6bc2  jne 0x5c6bd4 
005c6bc4  push 0x5e136c 
005c6bc9  push 0x40c8e8 
005c6bce  call dword ptr [0x5ea460] __vbaNew2
005c6bd4  mov ebx, dword ptr [0x5e136c] 
005c6bda  xor eax, eax 
005c6bdc  mov ax, word ptr [0x5e0088] 
005c6be2  push 0x40c93c 
005c6be7  mov dword ptr [ebp - 0x10c], ebx 
005c6bed  push eax 
005c6bee  call dword ptr [0x5ea2b8] __vbaStrI2
005c6bf4  mov edx, eax 
005c6bf6  lea ecx, [ebp - 0x5c] 
005c6bf9  call dword ptr [0x5ea4e8] __vbaStrMove
005c6bff  push eax 
005c6c00  call dword ptr [0x5ea318] __vbaStrCat
005c6c06  mov edx, eax 
005c6c08  lea ecx, [ebp - 0x60] 
005c6c0b  call dword ptr [0x5ea4e8] __vbaStrMove
005c6c11  push eax 
005c6c12  push 0x412ea0 
005c6c17  call dword ptr [0x5ea318] __vbaStrCat
005c6c1d  lea ecx, [ebp - 0x6c] 
005c6c20  push ecx 
005c6c21  lea edx, [ebp - 0x34] 
005c6c24  mov dword ptr [ebp - 0x8c], eax 
005c6c2a  mov dword ptr [ebp - 0x94], 8 
005c6c34  mov ebx, dword ptr [ebx] 
005c6c36  push edx 
005c6c37  call dword ptr [0x5ea450] __vbaI2Var
005c6c3d  mov ecx, dword ptr [ebp - 0x94] 
005c6c43  mov edx, dword ptr [ebp - 0x90] 
005c6c49  mov dword ptr [ebp - 0x364], ebx 
005c6c4f  mov ebx, dword ptr [ebp - 0x10c] 
005c6c55  push eax 
005c6c56  sub esp, 0x10 
005c6c59  mov eax, esp 
005c6c5b  mov dword ptr [eax], ecx 
005c6c5d  mov ecx, dword ptr [ebp - 0x8c] 
005c6c63  mov dword ptr [eax + 4], edx 
005c6c66  mov edx, dword ptr [ebp - 0x88] 
005c6c6c  mov dword ptr [eax + 8], ecx 
005c6c6f  mov dword ptr [eax + 0xc], edx 
005c6c72  mov eax, dword ptr [ebp - 0x364] 
005c6c78  push ebx 
005c6c79  call dword ptr [eax + 0x34] 
005c6c7c  test eax, eax 
005c6c7e  jge 0x5c6c8f 
005c6c80  push 0x34 
005c6c82  push 0x40c8d8 
005c6c87  push ebx 
005c6c88  push eax 
005c6c89  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6c8f  mov ecx, dword ptr [esi] 
005c6c91  push 0x40c928 
005c6c96  push 0 
005c6c98  push 4 
005c6c9a  push esi 
005c6c9b  call dword ptr [ecx + 0x36c] 
005c6ca1  push eax 
005c6ca2  lea edx, [ebp - 0x70] 
005c6ca5  push edx 
005c6ca6  call edi 
005c6ca8  push eax 
005c6ca9  lea eax, [ebp - 0xa4] 
005c6caf  push eax 
005c6cb0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c6cb6  add esp, 0x10 
005c6cb9  push eax 
005c6cba  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c6cc0  push eax 
005c6cc1  lea ecx, [ebp - 0x74] 
005c6cc4  push ecx 
005c6cc5  call edi 
005c6cc7  mov ebx, eax 
005c6cc9  mov eax, dword ptr [ebp - 0x6c] 
005c6ccc  mov dword ptr [ebp - 0xcc], eax 
005c6cd2  lea eax, [ebp - 0x78] 
005c6cd5  push eax 
005c6cd6  lea ecx, [ebp - 0xd4] 
005c6cdc  push ecx 
005c6cdd  lea eax, [ebp - 0xc4] 
005c6ce3  push eax 
005c6ce4  lea ecx, [ebp - 0xb4] 
005c6cea  push ecx 
005c6ceb  mov dword ptr [ebp - 0x6c], 0 
005c6cf2  mov dword ptr [ebp - 0xd4], 9 
005c6cfc  mov dword ptr [ebp - 0xbc], 0x80020004 
005c6d06  mov dword ptr [ebp - 0xc4], 0xa 
005c6d10  mov dword ptr [ebp - 0xac], 0x18 
005c6d1a  mov dword ptr [ebp - 0xb4], 2 
005c6d24  mov edx, dword ptr [ebx] 
005c6d26  push ebx 
005c6d27  call dword ptr [edx + 0x2c] 
005c6d2a  test eax, eax 
005c6d2c  jge 0x5c6d3d 
005c6d2e  push 0x2c 
005c6d30  push 0x40c928 
005c6d35  push ebx 
005c6d36  push eax 
005c6d37  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6d3d  mov eax, dword ptr [ebp - 0x78] 
005c6d40  push eax 
005c6d41  lea edx, [ebp - 0x58] 
005c6d44  push edx 
005c6d45  mov dword ptr [ebp - 0x78], 0 
005c6d4c  call dword ptr [0x5ea478] __vbaVarSetObj
005c6d52  lea eax, [ebp - 0x60] 
005c6d55  push eax 
005c6d56  lea ecx, [ebp - 0x5c] 
005c6d59  push ecx 
005c6d5a  push 2 
005c6d5c  call dword ptr [0x5ea484] __vbaFreeStrList
005c6d62  add esp, 0xc 
005c6d65  lea edx, [ebp - 0x74] 
005c6d68  push edx 
005c6d69  lea eax, [ebp - 0x70] 
005c6d6c  push eax 
005c6d6d  push 2 
005c6d6f  call dword ptr [0x5ea300] __vbaFreeObjList
005c6d75  add esp, 0xc 
005c6d78  lea ecx, [ebp - 0xd4] 
005c6d7e  push ecx 
005c6d7f  lea edx, [ebp - 0xc4] 
005c6d85  push edx 
005c6d86  lea eax, [ebp - 0xb4] 
005c6d8c  push eax 
005c6d8d  lea ecx, [ebp - 0xa4] 
005c6d93  push ecx 
005c6d94  lea edx, [ebp - 0x94] 
005c6d9a  push edx 
005c6d9b  push 5 
005c6d9d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c6da3  mov eax, dword ptr [0x5e136c] 
005c6da8  add esp, 0x18 
005c6dab  test eax, eax 
005c6dad  jne 0x5c6dbf 
005c6daf  push 0x5e136c 
005c6db4  push 0x40c8e8 
005c6db9  call dword ptr [0x5ea460] __vbaNew2
005c6dbf  mov ebx, dword ptr [0x5e136c] 
005c6dc5  xor eax, eax 
005c6dc7  mov ax, word ptr [0x5e0088] 
005c6dcd  push 0x40c93c 
005c6dd2  mov dword ptr [ebp - 0x10c], ebx 
005c6dd8  push eax 
005c6dd9  call dword ptr [0x5ea2b8] __vbaStrI2
005c6ddf  mov edx, eax 
005c6de1  lea ecx, [ebp - 0x5c] 
005c6de4  call dword ptr [0x5ea4e8] __vbaStrMove
005c6dea  push eax 
005c6deb  call dword ptr [0x5ea318] __vbaStrCat
005c6df1  mov edx, eax 
005c6df3  lea ecx, [ebp - 0x60] 
005c6df6  call dword ptr [0x5ea4e8] __vbaStrMove
005c6dfc  push eax 
005c6dfd  push 0x412ec0 
005c6e02  call dword ptr [0x5ea318] __vbaStrCat
005c6e08  lea ecx, [ebp - 0x6c] 
005c6e0b  push ecx 
005c6e0c  lea edx, [ebp - 0x34] 
005c6e0f  mov dword ptr [ebp - 0x8c], eax 
005c6e15  mov dword ptr [ebp - 0x94], 8 
005c6e1f  mov ebx, dword ptr [ebx] 
005c6e21  push edx 
005c6e22  call dword ptr [0x5ea450] __vbaI2Var
005c6e28  mov ecx, dword ptr [ebp - 0x94] 
005c6e2e  mov edx, dword ptr [ebp - 0x90] 
005c6e34  mov dword ptr [ebp - 0x368], ebx 
005c6e3a  mov ebx, dword ptr [ebp - 0x10c] 
005c6e40  push eax 
005c6e41  sub esp, 0x10 
005c6e44  mov eax, esp 
005c6e46  mov dword ptr [eax], ecx 
005c6e48  mov ecx, dword ptr [ebp - 0x8c] 
005c6e4e  mov dword ptr [eax + 4], edx 
005c6e51  mov edx, dword ptr [ebp - 0x88] 
005c6e57  mov dword ptr [eax + 8], ecx 
005c6e5a  mov dword ptr [eax + 0xc], edx 
005c6e5d  mov eax, dword ptr [ebp - 0x368] 
005c6e63  push ebx 
005c6e64  call dword ptr [eax + 0x34] 
005c6e67  test eax, eax 
005c6e69  jge 0x5c6e7a 
005c6e6b  push 0x34 
005c6e6d  push 0x40c8d8 
005c6e72  push ebx 
005c6e73  push eax 
005c6e74  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6e7a  mov ecx, dword ptr [esi] 
005c6e7c  push 0x40c928 
005c6e81  push 0 
005c6e83  push 4 
005c6e85  push esi 
005c6e86  call dword ptr [ecx + 0x36c] 
005c6e8c  push eax 
005c6e8d  lea edx, [ebp - 0x70] 
005c6e90  push edx 
005c6e91  call edi 
005c6e93  push eax 
005c6e94  lea eax, [ebp - 0xa4] 
005c6e9a  push eax 
005c6e9b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c6ea1  add esp, 0x10 
005c6ea4  push eax 
005c6ea5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c6eab  push eax 
005c6eac  lea ecx, [ebp - 0x74] 
005c6eaf  push ecx 
005c6eb0  call edi 
005c6eb2  mov ebx, eax 
005c6eb4  mov eax, dword ptr [ebp - 0x6c] 
005c6eb7  mov dword ptr [ebp - 0xcc], eax 
005c6ebd  lea eax, [ebp - 0x78] 
005c6ec0  push eax 
005c6ec1  lea ecx, [ebp - 0xd4] 
005c6ec7  push ecx 
005c6ec8  lea eax, [ebp - 0xc4] 
005c6ece  push eax 
005c6ecf  lea ecx, [ebp - 0xb4] 
005c6ed5  push ecx 
005c6ed6  mov dword ptr [ebp - 0x6c], 0 
005c6edd  mov dword ptr [ebp - 0xd4], 9 
005c6ee7  mov dword ptr [ebp - 0xbc], 0x80020004 
005c6ef1  mov dword ptr [ebp - 0xc4], 0xa 
005c6efb  mov dword ptr [ebp - 0xac], 0x19 
005c6f05  mov dword ptr [ebp - 0xb4], 2 
005c6f0f  mov edx, dword ptr [ebx] 
005c6f11  push ebx 
005c6f12  call dword ptr [edx + 0x2c] 
005c6f15  test eax, eax 
005c6f17  jge 0x5c6f28 
005c6f19  push 0x2c 
005c6f1b  push 0x40c928 
005c6f20  push ebx 
005c6f21  push eax 
005c6f22  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c6f28  mov eax, dword ptr [ebp - 0x78] 
005c6f2b  push eax 
005c6f2c  lea edx, [ebp - 0x58] 
005c6f2f  push edx 
005c6f30  mov dword ptr [ebp - 0x78], 0 
005c6f37  call dword ptr [0x5ea478] __vbaVarSetObj
005c6f3d  lea eax, [ebp - 0x60] 
005c6f40  push eax 
005c6f41  lea ecx, [ebp - 0x5c] 
005c6f44  push ecx 
005c6f45  push 2 
005c6f47  call dword ptr [0x5ea484] __vbaFreeStrList
005c6f4d  add esp, 0xc 
005c6f50  lea edx, [ebp - 0x74] 
005c6f53  push edx 
005c6f54  lea eax, [ebp - 0x70] 
005c6f57  push eax 
005c6f58  push 2 
005c6f5a  call dword ptr [0x5ea300] __vbaFreeObjList
005c6f60  add esp, 0xc 
005c6f63  lea ecx, [ebp - 0xd4] 
005c6f69  push ecx 
005c6f6a  lea edx, [ebp - 0xc4] 
005c6f70  push edx 
005c6f71  lea eax, [ebp - 0xb4] 
005c6f77  push eax 
005c6f78  lea ecx, [ebp - 0xa4] 
005c6f7e  push ecx 
005c6f7f  lea edx, [ebp - 0x94] 
005c6f85  push edx 
005c6f86  push 5 
005c6f88  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c6f8e  mov eax, dword ptr [0x5e136c] 
005c6f93  add esp, 0x18 
005c6f96  test eax, eax 
005c6f98  jne 0x5c6faa 
005c6f9a  push 0x5e136c 
005c6f9f  push 0x40c8e8 
005c6fa4  call dword ptr [0x5ea460] __vbaNew2
005c6faa  mov ebx, dword ptr [0x5e136c] 
005c6fb0  xor eax, eax 
005c6fb2  mov ax, word ptr [0x5e0088] 
005c6fb8  push 0x40c93c 
005c6fbd  mov dword ptr [ebp - 0x10c], ebx 
005c6fc3  push eax 
005c6fc4  call dword ptr [0x5ea2b8] __vbaStrI2
005c6fca  mov edx, eax 
005c6fcc  lea ecx, [ebp - 0x5c] 
005c6fcf  call dword ptr [0x5ea4e8] __vbaStrMove
005c6fd5  push eax 
005c6fd6  call dword ptr [0x5ea318] __vbaStrCat
005c6fdc  mov edx, eax 
005c6fde  lea ecx, [ebp - 0x60] 
005c6fe1  call dword ptr [0x5ea4e8] __vbaStrMove
005c6fe7  push eax 
005c6fe8  push 0x412edc 
005c6fed  call dword ptr [0x5ea318] __vbaStrCat
005c6ff3  lea ecx, [ebp - 0x6c] 
005c6ff6  push ecx 
005c6ff7  lea edx, [ebp - 0x34] 
005c6ffa  mov dword ptr [ebp - 0x8c], eax 
005c7000  mov dword ptr [ebp - 0x94], 8 
005c700a  mov ebx, dword ptr [ebx] 
005c700c  push edx 
005c700d  call dword ptr [0x5ea450] __vbaI2Var
005c7013  mov ecx, dword ptr [ebp - 0x94] 
005c7019  mov edx, dword ptr [ebp - 0x90] 
005c701f  mov dword ptr [ebp - 0x36c], ebx 
005c7025  mov ebx, dword ptr [ebp - 0x10c] 
005c702b  push eax 
005c702c  sub esp, 0x10 
005c702f  mov eax, esp 
005c7031  mov dword ptr [eax], ecx 
005c7033  mov ecx, dword ptr [ebp - 0x8c] 
005c7039  mov dword ptr [eax + 4], edx 
005c703c  mov edx, dword ptr [ebp - 0x88] 
005c7042  mov dword ptr [eax + 8], ecx 
005c7045  mov dword ptr [eax + 0xc], edx 
005c7048  mov eax, dword ptr [ebp - 0x36c] 
005c704e  push ebx 
005c704f  call dword ptr [eax + 0x34] 
005c7052  test eax, eax 
005c7054  jge 0x5c7065 
005c7056  push 0x34 
005c7058  push 0x40c8d8 
005c705d  push ebx 
005c705e  push eax 
005c705f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7065  mov ecx, dword ptr [esi] 
005c7067  push 0x40c928 
005c706c  push 0 
005c706e  push 4 
005c7070  push esi 
005c7071  call dword ptr [ecx + 0x36c] 
005c7077  push eax 
005c7078  lea edx, [ebp - 0x70] 
005c707b  push edx 
005c707c  call edi 
005c707e  push eax 
005c707f  lea eax, [ebp - 0xa4] 
005c7085  push eax 
005c7086  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c708c  add esp, 0x10 
005c708f  push eax 
005c7090  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c7096  push eax 
005c7097  lea ecx, [ebp - 0x74] 
005c709a  push ecx 
005c709b  call edi 
005c709d  mov ebx, eax 
005c709f  mov eax, dword ptr [ebp - 0x6c] 
005c70a2  mov dword ptr [ebp - 0xcc], eax 
005c70a8  lea eax, [ebp - 0x78] 
005c70ab  push eax 
005c70ac  lea ecx, [ebp - 0xd4] 
005c70b2  push ecx 
005c70b3  lea eax, [ebp - 0xc4] 
005c70b9  push eax 
005c70ba  lea ecx, [ebp - 0xb4] 
005c70c0  push ecx 
005c70c1  mov dword ptr [ebp - 0x6c], 0 
005c70c8  mov dword ptr [ebp - 0xd4], 9 
005c70d2  mov dword ptr [ebp - 0xbc], 0x80020004 
005c70dc  mov dword ptr [ebp - 0xc4], 0xa 
005c70e6  mov dword ptr [ebp - 0xac], 0x1a 
005c70f0  mov dword ptr [ebp - 0xb4], 2 
005c70fa  mov edx, dword ptr [ebx] 
005c70fc  push ebx 
005c70fd  call dword ptr [edx + 0x2c] 
005c7100  test eax, eax 
005c7102  jge 0x5c7113 
005c7104  push 0x2c 
005c7106  push 0x40c928 
005c710b  push ebx 
005c710c  push eax 
005c710d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7113  mov eax, dword ptr [ebp - 0x78] 
005c7116  push eax 
005c7117  lea edx, [ebp - 0x58] 
005c711a  push edx 
005c711b  mov dword ptr [ebp - 0x78], 0 
005c7122  call dword ptr [0x5ea478] __vbaVarSetObj
005c7128  lea eax, [ebp - 0x60] 
005c712b  push eax 
005c712c  lea ecx, [ebp - 0x5c] 
005c712f  push ecx 
005c7130  push 2 
005c7132  call dword ptr [0x5ea484] __vbaFreeStrList
005c7138  add esp, 0xc 
005c713b  lea edx, [ebp - 0x74] 
005c713e  push edx 
005c713f  lea eax, [ebp - 0x70] 
005c7142  push eax 
005c7143  push 2 
005c7145  call dword ptr [0x5ea300] __vbaFreeObjList
005c714b  add esp, 0xc 
005c714e  lea ecx, [ebp - 0xd4] 
005c7154  push ecx 
005c7155  lea edx, [ebp - 0xc4] 
005c715b  push edx 
005c715c  lea eax, [ebp - 0xb4] 
005c7162  push eax 
005c7163  lea ecx, [ebp - 0xa4] 
005c7169  push ecx 
005c716a  lea edx, [ebp - 0x94] 
005c7170  push edx 
005c7171  push 5 
005c7173  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c7179  mov eax, dword ptr [esi] 
005c717b  add esp, 0x18 
005c717e  push esi 
005c717f  call dword ptr [eax + 0x338] 
005c7185  push eax 
005c7186  lea ecx, [ebp - 0x7c] 
005c7189  push ecx 
005c718a  call edi 
005c718c  mov ebx, eax 
005c718e  mov edx, dword ptr [ebx] 
005c7190  lea eax, [ebp - 0x80] 
005c7193  push eax 
005c7194  push 0 
005c7196  push ebx 
005c7197  call dword ptr [edx + 0x40] 
005c719a  test eax, eax 
005c719c  jge 0x5c71ad 
005c719e  push 0x40 
005c71a0  push 0x40dadc 
005c71a5  push ebx 
005c71a6  push eax 
005c71a7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c71ad  mov ecx, dword ptr [ebp - 0x80] 
005c71b0  mov edx, dword ptr [esi] 
005c71b2  push 0x40c928 
005c71b7  push 0 
005c71b9  push 4 
005c71bb  push esi 
005c71bc  mov dword ptr [ebp - 0x124], ecx 
005c71c2  call dword ptr [edx + 0x36c] 
005c71c8  push eax 
005c71c9  lea eax, [ebp - 0x6c] 
005c71cc  push eax 
005c71cd  call edi 
005c71cf  push eax 
005c71d0  lea ecx, [ebp - 0x94] 
005c71d6  push ecx 
005c71d7  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c71dd  add esp, 0x10 
005c71e0  push eax 
005c71e1  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c71e7  push eax 
005c71e8  lea edx, [ebp - 0x70] 
005c71eb  push edx 
005c71ec  call edi 
005c71ee  lea ecx, [ebp - 0x74] 
005c71f1  push ecx 
005c71f2  lea edx, [ebp - 0xa4] 
005c71f8  mov ebx, eax 
005c71fa  push edx 
005c71fb  mov dword ptr [ebp - 0x9c], 0x19 
005c7205  mov dword ptr [ebp - 0xa4], 2 
005c720f  mov eax, dword ptr [ebx] 
005c7211  push ebx 
005c7212  call dword ptr [eax + 0x24] 
005c7215  test eax, eax 
005c7217  jge 0x5c7228 
005c7219  push 0x24 
005c721b  push 0x40c928 
005c7220  push ebx 
005c7221  push eax 
005c7222  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7228  mov eax, dword ptr [ebp - 0x74] 
005c722b  mov ecx, dword ptr [eax] 
005c722d  lea edx, [ebp - 0x78] 
005c7230  push edx 
005c7231  push eax 
005c7232  mov ebx, eax 
005c7234  call dword ptr [ecx + 0x34] 
005c7237  test eax, eax 
005c7239  jge 0x5c724a 
005c723b  push 0x34 
005c723d  push 0x40c970 
005c7242  push ebx 
005c7243  push eax 
005c7244  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c724a  mov eax, dword ptr [ebp - 0x78] 
005c724d  mov ecx, dword ptr [ebp - 0x124] 
005c7253  push eax 
005c7254  lea edx, [ebp - 0x84] 
005c725a  mov dword ptr [ebp - 0x78], 0 
005c7261  mov ebx, dword ptr [ecx] 
005c7263  push edx 
005c7264  call edi 
005c7266  push eax 
005c7267  mov dword ptr [ebp - 0x370], ebx 
005c726d  mov ebx, dword ptr [ebp - 0x124] 
005c7273  mov eax, dword ptr [ebp - 0x370] 
005c7279  push ebx 
005c727a  call dword ptr [eax + 0x5c] 
005c727d  test eax, eax 
005c727f  jge 0x5c7290 
005c7281  push 0x5c 
005c7283  push 0x40c980 
005c7288  push ebx 
005c7289  push eax 
005c728a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7290  lea ecx, [ebp - 0x80] 
005c7293  push ecx 
005c7294  lea edx, [ebp - 0x84] 
005c729a  push edx 
005c729b  lea eax, [ebp - 0x7c] 
005c729e  push eax 
005c729f  lea ecx, [ebp - 0x74] 
005c72a2  push ecx 
005c72a3  lea edx, [ebp - 0x70] 
005c72a6  push edx 
005c72a7  lea eax, [ebp - 0x6c] 
005c72aa  push eax 
005c72ab  push 6 
005c72ad  call dword ptr [0x5ea300] __vbaFreeObjList
005c72b3  add esp, 0x1c 
005c72b6  lea ecx, [ebp - 0xa4] 
005c72bc  push ecx 
005c72bd  lea edx, [ebp - 0x94] 
005c72c3  push edx 
005c72c4  push 2 
005c72c6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c72cc  mov eax, dword ptr [esi] 
005c72ce  add esp, 0xc 
005c72d1  push esi 
005c72d2  call dword ptr [eax + 0x338] 
005c72d8  push eax 
005c72d9  lea ecx, [ebp - 0x7c] 
005c72dc  push ecx 
005c72dd  call edi 
005c72df  mov ebx, eax 
005c72e1  mov edx, dword ptr [ebx] 
005c72e3  lea eax, [ebp - 0x80] 
005c72e6  push eax 
005c72e7  push 1 
005c72e9  push ebx 
005c72ea  call dword ptr [edx + 0x40] 
005c72ed  test eax, eax 
005c72ef  jge 0x5c7300 
005c72f1  push 0x40 
005c72f3  push 0x40dadc 
005c72f8  push ebx 
005c72f9  push eax 
005c72fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7300  mov ecx, dword ptr [ebp - 0x80] 
005c7303  mov edx, dword ptr [esi] 
005c7305  push 0x40c928 
005c730a  push 0 
005c730c  push 4 
005c730e  push esi 
005c730f  mov dword ptr [ebp - 0x124], ecx 
005c7315  call dword ptr [edx + 0x36c] 
005c731b  push eax 
005c731c  lea eax, [ebp - 0x6c] 
005c731f  push eax 
005c7320  call edi 
005c7322  push eax 
005c7323  lea ecx, [ebp - 0x94] 
005c7329  push ecx 
005c732a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c7330  add esp, 0x10 
005c7333  push eax 
005c7334  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c733a  push eax 
005c733b  lea edx, [ebp - 0x70] 
005c733e  push edx 
005c733f  call edi 
005c7341  lea ecx, [ebp - 0x74] 
005c7344  push ecx 
005c7345  lea edx, [ebp - 0xa4] 
005c734b  mov ebx, eax 
005c734d  push edx 
005c734e  mov dword ptr [ebp - 0x9c], 0x13 
005c7358  mov dword ptr [ebp - 0xa4], 2 
005c7362  mov eax, dword ptr [ebx] 
005c7364  push ebx 
005c7365  call dword ptr [eax + 0x24] 
005c7368  test eax, eax 
005c736a  jge 0x5c737b 
005c736c  push 0x24 
005c736e  push 0x40c928 
005c7373  push ebx 
005c7374  push eax 
005c7375  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c737b  mov eax, dword ptr [ebp - 0x74] 
005c737e  mov ecx, dword ptr [eax] 
005c7380  lea edx, [ebp - 0x78] 
005c7383  push edx 
005c7384  push eax 
005c7385  mov ebx, eax 
005c7387  call dword ptr [ecx + 0x34] 
005c738a  test eax, eax 
005c738c  jge 0x5c739d 
005c738e  push 0x34 
005c7390  push 0x40c970 
005c7395  push ebx 
005c7396  push eax 
005c7397  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c739d  mov eax, dword ptr [ebp - 0x78] 
005c73a0  mov ecx, dword ptr [ebp - 0x124] 
005c73a6  push eax 
005c73a7  lea edx, [ebp - 0x84] 
005c73ad  mov dword ptr [ebp - 0x78], 0 
005c73b4  mov ebx, dword ptr [ecx] 
005c73b6  push edx 
005c73b7  call edi 
005c73b9  push eax 
005c73ba  mov dword ptr [ebp - 0x374], ebx 
005c73c0  mov ebx, dword ptr [ebp - 0x124] 
005c73c6  mov eax, dword ptr [ebp - 0x374] 
005c73cc  push ebx 
005c73cd  call dword ptr [eax + 0x5c] 
005c73d0  test eax, eax 
005c73d2  jge 0x5c73e3 
005c73d4  push 0x5c 
005c73d6  push 0x40c980 
005c73db  push ebx 
005c73dc  push eax 
005c73dd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c73e3  lea ecx, [ebp - 0x80] 
005c73e6  push ecx 
005c73e7  lea edx, [ebp - 0x84] 
005c73ed  push edx 
005c73ee  lea eax, [ebp - 0x7c] 
005c73f1  push eax 
005c73f2  lea ecx, [ebp - 0x74] 
005c73f5  push ecx 
005c73f6  lea edx, [ebp - 0x70] 
005c73f9  push edx 
005c73fa  lea eax, [ebp - 0x6c] 
005c73fd  push eax 
005c73fe  push 6 
005c7400  call dword ptr [0x5ea300] __vbaFreeObjList
005c7406  add esp, 0x1c 
005c7409  lea ecx, [ebp - 0xa4] 
005c740f  push ecx 
005c7410  lea edx, [ebp - 0x94] 
005c7416  push edx 
005c7417  push 2 
005c7419  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c741f  mov eax, dword ptr [esi] 
005c7421  add esp, 0xc 
005c7424  push esi 
005c7425  call dword ptr [eax + 0x338] 
005c742b  push eax 
005c742c  lea ecx, [ebp - 0x7c] 
005c742f  push ecx 
005c7430  call edi 
005c7432  mov ebx, eax 
005c7434  mov edx, dword ptr [ebx] 
005c7436  lea eax, [ebp - 0x80] 
005c7439  push eax 
005c743a  push 2 
005c743c  push ebx 
005c743d  call dword ptr [edx + 0x40] 
005c7440  test eax, eax 
005c7442  jge 0x5c7453 
005c7444  push 0x40 
005c7446  push 0x40dadc 
005c744b  push ebx 
005c744c  push eax 
005c744d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7453  mov ecx, dword ptr [ebp - 0x80] 
005c7456  mov edx, dword ptr [esi] 
005c7458  push 0x40c928 
005c745d  push 0 
005c745f  push 4 
005c7461  push esi 
005c7462  mov dword ptr [ebp - 0x124], ecx 
005c7468  call dword ptr [edx + 0x36c] 
005c746e  push eax 
005c746f  lea eax, [ebp - 0x6c] 
005c7472  push eax 
005c7473  call edi 
005c7475  push eax 
005c7476  lea ecx, [ebp - 0x94] 
005c747c  push ecx 
005c747d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c7483  add esp, 0x10 
005c7486  push eax 
005c7487  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c748d  push eax 
005c748e  lea edx, [ebp - 0x70] 
005c7491  push edx 
005c7492  call edi 
005c7494  lea ecx, [ebp - 0x74] 
005c7497  push ecx 
005c7498  lea edx, [ebp - 0xa4] 
005c749e  mov ebx, eax 
005c74a0  push edx 
005c74a1  mov dword ptr [ebp - 0x9c], 0x15 
005c74ab  mov dword ptr [ebp - 0xa4], 2 
005c74b5  mov eax, dword ptr [ebx] 
005c74b7  push ebx 
005c74b8  call dword ptr [eax + 0x24] 
005c74bb  test eax, eax 
005c74bd  jge 0x5c74ce 
005c74bf  push 0x24 
005c74c1  push 0x40c928 
005c74c6  push ebx 
005c74c7  push eax 
005c74c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c74ce  mov eax, dword ptr [ebp - 0x74] 
005c74d1  mov ecx, dword ptr [eax] 
005c74d3  lea edx, [ebp - 0x78] 
005c74d6  push edx 
005c74d7  push eax 
005c74d8  mov ebx, eax 
005c74da  call dword ptr [ecx + 0x34] 
005c74dd  test eax, eax 
005c74df  jge 0x5c74f0 
005c74e1  push 0x34 
005c74e3  push 0x40c970 
005c74e8  push ebx 
005c74e9  push eax 
005c74ea  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c74f0  mov eax, dword ptr [ebp - 0x78] 
005c74f3  mov ecx, dword ptr [ebp - 0x124] 
005c74f9  push eax 
005c74fa  lea edx, [ebp - 0x84] 
005c7500  mov dword ptr [ebp - 0x78], 0 
005c7507  mov ebx, dword ptr [ecx] 
005c7509  push edx 
005c750a  call edi 
005c750c  push eax 
005c750d  mov dword ptr [ebp - 0x378], ebx 
005c7513  mov ebx, dword ptr [ebp - 0x124] 
005c7519  mov eax, dword ptr [ebp - 0x378] 
005c751f  push ebx 
005c7520  call dword ptr [eax + 0x5c] 
005c7523  test eax, eax 
005c7525  jge 0x5c7536 
005c7527  push 0x5c 
005c7529  push 0x40c980 
005c752e  push ebx 
005c752f  push eax 
005c7530  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7536  lea ecx, [ebp - 0x80] 
005c7539  push ecx 
005c753a  lea edx, [ebp - 0x84] 
005c7540  push edx 
005c7541  lea eax, [ebp - 0x7c] 
005c7544  push eax 
005c7545  lea ecx, [ebp - 0x74] 
005c7548  push ecx 
005c7549  lea edx, [ebp - 0x70] 
005c754c  push edx 
005c754d  lea eax, [ebp - 0x6c] 
005c7550  push eax 
005c7551  push 6 
005c7553  call dword ptr [0x5ea300] __vbaFreeObjList
005c7559  add esp, 0x1c 
005c755c  lea ecx, [ebp - 0xa4] 
005c7562  push ecx 
005c7563  lea edx, [ebp - 0x94] 
005c7569  push edx 
005c756a  push 2 
005c756c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c7572  mov eax, dword ptr [esi] 
005c7574  add esp, 0xc 
005c7577  push esi 
005c7578  call dword ptr [eax + 0x338] 
005c757e  push eax 
005c757f  lea ecx, [ebp - 0x7c] 
005c7582  push ecx 
005c7583  call edi 
005c7585  mov ebx, eax 
005c7587  mov edx, dword ptr [ebx] 
005c7589  lea eax, [ebp - 0x80] 
005c758c  push eax 
005c758d  push 3 
005c758f  push ebx 
005c7590  call dword ptr [edx + 0x40] 
005c7593  test eax, eax 
005c7595  jge 0x5c75a6 
005c7597  push 0x40 
005c7599  push 0x40dadc 
005c759e  push ebx 
005c759f  push eax 
005c75a0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c75a6  mov ecx, dword ptr [ebp - 0x80] 
005c75a9  mov edx, dword ptr [esi] 
005c75ab  push 0x40c928 
005c75b0  push 0 
005c75b2  push 4 
005c75b4  push esi 
005c75b5  mov dword ptr [ebp - 0x124], ecx 
005c75bb  call dword ptr [edx + 0x36c] 
005c75c1  push eax 
005c75c2  lea eax, [ebp - 0x6c] 
005c75c5  push eax 
005c75c6  call edi 
005c75c8  push eax 
005c75c9  lea ecx, [ebp - 0x94] 
005c75cf  push ecx 
005c75d0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c75d6  add esp, 0x10 
005c75d9  push eax 
005c75da  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c75e0  push eax 
005c75e1  lea edx, [ebp - 0x70] 
005c75e4  push edx 
005c75e5  call edi 
005c75e7  lea ecx, [ebp - 0x74] 
005c75ea  push ecx 
005c75eb  lea edx, [ebp - 0xa4] 
005c75f1  mov ebx, eax 
005c75f3  push edx 
005c75f4  mov dword ptr [ebp - 0x9c], 0x17 
005c75fe  mov dword ptr [ebp - 0xa4], 2 
005c7608  mov eax, dword ptr [ebx] 
005c760a  push ebx 
005c760b  call dword ptr [eax + 0x24] 
005c760e  test eax, eax 
005c7610  jge 0x5c7621 
005c7612  push 0x24 
005c7614  push 0x40c928 
005c7619  push ebx 
005c761a  push eax 
005c761b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7621  mov eax, dword ptr [ebp - 0x74] 
005c7624  mov ecx, dword ptr [eax] 
005c7626  lea edx, [ebp - 0x78] 
005c7629  push edx 
005c762a  push eax 
005c762b  mov ebx, eax 
005c762d  call dword ptr [ecx + 0x34] 
005c7630  test eax, eax 
005c7632  jge 0x5c7643 
005c7634  push 0x34 
005c7636  push 0x40c970 
005c763b  push ebx 
005c763c  push eax 
005c763d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7643  mov eax, dword ptr [ebp - 0x78] 
005c7646  mov ecx, dword ptr [ebp - 0x124] 
005c764c  push eax 
005c764d  lea edx, [ebp - 0x84] 
005c7653  mov dword ptr [ebp - 0x78], 0 
005c765a  mov ebx, dword ptr [ecx] 
005c765c  push edx 
005c765d  call edi 
005c765f  push eax 
005c7660  mov dword ptr [ebp - 0x37c], ebx 
005c7666  mov ebx, dword ptr [ebp - 0x124] 
005c766c  mov eax, dword ptr [ebp - 0x37c] 
005c7672  push ebx 
005c7673  call dword ptr [eax + 0x5c] 
005c7676  test eax, eax 
005c7678  jge 0x5c7689 
005c767a  push 0x5c 
005c767c  push 0x40c980 
005c7681  push ebx 
005c7682  push eax 
005c7683  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7689  lea ecx, [ebp - 0x80] 
005c768c  push ecx 
005c768d  lea edx, [ebp - 0x84] 
005c7693  push edx 
005c7694  lea eax, [ebp - 0x7c] 
005c7697  push eax 
005c7698  lea ecx, [ebp - 0x74] 
005c769b  push ecx 
005c769c  lea edx, [ebp - 0x70] 
005c769f  push edx 
005c76a0  lea eax, [ebp - 0x6c] 
005c76a3  push eax 
005c76a4  push 6 
005c76a6  call dword ptr [0x5ea300] __vbaFreeObjList
005c76ac  add esp, 0x1c 
005c76af  lea ecx, [ebp - 0xa4] 
005c76b5  push ecx 
005c76b6  lea edx, [ebp - 0x94] 
005c76bc  push edx 
005c76bd  push 2 
005c76bf  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c76c5  mov eax, dword ptr [0x5e136c] 
005c76ca  add esp, 0xc 
005c76cd  test eax, eax 
005c76cf  jne 0x5c76e1 
005c76d1  push 0x5e136c 
005c76d6  push 0x40c8e8 
005c76db  call dword ptr [0x5ea460] __vbaNew2
005c76e1  mov ebx, dword ptr [0x5e136c] 
005c76e7  xor eax, eax 
005c76e9  mov ax, word ptr [0x5e0088] 
005c76ef  push 0x40c93c 
005c76f4  mov dword ptr [ebp - 0x10c], ebx 
005c76fa  push eax 
005c76fb  call dword ptr [0x5ea2b8] __vbaStrI2
005c7701  mov edx, eax 
005c7703  lea ecx, [ebp - 0x5c] 
005c7706  call dword ptr [0x5ea4e8] __vbaStrMove
005c770c  push eax 
005c770d  call dword ptr [0x5ea318] __vbaStrCat
005c7713  mov edx, eax 
005c7715  lea ecx, [ebp - 0x60] 
005c7718  call dword ptr [0x5ea4e8] __vbaStrMove
005c771e  push eax 
005c771f  push 0x412ef8 
005c7724  call dword ptr [0x5ea318] __vbaStrCat
005c772a  lea ecx, [ebp - 0x6c] 
005c772d  push ecx 
005c772e  lea edx, [ebp - 0x34] 
005c7731  mov dword ptr [ebp - 0x8c], eax 
005c7737  mov dword ptr [ebp - 0x94], 8 
005c7741  mov ebx, dword ptr [ebx] 
005c7743  push edx 
005c7744  call dword ptr [0x5ea450] __vbaI2Var
005c774a  mov ecx, dword ptr [ebp - 0x94] 
005c7750  mov edx, dword ptr [ebp - 0x90] 
005c7756  mov dword ptr [ebp - 0x380], ebx 
005c775c  mov ebx, dword ptr [ebp - 0x10c] 
005c7762  push eax 
005c7763  sub esp, 0x10 
005c7766  mov eax, esp 
005c7768  mov dword ptr [eax], ecx 
005c776a  mov ecx, dword ptr [ebp - 0x8c] 
005c7770  mov dword ptr [eax + 4], edx 
005c7773  mov edx, dword ptr [ebp - 0x88] 
005c7779  mov dword ptr [eax + 8], ecx 
005c777c  mov dword ptr [eax + 0xc], edx 
005c777f  mov eax, dword ptr [ebp - 0x380] 
005c7785  push ebx 
005c7786  call dword ptr [eax + 0x34] 
005c7789  test eax, eax 
005c778b  jge 0x5c779c 
005c778d  push 0x34 
005c778f  push 0x40c8d8 
005c7794  push ebx 
005c7795  push eax 
005c7796  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c779c  mov ecx, dword ptr [esi] 
005c779e  push 0x40c928 
005c77a3  push 0 
005c77a5  push 4 
005c77a7  push esi 
005c77a8  call dword ptr [ecx + 0x36c] 
005c77ae  push eax 
005c77af  lea edx, [ebp - 0x70] 
005c77b2  push edx 
005c77b3  call edi 
005c77b5  push eax 
005c77b6  lea eax, [ebp - 0xa4] 
005c77bc  push eax 
005c77bd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c77c3  add esp, 0x10 
005c77c6  push eax 
005c77c7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c77cd  push eax 
005c77ce  lea ecx, [ebp - 0x74] 
005c77d1  push ecx 
005c77d2  call edi 
005c77d4  mov ebx, eax 
005c77d6  mov eax, dword ptr [ebp - 0x6c] 
005c77d9  mov dword ptr [ebp - 0xcc], eax 
005c77df  lea eax, [ebp - 0x78] 
005c77e2  push eax 
005c77e3  lea ecx, [ebp - 0xd4] 
005c77e9  push ecx 
005c77ea  lea eax, [ebp - 0xc4] 
005c77f0  push eax 
005c77f1  lea ecx, [ebp - 0xb4] 
005c77f7  push ecx 
005c77f8  mov dword ptr [ebp - 0x6c], 0 
005c77ff  mov dword ptr [ebp - 0xd4], 9 
005c7809  mov dword ptr [ebp - 0xbc], 0x80020004 
005c7813  mov dword ptr [ebp - 0xc4], 0xa 
005c781d  mov dword ptr [ebp - 0xac], 0x1b 
005c7827  mov dword ptr [ebp - 0xb4], 2 
005c7831  mov edx, dword ptr [ebx] 
005c7833  push ebx 
005c7834  call dword ptr [edx + 0x2c] 
005c7837  test eax, eax 
005c7839  jge 0x5c784a 
005c783b  push 0x2c 
005c783d  push 0x40c928 
005c7842  push ebx 
005c7843  push eax 
005c7844  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c784a  mov eax, dword ptr [ebp - 0x78] 
005c784d  push eax 
005c784e  lea edx, [ebp - 0x58] 
005c7851  push edx 
005c7852  mov dword ptr [ebp - 0x78], 0 
005c7859  call dword ptr [0x5ea478] __vbaVarSetObj
005c785f  lea eax, [ebp - 0x60] 
005c7862  push eax 
005c7863  lea ecx, [ebp - 0x5c] 
005c7866  push ecx 
005c7867  push 2 
005c7869  call dword ptr [0x5ea484] __vbaFreeStrList
005c786f  add esp, 0xc 
005c7872  lea edx, [ebp - 0x74] 
005c7875  push edx 
005c7876  lea eax, [ebp - 0x70] 
005c7879  push eax 
005c787a  push 2 
005c787c  call dword ptr [0x5ea300] __vbaFreeObjList
005c7882  add esp, 0xc 
005c7885  lea ecx, [ebp - 0xd4] 
005c788b  push ecx 
005c788c  lea edx, [ebp - 0xc4] 
005c7892  push edx 
005c7893  lea eax, [ebp - 0xb4] 
005c7899  push eax 
005c789a  lea ecx, [ebp - 0xa4] 
005c78a0  push ecx 
005c78a1  lea edx, [ebp - 0x94] 
005c78a7  push edx 
005c78a8  push 5 
005c78aa  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c78b0  mov eax, dword ptr [0x5e136c] 
005c78b5  add esp, 0x18 
005c78b8  test eax, eax 
005c78ba  jne 0x5c78cc 
005c78bc  push 0x5e136c 
005c78c1  push 0x40c8e8 
005c78c6  call dword ptr [0x5ea460] __vbaNew2
005c78cc  mov ebx, dword ptr [0x5e136c] 
005c78d2  xor eax, eax 
005c78d4  mov ax, word ptr [0x5e0088] 
005c78da  push 0x40c93c 
005c78df  mov dword ptr [ebp - 0x10c], ebx 
005c78e5  push eax 
005c78e6  call dword ptr [0x5ea2b8] __vbaStrI2
005c78ec  mov edx, eax 
005c78ee  lea ecx, [ebp - 0x5c] 
005c78f1  call dword ptr [0x5ea4e8] __vbaStrMove
005c78f7  push eax 
005c78f8  call dword ptr [0x5ea318] __vbaStrCat
005c78fe  mov edx, eax 
005c7900  lea ecx, [ebp - 0x60] 
005c7903  call dword ptr [0x5ea4e8] __vbaStrMove
005c7909  push eax 
005c790a  push 0x412f10 
005c790f  call dword ptr [0x5ea318] __vbaStrCat
005c7915  lea ecx, [ebp - 0x6c] 
005c7918  push ecx 
005c7919  lea edx, [ebp - 0x34] 
005c791c  mov dword ptr [ebp - 0x8c], eax 
005c7922  mov dword ptr [ebp - 0x94], 8 
005c792c  mov ebx, dword ptr [ebx] 
005c792e  push edx 
005c792f  call dword ptr [0x5ea450] __vbaI2Var
005c7935  mov ecx, dword ptr [ebp - 0x94] 
005c793b  mov edx, dword ptr [ebp - 0x90] 
005c7941  mov dword ptr [ebp - 0x384], ebx 
005c7947  mov ebx, dword ptr [ebp - 0x10c] 
005c794d  push eax 
005c794e  sub esp, 0x10 
005c7951  mov eax, esp 
005c7953  mov dword ptr [eax], ecx 
005c7955  mov ecx, dword ptr [ebp - 0x8c] 
005c795b  mov dword ptr [eax + 4], edx 
005c795e  mov edx, dword ptr [ebp - 0x88] 
005c7964  mov dword ptr [eax + 8], ecx 
005c7967  mov dword ptr [eax + 0xc], edx 
005c796a  mov eax, dword ptr [ebp - 0x384] 
005c7970  push ebx 
005c7971  call dword ptr [eax + 0x34] 
005c7974  test eax, eax 
005c7976  jge 0x5c7987 
005c7978  push 0x34 
005c797a  push 0x40c8d8 
005c797f  push ebx 
005c7980  push eax 
005c7981  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7987  mov ecx, dword ptr [esi] 
005c7989  push 0x40c928 
005c798e  push 0 
005c7990  push 4 
005c7992  push esi 
005c7993  call dword ptr [ecx + 0x36c] 
005c7999  push eax 
005c799a  lea edx, [ebp - 0x70] 
005c799d  push edx 
005c799e  call edi 
005c79a0  push eax 
005c79a1  lea eax, [ebp - 0xa4] 
005c79a7  push eax 
005c79a8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c79ae  add esp, 0x10 
005c79b1  push eax 
005c79b2  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c79b8  push eax 
005c79b9  lea ecx, [ebp - 0x74] 
005c79bc  push ecx 
005c79bd  call edi 
005c79bf  mov ebx, eax 
005c79c1  mov eax, dword ptr [ebp - 0x6c] 
005c79c4  mov dword ptr [ebp - 0xcc], eax 
005c79ca  lea eax, [ebp - 0x78] 
005c79cd  push eax 
005c79ce  lea ecx, [ebp - 0xd4] 
005c79d4  push ecx 
005c79d5  lea eax, [ebp - 0xc4] 
005c79db  push eax 
005c79dc  lea ecx, [ebp - 0xb4] 
005c79e2  push ecx 
005c79e3  mov dword ptr [ebp - 0x6c], 0 
005c79ea  mov dword ptr [ebp - 0xd4], 9 
005c79f4  mov dword ptr [ebp - 0xbc], 0x80020004 
005c79fe  mov dword ptr [ebp - 0xc4], 0xa 
005c7a08  mov dword ptr [ebp - 0xac], 0x1c 
005c7a12  mov dword ptr [ebp - 0xb4], 2 
005c7a1c  mov edx, dword ptr [ebx] 
005c7a1e  push ebx 
005c7a1f  call dword ptr [edx + 0x2c] 
005c7a22  test eax, eax 
005c7a24  jge 0x5c7a35 
005c7a26  push 0x2c 
005c7a28  push 0x40c928 
005c7a2d  push ebx 
005c7a2e  push eax 
005c7a2f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7a35  mov eax, dword ptr [ebp - 0x78] 
005c7a38  push eax 
005c7a39  lea edx, [ebp - 0x58] 
005c7a3c  push edx 
005c7a3d  mov dword ptr [ebp - 0x78], 0 
005c7a44  call dword ptr [0x5ea478] __vbaVarSetObj
005c7a4a  lea eax, [ebp - 0x60] 
005c7a4d  push eax 
005c7a4e  lea ecx, [ebp - 0x5c] 
005c7a51  push ecx 
005c7a52  push 2 
005c7a54  call dword ptr [0x5ea484] __vbaFreeStrList
005c7a5a  add esp, 0xc 
005c7a5d  lea edx, [ebp - 0x74] 
005c7a60  push edx 
005c7a61  lea eax, [ebp - 0x70] 
005c7a64  push eax 
005c7a65  push 2 
005c7a67  call dword ptr [0x5ea300] __vbaFreeObjList
005c7a6d  add esp, 0xc 
005c7a70  lea ecx, [ebp - 0xd4] 
005c7a76  push ecx 
005c7a77  lea edx, [ebp - 0xc4] 
005c7a7d  push edx 
005c7a7e  lea eax, [ebp - 0xb4] 
005c7a84  push eax 
005c7a85  lea ecx, [ebp - 0xa4] 
005c7a8b  push ecx 
005c7a8c  lea edx, [ebp - 0x94] 
005c7a92  push edx 
005c7a93  push 5 
005c7a95  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c7a9b  mov eax, dword ptr [esi] 
005c7a9d  add esp, 0x18 
005c7aa0  push esi 
005c7aa1  call dword ptr [eax + 0x334] 
005c7aa7  push eax 
005c7aa8  lea ecx, [ebp - 0x80] 
005c7aab  push ecx 
005c7aac  call edi 
005c7aae  mov edx, dword ptr [esi] 
005c7ab0  push 0x40c928 
005c7ab5  push 0 
005c7ab7  push 4 
005c7ab9  push esi 
005c7aba  mov dword ptr [ebp - 0x11c], eax 
005c7ac0  call dword ptr [edx + 0x36c] 
005c7ac6  push eax 
005c7ac7  lea eax, [ebp - 0x6c] 
005c7aca  push eax 
005c7acb  call edi 
005c7acd  push eax 
005c7ace  lea ecx, [ebp - 0x94] 
005c7ad4  push ecx 
005c7ad5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c7adb  add esp, 0x10 
005c7ade  push eax 
005c7adf  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c7ae5  push eax 
005c7ae6  lea edx, [ebp - 0x70] 
005c7ae9  push edx 
005c7aea  call edi 
005c7aec  lea ecx, [ebp - 0x74] 
005c7aef  push ecx 
005c7af0  lea edx, [ebp - 0xa4] 
005c7af6  mov ebx, eax 
005c7af8  push edx 
005c7af9  mov dword ptr [ebp - 0x9c], 0x1b 
005c7b03  mov dword ptr [ebp - 0xa4], 2 
005c7b0d  mov eax, dword ptr [ebx] 
005c7b0f  push ebx 
005c7b10  call dword ptr [eax + 0x24] 
005c7b13  test eax, eax 
005c7b15  jge 0x5c7b26 
005c7b17  push 0x24 
005c7b19  push 0x40c928 
005c7b1e  push ebx 
005c7b1f  push eax 
005c7b20  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7b26  mov eax, dword ptr [ebp - 0x74] 
005c7b29  mov ecx, dword ptr [eax] 
005c7b2b  lea edx, [ebp - 0x78] 
005c7b2e  push edx 
005c7b2f  push eax 
005c7b30  mov ebx, eax 
005c7b32  call dword ptr [ecx + 0x34] 
005c7b35  test eax, eax 
005c7b37  jge 0x5c7b48 
005c7b39  push 0x34 
005c7b3b  push 0x40c970 
005c7b40  push ebx 
005c7b41  push eax 
005c7b42  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7b48  mov eax, dword ptr [ebp - 0x78] 
005c7b4b  mov ecx, dword ptr [ebp - 0x11c] 
005c7b51  push eax 
005c7b52  lea edx, [ebp - 0x7c] 
005c7b55  mov dword ptr [ebp - 0x78], 0 
005c7b5c  mov ebx, dword ptr [ecx] 
005c7b5e  push edx 
005c7b5f  call edi 
005c7b61  push eax 
005c7b62  mov dword ptr [ebp - 0x388], ebx 
005c7b68  mov ebx, dword ptr [ebp - 0x11c] 
005c7b6e  mov eax, dword ptr [ebp - 0x388] 
005c7b74  push ebx 
005c7b75  call dword ptr [eax + 0x5c] 
005c7b78  test eax, eax 
005c7b7a  jge 0x5c7b8b 
005c7b7c  push 0x5c 
005c7b7e  push 0x40c980 
005c7b83  push ebx 
005c7b84  push eax 
005c7b85  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7b8b  lea ecx, [ebp - 0x80] 
005c7b8e  push ecx 
005c7b8f  lea edx, [ebp - 0x7c] 
005c7b92  push edx 
005c7b93  lea eax, [ebp - 0x74] 
005c7b96  push eax 
005c7b97  lea ecx, [ebp - 0x70] 
005c7b9a  push ecx 
005c7b9b  lea edx, [ebp - 0x6c] 
005c7b9e  push edx 
005c7b9f  push 5 
005c7ba1  call dword ptr [0x5ea300] __vbaFreeObjList
005c7ba7  add esp, 0x18 
005c7baa  lea eax, [ebp - 0xa4] 
005c7bb0  push eax 
005c7bb1  lea ecx, [ebp - 0x94] 
005c7bb7  push ecx 
005c7bb8  push 2 
005c7bba  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c7bc0  mov eax, dword ptr [0x5e136c] 
005c7bc5  add esp, 0xc 
005c7bc8  test eax, eax 
005c7bca  jne 0x5c7bdc 
005c7bcc  push 0x5e136c 
005c7bd1  push 0x40c8e8 
005c7bd6  call dword ptr [0x5ea460] __vbaNew2
005c7bdc  mov ebx, dword ptr [0x5e136c] 
005c7be2  xor edx, edx 
005c7be4  mov dx, word ptr [0x5e0088] 
005c7beb  push 0x40c93c 
005c7bf0  mov dword ptr [ebp - 0x10c], ebx 
005c7bf6  push edx 
005c7bf7  call dword ptr [0x5ea2b8] __vbaStrI2
005c7bfd  mov edx, eax 
005c7bff  lea ecx, [ebp - 0x5c] 
005c7c02  call dword ptr [0x5ea4e8] __vbaStrMove
005c7c08  push eax 
005c7c09  call dword ptr [0x5ea318] __vbaStrCat
005c7c0f  mov edx, eax 
005c7c11  lea ecx, [ebp - 0x60] 
005c7c14  call dword ptr [0x5ea4e8] __vbaStrMove
005c7c1a  push eax 
005c7c1b  push 0x412f28 
005c7c20  call dword ptr [0x5ea318] __vbaStrCat
005c7c26  mov dword ptr [ebp - 0x8c], eax 
005c7c2c  lea eax, [ebp - 0x6c] 
005c7c2f  push eax 
005c7c30  lea ecx, [ebp - 0x34] 
005c7c33  mov dword ptr [ebp - 0x94], 8 
005c7c3d  mov ebx, dword ptr [ebx] 
005c7c3f  push ecx 
005c7c40  call dword ptr [0x5ea450] __vbaI2Var
005c7c46  mov ecx, dword ptr [ebp - 0x90] 
005c7c4c  mov dword ptr [ebp - 0x38c], ebx 
005c7c52  mov ebx, dword ptr [ebp - 0x10c] 
005c7c58  push eax 
005c7c59  mov eax, dword ptr [ebp - 0x94] 
005c7c5f  sub esp, 0x10 
005c7c62  mov edx, esp 
005c7c64  mov dword ptr [edx], eax 
005c7c66  mov eax, dword ptr [ebp - 0x8c] 
005c7c6c  mov dword ptr [edx + 4], ecx 
005c7c6f  mov ecx, dword ptr [ebp - 0x88] 
005c7c75  mov dword ptr [edx + 8], eax 
005c7c78  mov dword ptr [edx + 0xc], ecx 
005c7c7b  mov edx, dword ptr [ebp - 0x38c] 
005c7c81  push ebx 
005c7c82  call dword ptr [edx + 0x34] 
005c7c85  test eax, eax 
005c7c87  jge 0x5c7c98 
005c7c89  push 0x34 
005c7c8b  push 0x40c8d8 
005c7c90  push ebx 
005c7c91  push eax 
005c7c92  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7c98  mov eax, dword ptr [esi] 
005c7c9a  push 0x40c928 
005c7c9f  push 0 
005c7ca1  push 4 
005c7ca3  push esi 
005c7ca4  call dword ptr [eax + 0x36c] 
005c7caa  push eax 
005c7cab  lea ecx, [ebp - 0x70] 
005c7cae  push ecx 
005c7caf  call edi 
005c7cb1  push eax 
005c7cb2  lea edx, [ebp - 0xa4] 
005c7cb8  push edx 
005c7cb9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c7cbf  add esp, 0x10 
005c7cc2  push eax 
005c7cc3  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c7cc9  push eax 
005c7cca  lea eax, [ebp - 0x74] 
005c7ccd  push eax 
005c7cce  call edi 
005c7cd0  mov ebx, eax 
005c7cd2  mov eax, dword ptr [ebp - 0x6c] 
005c7cd5  mov dword ptr [ebp - 0xcc], eax 
005c7cdb  lea edx, [ebp - 0x78] 
005c7cde  push edx 
005c7cdf  lea eax, [ebp - 0xd4] 
005c7ce5  push eax 
005c7ce6  lea edx, [ebp - 0xc4] 
005c7cec  push edx 
005c7ced  lea eax, [ebp - 0xb4] 
005c7cf3  push eax 
005c7cf4  mov dword ptr [ebp - 0x6c], 0 
005c7cfb  mov dword ptr [ebp - 0xd4], 9 
005c7d05  mov dword ptr [ebp - 0xbc], 0x80020004 
005c7d0f  mov dword ptr [ebp - 0xc4], 0xa 
005c7d19  mov dword ptr [ebp - 0xac], 0x1d 
005c7d23  mov dword ptr [ebp - 0xb4], 2 
005c7d2d  mov ecx, dword ptr [ebx] 
005c7d2f  push ebx 
005c7d30  call dword ptr [ecx + 0x2c] 
005c7d33  test eax, eax 
005c7d35  jge 0x5c7d46 
005c7d37  push 0x2c 
005c7d39  push 0x40c928 
005c7d3e  push ebx 
005c7d3f  push eax 
005c7d40  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7d46  mov eax, dword ptr [ebp - 0x78] 
005c7d49  push eax 
005c7d4a  lea ecx, [ebp - 0x58] 
005c7d4d  push ecx 
005c7d4e  mov dword ptr [ebp - 0x78], 0 
005c7d55  call dword ptr [0x5ea478] __vbaVarSetObj
005c7d5b  lea edx, [ebp - 0x60] 
005c7d5e  push edx 
005c7d5f  lea eax, [ebp - 0x5c] 
005c7d62  push eax 
005c7d63  push 2 
005c7d65  call dword ptr [0x5ea484] __vbaFreeStrList
005c7d6b  add esp, 0xc 
005c7d6e  lea ecx, [ebp - 0x74] 
005c7d71  push ecx 
005c7d72  lea edx, [ebp - 0x70] 
005c7d75  push edx 
005c7d76  push 2 
005c7d78  call dword ptr [0x5ea300] __vbaFreeObjList
005c7d7e  add esp, 0xc 
005c7d81  lea eax, [ebp - 0xd4] 
005c7d87  push eax 
005c7d88  lea ecx, [ebp - 0xc4] 
005c7d8e  push ecx 
005c7d8f  lea edx, [ebp - 0xb4] 
005c7d95  push edx 
005c7d96  lea eax, [ebp - 0xa4] 
005c7d9c  push eax 
005c7d9d  lea ecx, [ebp - 0x94] 
005c7da3  push ecx 
005c7da4  push 5 
005c7da6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c7dac  mov eax, dword ptr [0x5e136c] 
005c7db1  add esp, 0x18 
005c7db4  test eax, eax 
005c7db6  jne 0x5c7dc8 
005c7db8  push 0x5e136c 
005c7dbd  push 0x40c8e8 
005c7dc2  call dword ptr [0x5ea460] __vbaNew2
005c7dc8  mov ebx, dword ptr [0x5e136c] 
005c7dce  xor edx, edx 
005c7dd0  mov dx, word ptr [0x5e0088] 
005c7dd7  push 0x40c93c 
005c7ddc  mov dword ptr [ebp - 0x10c], ebx 
005c7de2  push edx 
005c7de3  call dword ptr [0x5ea2b8] __vbaStrI2
005c7de9  mov edx, eax 
005c7deb  lea ecx, [ebp - 0x5c] 
005c7dee  call dword ptr [0x5ea4e8] __vbaStrMove
005c7df4  push eax 
005c7df5  call dword ptr [0x5ea318] __vbaStrCat
005c7dfb  mov edx, eax 
005c7dfd  lea ecx, [ebp - 0x60] 
005c7e00  call dword ptr [0x5ea4e8] __vbaStrMove
005c7e06  push eax 
005c7e07  push 0x412f44 
005c7e0c  call dword ptr [0x5ea318] __vbaStrCat
005c7e12  mov dword ptr [ebp - 0x8c], eax 
005c7e18  lea eax, [ebp - 0x6c] 
005c7e1b  push eax 
005c7e1c  lea ecx, [ebp - 0x34] 
005c7e1f  mov dword ptr [ebp - 0x94], 8 
005c7e29  mov ebx, dword ptr [ebx] 
005c7e2b  push ecx 
005c7e2c  call dword ptr [0x5ea450] __vbaI2Var
005c7e32  mov ecx, dword ptr [ebp - 0x90] 
005c7e38  mov dword ptr [ebp - 0x390], ebx 
005c7e3e  mov ebx, dword ptr [ebp - 0x10c] 
005c7e44  push eax 
005c7e45  mov eax, dword ptr [ebp - 0x94] 
005c7e4b  sub esp, 0x10 
005c7e4e  mov edx, esp 
005c7e50  mov dword ptr [edx], eax 
005c7e52  mov eax, dword ptr [ebp - 0x8c] 
005c7e58  mov dword ptr [edx + 4], ecx 
005c7e5b  mov ecx, dword ptr [ebp - 0x88] 
005c7e61  mov dword ptr [edx + 8], eax 
005c7e64  mov dword ptr [edx + 0xc], ecx 
005c7e67  mov edx, dword ptr [ebp - 0x390] 
005c7e6d  push ebx 
005c7e6e  call dword ptr [edx + 0x34] 
005c7e71  test eax, eax 
005c7e73  jge 0x5c7e84 
005c7e75  push 0x34 
005c7e77  push 0x40c8d8 
005c7e7c  push ebx 
005c7e7d  push eax 
005c7e7e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7e84  mov eax, dword ptr [esi] 
005c7e86  push 0x40c928 
005c7e8b  push 0 
005c7e8d  push 4 
005c7e8f  push esi 
005c7e90  call dword ptr [eax + 0x36c] 
005c7e96  push eax 
005c7e97  lea ecx, [ebp - 0x70] 
005c7e9a  push ecx 
005c7e9b  call edi 
005c7e9d  push eax 
005c7e9e  lea edx, [ebp - 0xa4] 
005c7ea4  push edx 
005c7ea5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c7eab  add esp, 0x10 
005c7eae  push eax 
005c7eaf  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c7eb5  push eax 
005c7eb6  lea eax, [ebp - 0x74] 
005c7eb9  push eax 
005c7eba  call edi 
005c7ebc  mov ebx, eax 
005c7ebe  mov eax, dword ptr [ebp - 0x6c] 
005c7ec1  mov dword ptr [ebp - 0xcc], eax 
005c7ec7  lea edx, [ebp - 0x78] 
005c7eca  push edx 
005c7ecb  lea eax, [ebp - 0xd4] 
005c7ed1  push eax 
005c7ed2  lea edx, [ebp - 0xc4] 
005c7ed8  push edx 
005c7ed9  lea eax, [ebp - 0xb4] 
005c7edf  push eax 
005c7ee0  mov dword ptr [ebp - 0x6c], 0 
005c7ee7  mov dword ptr [ebp - 0xd4], 9 
005c7ef1  mov dword ptr [ebp - 0xbc], 0x80020004 
005c7efb  mov dword ptr [ebp - 0xc4], 0xa 
005c7f05  mov dword ptr [ebp - 0xac], 0x1e 
005c7f0f  mov dword ptr [ebp - 0xb4], 2 
005c7f19  mov ecx, dword ptr [ebx] 
005c7f1b  push ebx 
005c7f1c  call dword ptr [ecx + 0x2c] 
005c7f1f  test eax, eax 
005c7f21  jge 0x5c7f32 
005c7f23  push 0x2c 
005c7f25  push 0x40c928 
005c7f2a  push ebx 
005c7f2b  push eax 
005c7f2c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c7f32  mov eax, dword ptr [ebp - 0x78] 
005c7f35  push eax 
005c7f36  lea ecx, [ebp - 0x58] 
005c7f39  push ecx 
005c7f3a  mov dword ptr [ebp - 0x78], 0 
005c7f41  call dword ptr [0x5ea478] __vbaVarSetObj
005c7f47  lea edx, [ebp - 0x60] 
005c7f4a  push edx 
005c7f4b  lea eax, [ebp - 0x5c] 
005c7f4e  push eax 
005c7f4f  push 2 
005c7f51  call dword ptr [0x5ea484] __vbaFreeStrList
005c7f57  add esp, 0xc 
005c7f5a  lea ecx, [ebp - 0x74] 
005c7f5d  push ecx 
005c7f5e  lea edx, [ebp - 0x70] 
005c7f61  push edx 
005c7f62  push 2 
005c7f64  call dword ptr [0x5ea300] __vbaFreeObjList
005c7f6a  add esp, 0xc 
005c7f6d  lea eax, [ebp - 0xd4] 
005c7f73  push eax 
005c7f74  lea ecx, [ebp - 0xc4] 
005c7f7a  push ecx 
005c7f7b  lea edx, [ebp - 0xb4] 
005c7f81  push edx 
005c7f82  lea eax, [ebp - 0xa4] 
005c7f88  push eax 
005c7f89  lea ecx, [ebp - 0x94] 
005c7f8f  push ecx 
005c7f90  push 5 
005c7f92  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c7f98  mov eax, dword ptr [0x5e136c] 
005c7f9d  add esp, 0x18 
005c7fa0  test eax, eax 
005c7fa2  jne 0x5c7fb4 
005c7fa4  push 0x5e136c 
005c7fa9  push 0x40c8e8 
005c7fae  call dword ptr [0x5ea460] __vbaNew2
005c7fb4  mov ebx, dword ptr [0x5e136c] 
005c7fba  xor edx, edx 
005c7fbc  mov dx, word ptr [0x5e0088] 
005c7fc3  push 0x40c93c 
005c7fc8  mov dword ptr [ebp - 0x10c], ebx 
005c7fce  push edx 
005c7fcf  call dword ptr [0x5ea2b8] __vbaStrI2
005c7fd5  mov edx, eax 
005c7fd7  lea ecx, [ebp - 0x5c] 
005c7fda  call dword ptr [0x5ea4e8] __vbaStrMove
005c7fe0  push eax 
005c7fe1  call dword ptr [0x5ea318] __vbaStrCat
005c7fe7  mov edx, eax 
005c7fe9  lea ecx, [ebp - 0x60] 
005c7fec  call dword ptr [0x5ea4e8] __vbaStrMove
005c7ff2  push eax 
005c7ff3  push 0x412f60 
005c7ff8  call dword ptr [0x5ea318] __vbaStrCat
005c7ffe  mov dword ptr [ebp - 0x8c], eax 
005c8004  lea eax, [ebp - 0x6c] 
005c8007  push eax 
005c8008  lea ecx, [ebp - 0x34] 
005c800b  mov dword ptr [ebp - 0x94], 8 
005c8015  mov ebx, dword ptr [ebx] 
005c8017  push ecx 
005c8018  call dword ptr [0x5ea450] __vbaI2Var
005c801e  mov ecx, dword ptr [ebp - 0x90] 
005c8024  mov dword ptr [ebp - 0x394], ebx 
005c802a  mov ebx, dword ptr [ebp - 0x10c] 
005c8030  push eax 
005c8031  mov eax, dword ptr [ebp - 0x94] 
005c8037  sub esp, 0x10 
005c803a  mov edx, esp 
005c803c  mov dword ptr [edx], eax 
005c803e  mov eax, dword ptr [ebp - 0x8c] 
005c8044  mov dword ptr [edx + 4], ecx 
005c8047  mov ecx, dword ptr [ebp - 0x88] 
005c804d  mov dword ptr [edx + 8], eax 
005c8050  mov dword ptr [edx + 0xc], ecx 
005c8053  mov edx, dword ptr [ebp - 0x394] 
005c8059  push ebx 
005c805a  call dword ptr [edx + 0x34] 
005c805d  test eax, eax 
005c805f  jge 0x5c8070 
005c8061  push 0x34 
005c8063  push 0x40c8d8 
005c8068  push ebx 
005c8069  push eax 
005c806a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8070  mov eax, dword ptr [esi] 
005c8072  push 0x40c928 
005c8077  push 0 
005c8079  push 4 
005c807b  push esi 
005c807c  call dword ptr [eax + 0x36c] 
005c8082  push eax 
005c8083  lea ecx, [ebp - 0x70] 
005c8086  push ecx 
005c8087  call edi 
005c8089  push eax 
005c808a  lea edx, [ebp - 0xa4] 
005c8090  push edx 
005c8091  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c8097  add esp, 0x10 
005c809a  push eax 
005c809b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c80a1  push eax 
005c80a2  lea eax, [ebp - 0x74] 
005c80a5  push eax 
005c80a6  call edi 
005c80a8  mov ebx, eax 
005c80aa  mov eax, dword ptr [ebp - 0x6c] 
005c80ad  mov dword ptr [ebp - 0xcc], eax 
005c80b3  lea edx, [ebp - 0x78] 
005c80b6  push edx 
005c80b7  lea eax, [ebp - 0xd4] 
005c80bd  push eax 
005c80be  lea edx, [ebp - 0xc4] 
005c80c4  push edx 
005c80c5  lea eax, [ebp - 0xb4] 
005c80cb  push eax 
005c80cc  mov dword ptr [ebp - 0x6c], 0 
005c80d3  mov dword ptr [ebp - 0xd4], 9 
005c80dd  mov dword ptr [ebp - 0xbc], 0x80020004 
005c80e7  mov dword ptr [ebp - 0xc4], 0xa 
005c80f1  mov dword ptr [ebp - 0xac], 0x1f 
005c80fb  mov dword ptr [ebp - 0xb4], 2 
005c8105  mov ecx, dword ptr [ebx] 
005c8107  push ebx 
005c8108  call dword ptr [ecx + 0x2c] 
005c810b  test eax, eax 
005c810d  jge 0x5c811e 
005c810f  push 0x2c 
005c8111  push 0x40c928 
005c8116  push ebx 
005c8117  push eax 
005c8118  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c811e  mov eax, dword ptr [ebp - 0x78] 
005c8121  push eax 
005c8122  lea ecx, [ebp - 0x58] 
005c8125  push ecx 
005c8126  mov dword ptr [ebp - 0x78], 0 
005c812d  call dword ptr [0x5ea478] __vbaVarSetObj
005c8133  lea edx, [ebp - 0x60] 
005c8136  push edx 
005c8137  lea eax, [ebp - 0x5c] 
005c813a  push eax 
005c813b  push 2 
005c813d  call dword ptr [0x5ea484] __vbaFreeStrList
005c8143  add esp, 0xc 
005c8146  lea ecx, [ebp - 0x74] 
005c8149  push ecx 
005c814a  lea edx, [ebp - 0x70] 
005c814d  push edx 
005c814e  push 2 
005c8150  call dword ptr [0x5ea300] __vbaFreeObjList
005c8156  add esp, 0xc 
005c8159  lea eax, [ebp - 0xd4] 
005c815f  push eax 
005c8160  lea ecx, [ebp - 0xc4] 
005c8166  push ecx 
005c8167  lea edx, [ebp - 0xb4] 
005c816d  push edx 
005c816e  lea eax, [ebp - 0xa4] 
005c8174  push eax 
005c8175  lea ecx, [ebp - 0x94] 
005c817b  push ecx 
005c817c  push 5 
005c817e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c8184  mov eax, dword ptr [0x5e136c] 
005c8189  add esp, 0x18 
005c818c  test eax, eax 
005c818e  jne 0x5c81a0 
005c8190  push 0x5e136c 
005c8195  push 0x40c8e8 
005c819a  call dword ptr [0x5ea460] __vbaNew2
005c81a0  mov ebx, dword ptr [0x5e136c] 
005c81a6  xor edx, edx 
005c81a8  mov dx, word ptr [0x5e0088] 
005c81af  push 0x40c93c 
005c81b4  mov dword ptr [ebp - 0x10c], ebx 
005c81ba  push edx 
005c81bb  call dword ptr [0x5ea2b8] __vbaStrI2
005c81c1  mov edx, eax 
005c81c3  lea ecx, [ebp - 0x5c] 
005c81c6  call dword ptr [0x5ea4e8] __vbaStrMove
005c81cc  push eax 
005c81cd  call dword ptr [0x5ea318] __vbaStrCat
005c81d3  mov edx, eax 
005c81d5  lea ecx, [ebp - 0x60] 
005c81d8  call dword ptr [0x5ea4e8] __vbaStrMove
005c81de  push eax 
005c81df  push 0x412f80 
005c81e4  call dword ptr [0x5ea318] __vbaStrCat
005c81ea  mov dword ptr [ebp - 0x8c], eax 
005c81f0  lea eax, [ebp - 0x6c] 
005c81f3  push eax 
005c81f4  lea ecx, [ebp - 0x34] 
005c81f7  mov dword ptr [ebp - 0x94], 8 
005c8201  mov ebx, dword ptr [ebx] 
005c8203  push ecx 
005c8204  call dword ptr [0x5ea450] __vbaI2Var
005c820a  mov ecx, dword ptr [ebp - 0x90] 
005c8210  mov dword ptr [ebp - 0x398], ebx 
005c8216  mov ebx, dword ptr [ebp - 0x10c] 
005c821c  push eax 
005c821d  mov eax, dword ptr [ebp - 0x94] 
005c8223  sub esp, 0x10 
005c8226  mov edx, esp 
005c8228  mov dword ptr [edx], eax 
005c822a  mov eax, dword ptr [ebp - 0x8c] 
005c8230  mov dword ptr [edx + 4], ecx 
005c8233  mov ecx, dword ptr [ebp - 0x88] 
005c8239  mov dword ptr [edx + 8], eax 
005c823c  mov dword ptr [edx + 0xc], ecx 
005c823f  mov edx, dword ptr [ebp - 0x398] 
005c8245  push ebx 
005c8246  call dword ptr [edx + 0x34] 
005c8249  test eax, eax 
005c824b  jge 0x5c825c 
005c824d  push 0x34 
005c824f  push 0x40c8d8 
005c8254  push ebx 
005c8255  push eax 
005c8256  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c825c  mov eax, dword ptr [esi] 
005c825e  push 0x40c928 
005c8263  push 0 
005c8265  push 4 
005c8267  push esi 
005c8268  call dword ptr [eax + 0x36c] 
005c826e  push eax 
005c826f  lea ecx, [ebp - 0x70] 
005c8272  push ecx 
005c8273  call edi 
005c8275  push eax 
005c8276  lea edx, [ebp - 0xa4] 
005c827c  push edx 
005c827d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c8283  add esp, 0x10 
005c8286  push eax 
005c8287  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c828d  push eax 
005c828e  lea eax, [ebp - 0x74] 
005c8291  push eax 
005c8292  call edi 
005c8294  mov ebx, eax 
005c8296  mov eax, dword ptr [ebp - 0x6c] 
005c8299  mov dword ptr [ebp - 0xcc], eax 
005c829f  lea edx, [ebp - 0x78] 
005c82a2  push edx 
005c82a3  lea eax, [ebp - 0xd4] 
005c82a9  push eax 
005c82aa  lea edx, [ebp - 0xc4] 
005c82b0  push edx 
005c82b1  lea eax, [ebp - 0xb4] 
005c82b7  push eax 
005c82b8  mov dword ptr [ebp - 0x6c], 0 
005c82bf  mov dword ptr [ebp - 0xd4], 9 
005c82c9  mov dword ptr [ebp - 0xbc], 0x80020004 
005c82d3  mov dword ptr [ebp - 0xc4], 0xa 
005c82dd  mov dword ptr [ebp - 0xac], 0x20 
005c82e7  mov dword ptr [ebp - 0xb4], 2 
005c82f1  mov ecx, dword ptr [ebx] 
005c82f3  push ebx 
005c82f4  call dword ptr [ecx + 0x2c] 
005c82f7  test eax, eax 
005c82f9  jge 0x5c830a 
005c82fb  push 0x2c 
005c82fd  push 0x40c928 
005c8302  push ebx 
005c8303  push eax 
005c8304  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c830a  mov eax, dword ptr [ebp - 0x78] 
005c830d  push eax 
005c830e  lea ecx, [ebp - 0x58] 
005c8311  push ecx 
005c8312  mov dword ptr [ebp - 0x78], 0 
005c8319  call dword ptr [0x5ea478] __vbaVarSetObj
005c831f  lea edx, [ebp - 0x60] 
005c8322  push edx 
005c8323  lea eax, [ebp - 0x5c] 
005c8326  push eax 
005c8327  push 2 
005c8329  call dword ptr [0x5ea484] __vbaFreeStrList
005c832f  add esp, 0xc 
005c8332  lea ecx, [ebp - 0x74] 
005c8335  push ecx 
005c8336  lea edx, [ebp - 0x70] 
005c8339  push edx 
005c833a  push 2 
005c833c  call dword ptr [0x5ea300] __vbaFreeObjList
005c8342  add esp, 0xc 
005c8345  lea eax, [ebp - 0xd4] 
005c834b  push eax 
005c834c  lea ecx, [ebp - 0xc4] 
005c8352  push ecx 
005c8353  lea edx, [ebp - 0xb4] 
005c8359  push edx 
005c835a  lea eax, [ebp - 0xa4] 
005c8360  push eax 
005c8361  lea ecx, [ebp - 0x94] 
005c8367  push ecx 
005c8368  push 5 
005c836a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c8370  mov edx, dword ptr [esi] 
005c8372  add esp, 0x18 
005c8375  push esi 
005c8376  call dword ptr [edx + 0x344] 
005c837c  push eax 
005c837d  lea eax, [ebp - 0x7c] 
005c8380  push eax 
005c8381  call edi 
005c8383  lea edx, [ebp - 0x80] 
005c8386  push edx 
005c8387  mov ebx, eax 
005c8389  mov ecx, dword ptr [ebx] 
005c838b  push 0 
005c838d  push ebx 
005c838e  call dword ptr [ecx + 0x40] 
005c8391  test eax, eax 
005c8393  jge 0x5c83a4 
005c8395  push 0x40 
005c8397  push 0x40dadc 
005c839c  push ebx 
005c839d  push eax 
005c839e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c83a4  mov eax, dword ptr [ebp - 0x80] 
005c83a7  mov ecx, dword ptr [esi] 
005c83a9  push 0x40c928 
005c83ae  push 0 
005c83b0  push 4 
005c83b2  push esi 
005c83b3  mov dword ptr [ebp - 0x124], eax 
005c83b9  call dword ptr [ecx + 0x36c] 
005c83bf  push eax 
005c83c0  lea edx, [ebp - 0x6c] 
005c83c3  push edx 
005c83c4  call edi 
005c83c6  push eax 
005c83c7  lea eax, [ebp - 0x94] 
005c83cd  push eax 
005c83ce  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c83d4  add esp, 0x10 
005c83d7  push eax 
005c83d8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c83de  push eax 
005c83df  lea ecx, [ebp - 0x70] 
005c83e2  push ecx 
005c83e3  call edi 
005c83e5  mov ebx, eax 
005c83e7  lea eax, [ebp - 0x74] 
005c83ea  push eax 
005c83eb  lea ecx, [ebp - 0xa4] 
005c83f1  push ecx 
005c83f2  mov dword ptr [ebp - 0x9c], 0x1f 
005c83fc  mov dword ptr [ebp - 0xa4], 2 
005c8406  mov edx, dword ptr [ebx] 
005c8408  push ebx 
005c8409  call dword ptr [edx + 0x24] 
005c840c  test eax, eax 
005c840e  jge 0x5c841f 
005c8410  push 0x24 
005c8412  push 0x40c928 
005c8417  push ebx 
005c8418  push eax 
005c8419  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c841f  mov eax, dword ptr [ebp - 0x74] 
005c8422  mov edx, dword ptr [eax] 
005c8424  lea ecx, [ebp - 0x78] 
005c8427  push ecx 
005c8428  push eax 
005c8429  mov ebx, eax 
005c842b  call dword ptr [edx + 0x34] 
005c842e  test eax, eax 
005c8430  jge 0x5c8441 
005c8432  push 0x34 
005c8434  push 0x40c970 
005c8439  push ebx 
005c843a  push eax 
005c843b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8441  mov eax, dword ptr [ebp - 0x78] 
005c8444  mov edx, dword ptr [ebp - 0x124] 
005c844a  push eax 
005c844b  lea eax, [ebp - 0x84] 
005c8451  mov dword ptr [ebp - 0x78], 0 
005c8458  mov ebx, dword ptr [edx] 
005c845a  push eax 
005c845b  call edi 
005c845d  mov dword ptr [ebp - 0x39c], ebx 
005c8463  mov ebx, dword ptr [ebp - 0x124] 
005c8469  mov ecx, dword ptr [ebp - 0x39c] 
005c846f  push eax 
005c8470  push ebx 
005c8471  call dword ptr [ecx + 0x5c] 
005c8474  test eax, eax 
005c8476  jge 0x5c8487 
005c8478  push 0x5c 
005c847a  push 0x40c980 
005c847f  push ebx 
005c8480  push eax 
005c8481  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8487  lea edx, [ebp - 0x80] 
005c848a  push edx 
005c848b  lea eax, [ebp - 0x84] 
005c8491  push eax 
005c8492  lea ecx, [ebp - 0x7c] 
005c8495  push ecx 
005c8496  lea edx, [ebp - 0x74] 
005c8499  push edx 
005c849a  lea eax, [ebp - 0x70] 
005c849d  push eax 
005c849e  lea ecx, [ebp - 0x6c] 
005c84a1  push ecx 
005c84a2  push 6 
005c84a4  call dword ptr [0x5ea300] __vbaFreeObjList
005c84aa  add esp, 0x1c 
005c84ad  lea edx, [ebp - 0xa4] 
005c84b3  push edx 
005c84b4  lea eax, [ebp - 0x94] 
005c84ba  push eax 
005c84bb  push 2 
005c84bd  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c84c3  mov ecx, dword ptr [esi] 
005c84c5  add esp, 0xc 
005c84c8  push esi 
005c84c9  call dword ptr [ecx + 0x344] 
005c84cf  push eax 
005c84d0  lea edx, [ebp - 0x7c] 
005c84d3  push edx 
005c84d4  call edi 
005c84d6  lea ecx, [ebp - 0x80] 
005c84d9  push ecx 
005c84da  mov ebx, eax 
005c84dc  mov eax, dword ptr [ebx] 
005c84de  push 1 
005c84e0  push ebx 
005c84e1  call dword ptr [eax + 0x40] 
005c84e4  test eax, eax 
005c84e6  jge 0x5c84f7 
005c84e8  push 0x40 
005c84ea  push 0x40dadc 
005c84ef  push ebx 
005c84f0  push eax 
005c84f1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c84f7  mov edx, dword ptr [ebp - 0x80] 
005c84fa  mov eax, dword ptr [esi] 
005c84fc  push 0x40c928 
005c8501  push 0 
005c8503  push 4 
005c8505  push esi 
005c8506  mov dword ptr [ebp - 0x124], edx 
005c850c  call dword ptr [eax + 0x36c] 
005c8512  push eax 
005c8513  lea ecx, [ebp - 0x6c] 
005c8516  push ecx 
005c8517  call edi 
005c8519  push eax 
005c851a  lea edx, [ebp - 0x94] 
005c8520  push edx 
005c8521  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c8527  add esp, 0x10 
005c852a  push eax 
005c852b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c8531  push eax 
005c8532  lea eax, [ebp - 0x70] 
005c8535  push eax 
005c8536  call edi 
005c8538  mov ebx, eax 
005c853a  lea edx, [ebp - 0x74] 
005c853d  push edx 
005c853e  lea eax, [ebp - 0xa4] 
005c8544  push eax 
005c8545  mov dword ptr [ebp - 0x9c], 0x1d 
005c854f  mov dword ptr [ebp - 0xa4], 2 
005c8559  mov ecx, dword ptr [ebx] 
005c855b  push ebx 
005c855c  call dword ptr [ecx + 0x24] 
005c855f  test eax, eax 
005c8561  jge 0x5c8572 
005c8563  push 0x24 
005c8565  push 0x40c928 
005c856a  push ebx 
005c856b  push eax 
005c856c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8572  mov eax, dword ptr [ebp - 0x74] 
005c8575  mov ecx, dword ptr [eax] 
005c8577  lea edx, [ebp - 0x78] 
005c857a  push edx 
005c857b  push eax 
005c857c  mov ebx, eax 
005c857e  call dword ptr [ecx + 0x34] 
005c8581  test eax, eax 
005c8583  jge 0x5c8594 
005c8585  push 0x34 
005c8587  push 0x40c970 
005c858c  push ebx 
005c858d  push eax 
005c858e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8594  mov eax, dword ptr [ebp - 0x78] 
005c8597  mov ecx, dword ptr [ebp - 0x124] 
005c859d  push eax 
005c859e  lea edx, [ebp - 0x84] 
005c85a4  mov dword ptr [ebp - 0x78], 0 
005c85ab  mov ebx, dword ptr [ecx] 
005c85ad  push edx 
005c85ae  call edi 
005c85b0  push eax 
005c85b1  mov dword ptr [ebp - 0x3a0], ebx 
005c85b7  mov ebx, dword ptr [ebp - 0x124] 
005c85bd  mov eax, dword ptr [ebp - 0x3a0] 
005c85c3  push ebx 
005c85c4  call dword ptr [eax + 0x5c] 
005c85c7  test eax, eax 
005c85c9  jge 0x5c85da 
005c85cb  push 0x5c 
005c85cd  push 0x40c980 
005c85d2  push ebx 
005c85d3  push eax 
005c85d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c85da  lea ecx, [ebp - 0x80] 
005c85dd  push ecx 
005c85de  lea edx, [ebp - 0x84] 
005c85e4  push edx 
005c85e5  lea eax, [ebp - 0x7c] 
005c85e8  push eax 
005c85e9  lea ecx, [ebp - 0x74] 
005c85ec  push ecx 
005c85ed  lea edx, [ebp - 0x70] 
005c85f0  push edx 
005c85f1  lea eax, [ebp - 0x6c] 
005c85f4  push eax 
005c85f5  push 6 
005c85f7  call dword ptr [0x5ea300] __vbaFreeObjList
005c85fd  add esp, 0x1c 
005c8600  lea ecx, [ebp - 0xa4] 
005c8606  push ecx 
005c8607  lea edx, [ebp - 0x94] 
005c860d  push edx 
005c860e  push 2 
005c8610  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c8616  mov eax, dword ptr [esi] 
005c8618  add esp, 0xc 
005c861b  push esi 
005c861c  call dword ptr [eax + 0x328] 
005c8622  push eax 
005c8623  lea ecx, [ebp - 0x74] 
005c8626  push ecx 
005c8627  call edi 
005c8629  mov dword ptr [ebp - 0x114], eax 
005c862f  mov eax, dword ptr [0x5e136c] 
005c8634  test eax, eax 
005c8636  jne 0x5c8648 
005c8638  push 0x5e136c 
005c863d  push 0x40c8e8 
005c8642  call dword ptr [0x5ea460] __vbaNew2
005c8648  mov ebx, dword ptr [0x5e136c] 
005c864e  xor edx, edx 
005c8650  mov dx, word ptr [0x5e0088] 
005c8657  push 0x40c93c 
005c865c  mov dword ptr [ebp - 0x10c], ebx 
005c8662  push edx 
005c8663  call dword ptr [0x5ea2b8] __vbaStrI2
005c8669  mov edx, eax 
005c866b  lea ecx, [ebp - 0x5c] 
005c866e  call dword ptr [0x5ea4e8] __vbaStrMove
005c8674  push eax 
005c8675  call dword ptr [0x5ea318] __vbaStrCat
005c867b  mov edx, eax 
005c867d  lea ecx, [ebp - 0x60] 
005c8680  call dword ptr [0x5ea4e8] __vbaStrMove
005c8686  push eax 
005c8687  push 0x412f9c 
005c868c  call dword ptr [0x5ea318] __vbaStrCat
005c8692  mov dword ptr [ebp - 0x8c], eax 
005c8698  lea eax, [ebp - 0x6c] 
005c869b  push eax 
005c869c  lea ecx, [ebp - 0x34] 
005c869f  mov dword ptr [ebp - 0x94], 8 
005c86a9  mov ebx, dword ptr [ebx] 
005c86ab  push ecx 
005c86ac  call dword ptr [0x5ea450] __vbaI2Var
005c86b2  mov ecx, dword ptr [ebp - 0x90] 
005c86b8  mov dword ptr [ebp - 0x3a4], ebx 
005c86be  mov ebx, dword ptr [ebp - 0x10c] 
005c86c4  push eax 
005c86c5  mov eax, dword ptr [ebp - 0x94] 
005c86cb  sub esp, 0x10 
005c86ce  mov edx, esp 
005c86d0  mov dword ptr [edx], eax 
005c86d2  mov eax, dword ptr [ebp - 0x8c] 
005c86d8  mov dword ptr [edx + 4], ecx 
005c86db  mov ecx, dword ptr [ebp - 0x88] 
005c86e1  mov dword ptr [edx + 8], eax 
005c86e4  mov dword ptr [edx + 0xc], ecx 
005c86e7  mov edx, dword ptr [ebp - 0x3a4] 
005c86ed  push ebx 
005c86ee  call dword ptr [edx + 0x34] 
005c86f1  test eax, eax 
005c86f3  jge 0x5c8704 
005c86f5  push 0x34 
005c86f7  push 0x40c8d8 
005c86fc  push ebx 
005c86fd  push eax 
005c86fe  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8704  mov eax, dword ptr [ebp - 0x6c] 
005c8707  mov ecx, dword ptr [ebp - 0x114] 
005c870d  push eax 
005c870e  lea edx, [ebp - 0x70] 
005c8711  mov dword ptr [ebp - 0x6c], 0 
005c8718  mov ebx, dword ptr [ecx] 
005c871a  push edx 
005c871b  call edi 
005c871d  push eax 
005c871e  mov dword ptr [ebp - 0x3a8], ebx 
005c8724  mov ebx, dword ptr [ebp - 0x114] 
005c872a  mov eax, dword ptr [ebp - 0x3a8] 
005c8730  push ebx 
005c8731  call dword ptr [eax + 0x5c] 
005c8734  test eax, eax 
005c8736  jge 0x5c8747 
005c8738  push 0x5c 
005c873a  push 0x40c980 
005c873f  push ebx 
005c8740  push eax 
005c8741  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8747  lea ecx, [ebp - 0x60] 
005c874a  push ecx 
005c874b  lea edx, [ebp - 0x5c] 
005c874e  push edx 
005c874f  push 2 
005c8751  call dword ptr [0x5ea484] __vbaFreeStrList
005c8757  add esp, 0xc 
005c875a  lea eax, [ebp - 0x74] 
005c875d  push eax 
005c875e  lea ecx, [ebp - 0x70] 
005c8761  push ecx 
005c8762  push 2 
005c8764  call dword ptr [0x5ea300] __vbaFreeObjList
005c876a  add esp, 0xc 
005c876d  lea ecx, [ebp - 0x94] 
005c8773  call dword ptr [0x5ea2d8] __vbaFreeVar
005c8779  mov edx, dword ptr [esi] 
005c877b  push esi 
005c877c  mov word ptr [esi + 0xc8], 1 
005c8785  call dword ptr [edx + 0x32c] 
005c878b  push eax 
005c878c  lea eax, [ebp - 0x70] 
005c878f  push eax 
005c8790  call edi 
005c8792  lea edx, [ebp - 0x74] 
005c8795  push edx 
005c8796  mov ebx, eax 
005c8798  mov ecx, dword ptr [ebx] 
005c879a  push 4 
005c879c  push ebx 
005c879d  call dword ptr [ecx + 0x40] 
005c87a0  test eax, eax 
005c87a2  jge 0x5c87b3 
005c87a4  push 0x40 
005c87a6  push 0x40dadc 
005c87ab  push ebx 
005c87ac  push eax 
005c87ad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c87b3  mov eax, dword ptr [ebp - 0x74] 
005c87b6  mov dword ptr [ebp - 0x11c], eax 
005c87bc  mov eax, dword ptr [0x5e136c] 
005c87c1  test eax, eax 
005c87c3  jne 0x5c87d5 
005c87c5  push 0x5e136c 
005c87ca  push 0x40c8e8 
005c87cf  call dword ptr [0x5ea460] __vbaNew2
005c87d5  mov ebx, dword ptr [0x5e136c] 
005c87db  xor ecx, ecx 
005c87dd  mov cx, word ptr [0x5e0088] 
005c87e4  push 0x40c93c 
005c87e9  mov dword ptr [ebp - 0x10c], ebx 
005c87ef  push ecx 
005c87f0  call dword ptr [0x5ea2b8] __vbaStrI2
005c87f6  mov edx, eax 
005c87f8  lea ecx, [ebp - 0x5c] 
005c87fb  call dword ptr [0x5ea4e8] __vbaStrMove
005c8801  push eax 
005c8802  call dword ptr [0x5ea318] __vbaStrCat
005c8808  mov edx, eax 
005c880a  lea ecx, [ebp - 0x60] 
005c880d  call dword ptr [0x5ea4e8] __vbaStrMove
005c8813  push eax 
005c8814  push 0x412fbc 
005c8819  call dword ptr [0x5ea318] __vbaStrCat
005c881f  mov dword ptr [ebp - 0x8c], eax 
005c8825  lea edx, [ebp - 0x6c] 
005c8828  push edx 
005c8829  lea eax, [ebp - 0x34] 
005c882c  mov dword ptr [ebp - 0x94], 8 
005c8836  mov ebx, dword ptr [ebx] 
005c8838  push eax 
005c8839  call dword ptr [0x5ea450] __vbaI2Var
005c883f  mov edx, dword ptr [ebp - 0x94] 
005c8845  mov dword ptr [ebp - 0x3ac], ebx 
005c884b  mov ebx, dword ptr [ebp - 0x10c] 
005c8851  push eax 
005c8852  mov eax, dword ptr [ebp - 0x90] 
005c8858  sub esp, 0x10 
005c885b  mov ecx, esp 
005c885d  mov dword ptr [ecx], edx 
005c885f  mov edx, dword ptr [ebp - 0x8c] 
005c8865  mov dword ptr [ecx + 4], eax 
005c8868  mov eax, dword ptr [ebp - 0x88] 
005c886e  mov dword ptr [ecx + 8], edx 
005c8871  mov dword ptr [ecx + 0xc], eax 
005c8874  mov ecx, dword ptr [ebp - 0x3ac] 
005c887a  push ebx 
005c887b  call dword ptr [ecx + 0x34] 
005c887e  test eax, eax 
005c8880  jge 0x5c8891 
005c8882  push 0x34 
005c8884  push 0x40c8d8 
005c8889  push ebx 
005c888a  push eax 
005c888b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8891  mov eax, dword ptr [ebp - 0x6c] 
005c8894  mov edx, dword ptr [ebp - 0x11c] 
005c889a  push eax 
005c889b  lea eax, [ebp - 0x78] 
005c889e  mov dword ptr [ebp - 0x6c], 0 
005c88a5  mov ebx, dword ptr [edx] 
005c88a7  push eax 
005c88a8  call edi 
005c88aa  mov dword ptr [ebp - 0x3b0], ebx 
005c88b0  mov ebx, dword ptr [ebp - 0x11c] 
005c88b6  mov ecx, dword ptr [ebp - 0x3b0] 
005c88bc  push eax 
005c88bd  push ebx 
005c88be  call dword ptr [ecx + 0x5c] 
005c88c1  test eax, eax 
005c88c3  jge 0x5c88d4 
005c88c5  push 0x5c 
005c88c7  push 0x40c980 
005c88cc  push ebx 
005c88cd  push eax 
005c88ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c88d4  lea edx, [ebp - 0x60] 
005c88d7  push edx 
005c88d8  lea eax, [ebp - 0x5c] 
005c88db  push eax 
005c88dc  push 2 
005c88de  call dword ptr [0x5ea484] __vbaFreeStrList
005c88e4  add esp, 0xc 
005c88e7  lea ecx, [ebp - 0x74] 
005c88ea  push ecx 
005c88eb  lea edx, [ebp - 0x78] 
005c88ee  push edx 
005c88ef  lea eax, [ebp - 0x70] 
005c88f2  push eax 
005c88f3  push 3 
005c88f5  call dword ptr [0x5ea300] __vbaFreeObjList
005c88fb  add esp, 0x10 
005c88fe  lea ecx, [ebp - 0x94] 
005c8904  call dword ptr [0x5ea2d8] __vbaFreeVar
005c890a  mov eax, dword ptr [0x5e136c] 
005c890f  test eax, eax 
005c8911  jne 0x5c8923 
005c8913  push 0x5e136c 
005c8918  push 0x40c8e8 
005c891d  call dword ptr [0x5ea460] __vbaNew2
005c8923  mov ebx, dword ptr [0x5e136c] 
005c8929  xor ecx, ecx 
005c892b  mov cx, word ptr [0x5e0088] 
005c8932  push 0x412e0c 
005c8937  mov dword ptr [ebp - 0x10c], ebx 
005c893d  push ecx 
005c893e  call dword ptr [0x5ea2b8] __vbaStrI2
005c8944  mov edx, eax 
005c8946  lea ecx, [ebp - 0x5c] 
005c8949  call dword ptr [0x5ea4e8] __vbaStrMove
005c894f  push eax 
005c8950  call dword ptr [0x5ea318] __vbaStrCat
005c8956  mov edx, eax 
005c8958  lea ecx, [ebp - 0x60] 
005c895b  call dword ptr [0x5ea4e8] __vbaStrMove
005c8961  push eax 
005c8962  push 0x412c48 
005c8967  call dword ptr [0x5ea318] __vbaStrCat
005c896d  mov dword ptr [ebp - 0x8c], eax 
005c8973  lea edx, [ebp - 0x6c] 
005c8976  push edx 
005c8977  lea eax, [ebp - 0x34] 
005c897a  mov dword ptr [ebp - 0x94], 8 
005c8984  mov ebx, dword ptr [ebx] 
005c8986  push eax 
005c8987  call dword ptr [0x5ea450] __vbaI2Var
005c898d  mov edx, dword ptr [ebp - 0x94] 
005c8993  mov dword ptr [ebp - 0x3b4], ebx 
005c8999  mov ebx, dword ptr [ebp - 0x10c] 
005c899f  push eax 
005c89a0  mov eax, dword ptr [ebp - 0x90] 
005c89a6  sub esp, 0x10 
005c89a9  mov ecx, esp 
005c89ab  mov dword ptr [ecx], edx 
005c89ad  mov edx, dword ptr [ebp - 0x8c] 
005c89b3  mov dword ptr [ecx + 4], eax 
005c89b6  mov eax, dword ptr [ebp - 0x88] 
005c89bc  mov dword ptr [ecx + 8], edx 
005c89bf  mov dword ptr [ecx + 0xc], eax 
005c89c2  mov ecx, dword ptr [ebp - 0x3b4] 
005c89c8  push ebx 
005c89c9  call dword ptr [ecx + 0x34] 
005c89cc  test eax, eax 
005c89ce  jge 0x5c89df 
005c89d0  push 0x34 
005c89d2  push 0x40c8d8 
005c89d7  push ebx 
005c89d8  push eax 
005c89d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c89df  mov edx, dword ptr [esi] 
005c89e1  push 0x40c928 
005c89e6  push 0 
005c89e8  push 4 
005c89ea  push esi 
005c89eb  call dword ptr [edx + 0x368] 
005c89f1  push eax 
005c89f2  lea eax, [ebp - 0x70] 
005c89f5  push eax 
005c89f6  call edi 
005c89f8  push eax 
005c89f9  lea ecx, [ebp - 0xa4] 
005c89ff  push ecx 
005c8a00  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c8a06  add esp, 0x10 
005c8a09  push eax 
005c8a0a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c8a10  push eax 
005c8a11  lea edx, [ebp - 0x74] 
005c8a14  push edx 
005c8a15  call edi 
005c8a17  lea ecx, [ebp - 0x78] 
005c8a1a  push ecx 
005c8a1b  lea edx, [ebp - 0xd4] 
005c8a21  push edx 
005c8a22  mov ebx, eax 
005c8a24  mov eax, dword ptr [ebp - 0x6c] 
005c8a27  lea ecx, [ebp - 0xc4] 
005c8a2d  push ecx 
005c8a2e  lea edx, [ebp - 0xb4] 
005c8a34  push edx 
005c8a35  mov dword ptr [ebp - 0x6c], 0 
005c8a3c  mov dword ptr [ebp - 0xcc], eax 
005c8a42  mov dword ptr [ebp - 0xd4], 9 
005c8a4c  mov dword ptr [ebp - 0xbc], 0x80020004 
005c8a56  mov dword ptr [ebp - 0xc4], 0xa 
005c8a60  mov dword ptr [ebp - 0xac], 1 
005c8a6a  mov dword ptr [ebp - 0xb4], 2 
005c8a74  mov eax, dword ptr [ebx] 
005c8a76  push ebx 
005c8a77  call dword ptr [eax + 0x2c] 
005c8a7a  test eax, eax 
005c8a7c  jge 0x5c8a8d 
005c8a7e  push 0x2c 
005c8a80  push 0x40c928 
005c8a85  push ebx 
005c8a86  push eax 
005c8a87  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8a8d  mov eax, dword ptr [ebp - 0x78] 
005c8a90  push eax 
005c8a91  lea eax, [ebp - 0x58] 
005c8a94  push eax 
005c8a95  mov dword ptr [ebp - 0x78], 0 
005c8a9c  call dword ptr [0x5ea478] __vbaVarSetObj
005c8aa2  lea ecx, [ebp - 0x60] 
005c8aa5  push ecx 
005c8aa6  lea edx, [ebp - 0x5c] 
005c8aa9  push edx 
005c8aaa  push 2 
005c8aac  call dword ptr [0x5ea484] __vbaFreeStrList
005c8ab2  add esp, 0xc 
005c8ab5  lea eax, [ebp - 0x74] 
005c8ab8  push eax 
005c8ab9  lea ecx, [ebp - 0x70] 
005c8abc  push ecx 
005c8abd  push 2 
005c8abf  call dword ptr [0x5ea300] __vbaFreeObjList
005c8ac5  add esp, 0xc 
005c8ac8  lea edx, [ebp - 0xd4] 
005c8ace  push edx 
005c8acf  lea eax, [ebp - 0xc4] 
005c8ad5  push eax 
005c8ad6  lea ecx, [ebp - 0xb4] 
005c8adc  push ecx 
005c8add  lea edx, [ebp - 0xa4] 
005c8ae3  push edx 
005c8ae4  lea eax, [ebp - 0x94] 
005c8aea  push eax 
005c8aeb  push 5 
005c8aed  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c8af3  mov eax, dword ptr [0x5e136c] 
005c8af8  add esp, 0x18 
005c8afb  test eax, eax 
005c8afd  jne 0x5c8b0f 
005c8aff  push 0x5e136c 
005c8b04  push 0x40c8e8 
005c8b09  call dword ptr [0x5ea460] __vbaNew2
005c8b0f  mov ebx, dword ptr [0x5e136c] 
005c8b15  xor ecx, ecx 
005c8b17  mov cx, word ptr [0x5e0088] 
005c8b1e  push 0x412e0c 
005c8b23  mov dword ptr [ebp - 0x10c], ebx 
005c8b29  push ecx 
005c8b2a  call dword ptr [0x5ea2b8] __vbaStrI2
005c8b30  mov edx, eax 
005c8b32  lea ecx, [ebp - 0x5c] 
005c8b35  call dword ptr [0x5ea4e8] __vbaStrMove
005c8b3b  push eax 
005c8b3c  call dword ptr [0x5ea318] __vbaStrCat
005c8b42  mov edx, eax 
005c8b44  lea ecx, [ebp - 0x60] 
005c8b47  call dword ptr [0x5ea4e8] __vbaStrMove
005c8b4d  push eax 
005c8b4e  push 0x412fd4 
005c8b53  call dword ptr [0x5ea318] __vbaStrCat
005c8b59  mov dword ptr [ebp - 0x8c], eax 
005c8b5f  lea edx, [ebp - 0x6c] 
005c8b62  push edx 
005c8b63  lea eax, [ebp - 0x34] 
005c8b66  mov dword ptr [ebp - 0x94], 8 
005c8b70  mov ebx, dword ptr [ebx] 
005c8b72  push eax 
005c8b73  call dword ptr [0x5ea450] __vbaI2Var
005c8b79  mov edx, dword ptr [ebp - 0x94] 
005c8b7f  mov dword ptr [ebp - 0x3b8], ebx 
005c8b85  mov ebx, dword ptr [ebp - 0x10c] 
005c8b8b  push eax 
005c8b8c  mov eax, dword ptr [ebp - 0x90] 
005c8b92  sub esp, 0x10 
005c8b95  mov ecx, esp 
005c8b97  mov dword ptr [ecx], edx 
005c8b99  mov edx, dword ptr [ebp - 0x8c] 
005c8b9f  mov dword ptr [ecx + 4], eax 
005c8ba2  mov eax, dword ptr [ebp - 0x88] 
005c8ba8  mov dword ptr [ecx + 8], edx 
005c8bab  mov dword ptr [ecx + 0xc], eax 
005c8bae  mov ecx, dword ptr [ebp - 0x3b8] 
005c8bb4  push ebx 
005c8bb5  call dword ptr [ecx + 0x34] 
005c8bb8  test eax, eax 
005c8bba  jge 0x5c8bcb 
005c8bbc  push 0x34 
005c8bbe  push 0x40c8d8 
005c8bc3  push ebx 
005c8bc4  push eax 
005c8bc5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8bcb  mov edx, dword ptr [esi] 
005c8bcd  push 0x40c928 
005c8bd2  push 0 
005c8bd4  push 4 
005c8bd6  push esi 
005c8bd7  call dword ptr [edx + 0x368] 
005c8bdd  push eax 
005c8bde  lea eax, [ebp - 0x70] 
005c8be1  push eax 
005c8be2  call edi 
005c8be4  push eax 
005c8be5  lea ecx, [ebp - 0xa4] 
005c8beb  push ecx 
005c8bec  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c8bf2  add esp, 0x10 
005c8bf5  push eax 
005c8bf6  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c8bfc  push eax 
005c8bfd  lea edx, [ebp - 0x74] 
005c8c00  push edx 
005c8c01  call edi 
005c8c03  mov ebx, eax 
005c8c05  mov eax, dword ptr [ebp - 0x6c] 
005c8c08  lea ecx, [ebp - 0x78] 
005c8c0b  push ecx 
005c8c0c  lea edx, [ebp - 0xd4] 
005c8c12  push edx 
005c8c13  lea ecx, [ebp - 0xc4] 
005c8c19  mov dword ptr [ebp - 0xcc], eax 
005c8c1f  push ecx 
005c8c20  mov eax, 2 
005c8c25  lea edx, [ebp - 0xb4] 
005c8c2b  push edx 
005c8c2c  mov dword ptr [ebp - 0x6c], 0 
005c8c33  mov dword ptr [ebp - 0xd4], 9 
005c8c3d  mov dword ptr [ebp - 0xbc], 0x80020004 
005c8c47  mov dword ptr [ebp - 0xc4], 0xa 
005c8c51  mov dword ptr [ebp - 0xac], eax 
005c8c57  mov dword ptr [ebp - 0xb4], eax 
005c8c5d  mov eax, dword ptr [ebx] 
005c8c5f  push ebx 
005c8c60  call dword ptr [eax + 0x2c] 
005c8c63  test eax, eax 
005c8c65  jge 0x5c8c76 
005c8c67  push 0x2c 
005c8c69  push 0x40c928 
005c8c6e  push ebx 
005c8c6f  push eax 
005c8c70  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8c76  mov eax, dword ptr [ebp - 0x78] 
005c8c79  push eax 
005c8c7a  lea eax, [ebp - 0x58] 
005c8c7d  push eax 
005c8c7e  mov dword ptr [ebp - 0x78], 0 
005c8c85  call dword ptr [0x5ea478] __vbaVarSetObj
005c8c8b  lea ecx, [ebp - 0x60] 
005c8c8e  push ecx 
005c8c8f  lea edx, [ebp - 0x5c] 
005c8c92  push edx 
005c8c93  push 2 
005c8c95  call dword ptr [0x5ea484] __vbaFreeStrList
005c8c9b  add esp, 0xc 
005c8c9e  lea eax, [ebp - 0x74] 
005c8ca1  push eax 
005c8ca2  lea ecx, [ebp - 0x70] 
005c8ca5  push ecx 
005c8ca6  push 2 
005c8ca8  call dword ptr [0x5ea300] __vbaFreeObjList
005c8cae  add esp, 0xc 
005c8cb1  lea edx, [ebp - 0xd4] 
005c8cb7  push edx 
005c8cb8  lea eax, [ebp - 0xc4] 
005c8cbe  push eax 
005c8cbf  lea ecx, [ebp - 0xb4] 
005c8cc5  push ecx 
005c8cc6  lea edx, [ebp - 0xa4] 
005c8ccc  push edx 
005c8ccd  lea eax, [ebp - 0x94] 
005c8cd3  push eax 
005c8cd4  push 5 
005c8cd6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c8cdc  mov ecx, dword ptr [esi] 
005c8cde  add esp, 0x18 
005c8ce1  push esi 
005c8ce2  call dword ptr [ecx + 0x778] 
005c8ce8  test eax, eax 
005c8cea  jge 0x5c8cfe 
005c8cec  push 0x778 
005c8cf1  push 0x40cc9c 
005c8cf6  push esi 
005c8cf7  push eax 
005c8cf8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8cfe  mov edx, dword ptr [esi] 
005c8d00  push esi 
005c8d01  call dword ptr [edx + 0x774] 
005c8d07  test eax, eax 
005c8d09  jge 0x5c8d1d 
005c8d0b  push 0x774 
005c8d10  push 0x40cc9c 
005c8d15  push esi 
005c8d16  push eax 
005c8d17  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8d1d  mov eax, dword ptr [esi] 
005c8d1f  push esi 
005c8d20  call dword ptr [eax + 0x340] 
005c8d26  push eax 
005c8d27  lea ecx, [ebp - 0x74] 
005c8d2a  push ecx 
005c8d2b  call edi 
005c8d2d  mov dword ptr [ebp - 0x114], eax 
005c8d33  mov eax, dword ptr [0x5e136c] 
005c8d38  test eax, eax 
005c8d3a  jne 0x5c8d4c 
005c8d3c  push 0x5e136c 
005c8d41  push 0x40c8e8 
005c8d46  call dword ptr [0x5ea460] __vbaNew2
005c8d4c  mov ebx, dword ptr [0x5e136c] 
005c8d52  xor edx, edx 
005c8d54  mov dx, word ptr [0x5e0088] 
005c8d5b  push 0x412e0c 
005c8d60  mov dword ptr [ebp - 0x10c], ebx 
005c8d66  push edx 
005c8d67  call dword ptr [0x5ea2b8] __vbaStrI2
005c8d6d  mov edx, eax 
005c8d6f  lea ecx, [ebp - 0x5c] 
005c8d72  call dword ptr [0x5ea4e8] __vbaStrMove
005c8d78  push eax 
005c8d79  call dword ptr [0x5ea318] __vbaStrCat
005c8d7f  mov edx, eax 
005c8d81  lea ecx, [ebp - 0x60] 
005c8d84  call dword ptr [0x5ea4e8] __vbaStrMove
005c8d8a  push eax 
005c8d8b  push 0x412fe8 
005c8d90  call dword ptr [0x5ea318] __vbaStrCat
005c8d96  mov dword ptr [ebp - 0x8c], eax 
005c8d9c  lea eax, [ebp - 0x6c] 
005c8d9f  push eax 
005c8da0  lea ecx, [ebp - 0x34] 
005c8da3  mov dword ptr [ebp - 0x94], 8 
005c8dad  mov ebx, dword ptr [ebx] 
005c8daf  push ecx 
005c8db0  call dword ptr [0x5ea450] __vbaI2Var
005c8db6  mov ecx, dword ptr [ebp - 0x90] 
005c8dbc  mov dword ptr [ebp - 0x3bc], ebx 
005c8dc2  mov ebx, dword ptr [ebp - 0x10c] 
005c8dc8  push eax 
005c8dc9  mov eax, dword ptr [ebp - 0x94] 
005c8dcf  sub esp, 0x10 
005c8dd2  mov edx, esp 
005c8dd4  mov dword ptr [edx], eax 
005c8dd6  mov eax, dword ptr [ebp - 0x8c] 
005c8ddc  mov dword ptr [edx + 4], ecx 
005c8ddf  mov ecx, dword ptr [ebp - 0x88] 
005c8de5  mov dword ptr [edx + 8], eax 
005c8de8  mov dword ptr [edx + 0xc], ecx 
005c8deb  mov edx, dword ptr [ebp - 0x3bc] 
005c8df1  push ebx 
005c8df2  call dword ptr [edx + 0x34] 
005c8df5  test eax, eax 
005c8df7  jge 0x5c8e08 
005c8df9  push 0x34 
005c8dfb  push 0x40c8d8 
005c8e00  push ebx 
005c8e01  push eax 
005c8e02  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8e08  mov eax, dword ptr [ebp - 0x6c] 
005c8e0b  mov ecx, dword ptr [ebp - 0x114] 
005c8e11  push eax 
005c8e12  lea edx, [ebp - 0x70] 
005c8e15  mov dword ptr [ebp - 0x6c], 0 
005c8e1c  mov ebx, dword ptr [ecx] 
005c8e1e  push edx 
005c8e1f  call edi 
005c8e21  push eax 
005c8e22  mov dword ptr [ebp - 0x3c0], ebx 
005c8e28  mov ebx, dword ptr [ebp - 0x114] 
005c8e2e  mov eax, dword ptr [ebp - 0x3c0] 
005c8e34  push ebx 
005c8e35  call dword ptr [eax + 0x5c] 
005c8e38  test eax, eax 
005c8e3a  jge 0x5c8e4b 
005c8e3c  push 0x5c 
005c8e3e  push 0x40c980 
005c8e43  push ebx 
005c8e44  push eax 
005c8e45  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8e4b  lea ecx, [ebp - 0x60] 
005c8e4e  push ecx 
005c8e4f  lea edx, [ebp - 0x5c] 
005c8e52  push edx 
005c8e53  push 2 
005c8e55  call dword ptr [0x5ea484] __vbaFreeStrList
005c8e5b  add esp, 0xc 
005c8e5e  lea eax, [ebp - 0x74] 
005c8e61  push eax 
005c8e62  lea ecx, [ebp - 0x70] 
005c8e65  push ecx 
005c8e66  push 2 
005c8e68  call dword ptr [0x5ea300] __vbaFreeObjList
005c8e6e  add esp, 0xc 
005c8e71  lea ecx, [ebp - 0x94] 
005c8e77  call dword ptr [0x5ea2d8] __vbaFreeVar
005c8e7d  mov edx, dword ptr [esi] 
005c8e7f  push 0x40c928 
005c8e84  push 0 
005c8e86  push 4 
005c8e88  push esi 
005c8e89  call dword ptr [edx + 0x368] 
005c8e8f  push eax 
005c8e90  lea eax, [ebp - 0x6c] 
005c8e93  push eax 
005c8e94  call edi 
005c8e96  push eax 
005c8e97  lea ecx, [ebp - 0x94] 
005c8e9d  push ecx 
005c8e9e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c8ea4  add esp, 0x10 
005c8ea7  push eax 
005c8ea8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c8eae  push eax 
005c8eaf  lea edx, [ebp - 0x70] 
005c8eb2  push edx 
005c8eb3  call edi 
005c8eb5  mov ebx, eax 
005c8eb7  lea ecx, [ebp - 0x74] 
005c8eba  push ecx 
005c8ebb  mov eax, 2 
005c8ec0  lea edx, [ebp - 0xa4] 
005c8ec6  push edx 
005c8ec7  mov dword ptr [ebp - 0x9c], eax 
005c8ecd  mov dword ptr [ebp - 0xa4], eax 
005c8ed3  mov eax, dword ptr [ebx] 
005c8ed5  push ebx 
005c8ed6  call dword ptr [eax + 0x24] 
005c8ed9  test eax, eax 
005c8edb  jge 0x5c8eec 
005c8edd  push 0x24 
005c8edf  push 0x40c928 
005c8ee4  push ebx 
005c8ee5  push eax 
005c8ee6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8eec  mov eax, dword ptr [ebp - 0x74] 
005c8eef  mov ecx, dword ptr [eax] 
005c8ef1  lea edx, [ebp - 0x78] 
005c8ef4  push edx 
005c8ef5  push eax 
005c8ef6  mov ebx, eax 
005c8ef8  call dword ptr [ecx + 0x34] 
005c8efb  test eax, eax 
005c8efd  jge 0x5c8f0e 
005c8eff  push 0x34 
005c8f01  push 0x40c970 
005c8f06  push ebx 
005c8f07  push eax 
005c8f08  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c8f0e  mov eax, dword ptr [ebp - 0x78] 
005c8f11  sub esp, 0x10 
005c8f14  mov edx, esp 
005c8f16  mov ecx, 9 
005c8f1b  mov dword ptr [edx], ecx 
005c8f1d  mov dword ptr [ebp - 0xb4], ecx 
005c8f23  mov ecx, dword ptr [ebp - 0xb0] 
005c8f29  mov dword ptr [edx + 4], ecx 
005c8f2c  mov ecx, dword ptr [esi] 
005c8f2e  mov dword ptr [edx + 8], eax 
005c8f31  mov dword ptr [ebp - 0xac], eax 
005c8f37  mov eax, dword ptr [ebp - 0xa8] 
005c8f3d  push 1 
005c8f3f  push esi 
005c8f40  mov dword ptr [ebp - 0x78], 0 
005c8f47  mov dword ptr [edx + 0xc], eax 
005c8f4a  call dword ptr [ecx + 0x35c] 
005c8f50  push eax 
005c8f51  lea edx, [ebp - 0x7c] 
005c8f54  push edx 
005c8f55  call edi 
005c8f57  mov ebx, dword ptr [0x5ea4fc] 
005c8f5d  push eax 
005c8f5e  call ebx 
005c8f60  lea eax, [ebp - 0x7c] 
005c8f63  push eax 
005c8f64  lea ecx, [ebp - 0x74] 
005c8f67  push ecx 
005c8f68  lea edx, [ebp - 0x70] 
005c8f6b  push edx 
005c8f6c  lea eax, [ebp - 0x6c] 
005c8f6f  push eax 
005c8f70  push 4 
005c8f72  call dword ptr [0x5ea300] __vbaFreeObjList
005c8f78  add esp, 0x14 
005c8f7b  lea ecx, [ebp - 0xb4] 
005c8f81  push ecx 
005c8f82  lea edx, [ebp - 0xa4] 
005c8f88  push edx 
005c8f89  lea eax, [ebp - 0x94] 
005c8f8f  push eax 
005c8f90  push 3 
005c8f92  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c8f98  add esp, 0x10 
005c8f9b  lea ecx, [esi + 0x124] 
005c8fa1  push ecx 
005c8fa2  call dword ptr [0x5ea450] __vbaI2Var
005c8fa8  mov word ptr [ebp - 0xdc], ax 
005c8faf  mov ecx, dword ptr [ebp - 0xdc] 
005c8fb5  sub esp, 0x10 
005c8fb8  mov edx, esp 
005c8fba  mov eax, 2 
005c8fbf  mov dword ptr [edx], eax 
005c8fc1  mov dword ptr [ebp - 0xe4], eax 
005c8fc7  mov eax, dword ptr [ebp - 0xe0] 
005c8fcd  mov dword ptr [edx + 4], eax 
005c8fd0  mov eax, dword ptr [ebp - 0xd8] 
005c8fd6  mov dword ptr [edx + 8], ecx 
005c8fd9  mov ecx, dword ptr [esi] 
005c8fdb  push 4 
005c8fdd  push esi 
005c8fde  mov dword ptr [edx + 0xc], eax 
005c8fe1  call dword ptr [ecx + 0x35c] 
005c8fe7  push eax 
005c8fe8  lea edx, [ebp - 0x6c] 
005c8feb  push edx 
005c8fec  call edi 
005c8fee  push eax 
005c8fef  call ebx 
005c8ff1  lea ecx, [ebp - 0x6c] 
005c8ff4  call dword ptr [0x5ea514] __vbaFreeObj
005c8ffa  lea eax, [esi + 0x134] 
005c9000  push eax 
005c9001  call dword ptr [0x5ea450] __vbaI2Var
005c9007  mov edx, dword ptr [ebp - 0xe0] 
005c900d  sub esp, 0x10 
005c9010  mov word ptr [ebp - 0xdc], ax 
005c9017  mov eax, 2 
005c901c  mov ecx, esp 
005c901e  mov dword ptr [ebp - 0xe4], eax 
005c9024  mov dword ptr [ecx], eax 
005c9026  mov eax, dword ptr [ebp - 0xdc] 
005c902c  mov dword ptr [ecx + 4], edx 
005c902f  mov edx, dword ptr [ebp - 0xd8] 
005c9035  mov dword ptr [ecx + 8], eax 
005c9038  mov eax, dword ptr [esi] 
005c903a  push 5 
005c903c  push esi 
005c903d  mov dword ptr [ecx + 0xc], edx 
005c9040  call dword ptr [eax + 0x35c] 
005c9046  push eax 
005c9047  lea ecx, [ebp - 0x6c] 
005c904a  push ecx 
005c904b  call edi 
005c904d  push eax 
005c904e  call ebx 
005c9050  lea ecx, [ebp - 0x6c] 
005c9053  call dword ptr [0x5ea514] __vbaFreeObj
005c9059  mov eax, dword ptr [0x5e136c] 
005c905e  test eax, eax 
005c9060  jne 0x5c9072 
005c9062  push 0x5e136c 
005c9067  push 0x40c8e8 
005c906c  call dword ptr [0x5ea460] __vbaNew2
005c9072  mov ebx, dword ptr [0x5e136c] 
005c9078  xor edx, edx 
005c907a  mov dx, word ptr [0x5e0088] 
005c9081  push 0x412e0c 
005c9086  mov dword ptr [ebp - 0x10c], ebx 
005c908c  push edx 
005c908d  call dword ptr [0x5ea2b8] __vbaStrI2
005c9093  mov edx, eax 
005c9095  lea ecx, [ebp - 0x5c] 
005c9098  call dword ptr [0x5ea4e8] __vbaStrMove
005c909e  push eax 
005c909f  call dword ptr [0x5ea318] __vbaStrCat
005c90a5  mov edx, eax 
005c90a7  lea ecx, [ebp - 0x60] 
005c90aa  call dword ptr [0x5ea4e8] __vbaStrMove
005c90b0  push eax 
005c90b1  push 0x412ffc 
005c90b6  call dword ptr [0x5ea318] __vbaStrCat
005c90bc  mov dword ptr [ebp - 0x8c], eax 
005c90c2  lea eax, [ebp - 0x6c] 
005c90c5  push eax 
005c90c6  lea ecx, [ebp - 0x34] 
005c90c9  mov dword ptr [ebp - 0x94], 8 
005c90d3  mov ebx, dword ptr [ebx] 
005c90d5  push ecx 
005c90d6  call dword ptr [0x5ea450] __vbaI2Var
005c90dc  mov ecx, dword ptr [ebp - 0x90] 
005c90e2  mov dword ptr [ebp - 0x3c4], ebx 
005c90e8  mov ebx, dword ptr [ebp - 0x10c] 
005c90ee  push eax 
005c90ef  mov eax, dword ptr [ebp - 0x94] 
005c90f5  sub esp, 0x10 
005c90f8  mov edx, esp 
005c90fa  mov dword ptr [edx], eax 
005c90fc  mov eax, dword ptr [ebp - 0x8c] 
005c9102  mov dword ptr [edx + 4], ecx 
005c9105  mov ecx, dword ptr [ebp - 0x88] 
005c910b  mov dword ptr [edx + 8], eax 
005c910e  mov dword ptr [edx + 0xc], ecx 
005c9111  mov edx, dword ptr [ebp - 0x3c4] 
005c9117  push ebx 
005c9118  call dword ptr [edx + 0x34] 
005c911b  test eax, eax 
005c911d  jge 0x5c912e 
005c911f  push 0x34 
005c9121  push 0x40c8d8 
005c9126  push ebx 
005c9127  push eax 
005c9128  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c912e  mov eax, dword ptr [esi] 
005c9130  push 0x40c928 
005c9135  push 0 
005c9137  push 4 
005c9139  push esi 
005c913a  call dword ptr [eax + 0x364] 
005c9140  push eax 
005c9141  lea ecx, [ebp - 0x70] 
005c9144  push ecx 
005c9145  call edi 
005c9147  push eax 
005c9148  lea edx, [ebp - 0xa4] 
005c914e  push edx 
005c914f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c9155  add esp, 0x10 
005c9158  push eax 
005c9159  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c915f  push eax 
005c9160  lea eax, [ebp - 0x74] 
005c9163  push eax 
005c9164  call edi 
005c9166  mov ebx, eax 
005c9168  mov eax, dword ptr [ebp - 0x6c] 
005c916b  mov dword ptr [ebp - 0xcc], eax 
005c9171  lea edx, [ebp - 0x78] 
005c9174  push edx 
005c9175  lea eax, [ebp - 0xd4] 
005c917b  push eax 
005c917c  lea edx, [ebp - 0xc4] 
005c9182  push edx 
005c9183  lea eax, [ebp - 0xb4] 
005c9189  push eax 
005c918a  mov dword ptr [ebp - 0x6c], 0 
005c9191  mov dword ptr [ebp - 0xd4], 9 
005c919b  mov dword ptr [ebp - 0xbc], 0x80020004 
005c91a5  mov dword ptr [ebp - 0xc4], 0xa 
005c91af  mov dword ptr [ebp - 0xac], 1 
005c91b9  mov dword ptr [ebp - 0xb4], 2 
005c91c3  mov ecx, dword ptr [ebx] 
005c91c5  push ebx 
005c91c6  call dword ptr [ecx + 0x2c] 
005c91c9  test eax, eax 
005c91cb  jge 0x5c91dc 
005c91cd  push 0x2c 
005c91cf  push 0x40c928 
005c91d4  push ebx 
005c91d5  push eax 
005c91d6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c91dc  mov eax, dword ptr [ebp - 0x78] 
005c91df  push eax 
005c91e0  lea ecx, [ebp - 0x58] 
005c91e3  push ecx 
005c91e4  mov dword ptr [ebp - 0x78], 0 
005c91eb  call dword ptr [0x5ea478] __vbaVarSetObj
005c91f1  lea edx, [ebp - 0x60] 
005c91f4  push edx 
005c91f5  lea eax, [ebp - 0x5c] 
005c91f8  push eax 
005c91f9  push 2 
005c91fb  call dword ptr [0x5ea484] __vbaFreeStrList
005c9201  add esp, 0xc 
005c9204  lea ecx, [ebp - 0x74] 
005c9207  push ecx 
005c9208  lea edx, [ebp - 0x70] 
005c920b  push edx 
005c920c  push 2 
005c920e  call dword ptr [0x5ea300] __vbaFreeObjList
005c9214  add esp, 0xc 
005c9217  lea eax, [ebp - 0xd4] 
005c921d  push eax 
005c921e  lea ecx, [ebp - 0xc4] 
005c9224  push ecx 
005c9225  lea edx, [ebp - 0xb4] 
005c922b  push edx 
005c922c  lea eax, [ebp - 0xa4] 
005c9232  push eax 
005c9233  lea ecx, [ebp - 0x94] 
005c9239  push ecx 
005c923a  push 5 
005c923c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c9242  mov eax, dword ptr [0x5e136c] 
005c9247  add esp, 0x18 
005c924a  test eax, eax 
005c924c  jne 0x5c925e 
005c924e  push 0x5e136c 
005c9253  push 0x40c8e8 
005c9258  call dword ptr [0x5ea460] __vbaNew2
005c925e  mov ebx, dword ptr [0x5e136c] 
005c9264  xor edx, edx 
005c9266  mov dx, word ptr [0x5e0088] 
005c926d  push 0x412e0c 
005c9272  mov dword ptr [ebp - 0x10c], ebx 
005c9278  push edx 
005c9279  call dword ptr [0x5ea2b8] __vbaStrI2
005c927f  mov edx, eax 
005c9281  lea ecx, [ebp - 0x5c] 
005c9284  call dword ptr [0x5ea4e8] __vbaStrMove
005c928a  push eax 
005c928b  call dword ptr [0x5ea318] __vbaStrCat
005c9291  mov edx, eax 
005c9293  lea ecx, [ebp - 0x60] 
005c9296  call dword ptr [0x5ea4e8] __vbaStrMove
005c929c  push eax 
005c929d  push 0x41300c 
005c92a2  call dword ptr [0x5ea318] __vbaStrCat
005c92a8  mov dword ptr [ebp - 0x8c], eax 
005c92ae  lea eax, [ebp - 0x6c] 
005c92b1  push eax 
005c92b2  lea ecx, [ebp - 0x34] 
005c92b5  mov dword ptr [ebp - 0x94], 8 
005c92bf  mov ebx, dword ptr [ebx] 
005c92c1  push ecx 
005c92c2  call dword ptr [0x5ea450] __vbaI2Var
005c92c8  mov ecx, dword ptr [ebp - 0x90] 
005c92ce  mov dword ptr [ebp - 0x3c8], ebx 
005c92d4  mov ebx, dword ptr [ebp - 0x10c] 
005c92da  push eax 
005c92db  mov eax, dword ptr [ebp - 0x94] 
005c92e1  sub esp, 0x10 
005c92e4  mov edx, esp 
005c92e6  mov dword ptr [edx], eax 
005c92e8  mov eax, dword ptr [ebp - 0x8c] 
005c92ee  mov dword ptr [edx + 4], ecx 
005c92f1  mov ecx, dword ptr [ebp - 0x88] 
005c92f7  mov dword ptr [edx + 8], eax 
005c92fa  mov dword ptr [edx + 0xc], ecx 
005c92fd  mov edx, dword ptr [ebp - 0x3c8] 
005c9303  push ebx 
005c9304  call dword ptr [edx + 0x34] 
005c9307  test eax, eax 
005c9309  jge 0x5c931a 
005c930b  push 0x34 
005c930d  push 0x40c8d8 
005c9312  push ebx 
005c9313  push eax 
005c9314  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c931a  mov eax, dword ptr [esi] 
005c931c  push 0x40c928 
005c9321  push 0 
005c9323  push 4 
005c9325  push esi 
005c9326  call dword ptr [eax + 0x364] 
005c932c  push eax 
005c932d  lea ecx, [ebp - 0x70] 
005c9330  push ecx 
005c9331  call edi 
005c9333  mov ebx, dword ptr [0x5ea3e4] 
005c9339  push eax 
005c933a  lea edx, [ebp - 0xa4] 
005c9340  push edx 
005c9341  call ebx 
005c9343  add esp, 0x10 
005c9346  push eax 
005c9347  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c934d  push eax 
005c934e  lea eax, [ebp - 0x74] 
005c9351  push eax 
005c9352  call edi 
005c9354  mov ecx, dword ptr [ebp - 0x6c] 
005c9357  lea edx, [ebp - 0x78] 
005c935a  push edx 
005c935b  lea edx, [ebp - 0xd4] 
005c9361  push edx 
005c9362  lea edx, [ebp - 0xc4] 
005c9368  push edx 
005c9369  mov dword ptr [ebp - 0xcc], ecx 
005c936f  mov ecx, 2 
005c9374  lea edx, [ebp - 0xb4] 
005c937a  push edx 
005c937b  mov dword ptr [ebp - 0x6c], 0 
005c9382  mov dword ptr [ebp - 0xd4], 9 
005c938c  mov dword ptr [ebp - 0xbc], 0x80020004 
005c9396  mov dword ptr [ebp - 0xc4], 0xa 
005c93a0  mov dword ptr [ebp - 0xac], ecx 
005c93a6  mov dword ptr [ebp - 0xb4], ecx 
005c93ac  mov ecx, dword ptr [eax] 
005c93ae  push eax 
005c93af  mov dword ptr [ebp - 0x114], eax 
005c93b5  call dword ptr [ecx + 0x2c] 
005c93b8  test eax, eax 
005c93ba  jge 0x5c93d1 
005c93bc  mov ecx, dword ptr [ebp - 0x114] 
005c93c2  push 0x2c 
005c93c4  push 0x40c928 
005c93c9  push ecx 
005c93ca  push eax 
005c93cb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c93d1  mov eax, dword ptr [ebp - 0x78] 
005c93d4  push eax 
005c93d5  lea edx, [ebp - 0x58] 
005c93d8  push edx 
005c93d9  mov dword ptr [ebp - 0x78], 0 
005c93e0  call dword ptr [0x5ea478] __vbaVarSetObj
005c93e6  lea eax, [ebp - 0x60] 
005c93e9  push eax 
005c93ea  lea ecx, [ebp - 0x5c] 
005c93ed  push ecx 
005c93ee  push 2 
005c93f0  call dword ptr [0x5ea484] __vbaFreeStrList
005c93f6  add esp, 0xc 
005c93f9  lea edx, [ebp - 0x74] 
005c93fc  push edx 
005c93fd  lea eax, [ebp - 0x70] 
005c9400  push eax 
005c9401  push 2 
005c9403  call dword ptr [0x5ea300] __vbaFreeObjList
005c9409  add esp, 0xc 
005c940c  lea ecx, [ebp - 0xd4] 
005c9412  push ecx 
005c9413  lea edx, [ebp - 0xc4] 
005c9419  push edx 
005c941a  lea eax, [ebp - 0xb4] 
005c9420  push eax 
005c9421  lea ecx, [ebp - 0xa4] 
005c9427  push ecx 
005c9428  lea edx, [ebp - 0x94] 
005c942e  push edx 
005c942f  push 5 
005c9431  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c9437  mov eax, dword ptr [esi] 
005c9439  add esp, 0x18 
005c943c  push 0 
005c943e  push 0xe 
005c9440  push esi 
005c9441  call dword ptr [eax + 0x35c] 
005c9447  push eax 
005c9448  lea ecx, [ebp - 0x6c] 
005c944b  push ecx 
005c944c  call edi 
005c944e  push eax 
005c944f  lea edx, [ebp - 0x94] 
005c9455  push edx 
005c9456  call ebx 
005c9458  mov eax, dword ptr [esi] 
005c945a  add esp, 0x10 
005c945d  push 0x40c928 
005c9462  push 0 
005c9464  push 4 
005c9466  push esi 
005c9467  call dword ptr [eax + 0x364] 
005c946d  push eax 
005c946e  lea ecx, [ebp - 0x70] 
005c9471  push ecx 
005c9472  call edi 
005c9474  push eax 
005c9475  lea edx, [ebp - 0xa4] 
005c947b  push edx 
005c947c  call ebx 
005c947e  add esp, 0x10 
005c9481  push eax 
005c9482  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c9488  push eax 
005c9489  lea eax, [ebp - 0x74] 
005c948c  push eax 
005c948d  call edi 
005c948f  push 0x41138c 
005c9494  lea ecx, [ebp - 0x94] 
005c949a  push ecx 
005c949b  mov ebx, eax 
005c949d  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c94a3  mov dword ptr [ebp - 0xcc], eax 
005c94a9  mov dword ptr [ebp - 0xd4], 9 
005c94b3  mov dword ptr [ebp - 0xbc], 0x80020004 
005c94bd  mov dword ptr [ebp - 0xc4], 0xa 
005c94c7  mov dword ptr [ebp - 0xac], 3 
005c94d1  mov dword ptr [ebp - 0xb4], 2 
005c94db  mov edx, dword ptr [ebx] 
005c94dd  lea eax, [ebp - 0x78] 
005c94e0  push eax 
005c94e1  lea ecx, [ebp - 0xd4] 
005c94e7  push ecx 
005c94e8  lea eax, [ebp - 0xc4] 
005c94ee  push eax 
005c94ef  lea ecx, [ebp - 0xb4] 
005c94f5  push ecx 
005c94f6  push ebx 
005c94f7  call dword ptr [edx + 0x2c] 
005c94fa  test eax, eax 
005c94fc  jge 0x5c950d 
005c94fe  push 0x2c 
005c9500  push 0x40c928 
005c9505  push ebx 
005c9506  push eax 
005c9507  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c950d  mov eax, dword ptr [ebp - 0x78] 
005c9510  push eax 
005c9511  lea edx, [ebp - 0x58] 
005c9514  push edx 
005c9515  mov dword ptr [ebp - 0x78], 0 
005c951c  call dword ptr [0x5ea478] __vbaVarSetObj
005c9522  lea eax, [ebp - 0x74] 
005c9525  push eax 
005c9526  lea ecx, [ebp - 0x70] 
005c9529  push ecx 
005c952a  lea edx, [ebp - 0x6c] 
005c952d  push edx 
005c952e  push 3 
005c9530  call dword ptr [0x5ea300] __vbaFreeObjList
005c9536  add esp, 0x10 
005c9539  lea eax, [ebp - 0xd4] 
005c953f  push eax 
005c9540  lea ecx, [ebp - 0xc4] 
005c9546  push ecx 
005c9547  lea edx, [ebp - 0xb4] 
005c954d  push edx 
005c954e  lea eax, [ebp - 0xa4] 
005c9554  push eax 
005c9555  lea ecx, [ebp - 0x94] 
005c955b  push ecx 
005c955c  push 5 
005c955e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c9564  mov edx, dword ptr [esi] 
005c9566  add esp, 0x18 
005c9569  push esi 
005c956a  call dword ptr [edx + 0x308] 
005c9570  push eax 
005c9571  lea eax, [ebp - 0x74] 
005c9574  push eax 
005c9575  call edi 
005c9577  push 0x41138c 
005c957c  mov dword ptr [ebp - 0x10c], eax 
005c9582  mov edx, 2 
005c9587  mov dword ptr [ebp - 0xf4], edx 
005c958d  mov dword ptr [ebp - 0xe4], edx 
005c9593  sub esp, 0x10 
005c9596  mov ecx, 1 
005c959b  mov dword ptr [ebp - 0xdc], ecx 
005c95a1  mov dword ptr [ebp - 0xec], 3 
005c95ab  mov ebx, dword ptr [eax] 
005c95ad  mov eax, esp 
005c95af  mov dword ptr [eax], edx 
005c95b1  mov edx, dword ptr [ebp - 0xe0] 
005c95b7  mov dword ptr [eax + 4], edx 
005c95ba  mov dword ptr [eax + 8], ecx 
005c95bd  mov ecx, dword ptr [ebp - 0xd8] 
005c95c3  mov dword ptr [eax + 0xc], ecx 
005c95c6  mov eax, dword ptr [ebp - 0xf4] 
005c95cc  mov ecx, dword ptr [ebp - 0xf0] 
005c95d2  sub esp, 0x10 
005c95d5  mov edx, esp 
005c95d7  mov dword ptr [edx], eax 
005c95d9  mov eax, dword ptr [ebp - 0xec] 
005c95df  mov dword ptr [edx + 4], ecx 
005c95e2  mov ecx, dword ptr [ebp - 0xe8] 
005c95e8  push 2 
005c95ea  mov dword ptr [edx + 8], eax 
005c95ed  push 6 
005c95ef  mov dword ptr [edx + 0xc], ecx 
005c95f2  mov edx, dword ptr [esi] 
005c95f4  push esi 
005c95f5  call dword ptr [edx + 0x364] 
005c95fb  push eax 
005c95fc  lea eax, [ebp - 0x6c] 
005c95ff  push eax 
005c9600  call edi 
005c9602  push eax 
005c9603  lea ecx, [ebp - 0x94] 
005c9609  push ecx 
005c960a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c9610  add esp, 0x30 
005c9613  push eax 
005c9614  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c961a  push eax 
005c961b  lea edx, [ebp - 0x70] 
005c961e  push edx 
005c961f  call edi 
005c9621  push eax 
005c9622  mov dword ptr [ebp - 0x3cc], ebx 
005c9628  mov ebx, dword ptr [ebp - 0x10c] 
005c962e  mov eax, dword ptr [ebp - 0x3cc] 
005c9634  push ebx 
005c9635  call dword ptr [eax + 0x64] 
005c9638  test eax, eax 
005c963a  jge 0x5c964b 
005c963c  push 0x64 
005c963e  push 0x40d8e0 
005c9643  push ebx 
005c9644  push eax 
005c9645  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c964b  lea ecx, [ebp - 0x74] 
005c964e  push ecx 
005c964f  lea edx, [ebp - 0x70] 
005c9652  push edx 
005c9653  lea eax, [ebp - 0x6c] 
005c9656  push eax 
005c9657  push 3 
005c9659  call dword ptr [0x5ea300] __vbaFreeObjList
005c965f  add esp, 0x10 
005c9662  lea ecx, [ebp - 0x94] 
005c9668  call dword ptr [0x5ea2d8] __vbaFreeVar
005c966e  mov ecx, dword ptr [esi] 
005c9670  push 0x40c928 
005c9675  push 0 
005c9677  push 4 
005c9679  push esi 
005c967a  call dword ptr [ecx + 0x368] 
005c9680  push eax 
005c9681  lea edx, [ebp - 0x6c] 
005c9684  push edx 
005c9685  call edi 
005c9687  push eax 
005c9688  lea eax, [ebp - 0x94] 
005c968e  push eax 
005c968f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c9695  add esp, 0x10 
005c9698  push eax 
005c9699  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c969f  push eax 
005c96a0  lea ecx, [ebp - 0x70] 
005c96a3  push ecx 
005c96a4  call edi 
005c96a6  mov ebx, eax 
005c96a8  lea eax, [ebp - 0x74] 
005c96ab  push eax 
005c96ac  lea ecx, [ebp - 0xa4] 
005c96b2  push ecx 
005c96b3  mov dword ptr [ebp - 0x9c], 1 
005c96bd  mov dword ptr [ebp - 0xa4], 2 
005c96c7  mov edx, dword ptr [ebx] 
005c96c9  push ebx 
005c96ca  call dword ptr [edx + 0x24] 
005c96cd  test eax, eax 
005c96cf  jge 0x5c96e0 
005c96d1  push 0x24 
005c96d3  push 0x40c928 
005c96d8  push ebx 
005c96d9  push eax 
005c96da  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c96e0  mov eax, dword ptr [ebp - 0x74] 
005c96e3  mov edx, dword ptr [eax] 
005c96e5  lea ecx, [ebp - 0x78] 
005c96e8  push ecx 
005c96e9  push eax 
005c96ea  mov ebx, eax 
005c96ec  call dword ptr [edx + 0x34] 
005c96ef  test eax, eax 
005c96f1  jge 0x5c9702 
005c96f3  push 0x34 
005c96f5  push 0x40c970 
005c96fa  push ebx 
005c96fb  push eax 
005c96fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c9702  mov eax, dword ptr [ebp - 0x78] 
005c9705  sub esp, 0x10 
005c9708  mov edx, esp 
005c970a  mov ecx, 9 
005c970f  mov dword ptr [edx], ecx 
005c9711  mov dword ptr [ebp - 0xb4], ecx 
005c9717  mov ecx, dword ptr [ebp - 0xb0] 
005c971d  mov dword ptr [edx + 4], ecx 
005c9720  mov ecx, dword ptr [esi] 
005c9722  mov dword ptr [edx + 8], eax 
005c9725  mov dword ptr [ebp - 0xac], eax 
005c972b  mov eax, dword ptr [ebp - 0xa8] 
005c9731  push 1 
005c9733  push esi 
005c9734  mov dword ptr [ebp - 0x78], 0 
005c973b  mov dword ptr [edx + 0xc], eax 
005c973e  call dword ptr [ecx + 0x35c] 
005c9744  push eax 
005c9745  lea edx, [ebp - 0x7c] 
005c9748  push edx 
005c9749  call edi 
005c974b  push eax 
005c974c  call dword ptr [0x5ea4fc] __vbaLateIdSt
005c9752  lea eax, [ebp - 0x7c] 
005c9755  push eax 
005c9756  lea ecx, [ebp - 0x74] 
005c9759  push ecx 
005c975a  lea edx, [ebp - 0x70] 
005c975d  push edx 
005c975e  lea eax, [ebp - 0x6c] 
005c9761  push eax 
005c9762  push 4 
005c9764  call dword ptr [0x5ea300] __vbaFreeObjList
005c976a  add esp, 0x14 
005c976d  lea ecx, [ebp - 0xb4] 
005c9773  push ecx 
005c9774  lea edx, [ebp - 0xa4] 
005c977a  push edx 
005c977b  lea eax, [ebp - 0x94] 
005c9781  push eax 
005c9782  push 3 
005c9784  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c978a  mov ecx, dword ptr [esi] 
005c978c  add esp, 0x10 
005c978f  push 0x40c928 
005c9794  push 0 
005c9796  push 4 
005c9798  push esi 
005c9799  call dword ptr [ecx + 0x364] 
005c979f  push eax 
005c97a0  lea edx, [ebp - 0x6c] 
005c97a3  push edx 
005c97a4  call edi 
005c97a6  push eax 
005c97a7  lea eax, [ebp - 0x94] 
005c97ad  push eax 
005c97ae  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c97b4  add esp, 0x10 
005c97b7  push eax 
005c97b8  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c97be  push eax 
005c97bf  lea ecx, [ebp - 0x70] 
005c97c2  push ecx 
005c97c3  call edi 
005c97c5  mov ebx, eax 
005c97c7  lea eax, [ebp - 0xa4] 
005c97cd  push eax 
005c97ce  mov dword ptr [ebp - 0x9c], 3 
005c97d8  mov dword ptr [ebp - 0xa4], 2 
005c97e2  mov edx, dword ptr [ebx] 
005c97e4  push ebx 
005c97e5  call dword ptr [edx + 0x3c] 
005c97e8  test eax, eax 
005c97ea  jge 0x5c97fb 
005c97ec  push 0x3c 
005c97ee  push 0x40c928 
005c97f3  push ebx 
005c97f4  push eax 
005c97f5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c97fb  lea ecx, [ebp - 0x70] 
005c97fe  push ecx 
005c97ff  lea edx, [ebp - 0x6c] 
005c9802  push edx 
005c9803  push 2 
005c9805  call dword ptr [0x5ea300] __vbaFreeObjList
005c980b  add esp, 0xc 
005c980e  lea eax, [ebp - 0xa4] 
005c9814  push eax 
005c9815  lea ecx, [ebp - 0x94] 
005c981b  push ecx 
005c981c  push 2 
005c981e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c9824  mov edx, dword ptr [esi] 
005c9826  add esp, 0xc 
005c9829  push 0 
005c982b  push 0xe 
005c982d  push esi 
005c982e  call dword ptr [edx + 0x35c] 
005c9834  push eax 
005c9835  lea eax, [ebp - 0x6c] 
005c9838  push eax 
005c9839  call edi 
005c983b  mov ebx, dword ptr [0x5ea3e4] 
005c9841  push eax 
005c9842  lea ecx, [ebp - 0x94] 
005c9848  push ecx 
005c9849  call ebx 
005c984b  mov edx, dword ptr [esi] 
005c984d  add esp, 0x10 
005c9850  push 0x40c928 
005c9855  push 0 
005c9857  push 4 
005c9859  push esi 
005c985a  call dword ptr [edx + 0x364] 
005c9860  push eax 
005c9861  lea eax, [ebp - 0x70] 
005c9864  push eax 
005c9865  call edi 
005c9867  push eax 
005c9868  lea ecx, [ebp - 0xa4] 
005c986e  push ecx 
005c986f  call ebx 
005c9871  add esp, 0x10 
005c9874  push eax 
005c9875  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c987b  push eax 
005c987c  lea edx, [ebp - 0x74] 
005c987f  push edx 
005c9880  call edi 
005c9882  mov ebx, eax 
005c9884  push 0x41138c 
005c9889  lea eax, [ebp - 0x94] 
005c988f  push eax 
005c9890  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c9896  mov dword ptr [ebp - 0xcc], eax 
005c989c  lea edx, [ebp - 0x78] 
005c989f  push edx 
005c98a0  lea eax, [ebp - 0xd4] 
005c98a6  push eax 
005c98a7  lea edx, [ebp - 0xc4] 
005c98ad  push edx 
005c98ae  lea eax, [ebp - 0xb4] 
005c98b4  push eax 
005c98b5  mov dword ptr [ebp - 0xd4], 9 
005c98bf  mov dword ptr [ebp - 0xbc], 0x80020004 
005c98c9  mov dword ptr [ebp - 0xc4], 0xa 
005c98d3  mov dword ptr [ebp - 0xac], 3 
005c98dd  mov dword ptr [ebp - 0xb4], 2 
005c98e7  mov ecx, dword ptr [ebx] 
005c98e9  push ebx 
005c98ea  call dword ptr [ecx + 0x2c] 
005c98ed  test eax, eax 
005c98ef  jge 0x5c9900 
005c98f1  push 0x2c 
005c98f3  push 0x40c928 
005c98f8  push ebx 
005c98f9  push eax 
005c98fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c9900  mov eax, dword ptr [ebp - 0x78] 
005c9903  push eax 
005c9904  lea ecx, [ebp - 0x58] 
005c9907  push ecx 
005c9908  mov dword ptr [ebp - 0x78], 0 
005c990f  call dword ptr [0x5ea478] __vbaVarSetObj
005c9915  lea edx, [ebp - 0x74] 
005c9918  push edx 
005c9919  lea eax, [ebp - 0x70] 
005c991c  push eax 
005c991d  lea ecx, [ebp - 0x6c] 
005c9920  push ecx 
005c9921  push 3 
005c9923  call dword ptr [0x5ea300] __vbaFreeObjList
005c9929  add esp, 0x10 
005c992c  lea edx, [ebp - 0xd4] 
005c9932  push edx 
005c9933  lea eax, [ebp - 0xc4] 
005c9939  push eax 
005c993a  lea ecx, [ebp - 0xb4] 
005c9940  push ecx 
005c9941  lea edx, [ebp - 0xa4] 
005c9947  push edx 
005c9948  lea eax, [ebp - 0x94] 
005c994e  push eax 
005c994f  push 5 
005c9951  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c9957  mov ecx, dword ptr [esi] 
005c9959  add esp, 0x18 
005c995c  push esi 
005c995d  call dword ptr [ecx + 0x308] 
005c9963  push eax 
005c9964  lea edx, [ebp - 0x74] 
005c9967  push edx 
005c9968  call edi 
005c996a  push 0x41138c 
005c996f  mov dword ptr [ebp - 0x10c], eax 
005c9975  mov edx, 2 
005c997a  mov dword ptr [ebp - 0xf4], edx 
005c9980  mov dword ptr [ebp - 0xe4], edx 
005c9986  sub esp, 0x10 
005c9989  mov ecx, 1 
005c998e  mov dword ptr [ebp - 0xdc], ecx 
005c9994  mov dword ptr [ebp - 0xec], 3 
005c999e  mov ebx, dword ptr [eax] 
005c99a0  mov eax, esp 
005c99a2  mov dword ptr [eax], edx 
005c99a4  mov edx, dword ptr [ebp - 0xe0] 
005c99aa  mov dword ptr [eax + 4], edx 
005c99ad  mov dword ptr [eax + 8], ecx 
005c99b0  mov ecx, dword ptr [ebp - 0xd8] 
005c99b6  mov dword ptr [eax + 0xc], ecx 
005c99b9  mov eax, dword ptr [ebp - 0xf4] 
005c99bf  mov ecx, dword ptr [ebp - 0xf0] 
005c99c5  sub esp, 0x10 
005c99c8  mov edx, esp 
005c99ca  mov dword ptr [edx], eax 
005c99cc  mov eax, dword ptr [ebp - 0xec] 
005c99d2  mov dword ptr [edx + 4], ecx 
005c99d5  mov ecx, dword ptr [ebp - 0xe8] 
005c99db  push 2 
005c99dd  mov dword ptr [edx + 8], eax 
005c99e0  push 6 
005c99e2  mov dword ptr [edx + 0xc], ecx 
005c99e5  mov edx, dword ptr [esi] 
005c99e7  push esi 
005c99e8  call dword ptr [edx + 0x364] 
005c99ee  push eax 
005c99ef  lea eax, [ebp - 0x6c] 
005c99f2  push eax 
005c99f3  call edi 
005c99f5  push eax 
005c99f6  lea ecx, [ebp - 0x94] 
005c99fc  push ecx 
005c99fd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c9a03  add esp, 0x30 
005c9a06  push eax 
005c9a07  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c9a0d  push eax 
005c9a0e  lea edx, [ebp - 0x70] 
005c9a11  push edx 
005c9a12  call edi 
005c9a14  push eax 
005c9a15  mov dword ptr [ebp - 0x3d0], ebx 
005c9a1b  mov ebx, dword ptr [ebp - 0x10c] 
005c9a21  mov eax, dword ptr [ebp - 0x3d0] 
005c9a27  push ebx 
005c9a28  call dword ptr [eax + 0x64] 
005c9a2b  test eax, eax 
005c9a2d  jge 0x5c9a3e 
005c9a2f  push 0x64 
005c9a31  push 0x40d8e0 
005c9a36  push ebx 
005c9a37  push eax 
005c9a38  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c9a3e  lea ecx, [ebp - 0x74] 
005c9a41  push ecx 
005c9a42  lea edx, [ebp - 0x70] 
005c9a45  push edx 
005c9a46  lea eax, [ebp - 0x6c] 
005c9a49  push eax 
005c9a4a  push 3 
005c9a4c  call dword ptr [0x5ea300] __vbaFreeObjList
005c9a52  add esp, 0x10 
005c9a55  lea ecx, [ebp - 0x94] 
005c9a5b  call dword ptr [0x5ea2d8] __vbaFreeVar
005c9a61  mov ecx, dword ptr [esi] 
005c9a63  push esi 
005c9a64  call dword ptr [ecx + 0x304] 
005c9a6a  push eax 
005c9a6b  lea edx, [ebp - 0x74] 
005c9a6e  push edx 
005c9a6f  call edi 
005c9a71  mov ebx, dword ptr [eax] 
005c9a73  push 0x41138c 
005c9a78  push 0 
005c9a7a  push 0xe 
005c9a7c  mov dword ptr [ebp - 0x10c], eax 
005c9a82  mov eax, dword ptr [esi] 
005c9a84  push esi 
005c9a85  call dword ptr [eax + 0x360] 
005c9a8b  push eax 
005c9a8c  lea ecx, [ebp - 0x6c] 
005c9a8f  push ecx 
005c9a90  call edi 
005c9a92  push eax 
005c9a93  lea edx, [ebp - 0x94] 
005c9a99  push edx 
005c9a9a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c9aa0  add esp, 0x10 
005c9aa3  push eax 
005c9aa4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005c9aaa  push eax 
005c9aab  lea eax, [ebp - 0x70] 
005c9aae  push eax 
005c9aaf  call edi 
005c9ab1  mov dword ptr [ebp - 0x3d4], ebx 
005c9ab7  mov ebx, dword ptr [ebp - 0x10c] 
005c9abd  mov ecx, dword ptr [ebp - 0x3d4] 
005c9ac3  push eax 
005c9ac4  push ebx 
005c9ac5  call dword ptr [ecx + 0x64] 
005c9ac8  test eax, eax 
005c9aca  jge 0x5c9adb 
005c9acc  push 0x64 
005c9ace  push 0x40d8e0 
005c9ad3  push ebx 
005c9ad4  push eax 
005c9ad5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c9adb  lea edx, [ebp - 0x74] 
005c9ade  push edx 
005c9adf  lea eax, [ebp - 0x70] 
005c9ae2  push eax 
005c9ae3  lea ecx, [ebp - 0x6c] 
005c9ae6  push ecx 
005c9ae7  push 3 
005c9ae9  call dword ptr [0x5ea300] __vbaFreeObjList
005c9aef  mov ebx, dword ptr [0x5ea2d8] 
005c9af5  add esp, 0x10 
005c9af8  lea ecx, [ebp - 0x94] 
005c9afe  call ebx 
005c9b00  mov edx, dword ptr [0x5e0074] 
005c9b06  push edx 
005c9b07  push 0x413024 
005c9b0c  call dword ptr [0x5ea318] __vbaStrCat
005c9b12  sub esp, 0x10 
005c9b15  mov edx, esp 
005c9b17  mov ecx, 8 
005c9b1c  mov dword ptr [edx], ecx 
005c9b1e  mov dword ptr [ebp - 0x94], ecx 
005c9b24  mov ecx, dword ptr [ebp - 0x90] 
005c9b2a  mov dword ptr [edx + 4], ecx 
005c9b2d  mov ecx, dword ptr [esi] 
005c9b2f  mov dword ptr [edx + 8], eax 
005c9b32  mov dword ptr [ebp - 0x8c], eax 
005c9b38  mov eax, dword ptr [ebp - 0x88] 
005c9b3e  push 0x15 
005c9b40  push esi 
005c9b41  mov dword ptr [edx + 0xc], eax 
005c9b44  call dword ptr [ecx + 0x34c] 
005c9b4a  push eax 
005c9b4b  lea edx, [ebp - 0x6c] 
005c9b4e  push edx 
005c9b4f  call edi 
005c9b51  push eax 
005c9b52  call dword ptr [0x5ea4fc] __vbaLateIdSt
005c9b58  lea ecx, [ebp - 0x6c] 
005c9b5b  call dword ptr [0x5ea514] __vbaFreeObj
005c9b61  lea ecx, [ebp - 0x94] 
005c9b67  call ebx 
005c9b69  mov eax, dword ptr [esi] 
005c9b6b  push 0 
005c9b6d  push 0x80010003 
005c9b72  push esi 
005c9b73  call dword ptr [eax + 0x34c] 
005c9b79  push eax 
005c9b7a  lea ecx, [ebp - 0x6c] 
005c9b7d  push ecx 
005c9b7e  call edi 
005c9b80  mov ebx, dword ptr [0x5ea3e4] 
005c9b86  push eax 
005c9b87  lea edx, [ebp - 0x94] 
005c9b8d  push edx 
005c9b8e  call ebx 
005c9b90  mov eax, dword ptr [esi] 
005c9b92  add esp, 0x10 
005c9b95  push 0 
005c9b97  push 0x80010004 
005c9b9c  push esi 
005c9b9d  call dword ptr [eax + 0x34c] 
005c9ba3  push eax 
005c9ba4  lea ecx, [ebp - 0x70] 
005c9ba7  push ecx 
005c9ba8  call edi 
005c9baa  push eax 
005c9bab  lea edx, [ebp - 0xa4] 
005c9bb1  push edx 
005c9bb2  call ebx 
005c9bb4  mov eax, dword ptr [esi] 
005c9bb6  add esp, 0x10 
005c9bb9  push 0 
005c9bbb  push 0x80010005 
005c9bc0  push esi 
005c9bc1  call dword ptr [eax + 0x34c] 
005c9bc7  push eax 
005c9bc8  lea ecx, [ebp - 0x74] 
005c9bcb  push ecx 
005c9bcc  call edi 
005c9bce  push eax 
005c9bcf  lea edx, [ebp - 0xb4] 
005c9bd5  push edx 
005c9bd6  call ebx 
005c9bd8  mov eax, dword ptr [esi] 
005c9bda  add esp, 0x10 
005c9bdd  push esi 
005c9bde  call dword ptr [eax + 0x2fc] 
005c9be4  push eax 
005c9be5  lea ecx, [ebp - 0x7c] 
005c9be8  push ecx 
005c9be9  call edi 
005c9beb  mov edx, dword ptr [esi] 
005c9bed  push 0 
005c9bef  push 0x80010006 
005c9bf4  push esi 
005c9bf5  mov ebx, eax 
005c9bf7  call dword ptr [edx + 0x34c] 
005c9bfd  push eax 
005c9bfe  lea eax, [ebp - 0x78] 
005c9c01  push eax 
005c9c02  call edi 
005c9c04  push eax 
005c9c05  lea ecx, [ebp - 0xc4] 
005c9c0b  push ecx 
005c9c0c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005c9c12  add esp, 0x10 
005c9c15  push eax 
005c9c16  call dword ptr [0x5ea3e0] __vbaR4Var
005c9c1c  fstp dword ptr [ebp - 0xfc] 
005c9c22  lea edx, [ebp - 0xb4] 
005c9c28  mov esi, 4 
005c9c2d  push edx 
005c9c2e  mov dword ptr [ebp - 0x104], esi 
005c9c34  call dword ptr [0x5ea3e0] __vbaR4Var
005c9c3a  fstp dword ptr [ebp - 0xec] 
005c9c40  lea eax, [ebp - 0xa4] 
005c9c46  push eax 
005c9c47  mov dword ptr [ebp - 0xf4], esi 
005c9c4d  call dword ptr [0x5ea3e0] __vbaR4Var
005c9c53  fstp dword ptr [ebp - 0xdc] 
005c9c59  mov edx, dword ptr [ebp - 0x104] 
005c9c5f  sub esp, 0x10 
005c9c62  mov ecx, esp 
005c9c64  mov dword ptr [ecx], edx 
005c9c66  mov edx, dword ptr [ebp - 0x100] 
005c9c6c  mov dword ptr [ecx + 4], edx 
005c9c6f  mov edx, dword ptr [ebp - 0xfc] 
005c9c75  mov dword ptr [ecx + 8], edx 
005c9c78  mov edx, dword ptr [ebp - 0xf8] 
005c9c7e  mov dword ptr [ecx + 0xc], edx 
005c9c81  mov edx, dword ptr [ebp - 0xf4] 
005c9c87  sub esp, 0x10 
005c9c8a  mov ecx, esp 
005c9c8c  mov dword ptr [ecx], edx 
005c9c8e  mov edx, dword ptr [ebp - 0xf0] 
005c9c94  mov dword ptr [ecx + 4], edx 
005c9c97  mov edx, dword ptr [ebp - 0xec] 
005c9c9d  mov dword ptr [ecx + 8], edx 
005c9ca0  mov edx, dword ptr [ebp - 0xe8] 
005c9ca6  mov dword ptr [ecx + 0xc], edx 
005c9ca9  mov edx, dword ptr [ebp - 0xe0] 
005c9caf  sub esp, 0x10 
005c9cb2  mov eax, esi 
005c9cb4  mov ecx, esp 
005c9cb6  mov dword ptr [ecx], eax 
005c9cb8  mov dword ptr [ebp - 0xe4], eax 
005c9cbe  mov eax, dword ptr [ebp - 0xdc] 
005c9cc4  mov edi, dword ptr [ebx] 
005c9cc6  mov dword ptr [ecx + 4], edx 
005c9cc9  mov edx, dword ptr [ebp - 0xd8] 
005c9ccf  mov dword ptr [ecx + 8], eax 
005c9cd2  lea eax, [ebp - 0x94] 
005c9cd8  push eax 
005c9cd9  mov dword ptr [ecx + 0xc], edx 
005c9cdc  call dword ptr [0x5ea3e0] __vbaR4Var
005c9ce2  push ecx 
005c9ce3  fstp dword ptr [esp] 
005c9ce6  push ebx 
005c9ce7  call dword ptr [edi + 0x268] 
005c9ced  test eax, eax 
005c9cef  jge 0x5c9d03 
005c9cf1  push 0x268 
005c9cf6  push 0x40d8e0 
005c9cfb  push ebx 
005c9cfc  push eax 
005c9cfd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005c9d03  lea ecx, [ebp - 0x7c] 
005c9d06  push ecx 
005c9d07  lea edx, [ebp - 0x78] 
005c9d0a  push edx 
005c9d0b  lea eax, [ebp - 0x74] 
005c9d0e  push eax 
005c9d0f  lea ecx, [ebp - 0x70] 
005c9d12  push ecx 
005c9d13  lea edx, [ebp - 0x6c] 
005c9d16  push edx 
005c9d17  push 5 
005c9d19  call dword ptr [0x5ea300] __vbaFreeObjList
005c9d1f  add esp, 0x18 
005c9d22  lea eax, [ebp - 0xc4] 
005c9d28  push eax 
005c9d29  lea ecx, [ebp - 0xb4] 
005c9d2f  push ecx 
005c9d30  lea edx, [ebp - 0xa4] 
005c9d36  push edx 
005c9d37  lea eax, [ebp - 0x94] 
005c9d3d  push eax 
005c9d3e  push esi 
005c9d3f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c9d45  add esp, 0x14 
005c9d48  mov dword ptr [ebp - 4], 0 
005c9d4f  wait  
005c9d50  push 0x5c9dfa 
005c9d55  jmp 0x5c9dcb 
005c9d57  lea ecx, [ebp - 0x68] 
005c9d5a  push ecx 
005c9d5b  lea edx, [ebp - 0x64] 
005c9d5e  push edx 
005c9d5f  lea eax, [ebp - 0x60] 
005c9d62  push eax 
005c9d63  lea ecx, [ebp - 0x5c] 
005c9d66  push ecx 
005c9d67  push 4 
005c9d69  call dword ptr [0x5ea484] __vbaFreeStrList
005c9d6f  add esp, 0x14 
005c9d72  lea edx, [ebp - 0x84] 
005c9d78  push edx 
005c9d79  lea eax, [ebp - 0x80] 
005c9d7c  push eax 
005c9d7d  lea ecx, [ebp - 0x7c] 
005c9d80  push ecx 
005c9d81  lea edx, [ebp - 0x78] 
005c9d84  push edx 
005c9d85  lea eax, [ebp - 0x74] 
005c9d88  push eax 
005c9d89  lea ecx, [ebp - 0x70] 
005c9d8c  push ecx 
005c9d8d  lea edx, [ebp - 0x6c] 
005c9d90  push edx 
005c9d91  push 7 
005c9d93  call dword ptr [0x5ea300] __vbaFreeObjList
005c9d99  add esp, 0x20 
005c9d9c  lea eax, [ebp - 0xd4] 
005c9da2  push eax 
005c9da3  lea ecx, [ebp - 0xc4] 
005c9da9  push ecx 
005c9daa  lea edx, [ebp - 0xb4] 
005c9db0  push edx 
005c9db1  lea eax, [ebp - 0xa4] 
005c9db7  push eax 
005c9db8  lea ecx, [ebp - 0x94] 
005c9dbe  push ecx 
005c9dbf  push 5 
005c9dc1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c9dc7  add esp, 0x18 
005c9dca  ret  
005c9dcb  lea edx, [ebp - 0x148] 
005c9dd1  push edx 
005c9dd2  lea eax, [ebp - 0x138] 
005c9dd8  push eax 
005c9dd9  push 2 
005c9ddb  call dword ptr [0x5ea2f0] __vbaFreeVarList
005c9de1  mov esi, dword ptr [0x5ea2d8] 
005c9de7  add esp, 0xc 
005c9dea  lea ecx, [ebp - 0x34] 
005c9ded  call esi 
005c9def  lea ecx, [ebp - 0x44] 
005c9df2  call esi 
005c9df4  lea ecx, [ebp - 0x58] 
005c9df7  jmp esi 
005c9df9  ret  
005c9dfa  mov eax, dword ptr [ebp + 8] 
005c9dfd  mov ecx, dword ptr [eax] 
005c9dff  push eax 
005c9e00  call dword ptr [ecx + 8] 
005c9e03  mov ecx, dword ptr [ebp - 0x14] 
005c9e06  mov eax, dword ptr [ebp - 4] 
005c9e09  pop edi 
005c9e0a  pop esi 
005c9e0b  mov dword ptr fs:[0], ecx 
005c9e12  pop ebx 
005c9e13  mov esp, ebp 
005c9e15  pop ebp 
005c9e16  ret 4 
005c9e19  jmp 0x40237c 
005c9e1e  call dword ptr [0x5ea458] __vbaErrorOverflow
005c9e24  nop  
005c9e25  nop  
005c9e26  nop  
005c9e27  nop  
005c9e28  nop  
005c9e29  nop  
005c9e2a  nop  
005c9e2b  nop  
005c9e2c  nop  
005c9e2d  nop  
005c9e2e  nop  
005c9e2f  nop  
