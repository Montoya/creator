00575060  push ebp 
00575061  mov ebp, esp 
00575063  sub esp, 0xc 
00575066  push 0x402376 
0057506b  mov eax, dword ptr fs:[0] 
00575071  push eax 
00575072  mov dword ptr fs:[0], esp 
00575079  sub esp, 0x60 
0057507c  push ebx 
0057507d  push esi 
0057507e  mov esi, dword ptr [ebp + 8] 
00575081  push edi 
00575082  mov eax, esi 
00575084  and esi, 0xfffffffe 
00575087  mov ecx, dword ptr [esi] 
00575089  mov dword ptr [ebp - 0xc], esp 
0057508c  and eax, 1 
0057508f  mov dword ptr [ebp - 8], 0x401588 
00575096  push esi 
00575097  mov dword ptr [ebp - 4], eax 
0057509a  mov dword ptr [ebp + 8], esi 
0057509d  call dword ptr [ecx + 4] 
005750a0  xor ebx, ebx 
005750a2  push 0x5e017c 
005750a7  lea edx, [ebp - 0x58] 
005750aa  mov dword ptr [ebp - 0x58], ebx 
005750ad  push edx 
005750ae  mov dword ptr [ebp - 0x24], ebx 
005750b1  mov dword ptr [ebp - 0x28], ebx 
005750b4  mov dword ptr [ebp - 0x2c], ebx 
005750b7  mov dword ptr [ebp - 0x30], ebx 
005750ba  mov dword ptr [ebp - 0x34], ebx 
005750bd  mov dword ptr [ebp - 0x38], ebx 
005750c0  mov dword ptr [ebp - 0x48], ebx 
005750c3  mov dword ptr [ebp - 0x50], 1 
005750ca  mov dword ptr [ebp - 0x58], 0x8002 
005750d1  call dword ptr [0x5ea49c] __vbaVarTstNe
005750d7  test ax, ax 
005750da  je 0x5751fa 
005750e0  mov eax, dword ptr [esi] 
005750e2  push esi 
005750e3  call dword ptr [eax + 0x330] 
005750e9  push eax 
005750ea  lea ecx, [ebp - 0x38] 
005750ed  push ecx 
005750ee  call dword ptr [0x5ea358] __vbaObjSet
005750f4  mov edi, eax 
005750f6  cmp dword ptr [0x5e136c], ebx 
005750fc  jne 0x57510e 
005750fe  push 0x5e136c 
00575103  push 0x40c8e8 
00575108  call dword ptr [0x5ea460] __vbaNew2
0057510e  mov esi, dword ptr [0x5e136c] 
00575114  xor edx, edx 
00575116  mov dx, word ptr [0x5e0088] 
0057511d  push 0x40f384 
00575122  push edx 
00575123  call dword ptr [0x5ea2b8] __vbaStrI2
00575129  mov ebx, dword ptr [0x5ea4e8] 
0057512f  mov edx, eax 
00575131  lea ecx, [ebp - 0x28] 
00575134  call ebx 
00575136  push eax 
00575137  call dword ptr [0x5ea318] __vbaStrCat
0057513d  mov edx, eax 
0057513f  lea ecx, [ebp - 0x2c] 
00575142  call ebx 
00575144  push eax 
00575145  push 0x40c960 
0057514a  call dword ptr [0x5ea318] __vbaStrCat
00575150  mov dword ptr [ebp - 0x40], eax 
00575153  lea eax, [ebp - 0x30] 
00575156  push eax 
00575157  lea ecx, [ebp - 0x24] 
0057515a  mov dword ptr [ebp - 0x48], 8 
00575161  mov ebx, dword ptr [esi] 
00575163  push ecx 
00575164  call dword ptr [0x5ea450] __vbaI2Var
0057516a  mov ecx, dword ptr [ebp - 0x44] 
0057516d  push eax 
0057516e  mov eax, dword ptr [ebp - 0x48] 
00575171  sub esp, 0x10 
00575174  mov edx, esp 
00575176  mov dword ptr [edx], eax 
00575178  mov eax, dword ptr [ebp - 0x40] 
0057517b  mov dword ptr [edx + 4], ecx 
0057517e  mov ecx, dword ptr [ebp - 0x3c] 
00575181  mov dword ptr [edx + 8], eax 
00575184  push esi 
00575185  mov dword ptr [edx + 0xc], ecx 
00575188  call dword ptr [ebx + 0x34] 
0057518b  xor ebx, ebx 
0057518d  cmp eax, ebx 
0057518f  jge 0x5751a0 
00575191  push 0x34 
00575193  push 0x40c8d8 
00575198  push esi 
00575199  push eax 
0057519a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005751a0  mov eax, dword ptr [ebp - 0x30] 
005751a3  push eax 
005751a4  lea edx, [ebp - 0x34] 
005751a7  mov dword ptr [ebp - 0x30], ebx 
005751aa  mov esi, dword ptr [edi] 
005751ac  push edx 
005751ad  call dword ptr [0x5ea358] __vbaObjSet
005751b3  push eax 
005751b4  push edi 
005751b5  call dword ptr [esi + 0x5c] 
005751b8  cmp eax, ebx 
005751ba  jge 0x5751cb 
005751bc  push 0x5c 
005751be  push 0x40c980 
005751c3  push edi 
005751c4  push eax 
005751c5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005751cb  lea eax, [ebp - 0x2c] 
005751ce  push eax 
005751cf  lea ecx, [ebp - 0x28] 
005751d2  push ecx 
005751d3  push 2 
005751d5  call dword ptr [0x5ea484] __vbaFreeStrList
005751db  add esp, 0xc 
005751de  lea edx, [ebp - 0x38] 
005751e1  push edx 
005751e2  lea eax, [ebp - 0x34] 
005751e5  push eax 
005751e6  push 2 
005751e8  call dword ptr [0x5ea300] __vbaFreeObjList
005751ee  add esp, 0xc 
005751f1  lea ecx, [ebp - 0x48] 
005751f4  call dword ptr [0x5ea2d8] __vbaFreeVar
005751fa  mov dword ptr [ebp - 4], ebx 
005751fd  push 0x575242 
00575202  jmp 0x575238 
00575204  lea ecx, [ebp - 0x2c] 
00575207  push ecx 
00575208  lea edx, [ebp - 0x28] 
0057520b  push edx 
0057520c  push 2 
0057520e  call dword ptr [0x5ea484] __vbaFreeStrList
00575214  add esp, 0xc 
00575217  lea eax, [ebp - 0x38] 
0057521a  push eax 
0057521b  lea ecx, [ebp - 0x34] 
0057521e  push ecx 
0057521f  lea edx, [ebp - 0x30] 
00575222  push edx 
00575223  push 3 
00575225  call dword ptr [0x5ea300] __vbaFreeObjList
0057522b  add esp, 0x10 
0057522e  lea ecx, [ebp - 0x48] 
00575231  call dword ptr [0x5ea2d8] __vbaFreeVar
00575237  ret  
00575238  lea ecx, [ebp - 0x24] 
0057523b  jmp dword ptr [0x5ea2d8] __vbaFreeVar
00575241  ret  
00575242  mov eax, dword ptr [ebp + 8] 
00575245  mov ecx, dword ptr [eax] 
00575247  push eax 
00575248  call dword ptr [ecx + 8] 
0057524b  mov ecx, dword ptr [ebp - 0x14] 
0057524e  mov eax, dword ptr [ebp - 4] 
00575251  pop edi 
00575252  pop esi 
00575253  mov dword ptr fs:[0], ecx 
0057525a  pop ebx 
0057525b  mov esp, ebp 
0057525d  pop ebp 
0057525e  ret 0x14 
00575261  nop  
00575262  nop  
00575263  nop  
00575264  nop  
00575265  nop  
00575266  nop  
00575267  nop  
00575268  nop  
00575269  nop  
0057526a  nop  
0057526b  nop  
0057526c  nop  
0057526d  nop  
0057526e  nop  
0057526f  nop  
