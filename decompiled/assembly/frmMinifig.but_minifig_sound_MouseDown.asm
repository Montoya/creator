0057d0e0  push ebp 
0057d0e1  mov ebp, esp 
0057d0e3  sub esp, 0xc 
0057d0e6  push 0x402376 
0057d0eb  mov eax, dword ptr fs:[0] 
0057d0f1  push eax 
0057d0f2  mov dword ptr fs:[0], esp 
0057d0f9  sub esp, 0x78 
0057d0fc  push ebx 
0057d0fd  push esi 
0057d0fe  mov esi, dword ptr [ebp + 8] 
0057d101  push edi 
0057d102  mov eax, esi 
0057d104  and esi, 0xfffffffe 
0057d107  mov ecx, dword ptr [esi] 
0057d109  mov dword ptr [ebp - 0xc], esp 
0057d10c  and eax, 1 
0057d10f  mov dword ptr [ebp - 8], 0x4016e0 
0057d116  push esi 
0057d117  mov dword ptr [ebp - 4], eax 
0057d11a  mov dword ptr [ebp + 8], esi 
0057d11d  call dword ptr [ecx + 4] 
0057d120  xor edi, edi 
0057d122  push 0x5e017c 
0057d127  lea edx, [ebp - 0x60] 
0057d12a  mov dword ptr [ebp - 0x60], edi 
0057d12d  push edx 
0057d12e  mov dword ptr [ebp - 0x18], edi 
0057d131  mov dword ptr [ebp - 0x1c], edi 
0057d134  mov dword ptr [ebp - 0x20], edi 
0057d137  mov dword ptr [ebp - 0x24], edi 
0057d13a  mov dword ptr [ebp - 0x28], edi 
0057d13d  mov dword ptr [ebp - 0x2c], edi 
0057d140  mov dword ptr [ebp - 0x30], edi 
0057d143  mov dword ptr [ebp - 0x40], edi 
0057d146  mov dword ptr [ebp - 0x50], edi 
0057d149  mov dword ptr [ebp - 0x58], 1 
0057d150  mov dword ptr [ebp - 0x60], 0x8002 
0057d157  call dword ptr [0x5ea3c0] __vbaVarTstEq
0057d15d  test ax, ax 
0057d160  jne 0x57d2a4 
0057d166  mov eax, dword ptr [ebp + 0xc] 
0057d169  cmp word ptr [eax], 2 
0057d16d  jle 0x57d2a4 
0057d173  mov ecx, dword ptr [esi] 
0057d175  push esi 
0057d176  call dword ptr [ecx + 0x310] 
0057d17c  mov ebx, dword ptr [0x5ea358] 
0057d182  push eax 
0057d183  lea edx, [ebp - 0x28] 
0057d186  push edx 
0057d187  call ebx 
0057d189  mov edx, dword ptr [ebp + 0xc] 
0057d18c  lea ecx, [ebp - 0x2c] 
0057d18f  push ecx 
0057d190  mov cx, word ptr [edx] 
0057d193  sub cx, 3 
0057d197  jo 0x57d309 
0057d19d  mov edi, eax 
0057d19f  mov eax, dword ptr [edi] 
0057d1a1  push ecx 
0057d1a2  push edi 
0057d1a3  call dword ptr [eax + 0x40] 
0057d1a6  test eax, eax 
0057d1a8  jge 0x57d1b9 
0057d1aa  push 0x40 
0057d1ac  push 0x40dadc 
0057d1b1  push edi 
0057d1b2  push eax 
0057d1b3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d1b9  mov edx, dword ptr [esi] 
0057d1bb  mov edi, dword ptr [ebp - 0x2c] 
0057d1be  push 0x40c928 
0057d1c3  push 0 
0057d1c5  push 4 
0057d1c7  push esi 
0057d1c8  call dword ptr [edx + 0x340] 
0057d1ce  push eax 
0057d1cf  lea eax, [ebp - 0x18] 
0057d1d2  push eax 
0057d1d3  call ebx 
0057d1d5  push eax 
0057d1d6  lea ecx, [ebp - 0x40] 
0057d1d9  push ecx 
0057d1da  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057d1e0  add esp, 0x10 
0057d1e3  push eax 
0057d1e4  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057d1ea  push eax 
0057d1eb  lea edx, [ebp - 0x1c] 
0057d1ee  push edx 
0057d1ef  call ebx 
0057d1f1  mov esi, eax 
0057d1f3  lea ecx, [ebp - 0x20] 
0057d1f6  push ecx 
0057d1f7  mov eax, 2 
0057d1fc  lea edx, [ebp - 0x50] 
0057d1ff  push edx 
0057d200  mov dword ptr [ebp - 0x48], eax 
0057d203  mov dword ptr [ebp - 0x50], eax 
0057d206  mov eax, dword ptr [esi] 
0057d208  push esi 
0057d209  call dword ptr [eax + 0x24] 
0057d20c  test eax, eax 
0057d20e  jge 0x57d21f 
0057d210  push 0x24 
0057d212  push 0x40c928 
0057d217  push esi 
0057d218  push eax 
0057d219  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d21f  mov eax, dword ptr [ebp - 0x20] 
0057d222  mov ecx, dword ptr [eax] 
0057d224  lea edx, [ebp - 0x24] 
0057d227  push edx 
0057d228  push eax 
0057d229  mov esi, eax 
0057d22b  call dword ptr [ecx + 0x34] 
0057d22e  test eax, eax 
0057d230  jge 0x57d241 
0057d232  push 0x34 
0057d234  push 0x40c970 
0057d239  push esi 
0057d23a  push eax 
0057d23b  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d241  mov eax, dword ptr [ebp - 0x24] 
0057d244  push eax 
0057d245  lea eax, [ebp - 0x30] 
0057d248  mov dword ptr [ebp - 0x24], 0 
0057d24f  mov esi, dword ptr [edi] 
0057d251  push eax 
0057d252  call ebx 
0057d254  push eax 
0057d255  push edi 
0057d256  call dword ptr [esi + 0x5c] 
0057d259  test eax, eax 
0057d25b  jge 0x57d26c 
0057d25d  push 0x5c 
0057d25f  push 0x40c980 
0057d264  push edi 
0057d265  push eax 
0057d266  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d26c  lea ecx, [ebp - 0x2c] 
0057d26f  push ecx 
0057d270  lea edx, [ebp - 0x30] 
0057d273  push edx 
0057d274  lea eax, [ebp - 0x28] 
0057d277  push eax 
0057d278  lea ecx, [ebp - 0x20] 
0057d27b  push ecx 
0057d27c  lea edx, [ebp - 0x1c] 
0057d27f  push edx 
0057d280  lea eax, [ebp - 0x18] 
0057d283  push eax 
0057d284  push 6 
0057d286  call dword ptr [0x5ea300] __vbaFreeObjList
0057d28c  add esp, 0x1c 
0057d28f  lea ecx, [ebp - 0x50] 
0057d292  push ecx 
0057d293  lea edx, [ebp - 0x40] 
0057d296  push edx 
0057d297  push 2 
0057d299  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057d29f  add esp, 0xc 
0057d2a2  xor edi, edi 
0057d2a4  mov dword ptr [ebp - 4], edi 
0057d2a7  push 0x57d2ea 
0057d2ac  jmp 0x57d2e9 
0057d2ae  lea eax, [ebp - 0x30] 
0057d2b1  push eax 
0057d2b2  lea ecx, [ebp - 0x2c] 
0057d2b5  push ecx 
0057d2b6  lea edx, [ebp - 0x28] 
0057d2b9  push edx 
0057d2ba  lea eax, [ebp - 0x24] 
0057d2bd  push eax 
0057d2be  lea ecx, [ebp - 0x20] 
0057d2c1  push ecx 
0057d2c2  lea edx, [ebp - 0x1c] 
0057d2c5  push edx 
0057d2c6  lea eax, [ebp - 0x18] 
0057d2c9  push eax 
0057d2ca  push 7 
0057d2cc  call dword ptr [0x5ea300] __vbaFreeObjList
0057d2d2  add esp, 0x20 
0057d2d5  lea ecx, [ebp - 0x50] 
0057d2d8  push ecx 
0057d2d9  lea edx, [ebp - 0x40] 
0057d2dc  push edx 
0057d2dd  push 2 
0057d2df  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057d2e5  add esp, 0xc 
0057d2e8  ret  
0057d2e9  ret  
0057d2ea  mov eax, dword ptr [ebp + 8] 
0057d2ed  mov ecx, dword ptr [eax] 
0057d2ef  push eax 
0057d2f0  call dword ptr [ecx + 8] 
0057d2f3  mov ecx, dword ptr [ebp - 0x14] 
0057d2f6  mov eax, dword ptr [ebp - 4] 
0057d2f9  pop edi 
0057d2fa  pop esi 
0057d2fb  mov dword ptr fs:[0], ecx 
0057d302  pop ebx 
0057d303  mov esp, ebp 
0057d305  pop ebp 
0057d306  ret 0x18 
0057d309  call dword ptr [0x5ea458] __vbaErrorOverflow
0057d30f  nop  
