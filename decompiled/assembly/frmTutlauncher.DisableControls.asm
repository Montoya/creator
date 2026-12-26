0059af30  push ebp 
0059af31  mov ebp, esp 
0059af33  sub esp, 0xc 
0059af36  push 0x402376 
0059af3b  mov eax, dword ptr fs:[0] 
0059af41  push eax 
0059af42  mov dword ptr fs:[0], esp 
0059af49  sub esp, 0x24 
0059af4c  mov eax, dword ptr [ebp + 8] 
0059af4f  mov ecx, dword ptr [eax] 
0059af51  push ebx 
0059af52  push esi 
0059af53  push edi 
0059af54  mov dword ptr [ebp - 0xc], esp 
0059af57  xor edi, edi 
0059af59  mov dword ptr [ebp - 8], 0x401a80 
0059af60  push eax 
0059af61  mov dword ptr [ebp - 4], edi 
0059af64  call dword ptr [ecx + 4] 
0059af67  cmp dword ptr [0x5e0600], edi 
0059af6d  mov dword ptr [ebp - 0x18], edi 
0059af70  jne 0x59af86 
0059af72  mov ebx, dword ptr [0x5ea460] 
0059af78  push 0x5e0600 
0059af7d  push 0x40a204 
0059af82  call ebx 
0059af84  jmp 0x59af8c 
0059af86  mov ebx, dword ptr [0x5ea460] 
0059af8c  mov esi, dword ptr [0x5e0600] 
0059af92  mov edx, dword ptr [esi] 
0059af94  push edi 
0059af95  push esi 
0059af96  call dword ptr [edx + 0x94] 
0059af9c  cmp eax, edi 
0059af9e  jge 0x59afb6 
0059afa0  mov edi, dword ptr [0x5ea324] 
0059afa6  push 0x94 
0059afab  push 0x40dafc 
0059afb0  push esi 
0059afb1  push eax 
0059afb2  call edi 
0059afb4  jmp 0x59afbc 
0059afb6  mov edi, dword ptr [0x5ea324] 
0059afbc  mov eax, dword ptr [0x5e05b0] 
0059afc1  test eax, eax 
0059afc3  jne 0x59afd1 
0059afc5  push 0x5e05b0 
0059afca  push 0x40802c 
0059afcf  call ebx 
0059afd1  mov esi, dword ptr [0x5e05b0] 
0059afd7  mov eax, dword ptr [esi] 
0059afd9  push 0 
0059afdb  push esi 
0059afdc  call dword ptr [eax + 0x94] 
0059afe2  test eax, eax 
0059afe4  jge 0x59aff4 
0059afe6  push 0x94 
0059afeb  push 0x40d1d0 
0059aff0  push esi 
0059aff1  push eax 
0059aff2  call edi 
0059aff4  mov eax, dword ptr [0x5e05d8] 
0059aff9  test eax, eax 
0059affb  jne 0x59b00e 
0059affd  push 0x5e05d8 
0059b002  push 0x403f60 
0059b007  call ebx 
0059b009  mov eax, dword ptr [0x5e05d8] 
0059b00e  mov ecx, dword ptr [eax] 
0059b010  push eax 
0059b011  call dword ptr [ecx + 0x300] 
0059b017  mov ebx, dword ptr [0x5ea358] 
0059b01d  push eax 
0059b01e  lea edx, [ebp - 0x18] 
0059b021  push edx 
0059b022  call ebx 
0059b024  mov esi, eax 
0059b026  mov eax, dword ptr [esi] 
0059b028  push 0 
0059b02a  push esi 
0059b02b  call dword ptr [eax + 0x5c] 
0059b02e  test eax, eax 
0059b030  jge 0x59b03d 
0059b032  push 0x5c 
0059b034  push 0x40e0fc 
0059b039  push esi 
0059b03a  push eax 
0059b03b  call edi 
0059b03d  lea ecx, [ebp - 0x18] 
0059b040  call dword ptr [0x5ea514] __vbaFreeObj
0059b046  mov eax, dword ptr [0x5e0588] 
0059b04b  or esi, 0xffffffff 
0059b04e  test eax, eax 
0059b050  mov edi, 0xb 
0059b055  jne 0x59b06c 
0059b057  push 0x5e0588 
0059b05c  push 0x4090f8 
0059b061  call dword ptr [0x5ea460] __vbaNew2
0059b067  mov eax, dword ptr [0x5e0588] 
0059b06c  mov edx, dword ptr [ebp - 0x24] 
0059b06f  sub esp, 0x10 
0059b072  mov ecx, esp 
0059b074  mov dword ptr [ecx], edi 
0059b076  mov dword ptr [ecx + 4], edx 
0059b079  mov edx, dword ptr [ebp - 0x1c] 
0059b07c  mov dword ptr [ecx + 8], esi 
0059b07f  push 0x80010007 
0059b084  mov dword ptr [ecx + 0xc], edx 
0059b087  mov ecx, dword ptr [eax] 
0059b089  push eax 
0059b08a  call dword ptr [ecx + 0x34c] 
0059b090  push eax 
0059b091  lea edx, [ebp - 0x18] 
0059b094  push edx 
0059b095  call ebx 
0059b097  push eax 
0059b098  call dword ptr [0x5ea4fc] __vbaLateIdSt
0059b09e  lea ecx, [ebp - 0x18] 
0059b0a1  call dword ptr [0x5ea514] __vbaFreeObj
0059b0a7  mov eax, dword ptr [0x5e0588] 
0059b0ac  test eax, eax 
0059b0ae  jne 0x59b0c5 
0059b0b0  push 0x5e0588 
0059b0b5  push 0x4090f8 
0059b0ba  call dword ptr [0x5ea460] __vbaNew2
0059b0c0  mov eax, dword ptr [0x5e0588] 
0059b0c5  mov ecx, dword ptr [eax] 
0059b0c7  push eax 
0059b0c8  call dword ptr [ecx + 0x308] 
0059b0ce  push eax 
0059b0cf  lea edx, [ebp - 0x18] 
0059b0d2  push edx 
0059b0d3  call ebx 
0059b0d5  mov esi, eax 
0059b0d7  mov eax, dword ptr [esi] 
0059b0d9  push 0 
0059b0db  push esi 
0059b0dc  call dword ptr [eax + 0x94] 
0059b0e2  test eax, eax 
0059b0e4  jge 0x59b0fc 
0059b0e6  mov edi, dword ptr [0x5ea324] 
0059b0ec  push 0x94 
0059b0f1  push 0x40d8e0 
0059b0f6  push esi 
0059b0f7  push eax 
0059b0f8  call edi 
0059b0fa  jmp 0x59b102 
0059b0fc  mov edi, dword ptr [0x5ea324] 
0059b102  lea ecx, [ebp - 0x18] 
0059b105  call dword ptr [0x5ea514] __vbaFreeObj
0059b10b  mov eax, dword ptr [0x5e0588] 
0059b110  test eax, eax 
0059b112  jne 0x59b129 
0059b114  push 0x5e0588 
0059b119  push 0x4090f8 
0059b11e  call dword ptr [0x5ea460] __vbaNew2
0059b124  mov eax, dword ptr [0x5e0588] 
0059b129  mov ecx, dword ptr [eax] 
0059b12b  push eax 
0059b12c  call dword ptr [ecx + 0x304] 
0059b132  push eax 
0059b133  lea edx, [ebp - 0x18] 
0059b136  push edx 
0059b137  call ebx 
0059b139  mov esi, eax 
0059b13b  mov eax, dword ptr [esi] 
0059b13d  push 0 
0059b13f  push esi 
0059b140  call dword ptr [eax + 0x94] 
0059b146  test eax, eax 
0059b148  jge 0x59b158 
0059b14a  push 0x94 
0059b14f  push 0x40d8e0 
0059b154  push esi 
0059b155  push eax 
0059b156  call edi 
0059b158  lea ecx, [ebp - 0x18] 
0059b15b  call dword ptr [0x5ea514] __vbaFreeObj
0059b161  mov eax, dword ptr [0x5e0588] 
0059b166  test eax, eax 
0059b168  jne 0x59b17f 
0059b16a  push 0x5e0588 
0059b16f  push 0x4090f8 
0059b174  call dword ptr [0x5ea460] __vbaNew2
0059b17a  mov eax, dword ptr [0x5e0588] 
0059b17f  mov ecx, dword ptr [eax] 
0059b181  push eax 
0059b182  call dword ptr [ecx + 0x330] 
0059b188  push eax 
0059b189  lea edx, [ebp - 0x18] 
0059b18c  push edx 
0059b18d  call ebx 
0059b18f  mov esi, eax 
0059b191  mov eax, dword ptr [esi] 
0059b193  push 0 
0059b195  push esi 
0059b196  call dword ptr [eax + 0x94] 
0059b19c  test eax, eax 
0059b19e  jge 0x59b1ae 
0059b1a0  push 0x94 
0059b1a5  push 0x40d8e0 
0059b1aa  push esi 
0059b1ab  push eax 
0059b1ac  call edi 
0059b1ae  lea ecx, [ebp - 0x18] 
0059b1b1  call dword ptr [0x5ea514] __vbaFreeObj
0059b1b7  mov eax, dword ptr [0x5e0588] 
0059b1bc  test eax, eax 
0059b1be  jne 0x59b1d5 
0059b1c0  push 0x5e0588 
0059b1c5  push 0x4090f8 
0059b1ca  call dword ptr [0x5ea460] __vbaNew2
0059b1d0  mov eax, dword ptr [0x5e0588] 
0059b1d5  mov ecx, dword ptr [eax] 
0059b1d7  push eax 
0059b1d8  call dword ptr [ecx + 0x334] 
0059b1de  push eax 
0059b1df  lea edx, [ebp - 0x18] 
0059b1e2  push edx 
0059b1e3  call ebx 
0059b1e5  mov esi, eax 
0059b1e7  mov eax, dword ptr [esi] 
0059b1e9  push 0 
0059b1eb  push esi 
0059b1ec  call dword ptr [eax + 0x84] 
0059b1f2  test eax, eax 
0059b1f4  jge 0x59b204 
0059b1f6  push 0x84 
0059b1fb  push 0x40c980 
0059b200  push esi 
0059b201  push eax 
0059b202  call edi 
0059b204  lea ecx, [ebp - 0x18] 
0059b207  call dword ptr [0x5ea514] __vbaFreeObj
0059b20d  mov eax, dword ptr [0x5e0588] 
0059b212  test eax, eax 
0059b214  jne 0x59b22b 
0059b216  push 0x5e0588 
0059b21b  push 0x4090f8 
0059b220  call dword ptr [0x5ea460] __vbaNew2
0059b226  mov eax, dword ptr [0x5e0588] 
0059b22b  mov ecx, dword ptr [eax] 
0059b22d  push eax 
0059b22e  call dword ptr [ecx + 0x33c] 
0059b234  push eax 
0059b235  lea edx, [ebp - 0x18] 
0059b238  push edx 
0059b239  call ebx 
0059b23b  mov esi, eax 
0059b23d  mov eax, dword ptr [esi] 
0059b23f  push 0 
0059b241  push esi 
0059b242  call dword ptr [eax + 0x84] 
0059b248  test eax, eax 
0059b24a  jge 0x59b25a 
0059b24c  push 0x84 
0059b251  push 0x40c980 
0059b256  push esi 
0059b257  push eax 
0059b258  call edi 
0059b25a  lea ecx, [ebp - 0x18] 
0059b25d  call dword ptr [0x5ea514] __vbaFreeObj
0059b263  mov eax, dword ptr [0x5e0588] 
0059b268  or esi, 0xffffffff 
0059b26b  test eax, eax 
0059b26d  mov edi, 0xb 
0059b272  jne 0x59b289 
0059b274  push 0x5e0588 
0059b279  push 0x4090f8 
0059b27e  call dword ptr [0x5ea460] __vbaNew2
0059b284  mov eax, dword ptr [0x5e0588] 
0059b289  mov edx, dword ptr [ebp - 0x24] 
0059b28c  sub esp, 0x10 
0059b28f  mov ecx, esp 
0059b291  mov dword ptr [ecx], edi 
0059b293  mov dword ptr [ecx + 4], edx 
0059b296  mov edx, dword ptr [ebp - 0x1c] 
0059b299  mov dword ptr [ecx + 8], esi 
0059b29c  push 0x80010007 
0059b2a1  mov dword ptr [ecx + 0xc], edx 
0059b2a4  mov ecx, dword ptr [eax] 
0059b2a6  push eax 
0059b2a7  call dword ptr [ecx + 0x34c] 
0059b2ad  push eax 
0059b2ae  lea edx, [ebp - 0x18] 
0059b2b1  push edx 
0059b2b2  call ebx 
0059b2b4  push eax 
0059b2b5  call dword ptr [0x5ea4fc] __vbaLateIdSt
0059b2bb  lea ecx, [ebp - 0x18] 
0059b2be  call dword ptr [0x5ea514] __vbaFreeObj
0059b2c4  mov eax, dword ptr [0x5e0588] 
0059b2c9  test eax, eax 
0059b2cb  jne 0x59b2dd 
0059b2cd  push 0x5e0588 
0059b2d2  push 0x4090f8 
0059b2d7  call dword ptr [0x5ea460] __vbaNew2
0059b2dd  mov esi, dword ptr [0x5e0588] 
0059b2e3  mov eax, dword ptr [esi] 
0059b2e5  push -1 
0059b2e7  push esi 
0059b2e8  call dword ptr [eax + 0x94] 
0059b2ee  test eax, eax 
0059b2f0  jge 0x59b304 
0059b2f2  push 0x94 
0059b2f7  push 0x40cc6c 
0059b2fc  push esi 
0059b2fd  push eax 
0059b2fe  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059b304  push 0x59b316 
0059b309  jmp 0x59b315 
0059b30b  lea ecx, [ebp - 0x18] 
0059b30e  call dword ptr [0x5ea514] __vbaFreeObj
0059b314  ret  
0059b315  ret  
0059b316  mov eax, dword ptr [ebp + 8] 
0059b319  mov ecx, dword ptr [eax] 
0059b31b  push eax 
0059b31c  call dword ptr [ecx + 8] 
0059b31f  mov ecx, dword ptr [ebp - 0x14] 
0059b322  mov eax, dword ptr [ebp - 4] 
0059b325  pop edi 
0059b326  pop esi 
0059b327  mov dword ptr fs:[0], ecx 
0059b32e  pop ebx 
0059b32f  mov esp, ebp 
0059b331  pop ebp 
0059b332  ret 4 
0059b335  nop  
0059b336  nop  
0059b337  nop  
0059b338  nop  
0059b339  nop  
0059b33a  nop  
0059b33b  nop  
0059b33c  nop  
0059b33d  nop  
0059b33e  nop  
0059b33f  nop  
