005b8ac0  push ebp 
005b8ac1  mov ebp, esp 
005b8ac3  sub esp, 0xc 
005b8ac6  push 0x402376 
005b8acb  mov eax, dword ptr fs:[0] 
005b8ad1  push eax 
005b8ad2  mov dword ptr fs:[0], esp 
005b8ad9  sub esp, 0x144 
005b8adf  mov eax, dword ptr [0x5e05b0] 
005b8ae4  push ebx 
005b8ae5  push esi 
005b8ae6  push edi 
005b8ae7  xor edi, edi 
005b8ae9  cmp eax, edi 
005b8aeb  mov dword ptr [ebp - 0xc], esp 
005b8aee  mov dword ptr [ebp - 8], 0x401ef0 
005b8af5  mov dword ptr [ebp - 0x24], edi 
005b8af8  mov dword ptr [ebp - 0x34], edi 
005b8afb  mov dword ptr [ebp - 0x38], edi 
005b8afe  mov dword ptr [ebp - 0x3c], edi 
005b8b01  mov dword ptr [ebp - 0x40], edi 
005b8b04  mov dword ptr [ebp - 0x44], edi 
005b8b07  mov dword ptr [ebp - 0x48], edi 
005b8b0a  mov dword ptr [ebp - 0x4c], edi 
005b8b0d  mov dword ptr [ebp - 0x50], edi 
005b8b10  mov dword ptr [ebp - 0x54], edi 
005b8b13  mov dword ptr [ebp - 0x58], edi 
005b8b16  mov dword ptr [ebp - 0x68], edi 
005b8b19  mov dword ptr [ebp - 0x78], edi 
005b8b1c  mov dword ptr [ebp - 0x88], edi 
005b8b22  mov dword ptr [ebp - 0x98], edi 
005b8b28  mov dword ptr [ebp - 0xa8], edi 
005b8b2e  mov dword ptr [ebp - 0xb8], edi 
005b8b34  mov dword ptr [ebp - 0xbc], edi 
005b8b3a  mov dword ptr [ebp - 0xf4], edi 
005b8b40  mov dword ptr [ebp - 0x104], edi 
005b8b46  mov dword ptr [ebp - 0x114], edi 
005b8b4c  mov dword ptr [ebp - 0x124], edi 
005b8b52  jne 0x5b8b69 
005b8b54  push 0x5e05b0 
005b8b59  push 0x40802c 
005b8b5e  call dword ptr [0x5ea460] __vbaNew2
005b8b64  mov eax, dword ptr [0x5e05b0] 
005b8b69  mov ecx, dword ptr [eax] 
005b8b6b  push eax 
005b8b6c  call dword ptr [ecx + 0x338] 
005b8b72  mov ebx, dword ptr [0x5ea358] 
005b8b78  push eax 
005b8b79  lea edx, [ebp - 0x44] 
005b8b7c  push edx 
005b8b7d  call ebx 
005b8b7f  mov esi, eax 
005b8b81  mov eax, dword ptr [esi] 
005b8b83  push edi 
005b8b84  push esi 
005b8b85  call dword ptr [eax + 0x8c] 
005b8b8b  cmp eax, edi 
005b8b8d  jge 0x5b8ba1 
005b8b8f  push 0x8c 
005b8b94  push 0x410a68 
005b8b99  push esi 
005b8b9a  push eax 
005b8b9b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8ba1  lea ecx, [ebp - 0x44] 
005b8ba4  call dword ptr [0x5ea514] __vbaFreeObj
005b8baa  mov eax, dword ptr [0x5e05b0] 
005b8baf  cmp eax, edi 
005b8bb1  jne 0x5b8bc8 
005b8bb3  push 0x5e05b0 
005b8bb8  push 0x40802c 
005b8bbd  call dword ptr [0x5ea460] __vbaNew2
005b8bc3  mov eax, dword ptr [0x5e05b0] 
005b8bc8  mov ecx, dword ptr [eax] 
005b8bca  push eax 
005b8bcb  call dword ptr [ecx + 0x308] 
005b8bd1  push eax 
005b8bd2  lea edx, [ebp - 0x44] 
005b8bd5  push edx 
005b8bd6  call ebx 
005b8bd8  mov esi, eax 
005b8bda  mov eax, dword ptr [esi] 
005b8bdc  push -1 
005b8bde  push esi 
005b8bdf  call dword ptr [eax + 0x9c] 
005b8be5  cmp eax, edi 
005b8be7  jge 0x5b8bfb 
005b8be9  push 0x9c 
005b8bee  push 0x4108fc 
005b8bf3  push esi 
005b8bf4  push eax 
005b8bf5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8bfb  lea ecx, [ebp - 0x44] 
005b8bfe  call dword ptr [0x5ea514] __vbaFreeObj
005b8c04  mov eax, dword ptr [0x5e05b0] 
005b8c09  cmp eax, edi 
005b8c0b  jne 0x5b8c22 
005b8c0d  push 0x5e05b0 
005b8c12  push 0x40802c 
005b8c17  call dword ptr [0x5ea460] __vbaNew2
005b8c1d  mov eax, dword ptr [0x5e05b0] 
005b8c22  mov ecx, dword ptr [eax] 
005b8c24  push eax 
005b8c25  call dword ptr [ecx + 0x368] 
005b8c2b  push eax 
005b8c2c  lea edx, [ebp - 0x44] 
005b8c2f  push edx 
005b8c30  call ebx 
005b8c32  mov esi, eax 
005b8c34  mov eax, dword ptr [esi] 
005b8c36  push edi 
005b8c37  push esi 
005b8c38  call dword ptr [eax + 0x8c] 
005b8c3e  cmp eax, edi 
005b8c40  jge 0x5b8c54 
005b8c42  push 0x8c 
005b8c47  push 0x40c980 
005b8c4c  push esi 
005b8c4d  push eax 
005b8c4e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8c54  lea ecx, [ebp - 0x44] 
005b8c57  call dword ptr [0x5ea514] __vbaFreeObj
005b8c5d  push 0x5e014c 
005b8c62  lea ecx, [ebp - 0x98] 
005b8c68  mov ebx, 0x412304 
005b8c6d  mov edi, 0x8008 
005b8c72  push ecx 
005b8c73  mov dword ptr [ebp - 0x90], ebx 
005b8c79  mov dword ptr [ebp - 0x98], edi 
005b8c7f  call dword ptr [0x5ea3c0] __vbaVarTstEq
005b8c85  test ax, ax 
005b8c88  mov eax, dword ptr [0x5e05b0] 
005b8c8d  je 0x5b8cd2 
005b8c8f  test eax, eax 
005b8c91  jne 0x5b8ca8 
005b8c93  push 0x5e05b0 
005b8c98  push 0x40802c 
005b8c9d  call dword ptr [0x5ea460] __vbaNew2
005b8ca3  mov eax, dword ptr [0x5e05b0] 
005b8ca8  mov edx, dword ptr [eax] 
005b8caa  push eax 
005b8cab  call dword ptr [edx + 0x348] 
005b8cb1  push eax 
005b8cb2  lea eax, [ebp - 0x44] 
005b8cb5  push eax 
005b8cb6  call dword ptr [0x5ea358] __vbaObjSet
005b8cbc  mov esi, eax 
005b8cbe  mov ecx, dword ptr [esi] 
005b8cc0  push 0x412318 
005b8cc5  push esi 
005b8cc6  call dword ptr [ecx + 0xb4] 
005b8ccc  test eax, eax 
005b8cce  jge 0x5b8d25 
005b8cd0  jmp 0x5b8d13 
005b8cd2  test eax, eax 
005b8cd4  jne 0x5b8ceb 
005b8cd6  push 0x5e05b0 
005b8cdb  push 0x40802c 
005b8ce0  call dword ptr [0x5ea460] __vbaNew2
005b8ce6  mov eax, dword ptr [0x5e05b0] 
005b8ceb  mov edx, dword ptr [eax] 
005b8ced  push eax 
005b8cee  call dword ptr [edx + 0x348] 
005b8cf4  push eax 
005b8cf5  lea eax, [ebp - 0x44] 
005b8cf8  push eax 
005b8cf9  call dword ptr [0x5ea358] __vbaObjSet
005b8cff  mov esi, eax 
005b8d01  mov ecx, dword ptr [esi] 
005b8d03  push 0x412328 
005b8d08  push esi 
005b8d09  call dword ptr [ecx + 0xb4] 
005b8d0f  test eax, eax 
005b8d11  jge 0x5b8d25 
005b8d13  push 0xb4 
005b8d18  push 0x40f0ec 
005b8d1d  push esi 
005b8d1e  push eax 
005b8d1f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8d25  lea ecx, [ebp - 0x44] 
005b8d28  call dword ptr [0x5ea514] __vbaFreeObj
005b8d2e  mov edx, dword ptr [ebp + 0xc] 
005b8d31  mov eax, dword ptr [edx] 
005b8d33  push eax 
005b8d34  push 0x4108f0 
005b8d39  call dword ptr [0x5ea3bc] __vbaStrCmp
005b8d3f  test eax, eax 
005b8d41  jne 0x5b918b 
005b8d47  push 0x5e063c 
005b8d4c  lea ecx, [ebp - 0x98] 
005b8d52  xor esi, esi 
005b8d54  push ecx 
005b8d55  mov dword ptr [ebp - 0x90], esi 
005b8d5b  mov dword ptr [ebp - 0x98], 0x8002 
005b8d65  call dword ptr [0x5ea2ac] __vbaVarTstGt
005b8d6b  test ax, ax 
005b8d6e  je 0x5b8e13 
005b8d74  lea edx, [ebp - 0x98] 
005b8d7a  mov ecx, 0x5e063c 
005b8d7f  mov dword ptr [ebp - 0x90], esi 
005b8d85  mov dword ptr [ebp - 0x98], 2 
005b8d8f  call dword ptr [0x5ea2cc] __vbaVarMove
005b8d95  mov edx, 0x40d580 
005b8d9a  lea ecx, [ebp - 0x38] 
005b8d9d  call dword ptr [0x5ea474] __vbaStrCopy
005b8da3  lea edx, [ebp - 0x38] 
005b8da6  push edx 
005b8da7  call 0x5b50f0 
005b8dac  lea ecx, [ebp - 0x38] 
005b8daf  call dword ptr [0x5ea510] __vbaFreeStr
005b8db5  mov eax, dword ptr [0x5e05b0] 
005b8dba  cmp eax, esi 
005b8dbc  jne 0x5b8dd3 
005b8dbe  push 0x5e05b0 
005b8dc3  push 0x40802c 
005b8dc8  call dword ptr [0x5ea460] __vbaNew2
005b8dce  mov eax, dword ptr [0x5e05b0] 
005b8dd3  mov ecx, dword ptr [eax] 
005b8dd5  push eax 
005b8dd6  call dword ptr [ecx + 0x338] 
005b8ddc  push eax 
005b8ddd  lea edx, [ebp - 0x44] 
005b8de0  push edx 
005b8de1  call dword ptr [0x5ea358] __vbaObjSet
005b8de7  mov esi, eax 
005b8de9  mov eax, dword ptr [esi] 
005b8deb  push 0 
005b8ded  push esi 
005b8dee  call dword ptr [eax + 0x8c] 
005b8df4  test eax, eax 
005b8df6  jge 0x5b8e0a 
005b8df8  push 0x8c 
005b8dfd  push 0x410a68 
005b8e02  push esi 
005b8e03  push eax 
005b8e04  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8e0a  lea ecx, [ebp - 0x44] 
005b8e0d  call dword ptr [0x5ea514] __vbaFreeObj
005b8e13  push 0x5e014c 
005b8e18  lea ecx, [ebp - 0x98] 
005b8e1e  push ecx 
005b8e1f  mov esi, 2 
005b8e24  mov dword ptr [ebp - 0x90], ebx 
005b8e2a  mov dword ptr [ebp - 0x98], edi 
005b8e30  call dword ptr [0x5ea49c] __vbaVarTstNe
005b8e36  test ax, ax 
005b8e39  je 0x5b8ef7 
005b8e3f  mov eax, dword ptr [0x5e0588] 
005b8e44  test eax, eax 
005b8e46  mov dword ptr [ebp - 0x90], 1 
005b8e50  mov dword ptr [ebp - 0x98], esi 
005b8e56  mov dword ptr [ebp - 0xa0], 0x64 
005b8e60  mov dword ptr [ebp - 0xa8], esi 
005b8e66  jne 0x5b8e7d 
005b8e68  push 0x5e0588 
005b8e6d  push 0x4090f8 
005b8e72  call dword ptr [0x5ea460] __vbaNew2
005b8e78  mov eax, dword ptr [0x5e0588] 
005b8e7d  mov ecx, dword ptr [ebp - 0x98] 
005b8e83  sub esp, 0x10 
005b8e86  mov edx, esp 
005b8e88  mov dword ptr [edx], ecx 
005b8e8a  mov ecx, dword ptr [ebp - 0x94] 
005b8e90  mov dword ptr [edx + 4], ecx 
005b8e93  mov ecx, dword ptr [ebp - 0x90] 
005b8e99  mov dword ptr [edx + 8], ecx 
005b8e9c  mov ecx, dword ptr [ebp - 0x8c] 
005b8ea2  mov dword ptr [edx + 0xc], ecx 
005b8ea5  mov ecx, dword ptr [ebp - 0xa8] 
005b8eab  sub esp, 0x10 
005b8eae  mov edx, esp 
005b8eb0  mov dword ptr [edx], ecx 
005b8eb2  mov ecx, dword ptr [ebp - 0xa4] 
005b8eb8  mov dword ptr [edx + 4], ecx 
005b8ebb  mov ecx, dword ptr [ebp - 0xa0] 
005b8ec1  mov dword ptr [edx + 8], ecx 
005b8ec4  mov ecx, dword ptr [ebp - 0x9c] 
005b8eca  push esi 
005b8ecb  push 5 
005b8ecd  mov dword ptr [edx + 0xc], ecx 
005b8ed0  mov edx, dword ptr [eax] 
005b8ed2  push eax 
005b8ed3  call dword ptr [edx + 0x34c] 
005b8ed9  push eax 
005b8eda  lea eax, [ebp - 0x44] 
005b8edd  push eax 
005b8ede  call dword ptr [0x5ea358] __vbaObjSet
005b8ee4  push eax 
005b8ee5  call dword ptr [0x5ea2e4] __vbaLateIdCall
005b8eeb  add esp, 0x2c 
005b8eee  lea ecx, [ebp - 0x44] 
005b8ef1  call dword ptr [0x5ea514] __vbaFreeObj
005b8ef7  lea ecx, [ebp - 0x98] 
005b8efd  push ecx 
005b8efe  lea edx, [ebp - 0xa8] 
005b8f04  push edx 
005b8f05  lea eax, [ebp - 0xb8] 
005b8f0b  push eax 
005b8f0c  lea ecx, [ebp - 0x104] 
005b8f12  push ecx 
005b8f13  lea edx, [ebp - 0xf4] 
005b8f19  push edx 
005b8f1a  lea eax, [ebp - 0x34] 
005b8f1d  push eax 
005b8f1e  mov dword ptr [ebp - 0x90], 1 
005b8f28  mov dword ptr [ebp - 0x98], esi 
005b8f2e  mov dword ptr [ebp - 0xa0], 3 
005b8f38  mov dword ptr [ebp - 0xa8], esi 
005b8f3e  mov dword ptr [ebp - 0xb0], 0 
005b8f48  mov dword ptr [ebp - 0xb8], esi 
005b8f4e  call dword ptr [0x5ea340] __vbaVarForInit
005b8f54  mov edi, dword ptr [0x5ea508] 
005b8f5a  test eax, eax 
005b8f5c  je 0x5b9010 
005b8f62  mov eax, dword ptr [0x5e05b0] 
005b8f67  test eax, eax 
005b8f69  jne 0x5b8f80 
005b8f6b  push 0x5e05b0 
005b8f70  push 0x40802c 
005b8f75  call dword ptr [0x5ea460] __vbaNew2
005b8f7b  mov eax, dword ptr [0x5e05b0] 
005b8f80  mov ecx, dword ptr [eax] 
005b8f82  push eax 
005b8f83  call dword ptr [ecx + 0x31c] 
005b8f89  push eax 
005b8f8a  lea edx, [ebp - 0x44] 
005b8f8d  push edx 
005b8f8e  call dword ptr [0x5ea358] __vbaObjSet
005b8f94  mov esi, eax 
005b8f96  mov ebx, dword ptr [esi] 
005b8f98  lea eax, [ebp - 0x48] 
005b8f9b  push eax 
005b8f9c  lea ecx, [ebp - 0x34] 
005b8f9f  push ecx 
005b8fa0  call dword ptr [0x5ea450] __vbaI2Var
005b8fa6  push eax 
005b8fa7  push esi 
005b8fa8  call dword ptr [ebx + 0x40] 
005b8fab  test eax, eax 
005b8fad  jge 0x5b8fbe 
005b8faf  push 0x40 
005b8fb1  push 0x40dadc 
005b8fb6  push esi 
005b8fb7  push eax 
005b8fb8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8fbe  mov eax, dword ptr [ebp - 0x48] 
005b8fc1  mov edx, dword ptr [eax] 
005b8fc3  push 0 
005b8fc5  push eax 
005b8fc6  mov esi, eax 
005b8fc8  call dword ptr [edx + 0x9c] 
005b8fce  test eax, eax 
005b8fd0  jge 0x5b8fe4 
005b8fd2  push 0x9c 
005b8fd7  push 0x40d8e0 
005b8fdc  push esi 
005b8fdd  push eax 
005b8fde  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b8fe4  lea eax, [ebp - 0x48] 
005b8fe7  push eax 
005b8fe8  lea ecx, [ebp - 0x44] 
005b8feb  push ecx 
005b8fec  push 2 
005b8fee  call dword ptr [0x5ea300] __vbaFreeObjList
005b8ff4  add esp, 0xc 
005b8ff7  lea edx, [ebp - 0x104] 
005b8ffd  push edx 
005b8ffe  lea eax, [ebp - 0xf4] 
005b9004  push eax 
005b9005  lea ecx, [ebp - 0x34] 
005b9008  push ecx 
005b9009  call edi 
005b900b  jmp 0x5b8f5a 
005b9010  lea edx, [ebp - 0xbc] 
005b9016  push edx 
005b9017  mov dword ptr [ebp - 0xbc], 0xffffffff 
005b9021  call 0x5c0af0 
005b9026  mov eax, dword ptr [0x5e05b0] 
005b902b  test eax, eax 
005b902d  jne 0x5b9044 
005b902f  push 0x5e05b0 
005b9034  push 0x40802c 
005b9039  call dword ptr [0x5ea460] __vbaNew2
005b903f  mov eax, dword ptr [0x5e05b0] 
005b9044  mov ecx, dword ptr [eax] 
005b9046  push eax 
005b9047  call dword ptr [ecx + 0x348] 
005b904d  mov ebx, dword ptr [0x5ea358] 
005b9053  push eax 
005b9054  lea edx, [ebp - 0x44] 
005b9057  push edx 
005b9058  call ebx 
005b905a  mov esi, eax 
005b905c  mov eax, dword ptr [esi] 
005b905e  push esi 
005b905f  call dword ptr [eax + 0x1dc] 
005b9065  test eax, eax 
005b9067  jge 0x5b907b 
005b9069  push 0x1dc 
005b906e  push 0x40f0ec 
005b9073  push esi 
005b9074  push eax 
005b9075  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b907b  mov edi, dword ptr [0x5ea514] 
005b9081  lea ecx, [ebp - 0x44] 
005b9084  call edi 
005b9086  push 0x5e06e4 
005b908b  lea ecx, [ebp - 0x98] 
005b9091  xor esi, esi 
005b9093  push ecx 
005b9094  mov dword ptr [ebp - 0x90], esi 
005b909a  mov dword ptr [ebp - 0x98], 0x8002 
005b90a4  call dword ptr [0x5ea388] __vbaVarTstLt
005b90aa  test ax, ax 
005b90ad  je 0x5b90d0 
005b90af  lea edx, [ebp - 0x98] 
005b90b5  mov ecx, 0x5e06e4 
005b90ba  mov dword ptr [ebp - 0x90], esi 
005b90c0  mov dword ptr [ebp - 0x98], 2 
005b90ca  call dword ptr [0x5ea2cc] __vbaVarMove
005b90d0  mov eax, dword ptr [0x5e05b0] 
005b90d5  cmp eax, esi 
005b90d7  jne 0x5b90ee 
005b90d9  push 0x5e05b0 
005b90de  push 0x40802c 
005b90e3  call dword ptr [0x5ea460] __vbaNew2
005b90e9  mov eax, dword ptr [0x5e05b0] 
005b90ee  mov edx, dword ptr [eax] 
005b90f0  push eax 
005b90f1  call dword ptr [edx + 0x348] 
005b90f7  push eax 
005b90f8  lea eax, [ebp - 0x44] 
005b90fb  push eax 
005b90fc  call ebx 
005b90fe  lea edx, [ebp - 0xbc] 
005b9104  mov esi, eax 
005b9106  mov ecx, dword ptr [esi] 
005b9108  push edx 
005b9109  push esi 
005b910a  call dword ptr [ecx + 0xe8] 
005b9110  test eax, eax 
005b9112  jge 0x5b9126 
005b9114  push 0xe8 
005b9119  push 0x40f0ec 
005b911e  push esi 
005b911f  push eax 
005b9120  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b9126  mov ax, word ptr [ebp - 0xbc] 
005b912d  sub ax, 4 
005b9131  jo 0x5ba26f 
005b9137  lea edx, [ebp - 0x98] 
005b913d  mov ecx, 0x5e06f4 
005b9142  mov word ptr [ebp - 0x90], ax 
005b9149  mov dword ptr [ebp - 0x98], 2 
005b9153  call dword ptr [0x5ea2cc] __vbaVarMove
005b9159  lea ecx, [ebp - 0x44] 
005b915c  call edi 
005b915e  mov edx, 0x412338 
005b9163  lea ecx, [ebp - 0x38] 
005b9166  call dword ptr [0x5ea474] __vbaStrCopy
005b916c  lea ecx, [ebp - 0x38] 
005b916f  push ecx 
005b9170  lea edx, [ebp - 0x68] 
005b9173  push edx 
005b9174  call 0x5b8ac0 
005b9179  lea ecx, [ebp - 0x38] 
005b917c  call dword ptr [0x5ea510] __vbaFreeStr
005b9182  lea ecx, [ebp - 0x68] 
005b9185  call dword ptr [0x5ea2d8] __vbaFreeVar
005b918b  mov eax, dword ptr [ebp + 0xc] 
005b918e  mov ecx, dword ptr [eax] 
005b9190  push ecx 
005b9191  push 0x412338 
005b9196  call dword ptr [0x5ea3bc] __vbaStrCmp
005b919c  test eax, eax 
005b919e  jne 0x5b95dd 
005b91a4  mov eax, 2 
005b91a9  mov dword ptr [ebp - 0x98], eax 
005b91af  mov dword ptr [ebp - 0xa8], eax 
005b91b5  mov dword ptr [ebp - 0xb8], eax 
005b91bb  lea edx, [ebp - 0x98] 
005b91c1  push edx 
005b91c2  lea eax, [ebp - 0xa8] 
005b91c8  push eax 
005b91c9  lea ecx, [ebp - 0xb8] 
005b91cf  push ecx 
005b91d0  lea edx, [ebp - 0x124] 
005b91d6  push edx 
005b91d7  lea eax, [ebp - 0x114] 
005b91dd  push eax 
005b91de  lea ecx, [ebp - 0x34] 
005b91e1  push ecx 
005b91e2  mov dword ptr [ebp - 0x90], 1 
005b91ec  mov dword ptr [ebp - 0xa0], 3 
005b91f6  mov dword ptr [ebp - 0xb0], 0 
005b9200  call dword ptr [0x5ea340] __vbaVarForInit
005b9206  mov ebx, dword ptr [0x5ea4b0] 
005b920c  test eax, eax 
005b920e  je 0x5b95e3 
005b9214  push 0x5e06e4 
005b9219  lea edx, [ebp - 0x34] 
005b921c  push edx 
005b921d  lea eax, [ebp - 0x68] 
005b9220  push eax 
005b9221  mov dword ptr [ebp - 0x90], 3 
005b922b  mov dword ptr [ebp - 0x98], 2 
005b9235  call ebx 
005b9237  push eax 
005b9238  push 0x5e06f4 
005b923d  lea ecx, [ebp - 0x98] 
005b9243  push ecx 
005b9244  lea edx, [ebp - 0x78] 
005b9247  push edx 
005b9248  call ebx 
005b924a  push eax 
005b924b  call dword ptr [0x5ea2ac] __vbaVarTstGt
005b9251  mov si, ax 
005b9254  lea eax, [ebp - 0x78] 
005b9257  push eax 
005b9258  lea ecx, [ebp - 0x68] 
005b925b  push ecx 
005b925c  push 2 
005b925e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b9264  mov eax, dword ptr [0x5e05b0] 
005b9269  add esp, 0xc 
005b926c  test si, si 
005b926f  je 0x5b930a 
005b9275  test eax, eax 
005b9277  jne 0x5b928e 
005b9279  push 0x5e05b0 
005b927e  push 0x40802c 
005b9283  call dword ptr [0x5ea460] __vbaNew2
005b9289  mov eax, dword ptr [0x5e05b0] 
005b928e  mov edx, dword ptr [eax] 
005b9290  push eax 
005b9291  call dword ptr [edx + 0x31c] 
005b9297  push eax 
005b9298  lea eax, [ebp - 0x44] 
005b929b  push eax 
005b929c  call dword ptr [0x5ea358] __vbaObjSet
005b92a2  lea ecx, [ebp - 0x48] 
005b92a5  push ecx 
005b92a6  lea edx, [ebp - 0x34] 
005b92a9  mov esi, eax 
005b92ab  mov edi, dword ptr [esi] 
005b92ad  push edx 
005b92ae  call dword ptr [0x5ea450] __vbaI2Var
005b92b4  push eax 
005b92b5  push esi 
005b92b6  call dword ptr [edi + 0x40] 
005b92b9  test eax, eax 
005b92bb  jge 0x5b92cc 
005b92bd  push 0x40 
005b92bf  push 0x40dadc 
005b92c4  push esi 
005b92c5  push eax 
005b92c6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b92cc  mov eax, dword ptr [ebp - 0x48] 
005b92cf  mov ecx, dword ptr [eax] 
005b92d1  push 0 
005b92d3  push eax 
005b92d4  mov esi, eax 
005b92d6  call dword ptr [ecx + 0x9c] 
005b92dc  test eax, eax 
005b92de  jge 0x5b92f2 
005b92e0  push 0x9c 
005b92e5  push 0x40d8e0 
005b92ea  push esi 
005b92eb  push eax 
005b92ec  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b92f2  lea edx, [ebp - 0x48] 
005b92f5  push edx 
005b92f6  lea eax, [ebp - 0x44] 
005b92f9  push eax 
005b92fa  push 2 
005b92fc  call dword ptr [0x5ea300] __vbaFreeObjList
005b9302  add esp, 0xc 
005b9305  jmp 0x5b95c0 
005b930a  test eax, eax 
005b930c  jne 0x5b9323 
005b930e  push 0x5e05b0 
005b9313  push 0x40802c 
005b9318  call dword ptr [0x5ea460] __vbaNew2
005b931e  mov eax, dword ptr [0x5e05b0] 
005b9323  mov ecx, dword ptr [eax] 
005b9325  push eax 
005b9326  call dword ptr [ecx + 0x31c] 
005b932c  mov ebx, dword ptr [0x5ea358] 
005b9332  push eax 
005b9333  lea edx, [ebp - 0x50] 
005b9336  push edx 
005b9337  call ebx 
005b9339  mov esi, eax 
005b933b  mov edi, dword ptr [esi] 
005b933d  lea eax, [ebp - 0x54] 
005b9340  push eax 
005b9341  lea ecx, [ebp - 0x34] 
005b9344  push ecx 
005b9345  call dword ptr [0x5ea450] __vbaI2Var
005b934b  push eax 
005b934c  push esi 
005b934d  call dword ptr [edi + 0x40] 
005b9350  test eax, eax 
005b9352  jge 0x5b9363 
005b9354  push 0x40 
005b9356  push 0x40dadc 
005b935b  push esi 
005b935c  push eax 
005b935d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b9363  mov eax, dword ptr [0x5e136c] 
005b9368  test eax, eax 
005b936a  mov edx, dword ptr [ebp - 0x54] 
005b936d  mov dword ptr [ebp - 0xe0], edx 
005b9373  jne 0x5b9385 
005b9375  push 0x5e136c 
005b937a  push 0x40c8e8 
005b937f  call dword ptr [0x5ea460] __vbaNew2
005b9385  mov eax, dword ptr [0x5e05b0] 
005b938a  test eax, eax 
005b938c  mov edi, dword ptr [0x5e136c] 
005b9392  jne 0x5b93a9 
005b9394  push 0x5e05b0 
005b9399  push 0x40802c 
005b939e  call dword ptr [0x5ea460] __vbaNew2
005b93a4  mov eax, dword ptr [0x5e05b0] 
005b93a9  mov ecx, dword ptr [eax] 
005b93ab  push eax 
005b93ac  call dword ptr [ecx + 0x348] 
005b93b2  push eax 
005b93b3  lea edx, [ebp - 0x44] 
005b93b6  push edx 
005b93b7  call ebx 
005b93b9  lea ecx, [ebp - 0x38] 
005b93bc  mov esi, eax 
005b93be  mov eax, dword ptr [esi] 
005b93c0  push ecx 
005b93c1  push esi 
005b93c2  call dword ptr [eax + 0xa8] 
005b93c8  test eax, eax 
005b93ca  jge 0x5b93de 
005b93cc  push 0xa8 
005b93d1  push 0x40f0ec 
005b93d6  push esi 
005b93d7  push eax 
005b93d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b93de  mov eax, dword ptr [0x5e05b0] 
005b93e3  test eax, eax 
005b93e5  jne 0x5b93fc 
005b93e7  push 0x5e05b0 
005b93ec  push 0x40802c 
005b93f1  call dword ptr [0x5ea460] __vbaNew2
005b93f7  mov eax, dword ptr [0x5e05b0] 
005b93fc  mov edx, dword ptr [eax] 
005b93fe  push eax 
005b93ff  call dword ptr [edx + 0x348] 
005b9405  push eax 
005b9406  lea eax, [ebp - 0x48] 
005b9409  push eax 
005b940a  call ebx 
005b940c  lea ecx, [ebp - 0x3c] 
005b940f  push ecx 
005b9410  push 0x5e06e4 
005b9415  mov esi, eax 
005b9417  mov ebx, dword ptr [esi] 
005b9419  lea edx, [ebp - 0x34] 
005b941c  push edx 
005b941d  lea eax, [ebp - 0x68] 
005b9420  push eax 
005b9421  call dword ptr [0x5ea4b0] __vbaVarAdd
005b9427  push eax 
005b9428  call dword ptr [0x5ea450] __vbaI2Var
005b942e  push eax 
005b942f  push esi 
005b9430  call dword ptr [ebx + 0xf8] 
005b9436  test eax, eax 
005b9438  jge 0x5b9450 
005b943a  mov ebx, dword ptr [0x5ea324] 
005b9440  push 0xf8 
005b9445  push 0x40f0ec 
005b944a  push esi 
005b944b  push eax 
005b944c  call ebx 
005b944e  jmp 0x5b9456 
005b9450  mov ebx, dword ptr [0x5ea324] 
005b9456  mov ecx, dword ptr [ebp - 0x38] 
005b9459  mov esi, dword ptr [0x5ea318] 
005b945f  push ecx 
005b9460  push 0x410eec 
005b9465  call esi 
005b9467  mov edx, eax 
005b9469  lea ecx, [ebp - 0x40] 
005b946c  call dword ptr [0x5ea4e8] __vbaStrMove
005b9472  mov edx, dword ptr [ebp - 0x3c] 
005b9475  push eax 
005b9476  push edx 
005b9477  call esi 
005b9479  lea esi, [ebp - 0x4c] 
005b947c  push esi 
005b947d  sub esp, 0x10 
005b9480  mov ecx, 8 
005b9485  mov esi, esp 
005b9487  mov dword ptr [esi], ecx 
005b9489  mov dword ptr [ebp - 0x78], ecx 
005b948c  mov ecx, dword ptr [ebp - 0x74] 
005b948f  mov dword ptr [esi + 4], ecx 
005b9492  mov dword ptr [ebp - 0x70], eax 
005b9495  mov edx, dword ptr [edi] 
005b9497  mov dword ptr [esi + 8], eax 
005b949a  mov eax, dword ptr [ebp - 0x6c] 
005b949d  push edi 
005b949e  mov dword ptr [esi + 0xc], eax 
005b94a1  call dword ptr [edx + 0x3c] 
005b94a4  test eax, eax 
005b94a6  jge 0x5b94b3 
005b94a8  push 0x3c 
005b94aa  push 0x40c8d8 
005b94af  push edi 
005b94b0  push eax 
005b94b1  call ebx 
005b94b3  mov eax, dword ptr [ebp - 0x4c] 
005b94b6  mov esi, dword ptr [ebp - 0xe0] 
005b94bc  push eax 
005b94bd  lea ecx, [ebp - 0x58] 
005b94c0  mov dword ptr [ebp - 0x4c], 0 
005b94c7  mov edi, dword ptr [esi] 
005b94c9  push ecx 
005b94ca  call dword ptr [0x5ea358] __vbaObjSet
005b94d0  push eax 
005b94d1  push esi 
005b94d2  call dword ptr [edi + 0x64] 
005b94d5  test eax, eax 
005b94d7  jge 0x5b94e4 
005b94d9  push 0x64 
005b94db  push 0x40d8e0 
005b94e0  push esi 
005b94e1  push eax 
005b94e2  call ebx 
005b94e4  lea edx, [ebp - 0x3c] 
005b94e7  push edx 
005b94e8  lea eax, [ebp - 0x40] 
005b94eb  push eax 
005b94ec  lea ecx, [ebp - 0x38] 
005b94ef  push ecx 
005b94f0  push 3 
005b94f2  call dword ptr [0x5ea484] __vbaFreeStrList
005b94f8  add esp, 0x10 
005b94fb  lea edx, [ebp - 0x54] 
005b94fe  push edx 
005b94ff  lea eax, [ebp - 0x58] 
005b9502  push eax 
005b9503  lea ecx, [ebp - 0x50] 
005b9506  push ecx 
005b9507  lea edx, [ebp - 0x48] 
005b950a  push edx 
005b950b  lea eax, [ebp - 0x44] 
005b950e  push eax 
005b950f  push 5 
005b9511  call dword ptr [0x5ea300] __vbaFreeObjList
005b9517  add esp, 0x18 
005b951a  lea ecx, [ebp - 0x78] 
005b951d  push ecx 
005b951e  lea edx, [ebp - 0x68] 
005b9521  push edx 
005b9522  push 2 
005b9524  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b952a  mov eax, dword ptr [0x5e05b0] 
005b952f  add esp, 0xc 
005b9532  test eax, eax 
005b9534  jne 0x5b954b 
005b9536  push 0x5e05b0 
005b953b  push 0x40802c 
005b9540  call dword ptr [0x5ea460] __vbaNew2
005b9546  mov eax, dword ptr [0x5e05b0] 
005b954b  mov ecx, dword ptr [eax] 
005b954d  push eax 
005b954e  call dword ptr [ecx + 0x31c] 
005b9554  push eax 
005b9555  lea edx, [ebp - 0x44] 
005b9558  push edx 
005b9559  call dword ptr [0x5ea358] __vbaObjSet
005b955f  mov esi, eax 
005b9561  mov edi, dword ptr [esi] 
005b9563  lea eax, [ebp - 0x48] 
005b9566  push eax 
005b9567  lea ecx, [ebp - 0x34] 
005b956a  push ecx 
005b956b  call dword ptr [0x5ea450] __vbaI2Var
005b9571  push eax 
005b9572  push esi 
005b9573  call dword ptr [edi + 0x40] 
005b9576  test eax, eax 
005b9578  jge 0x5b9585 
005b957a  push 0x40 
005b957c  push 0x40dadc 
005b9581  push esi 
005b9582  push eax 
005b9583  call ebx 
005b9585  mov eax, dword ptr [ebp - 0x48] 
005b9588  mov edx, dword ptr [eax] 
005b958a  push -1 
005b958c  push eax 
005b958d  mov esi, eax 
005b958f  call dword ptr [edx + 0x9c] 
005b9595  test eax, eax 
005b9597  jge 0x5b95a7 
005b9599  push 0x9c 
005b959e  push 0x40d8e0 
005b95a3  push esi 
005b95a4  push eax 
005b95a5  call ebx 
005b95a7  lea eax, [ebp - 0x48] 
005b95aa  push eax 
005b95ab  lea ecx, [ebp - 0x44] 
005b95ae  push ecx 
005b95af  push 2 
005b95b1  call dword ptr [0x5ea300] __vbaFreeObjList
005b95b7  mov ebx, dword ptr [0x5ea4b0] 
005b95bd  add esp, 0xc 
005b95c0  lea edx, [ebp - 0x124] 
005b95c6  push edx 
005b95c7  lea eax, [ebp - 0x114] 
005b95cd  push eax 
005b95ce  lea ecx, [ebp - 0x34] 
005b95d1  push ecx 
005b95d2  call dword ptr [0x5ea508] __vbaVarForNext
005b95d8  jmp 0x5b920c 
005b95dd  mov ebx, dword ptr [0x5ea4b0] 
005b95e3  mov edx, dword ptr [ebp + 0xc] 
005b95e6  mov eax, dword ptr [edx] 
005b95e8  push eax 
005b95e9  push 0x410ab8 
005b95ee  call dword ptr [0x5ea3bc] __vbaStrCmp
005b95f4  test eax, eax 
005b95f6  jne 0x5b9ba7 
005b95fc  push 0x5e06e4 
005b9601  push 0x5e06f4 
005b9606  call dword ptr [0x5ea388] __vbaVarTstLt
005b960c  test ax, ax 
005b960f  je 0x5b9ba7 
005b9615  push 0x5e06e4 
005b961a  lea ecx, [ebp - 0x98] 
005b9620  push ecx 
005b9621  lea edx, [ebp - 0x68] 
005b9624  push edx 
005b9625  mov dword ptr [ebp - 0x90], 1 
005b962f  mov dword ptr [ebp - 0x98], 2 
005b9639  call ebx 
005b963b  mov edx, eax 
005b963d  mov ecx, 0x5e06e4 
005b9642  call dword ptr [0x5ea2cc] __vbaVarMove
005b9648  mov eax, dword ptr [0x5e05b0] 
005b964d  test eax, eax 
005b964f  jne 0x5b9666 
005b9651  push 0x5e05b0 
005b9656  push 0x40802c 
005b965b  call dword ptr [0x5ea460] __vbaNew2
005b9661  mov eax, dword ptr [0x5e05b0] 
005b9666  mov ecx, dword ptr [eax] 
005b9668  push eax 
005b9669  call dword ptr [ecx + 0x31c] 
005b966f  push eax 
005b9670  lea edx, [ebp - 0x50] 
005b9673  push edx 
005b9674  call dword ptr [0x5ea358] __vbaObjSet
005b967a  lea ecx, [ebp - 0x54] 
005b967d  push ecx 
005b967e  mov esi, eax 
005b9680  mov eax, dword ptr [esi] 
005b9682  push 0 
005b9684  push esi 
005b9685  call dword ptr [eax + 0x40] 
005b9688  test eax, eax 
005b968a  jge 0x5b969f 
005b968c  mov ebx, dword ptr [0x5ea324] 
005b9692  push 0x40 
005b9694  push 0x40dadc 
005b9699  push esi 
005b969a  push eax 
005b969b  call ebx 
005b969d  jmp 0x5b96a5 
005b969f  mov ebx, dword ptr [0x5ea324] 
005b96a5  mov eax, dword ptr [0x5e05b0] 
005b96aa  test eax, eax 
005b96ac  mov edi, dword ptr [ebp - 0x54] 
005b96af  jne 0x5b96c6 
005b96b1  push 0x5e05b0 
005b96b6  push 0x40802c 
005b96bb  call dword ptr [0x5ea460] __vbaNew2
005b96c1  mov eax, dword ptr [0x5e05b0] 
005b96c6  mov edx, dword ptr [eax] 
005b96c8  push eax 
005b96c9  call dword ptr [edx + 0x31c] 
005b96cf  push eax 
005b96d0  lea eax, [ebp - 0x44] 
005b96d3  push eax 
005b96d4  call dword ptr [0x5ea358] __vbaObjSet
005b96da  lea edx, [ebp - 0x48] 
005b96dd  push edx 
005b96de  mov esi, eax 
005b96e0  mov ecx, dword ptr [esi] 
005b96e2  push 1 
005b96e4  push esi 
005b96e5  call dword ptr [ecx + 0x40] 
005b96e8  test eax, eax 
005b96ea  jge 0x5b96f7 
005b96ec  push 0x40 
005b96ee  push 0x40dadc 
005b96f3  push esi 
005b96f4  push eax 
005b96f5  call ebx 
005b96f7  mov eax, dword ptr [ebp - 0x48] 
005b96fa  mov ecx, dword ptr [eax] 
005b96fc  lea edx, [ebp - 0x4c] 
005b96ff  push edx 
005b9700  push eax 
005b9701  mov esi, eax 
005b9703  call dword ptr [ecx + 0x60] 
005b9706  test eax, eax 
005b9708  jge 0x5b9715 
005b970a  push 0x60 
005b970c  push 0x40d8e0 
005b9711  push esi 
005b9712  push eax 
005b9713  call ebx 
005b9715  mov eax, dword ptr [ebp - 0x4c] 
005b9718  push eax 
005b9719  lea eax, [ebp - 0x58] 
005b971c  mov dword ptr [ebp - 0x4c], 0 
005b9723  mov esi, dword ptr [edi] 
005b9725  push eax 
005b9726  call dword ptr [0x5ea358] __vbaObjSet
005b972c  push eax 
005b972d  push edi 
005b972e  call dword ptr [esi + 0x64] 
005b9731  test eax, eax 
005b9733  jge 0x5b9740 
005b9735  push 0x64 
005b9737  push 0x40d8e0 
005b973c  push edi 
005b973d  push eax 
005b973e  call ebx 
005b9740  lea ecx, [ebp - 0x54] 
005b9743  push ecx 
005b9744  lea edx, [ebp - 0x58] 
005b9747  push edx 
005b9748  lea eax, [ebp - 0x50] 
005b974b  push eax 
005b974c  lea ecx, [ebp - 0x48] 
005b974f  push ecx 
005b9750  lea edx, [ebp - 0x44] 
005b9753  push edx 
005b9754  push 5 
005b9756  call dword ptr [0x5ea300] __vbaFreeObjList
005b975c  mov eax, dword ptr [0x5e05b0] 
005b9761  add esp, 0x18 
005b9764  test eax, eax 
005b9766  jne 0x5b977d 
005b9768  push 0x5e05b0 
005b976d  push 0x40802c 
005b9772  call dword ptr [0x5ea460] __vbaNew2
005b9778  mov eax, dword ptr [0x5e05b0] 
005b977d  mov ecx, dword ptr [eax] 
005b977f  push eax 
005b9780  call dword ptr [ecx + 0x31c] 
005b9786  push eax 
005b9787  lea edx, [ebp - 0x50] 
005b978a  push edx 
005b978b  call dword ptr [0x5ea358] __vbaObjSet
005b9791  lea ecx, [ebp - 0x54] 
005b9794  push ecx 
005b9795  mov esi, eax 
005b9797  mov eax, dword ptr [esi] 
005b9799  push 1 
005b979b  push esi 
005b979c  call dword ptr [eax + 0x40] 
005b979f  test eax, eax 
005b97a1  jge 0x5b97ae 
005b97a3  push 0x40 
005b97a5  push 0x40dadc 
005b97aa  push esi 
005b97ab  push eax 
005b97ac  call ebx 
005b97ae  mov eax, dword ptr [0x5e05b0] 
005b97b3  test eax, eax 
005b97b5  mov edi, dword ptr [ebp - 0x54] 
005b97b8  jne 0x5b97cf 
005b97ba  push 0x5e05b0 
005b97bf  push 0x40802c 
005b97c4  call dword ptr [0x5ea460] __vbaNew2
005b97ca  mov eax, dword ptr [0x5e05b0] 
005b97cf  mov edx, dword ptr [eax] 
005b97d1  push eax 
005b97d2  call dword ptr [edx + 0x31c] 
005b97d8  push eax 
005b97d9  lea eax, [ebp - 0x44] 
005b97dc  push eax 
005b97dd  call dword ptr [0x5ea358] __vbaObjSet
005b97e3  lea edx, [ebp - 0x48] 
005b97e6  push edx 
005b97e7  mov esi, eax 
005b97e9  mov ecx, dword ptr [esi] 
005b97eb  push 2 
005b97ed  push esi 
005b97ee  call dword ptr [ecx + 0x40] 
005b97f1  test eax, eax 
005b97f3  jge 0x5b9800 
005b97f5  push 0x40 
005b97f7  push 0x40dadc 
005b97fc  push esi 
005b97fd  push eax 
005b97fe  call ebx 
005b9800  mov eax, dword ptr [ebp - 0x48] 
005b9803  mov ecx, dword ptr [eax] 
005b9805  lea edx, [ebp - 0x4c] 
005b9808  push edx 
005b9809  push eax 
005b980a  mov esi, eax 
005b980c  call dword ptr [ecx + 0x60] 
005b980f  test eax, eax 
005b9811  jge 0x5b981e 
005b9813  push 0x60 
005b9815  push 0x40d8e0 
005b981a  push esi 
005b981b  push eax 
005b981c  call ebx 
005b981e  mov eax, dword ptr [ebp - 0x4c] 
005b9821  push eax 
005b9822  lea eax, [ebp - 0x58] 
005b9825  mov dword ptr [ebp - 0x4c], 0 
005b982c  mov esi, dword ptr [edi] 
005b982e  push eax 
005b982f  call dword ptr [0x5ea358] __vbaObjSet
005b9835  push eax 
005b9836  push edi 
005b9837  call dword ptr [esi + 0x64] 
005b983a  test eax, eax 
005b983c  jge 0x5b9849 
005b983e  push 0x64 
005b9840  push 0x40d8e0 
005b9845  push edi 
005b9846  push eax 
005b9847  call ebx 
005b9849  lea ecx, [ebp - 0x54] 
005b984c  push ecx 
005b984d  lea edx, [ebp - 0x58] 
005b9850  push edx 
005b9851  lea eax, [ebp - 0x50] 
005b9854  push eax 
005b9855  lea ecx, [ebp - 0x48] 
005b9858  push ecx 
005b9859  lea edx, [ebp - 0x44] 
005b985c  push edx 
005b985d  push 5 
005b985f  call dword ptr [0x5ea300] __vbaFreeObjList
005b9865  mov eax, dword ptr [0x5e05b0] 
005b986a  add esp, 0x18 
005b986d  test eax, eax 
005b986f  jne 0x5b9886 
005b9871  push 0x5e05b0 
005b9876  push 0x40802c 
005b987b  call dword ptr [0x5ea460] __vbaNew2
005b9881  mov eax, dword ptr [0x5e05b0] 
005b9886  mov ecx, dword ptr [eax] 
005b9888  push eax 
005b9889  call dword ptr [ecx + 0x31c] 
005b988f  push eax 
005b9890  lea edx, [ebp - 0x50] 
005b9893  push edx 
005b9894  call dword ptr [0x5ea358] __vbaObjSet
005b989a  lea ecx, [ebp - 0x54] 
005b989d  push ecx 
005b989e  mov esi, eax 
005b98a0  mov eax, dword ptr [esi] 
005b98a2  push 2 
005b98a4  push esi 
005b98a5  call dword ptr [eax + 0x40] 
005b98a8  test eax, eax 
005b98aa  jge 0x5b98b7 
005b98ac  push 0x40 
005b98ae  push 0x40dadc 
005b98b3  push esi 
005b98b4  push eax 
005b98b5  call ebx 
005b98b7  mov eax, dword ptr [0x5e05b0] 
005b98bc  test eax, eax 
005b98be  mov edi, dword ptr [ebp - 0x54] 
005b98c1  jne 0x5b98d8 
005b98c3  push 0x5e05b0 
005b98c8  push 0x40802c 
005b98cd  call dword ptr [0x5ea460] __vbaNew2
005b98d3  mov eax, dword ptr [0x5e05b0] 
005b98d8  mov edx, dword ptr [eax] 
005b98da  push eax 
005b98db  call dword ptr [edx + 0x31c] 
005b98e1  push eax 
005b98e2  lea eax, [ebp - 0x44] 
005b98e5  push eax 
005b98e6  call dword ptr [0x5ea358] __vbaObjSet
005b98ec  lea edx, [ebp - 0x48] 
005b98ef  push edx 
005b98f0  mov esi, eax 
005b98f2  mov ecx, dword ptr [esi] 
005b98f4  push 3 
005b98f6  push esi 
005b98f7  call dword ptr [ecx + 0x40] 
005b98fa  test eax, eax 
005b98fc  jge 0x5b9909 
005b98fe  push 0x40 
005b9900  push 0x40dadc 
005b9905  push esi 
005b9906  push eax 
005b9907  call ebx 
005b9909  mov eax, dword ptr [ebp - 0x48] 
005b990c  mov ecx, dword ptr [eax] 
005b990e  lea edx, [ebp - 0x4c] 
005b9911  push edx 
005b9912  push eax 
005b9913  mov esi, eax 
005b9915  call dword ptr [ecx + 0x60] 
005b9918  test eax, eax 
005b991a  jge 0x5b9927 
005b991c  push 0x60 
005b991e  push 0x40d8e0 
005b9923  push esi 
005b9924  push eax 
005b9925  call ebx 
005b9927  mov eax, dword ptr [ebp - 0x4c] 
005b992a  push eax 
005b992b  lea eax, [ebp - 0x58] 
005b992e  mov dword ptr [ebp - 0x4c], 0 
005b9935  mov esi, dword ptr [edi] 
005b9937  push eax 
005b9938  call dword ptr [0x5ea358] __vbaObjSet
005b993e  push eax 
005b993f  push edi 
005b9940  call dword ptr [esi + 0x64] 
005b9943  test eax, eax 
005b9945  jge 0x5b9952 
005b9947  push 0x64 
005b9949  push 0x40d8e0 
005b994e  push edi 
005b994f  push eax 
005b9950  call ebx 
005b9952  lea ecx, [ebp - 0x54] 
005b9955  push ecx 
005b9956  lea edx, [ebp - 0x58] 
005b9959  push edx 
005b995a  lea eax, [ebp - 0x50] 
005b995d  push eax 
005b995e  lea ecx, [ebp - 0x48] 
005b9961  push ecx 
005b9962  lea edx, [ebp - 0x44] 
005b9965  push edx 
005b9966  push 5 
005b9968  call dword ptr [0x5ea300] __vbaFreeObjList
005b996e  mov eax, dword ptr [0x5e05b0] 
005b9973  add esp, 0x18 
005b9976  test eax, eax 
005b9978  jne 0x5b998f 
005b997a  push 0x5e05b0 
005b997f  push 0x40802c 
005b9984  call dword ptr [0x5ea460] __vbaNew2
005b998a  mov eax, dword ptr [0x5e05b0] 
005b998f  mov ecx, dword ptr [eax] 
005b9991  push eax 
005b9992  call dword ptr [ecx + 0x31c] 
005b9998  push eax 
005b9999  lea edx, [ebp - 0x50] 
005b999c  push edx 
005b999d  call dword ptr [0x5ea358] __vbaObjSet
005b99a3  lea ecx, [ebp - 0x54] 
005b99a6  push ecx 
005b99a7  mov esi, eax 
005b99a9  mov eax, dword ptr [esi] 
005b99ab  push 3 
005b99ad  push esi 
005b99ae  call dword ptr [eax + 0x40] 
005b99b1  test eax, eax 
005b99b3  jge 0x5b99c0 
005b99b5  push 0x40 
005b99b7  push 0x40dadc 
005b99bc  push esi 
005b99bd  push eax 
005b99be  call ebx 
005b99c0  mov eax, dword ptr [0x5e136c] 
005b99c5  test eax, eax 
005b99c7  mov edx, dword ptr [ebp - 0x54] 
005b99ca  mov dword ptr [ebp - 0xe0], edx 
005b99d0  jne 0x5b99e2 
005b99d2  push 0x5e136c 
005b99d7  push 0x40c8e8 
005b99dc  call dword ptr [0x5ea460] __vbaNew2
005b99e2  mov eax, dword ptr [0x5e05b0] 
005b99e7  test eax, eax 
005b99e9  mov edi, dword ptr [0x5e136c] 
005b99ef  jne 0x5b9a06 
005b99f1  push 0x5e05b0 
005b99f6  push 0x40802c 
005b99fb  call dword ptr [0x5ea460] __vbaNew2
005b9a01  mov eax, dword ptr [0x5e05b0] 
005b9a06  mov ecx, dword ptr [eax] 
005b9a08  push eax 
005b9a09  call dword ptr [ecx + 0x348] 
005b9a0f  push eax 
005b9a10  lea edx, [ebp - 0x44] 
005b9a13  push edx 
005b9a14  call dword ptr [0x5ea358] __vbaObjSet
005b9a1a  lea ecx, [ebp - 0x38] 
005b9a1d  mov esi, eax 
005b9a1f  mov eax, dword ptr [esi] 
005b9a21  push ecx 
005b9a22  push esi 
005b9a23  call dword ptr [eax + 0xa8] 
005b9a29  test eax, eax 
005b9a2b  jge 0x5b9a3b 
005b9a2d  push 0xa8 
005b9a32  push 0x40f0ec 
005b9a37  push esi 
005b9a38  push eax 
005b9a39  call ebx 
005b9a3b  mov eax, dword ptr [0x5e05b0] 
005b9a40  test eax, eax 
005b9a42  jne 0x5b9a59 
005b9a44  push 0x5e05b0 
005b9a49  push 0x40802c 
005b9a4e  call dword ptr [0x5ea460] __vbaNew2
005b9a54  mov eax, dword ptr [0x5e05b0] 
005b9a59  mov edx, dword ptr [eax] 
005b9a5b  push eax 
005b9a5c  call dword ptr [edx + 0x348] 
005b9a62  push eax 
005b9a63  lea eax, [ebp - 0x48] 
005b9a66  push eax 
005b9a67  call dword ptr [0x5ea358] __vbaObjSet
005b9a6d  lea ecx, [ebp - 0x3c] 
005b9a70  push ecx 
005b9a71  push 0x5e06e4 
005b9a76  mov esi, eax 
005b9a78  lea edx, [ebp - 0x98] 
005b9a7e  push edx 
005b9a7f  lea eax, [ebp - 0x68] 
005b9a82  mov dword ptr [ebp - 0x90], 3 
005b9a8c  mov dword ptr [ebp - 0x98], 2 
005b9a96  mov ebx, dword ptr [esi] 
005b9a98  push eax 
005b9a99  call dword ptr [0x5ea4b0] __vbaVarAdd
005b9a9f  push eax 
005b9aa0  call dword ptr [0x5ea450] __vbaI2Var
005b9aa6  push eax 
005b9aa7  push esi 
005b9aa8  call dword ptr [ebx + 0xf8] 
005b9aae  test eax, eax 
005b9ab0  jge 0x5b9ac8 
005b9ab2  mov ebx, dword ptr [0x5ea324] 
005b9ab8  push 0xf8 
005b9abd  push 0x40f0ec 
005b9ac2  push esi 
005b9ac3  push eax 
005b9ac4  call ebx 
005b9ac6  jmp 0x5b9ace 
005b9ac8  mov ebx, dword ptr [0x5ea324] 
005b9ace  mov ecx, dword ptr [ebp - 0x38] 
005b9ad1  mov esi, dword ptr [0x5ea318] 
005b9ad7  push ecx 
005b9ad8  push 0x410eec 
005b9add  call esi 
005b9adf  mov edx, eax 
005b9ae1  lea ecx, [ebp - 0x40] 
005b9ae4  call dword ptr [0x5ea4e8] __vbaStrMove
005b9aea  mov edx, dword ptr [ebp - 0x3c] 
005b9aed  push eax 
005b9aee  push edx 
005b9aef  call esi 
005b9af1  lea esi, [ebp - 0x4c] 
005b9af4  push esi 
005b9af5  sub esp, 0x10 
005b9af8  mov ecx, 8 
005b9afd  mov esi, esp 
005b9aff  mov dword ptr [esi], ecx 
005b9b01  mov dword ptr [ebp - 0x78], ecx 
005b9b04  mov ecx, dword ptr [ebp - 0x74] 
005b9b07  mov dword ptr [esi + 4], ecx 
005b9b0a  mov dword ptr [ebp - 0x70], eax 
005b9b0d  mov edx, dword ptr [edi] 
005b9b0f  mov dword ptr [esi + 8], eax 
005b9b12  mov eax, dword ptr [ebp - 0x6c] 
005b9b15  push edi 
005b9b16  mov dword ptr [esi + 0xc], eax 
005b9b19  call dword ptr [edx + 0x3c] 
005b9b1c  test eax, eax 
005b9b1e  jge 0x5b9b2b 
005b9b20  push 0x3c 
005b9b22  push 0x40c8d8 
005b9b27  push edi 
005b9b28  push eax 
005b9b29  call ebx 
005b9b2b  mov eax, dword ptr [ebp - 0x4c] 
005b9b2e  mov esi, dword ptr [ebp - 0xe0] 
005b9b34  push eax 
005b9b35  lea ecx, [ebp - 0x58] 
005b9b38  mov dword ptr [ebp - 0x4c], 0 
005b9b3f  mov edi, dword ptr [esi] 
005b9b41  push ecx 
005b9b42  call dword ptr [0x5ea358] __vbaObjSet
005b9b48  push eax 
005b9b49  push esi 
005b9b4a  call dword ptr [edi + 0x64] 
005b9b4d  test eax, eax 
005b9b4f  jge 0x5b9b5c 
005b9b51  push 0x64 
005b9b53  push 0x40d8e0 
005b9b58  push esi 
005b9b59  push eax 
005b9b5a  call ebx 
005b9b5c  lea edx, [ebp - 0x3c] 
005b9b5f  push edx 
005b9b60  lea eax, [ebp - 0x40] 
005b9b63  push eax 
005b9b64  lea ecx, [ebp - 0x38] 
005b9b67  push ecx 
005b9b68  push 3 
005b9b6a  call dword ptr [0x5ea484] __vbaFreeStrList
005b9b70  add esp, 0x10 
005b9b73  lea edx, [ebp - 0x54] 
005b9b76  push edx 
005b9b77  lea eax, [ebp - 0x58] 
005b9b7a  push eax 
005b9b7b  lea ecx, [ebp - 0x50] 
005b9b7e  push ecx 
005b9b7f  lea edx, [ebp - 0x48] 
005b9b82  push edx 
005b9b83  lea eax, [ebp - 0x44] 
005b9b86  push eax 
005b9b87  push 5 
005b9b89  call dword ptr [0x5ea300] __vbaFreeObjList
005b9b8f  add esp, 0x18 
005b9b92  lea ecx, [ebp - 0x78] 
005b9b95  push ecx 
005b9b96  lea edx, [ebp - 0x68] 
005b9b99  push edx 
005b9b9a  push 2 
005b9b9c  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b9ba2  add esp, 0xc 
005b9ba5  jmp 0x5b9bad 
005b9ba7  mov ebx, dword ptr [0x5ea324] 
005b9bad  mov eax, dword ptr [ebp + 0xc] 
005b9bb0  mov ecx, dword ptr [eax] 
005b9bb2  push ecx 
005b9bb3  push 0x410aa0 
005b9bb8  call dword ptr [0x5ea3bc] __vbaStrCmp
005b9bbe  neg eax 
005b9bc0  sbb eax, eax 
005b9bc2  inc eax 
005b9bc3  neg eax 
005b9bc5  lea edx, [ebp - 0xa8] 
005b9bcb  push edx 
005b9bcc  mov word ptr [ebp - 0xa0], ax 
005b9bd3  push 0x5e06e4 
005b9bd8  lea eax, [ebp - 0x98] 
005b9bde  push eax 
005b9bdf  lea ecx, [ebp - 0x68] 
005b9be2  push ecx 
005b9be3  mov dword ptr [ebp - 0xa8], 0xb 
005b9bed  mov dword ptr [ebp - 0x90], 0 
005b9bf7  mov dword ptr [ebp - 0x98], 0x8002 
005b9c01  call dword ptr [0x5ea398] __vbaVarCmpGt
005b9c07  push eax 
005b9c08  lea edx, [ebp - 0x78] 
005b9c0b  push edx 
005b9c0c  call dword ptr [0x5ea408] __vbaVarAnd
005b9c12  push eax 
005b9c13  call dword ptr [0x5ea38c] __vbaBoolVarNull
005b9c19  lea ecx, [ebp - 0xa8] 
005b9c1f  mov si, ax 
005b9c22  call dword ptr [0x5ea2d8] __vbaFreeVar
005b9c28  test si, si 
005b9c2b  je 0x5ba187 
005b9c31  push 0x5e06e4 
005b9c36  lea eax, [ebp - 0x98] 
005b9c3c  push eax 
005b9c3d  lea ecx, [ebp - 0x68] 
005b9c40  push ecx 
005b9c41  mov dword ptr [ebp - 0x90], 1 
005b9c4b  mov dword ptr [ebp - 0x98], 2 
005b9c55  call dword ptr [0x5ea2a8] __vbaVarSub
005b9c5b  mov edx, eax 
005b9c5d  mov ecx, 0x5e06e4 
005b9c62  call dword ptr [0x5ea2cc] __vbaVarMove
005b9c68  mov eax, dword ptr [0x5e05b0] 
005b9c6d  test eax, eax 
005b9c6f  jne 0x5b9c86 
005b9c71  push 0x5e05b0 
005b9c76  push 0x40802c 
005b9c7b  call dword ptr [0x5ea460] __vbaNew2
005b9c81  mov eax, dword ptr [0x5e05b0] 
005b9c86  mov edx, dword ptr [eax] 
005b9c88  push eax 
005b9c89  call dword ptr [edx + 0x31c] 
005b9c8f  push eax 
005b9c90  lea eax, [ebp - 0x50] 
005b9c93  push eax 
005b9c94  call dword ptr [0x5ea358] __vbaObjSet
005b9c9a  lea edx, [ebp - 0x54] 
005b9c9d  push edx 
005b9c9e  mov esi, eax 
005b9ca0  mov ecx, dword ptr [esi] 
005b9ca2  push 3 
005b9ca4  push esi 
005b9ca5  call dword ptr [ecx + 0x40] 
005b9ca8  test eax, eax 
005b9caa  jge 0x5b9cb7 
005b9cac  push 0x40 
005b9cae  push 0x40dadc 
005b9cb3  push esi 
005b9cb4  push eax 
005b9cb5  call ebx 
005b9cb7  mov eax, dword ptr [0x5e05b0] 
005b9cbc  test eax, eax 
005b9cbe  mov edi, dword ptr [ebp - 0x54] 
005b9cc1  jne 0x5b9cd8 
005b9cc3  push 0x5e05b0 
005b9cc8  push 0x40802c 
005b9ccd  call dword ptr [0x5ea460] __vbaNew2
005b9cd3  mov eax, dword ptr [0x5e05b0] 
005b9cd8  mov ecx, dword ptr [eax] 
005b9cda  push eax 
005b9cdb  call dword ptr [ecx + 0x31c] 
005b9ce1  push eax 
005b9ce2  lea edx, [ebp - 0x44] 
005b9ce5  push edx 
005b9ce6  call dword ptr [0x5ea358] __vbaObjSet
005b9cec  lea ecx, [ebp - 0x48] 
005b9cef  push ecx 
005b9cf0  mov esi, eax 
005b9cf2  mov eax, dword ptr [esi] 
005b9cf4  push 2 
005b9cf6  push esi 
005b9cf7  call dword ptr [eax + 0x40] 
005b9cfa  test eax, eax 
005b9cfc  jge 0x5b9d09 
005b9cfe  push 0x40 
005b9d00  push 0x40dadc 
005b9d05  push esi 
005b9d06  push eax 
005b9d07  call ebx 
005b9d09  mov eax, dword ptr [ebp - 0x48] 
005b9d0c  mov edx, dword ptr [eax] 
005b9d0e  lea ecx, [ebp - 0x4c] 
005b9d11  push ecx 
005b9d12  push eax 
005b9d13  mov esi, eax 
005b9d15  call dword ptr [edx + 0x60] 
005b9d18  test eax, eax 
005b9d1a  jge 0x5b9d27 
005b9d1c  push 0x60 
005b9d1e  push 0x40d8e0 
005b9d23  push esi 
005b9d24  push eax 
005b9d25  call ebx 
005b9d27  mov eax, dword ptr [ebp - 0x4c] 
005b9d2a  push eax 
005b9d2b  lea edx, [ebp - 0x58] 
005b9d2e  mov dword ptr [ebp - 0x4c], 0 
005b9d35  mov esi, dword ptr [edi] 
005b9d37  push edx 
005b9d38  call dword ptr [0x5ea358] __vbaObjSet
005b9d3e  push eax 
005b9d3f  push edi 
005b9d40  call dword ptr [esi + 0x64] 
005b9d43  test eax, eax 
005b9d45  jge 0x5b9d52 
005b9d47  push 0x64 
005b9d49  push 0x40d8e0 
005b9d4e  push edi 
005b9d4f  push eax 
005b9d50  call ebx 
005b9d52  lea eax, [ebp - 0x54] 
005b9d55  push eax 
005b9d56  lea ecx, [ebp - 0x58] 
005b9d59  push ecx 
005b9d5a  lea edx, [ebp - 0x50] 
005b9d5d  push edx 
005b9d5e  lea eax, [ebp - 0x48] 
005b9d61  push eax 
005b9d62  lea ecx, [ebp - 0x44] 
005b9d65  push ecx 
005b9d66  push 5 
005b9d68  call dword ptr [0x5ea300] __vbaFreeObjList
005b9d6e  mov eax, dword ptr [0x5e05b0] 
005b9d73  add esp, 0x18 
005b9d76  test eax, eax 
005b9d78  jne 0x5b9d8f 
005b9d7a  push 0x5e05b0 
005b9d7f  push 0x40802c 
005b9d84  call dword ptr [0x5ea460] __vbaNew2
005b9d8a  mov eax, dword ptr [0x5e05b0] 
005b9d8f  mov edx, dword ptr [eax] 
005b9d91  push eax 
005b9d92  call dword ptr [edx + 0x31c] 
005b9d98  push eax 
005b9d99  lea eax, [ebp - 0x50] 
005b9d9c  push eax 
005b9d9d  call dword ptr [0x5ea358] __vbaObjSet
005b9da3  lea edx, [ebp - 0x54] 
005b9da6  push edx 
005b9da7  mov esi, eax 
005b9da9  mov ecx, dword ptr [esi] 
005b9dab  push 2 
005b9dad  push esi 
005b9dae  call dword ptr [ecx + 0x40] 
005b9db1  test eax, eax 
005b9db3  jge 0x5b9dc0 
005b9db5  push 0x40 
005b9db7  push 0x40dadc 
005b9dbc  push esi 
005b9dbd  push eax 
005b9dbe  call ebx 
005b9dc0  mov eax, dword ptr [0x5e05b0] 
005b9dc5  test eax, eax 
005b9dc7  mov edi, dword ptr [ebp - 0x54] 
005b9dca  jne 0x5b9de1 
005b9dcc  push 0x5e05b0 
005b9dd1  push 0x40802c 
005b9dd6  call dword ptr [0x5ea460] __vbaNew2
005b9ddc  mov eax, dword ptr [0x5e05b0] 
005b9de1  mov ecx, dword ptr [eax] 
005b9de3  push eax 
005b9de4  call dword ptr [ecx + 0x31c] 
005b9dea  push eax 
005b9deb  lea edx, [ebp - 0x44] 
005b9dee  push edx 
005b9def  call dword ptr [0x5ea358] __vbaObjSet
005b9df5  lea ecx, [ebp - 0x48] 
005b9df8  push ecx 
005b9df9  mov esi, eax 
005b9dfb  mov eax, dword ptr [esi] 
005b9dfd  push 1 
005b9dff  push esi 
005b9e00  call dword ptr [eax + 0x40] 
005b9e03  test eax, eax 
005b9e05  jge 0x5b9e12 
005b9e07  push 0x40 
005b9e09  push 0x40dadc 
005b9e0e  push esi 
005b9e0f  push eax 
005b9e10  call ebx 
005b9e12  mov eax, dword ptr [ebp - 0x48] 
005b9e15  mov edx, dword ptr [eax] 
005b9e17  lea ecx, [ebp - 0x4c] 
005b9e1a  push ecx 
005b9e1b  push eax 
005b9e1c  mov esi, eax 
005b9e1e  call dword ptr [edx + 0x60] 
005b9e21  test eax, eax 
005b9e23  jge 0x5b9e30 
005b9e25  push 0x60 
005b9e27  push 0x40d8e0 
005b9e2c  push esi 
005b9e2d  push eax 
005b9e2e  call ebx 
005b9e30  mov eax, dword ptr [ebp - 0x4c] 
005b9e33  push eax 
005b9e34  lea edx, [ebp - 0x58] 
005b9e37  mov dword ptr [ebp - 0x4c], 0 
005b9e3e  mov esi, dword ptr [edi] 
005b9e40  push edx 
005b9e41  call dword ptr [0x5ea358] __vbaObjSet
005b9e47  push eax 
005b9e48  push edi 
005b9e49  call dword ptr [esi + 0x64] 
005b9e4c  test eax, eax 
005b9e4e  jge 0x5b9e5b 
005b9e50  push 0x64 
005b9e52  push 0x40d8e0 
005b9e57  push edi 
005b9e58  push eax 
005b9e59  call ebx 
005b9e5b  lea eax, [ebp - 0x54] 
005b9e5e  push eax 
005b9e5f  lea ecx, [ebp - 0x58] 
005b9e62  push ecx 
005b9e63  lea edx, [ebp - 0x50] 
005b9e66  push edx 
005b9e67  lea eax, [ebp - 0x48] 
005b9e6a  push eax 
005b9e6b  lea ecx, [ebp - 0x44] 
005b9e6e  push ecx 
005b9e6f  push 5 
005b9e71  call dword ptr [0x5ea300] __vbaFreeObjList
005b9e77  mov eax, dword ptr [0x5e05b0] 
005b9e7c  add esp, 0x18 
005b9e7f  test eax, eax 
005b9e81  jne 0x5b9e98 
005b9e83  push 0x5e05b0 
005b9e88  push 0x40802c 
005b9e8d  call dword ptr [0x5ea460] __vbaNew2
005b9e93  mov eax, dword ptr [0x5e05b0] 
005b9e98  mov edx, dword ptr [eax] 
005b9e9a  push eax 
005b9e9b  call dword ptr [edx + 0x31c] 
005b9ea1  push eax 
005b9ea2  lea eax, [ebp - 0x50] 
005b9ea5  push eax 
005b9ea6  call dword ptr [0x5ea358] __vbaObjSet
005b9eac  lea edx, [ebp - 0x54] 
005b9eaf  push edx 
005b9eb0  mov esi, eax 
005b9eb2  mov ecx, dword ptr [esi] 
005b9eb4  push 1 
005b9eb6  push esi 
005b9eb7  call dword ptr [ecx + 0x40] 
005b9eba  test eax, eax 
005b9ebc  jge 0x5b9ec9 
005b9ebe  push 0x40 
005b9ec0  push 0x40dadc 
005b9ec5  push esi 
005b9ec6  push eax 
005b9ec7  call ebx 
005b9ec9  mov eax, dword ptr [0x5e05b0] 
005b9ece  test eax, eax 
005b9ed0  mov edi, dword ptr [ebp - 0x54] 
005b9ed3  jne 0x5b9eea 
005b9ed5  push 0x5e05b0 
005b9eda  push 0x40802c 
005b9edf  call dword ptr [0x5ea460] __vbaNew2
005b9ee5  mov eax, dword ptr [0x5e05b0] 
005b9eea  mov ecx, dword ptr [eax] 
005b9eec  push eax 
005b9eed  call dword ptr [ecx + 0x31c] 
005b9ef3  push eax 
005b9ef4  lea edx, [ebp - 0x44] 
005b9ef7  push edx 
005b9ef8  call dword ptr [0x5ea358] __vbaObjSet
005b9efe  lea ecx, [ebp - 0x48] 
005b9f01  push ecx 
005b9f02  mov esi, eax 
005b9f04  mov eax, dword ptr [esi] 
005b9f06  push 0 
005b9f08  push esi 
005b9f09  call dword ptr [eax + 0x40] 
005b9f0c  test eax, eax 
005b9f0e  jge 0x5b9f1b 
005b9f10  push 0x40 
005b9f12  push 0x40dadc 
005b9f17  push esi 
005b9f18  push eax 
005b9f19  call ebx 
005b9f1b  mov eax, dword ptr [ebp - 0x48] 
005b9f1e  mov edx, dword ptr [eax] 
005b9f20  lea ecx, [ebp - 0x4c] 
005b9f23  push ecx 
005b9f24  push eax 
005b9f25  mov esi, eax 
005b9f27  call dword ptr [edx + 0x60] 
005b9f2a  test eax, eax 
005b9f2c  jge 0x5b9f39 
005b9f2e  push 0x60 
005b9f30  push 0x40d8e0 
005b9f35  push esi 
005b9f36  push eax 
005b9f37  call ebx 
005b9f39  mov eax, dword ptr [ebp - 0x4c] 
005b9f3c  push eax 
005b9f3d  lea edx, [ebp - 0x58] 
005b9f40  mov dword ptr [ebp - 0x4c], 0 
005b9f47  mov esi, dword ptr [edi] 
005b9f49  push edx 
005b9f4a  call dword ptr [0x5ea358] __vbaObjSet
005b9f50  push eax 
005b9f51  push edi 
005b9f52  call dword ptr [esi + 0x64] 
005b9f55  test eax, eax 
005b9f57  jge 0x5b9f64 
005b9f59  push 0x64 
005b9f5b  push 0x40d8e0 
005b9f60  push edi 
005b9f61  push eax 
005b9f62  call ebx 
005b9f64  lea eax, [ebp - 0x54] 
005b9f67  push eax 
005b9f68  lea ecx, [ebp - 0x58] 
005b9f6b  push ecx 
005b9f6c  lea edx, [ebp - 0x50] 
005b9f6f  push edx 
005b9f70  lea eax, [ebp - 0x48] 
005b9f73  push eax 
005b9f74  lea ecx, [ebp - 0x44] 
005b9f77  push ecx 
005b9f78  push 5 
005b9f7a  call dword ptr [0x5ea300] __vbaFreeObjList
005b9f80  mov eax, dword ptr [0x5e05b0] 
005b9f85  add esp, 0x18 
005b9f88  test eax, eax 
005b9f8a  jne 0x5b9fa1 
005b9f8c  push 0x5e05b0 
005b9f91  push 0x40802c 
005b9f96  call dword ptr [0x5ea460] __vbaNew2
005b9f9c  mov eax, dword ptr [0x5e05b0] 
005b9fa1  mov edx, dword ptr [eax] 
005b9fa3  push eax 
005b9fa4  call dword ptr [edx + 0x31c] 
005b9faa  push eax 
005b9fab  lea eax, [ebp - 0x50] 
005b9fae  push eax 
005b9faf  call dword ptr [0x5ea358] __vbaObjSet
005b9fb5  lea edx, [ebp - 0x54] 
005b9fb8  push edx 
005b9fb9  mov esi, eax 
005b9fbb  mov ecx, dword ptr [esi] 
005b9fbd  push 0 
005b9fbf  push esi 
005b9fc0  call dword ptr [ecx + 0x40] 
005b9fc3  test eax, eax 
005b9fc5  jge 0x5b9fd2 
005b9fc7  push 0x40 
005b9fc9  push 0x40dadc 
005b9fce  push esi 
005b9fcf  push eax 
005b9fd0  call ebx 
005b9fd2  mov eax, dword ptr [ebp - 0x54] 
005b9fd5  mov dword ptr [ebp - 0xe0], eax 
005b9fdb  mov eax, dword ptr [0x5e136c] 
005b9fe0  test eax, eax 
005b9fe2  jne 0x5b9ff4 
005b9fe4  push 0x5e136c 
005b9fe9  push 0x40c8e8 
005b9fee  call dword ptr [0x5ea460] __vbaNew2
005b9ff4  mov eax, dword ptr [0x5e05b0] 
005b9ff9  test eax, eax 
005b9ffb  mov edi, dword ptr [0x5e136c] 
005ba001  jne 0x5ba018 
005ba003  push 0x5e05b0 
005ba008  push 0x40802c 
005ba00d  call dword ptr [0x5ea460] __vbaNew2
005ba013  mov eax, dword ptr [0x5e05b0] 
005ba018  mov ecx, dword ptr [eax] 
005ba01a  push eax 
005ba01b  call dword ptr [ecx + 0x348] 
005ba021  push eax 
005ba022  lea edx, [ebp - 0x44] 
005ba025  push edx 
005ba026  call dword ptr [0x5ea358] __vbaObjSet
005ba02c  lea ecx, [ebp - 0x38] 
005ba02f  mov esi, eax 
005ba031  mov eax, dword ptr [esi] 
005ba033  push ecx 
005ba034  push esi 
005ba035  call dword ptr [eax + 0xa8] 
005ba03b  test eax, eax 
005ba03d  jge 0x5ba04d 
005ba03f  push 0xa8 
005ba044  push 0x40f0ec 
005ba049  push esi 
005ba04a  push eax 
005ba04b  call ebx 
005ba04d  mov eax, dword ptr [0x5e05b0] 
005ba052  test eax, eax 
005ba054  jne 0x5ba06b 
005ba056  push 0x5e05b0 
005ba05b  push 0x40802c 
005ba060  call dword ptr [0x5ea460] __vbaNew2
005ba066  mov eax, dword ptr [0x5e05b0] 
005ba06b  mov edx, dword ptr [eax] 
005ba06d  push eax 
005ba06e  call dword ptr [edx + 0x348] 
005ba074  push eax 
005ba075  lea eax, [ebp - 0x48] 
005ba078  push eax 
005ba079  call dword ptr [0x5ea358] __vbaObjSet
005ba07f  lea ecx, [ebp - 0x3c] 
005ba082  push ecx 
005ba083  mov esi, eax 
005ba085  mov ebx, dword ptr [esi] 
005ba087  push 0x5e06e4 
005ba08c  call dword ptr [0x5ea450] __vbaI2Var
005ba092  push eax 
005ba093  push esi 
005ba094  call dword ptr [ebx + 0xf8] 
005ba09a  test eax, eax 
005ba09c  jge 0x5ba0b4 
005ba09e  mov ebx, dword ptr [0x5ea324] 
005ba0a4  push 0xf8 
005ba0a9  push 0x40f0ec 
005ba0ae  push esi 
005ba0af  push eax 
005ba0b0  call ebx 
005ba0b2  jmp 0x5ba0ba 
005ba0b4  mov ebx, dword ptr [0x5ea324] 
005ba0ba  mov edx, dword ptr [ebp - 0x38] 
005ba0bd  mov esi, dword ptr [0x5ea318] 
005ba0c3  push edx 
005ba0c4  push 0x410eec 
005ba0c9  call esi 
005ba0cb  mov edx, eax 
005ba0cd  lea ecx, [ebp - 0x40] 
005ba0d0  call dword ptr [0x5ea4e8] __vbaStrMove
005ba0d6  push eax 
005ba0d7  mov eax, dword ptr [ebp - 0x3c] 
005ba0da  push eax 
005ba0db  call esi 
005ba0dd  lea esi, [ebp - 0x4c] 
005ba0e0  push esi 
005ba0e1  sub esp, 0x10 
005ba0e4  mov ecx, 8 
005ba0e9  mov esi, esp 
005ba0eb  mov dword ptr [esi], ecx 
005ba0ed  mov dword ptr [ebp - 0x68], ecx 
005ba0f0  mov ecx, dword ptr [ebp - 0x64] 
005ba0f3  mov dword ptr [esi + 4], ecx 
005ba0f6  mov dword ptr [ebp - 0x60], eax 
005ba0f9  mov edx, dword ptr [edi] 
005ba0fb  mov dword ptr [esi + 8], eax 
005ba0fe  mov eax, dword ptr [ebp - 0x5c] 
005ba101  push edi 
005ba102  mov dword ptr [esi + 0xc], eax 
005ba105  call dword ptr [edx + 0x3c] 
005ba108  test eax, eax 
005ba10a  jge 0x5ba117 
005ba10c  push 0x3c 
005ba10e  push 0x40c8d8 
005ba113  push edi 
005ba114  push eax 
005ba115  call ebx 
005ba117  mov eax, dword ptr [ebp - 0x4c] 
005ba11a  mov esi, dword ptr [ebp - 0xe0] 
005ba120  push eax 
005ba121  lea ecx, [ebp - 0x58] 
005ba124  mov dword ptr [ebp - 0x4c], 0 
005ba12b  mov edi, dword ptr [esi] 
005ba12d  push ecx 
005ba12e  call dword ptr [0x5ea358] __vbaObjSet
005ba134  push eax 
005ba135  push esi 
005ba136  call dword ptr [edi + 0x64] 
005ba139  test eax, eax 
005ba13b  jge 0x5ba148 
005ba13d  push 0x64 
005ba13f  push 0x40d8e0 
005ba144  push esi 
005ba145  push eax 
005ba146  call ebx 
005ba148  lea edx, [ebp - 0x3c] 
005ba14b  push edx 
005ba14c  lea eax, [ebp - 0x40] 
005ba14f  push eax 
005ba150  lea ecx, [ebp - 0x38] 
005ba153  push ecx 
005ba154  push 3 
005ba156  call dword ptr [0x5ea484] __vbaFreeStrList
005ba15c  add esp, 0x10 
005ba15f  lea edx, [ebp - 0x54] 
005ba162  push edx 
005ba163  lea eax, [ebp - 0x58] 
005ba166  push eax 
005ba167  lea ecx, [ebp - 0x50] 
005ba16a  push ecx 
005ba16b  lea edx, [ebp - 0x48] 
005ba16e  push edx 
005ba16f  lea eax, [ebp - 0x44] 
005ba172  push eax 
005ba173  push 5 
005ba175  call dword ptr [0x5ea300] __vbaFreeObjList
005ba17b  add esp, 0x18 
005ba17e  lea ecx, [ebp - 0x68] 
005ba181  call dword ptr [0x5ea2d8] __vbaFreeVar
005ba187  push 0x5e06e4 
005ba18c  call dword ptr [0x5ea450] __vbaI2Var
005ba192  lea ecx, [ebp - 0xbc] 
005ba198  push ecx 
005ba199  mov dword ptr [ebp - 0xbc], eax 
005ba19f  call 0x5ba280 
005ba1a4  push 0x5ba240 
005ba1a9  jmp 0x5ba20f 
005ba1ab  test byte ptr [ebp - 4], 4 
005ba1af  je 0x5ba1ba 
005ba1b1  lea ecx, [ebp - 0x24] 
005ba1b4  call dword ptr [0x5ea2d8] __vbaFreeVar
005ba1ba  lea edx, [ebp - 0x40] 
005ba1bd  push edx 
005ba1be  lea eax, [ebp - 0x3c] 
005ba1c1  push eax 
005ba1c2  lea ecx, [ebp - 0x38] 
005ba1c5  push ecx 
005ba1c6  push 3 
005ba1c8  call dword ptr [0x5ea484] __vbaFreeStrList
005ba1ce  add esp, 0x10 
005ba1d1  lea edx, [ebp - 0x58] 
005ba1d4  push edx 
005ba1d5  lea eax, [ebp - 0x54] 
005ba1d8  push eax 
005ba1d9  lea ecx, [ebp - 0x50] 
005ba1dc  push ecx 
005ba1dd  lea edx, [ebp - 0x4c] 
005ba1e0  push edx 
005ba1e1  lea eax, [ebp - 0x48] 
005ba1e4  push eax 
005ba1e5  lea ecx, [ebp - 0x44] 
005ba1e8  push ecx 
005ba1e9  push 6 
005ba1eb  call dword ptr [0x5ea300] __vbaFreeObjList
005ba1f1  add esp, 0x1c 
005ba1f4  lea edx, [ebp - 0x88] 
005ba1fa  push edx 
005ba1fb  lea eax, [ebp - 0x78] 
005ba1fe  push eax 
005ba1ff  lea ecx, [ebp - 0x68] 
005ba202  push ecx 
005ba203  push 3 
005ba205  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ba20b  add esp, 0x10 
005ba20e  ret  
005ba20f  lea edx, [ebp - 0x124] 
005ba215  push edx 
005ba216  lea eax, [ebp - 0x114] 
005ba21c  push eax 
005ba21d  lea ecx, [ebp - 0x104] 
005ba223  push ecx 
005ba224  lea edx, [ebp - 0xf4] 
005ba22a  push edx 
005ba22b  push 4 
005ba22d  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ba233  add esp, 0x14 
005ba236  lea ecx, [ebp - 0x34] 
005ba239  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005ba23f  ret  
005ba240  mov eax, dword ptr [ebp + 8] 
005ba243  mov edx, dword ptr [ebp - 0x24] 
005ba246  mov ecx, eax 
005ba248  mov dword ptr [ecx], edx 
005ba24a  mov edx, dword ptr [ebp - 0x20] 
005ba24d  mov dword ptr [ecx + 4], edx 
005ba250  mov edx, dword ptr [ebp - 0x1c] 
005ba253  mov dword ptr [ecx + 8], edx 
005ba256  mov edx, dword ptr [ebp - 0x18] 
005ba259  pop edi 
005ba25a  mov dword ptr [ecx + 0xc], edx 
005ba25d  mov ecx, dword ptr [ebp - 0x14] 
005ba260  pop esi 
005ba261  mov dword ptr fs:[0], ecx 
005ba268  pop ebx 
005ba269  mov esp, ebp 
005ba26b  pop ebp 
005ba26c  ret 8 
005ba26f  call dword ptr [0x5ea458] __vbaErrorOverflow
005ba275  nop  
005ba276  nop  
005ba277  nop  
005ba278  nop  
005ba279  nop  
005ba27a  nop  
005ba27b  nop  
005ba27c  nop  
005ba27d  nop  
005ba27e  nop  
005ba27f  nop  
