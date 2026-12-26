005830c0  push ebp 
005830c1  mov ebp, esp 
005830c3  sub esp, 0xc 
005830c6  push 0x402376 
005830cb  mov eax, dword ptr fs:[0] 
005830d1  push eax 
005830d2  mov dword ptr fs:[0], esp 
005830d9  sub esp, 0x6c 
005830dc  push ebx 
005830dd  push esi 
005830de  mov esi, dword ptr [ebp + 8] 
005830e1  push edi 
005830e2  mov eax, esi 
005830e4  and esi, 0xfffffffe 
005830e7  mov ecx, dword ptr [esi] 
005830e9  mov dword ptr [ebp - 0xc], esp 
005830ec  and eax, 1 
005830ef  mov dword ptr [ebp - 8], 0x401738 
005830f6  push esi 
005830f7  mov dword ptr [ebp - 4], eax 
005830fa  mov dword ptr [ebp + 8], esi 
005830fd  call dword ptr [ecx + 4] 
00583100  xor edi, edi 
00583102  push 0x5e017c 
00583107  lea edx, [ebp - 0x5c] 
0058310a  mov dword ptr [ebp - 0x5c], edi 
0058310d  push edx 
0058310e  mov dword ptr [ebp - 0x18], edi 
00583111  mov dword ptr [ebp - 0x1c], edi 
00583114  mov dword ptr [ebp - 0x20], edi 
00583117  mov dword ptr [ebp - 0x24], edi 
0058311a  mov dword ptr [ebp - 0x28], edi 
0058311d  mov dword ptr [ebp - 0x2c], edi 
00583120  mov dword ptr [ebp - 0x3c], edi 
00583123  mov dword ptr [ebp - 0x4c], edi 
00583126  mov dword ptr [ebp - 0x54], 1 
0058312d  mov dword ptr [ebp - 0x5c], 0x8002 
00583134  call dword ptr [0x5ea49c] __vbaVarTstNe
0058313a  test ax, ax 
0058313d  je 0x583242 
00583143  mov eax, dword ptr [esi] 
00583145  push esi 
00583146  call dword ptr [eax + 0x32c] 
0058314c  mov edi, dword ptr [0x5ea358] 
00583152  push eax 
00583153  lea ecx, [ebp - 0x2c] 
00583156  push ecx 
00583157  call edi 
00583159  mov edx, dword ptr [esi] 
0058315b  push 0x40c928 
00583160  push 0 
00583162  push 4 
00583164  push esi 
00583165  mov ebx, eax 
00583167  call dword ptr [edx + 0x340] 
0058316d  push eax 
0058316e  lea eax, [ebp - 0x18] 
00583171  push eax 
00583172  call edi 
00583174  push eax 
00583175  lea ecx, [ebp - 0x3c] 
00583178  push ecx 
00583179  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058317f  add esp, 0x10 
00583182  push eax 
00583183  call dword ptr [0x5ea3d4] __vbaCastObjVar
00583189  push eax 
0058318a  lea edx, [ebp - 0x1c] 
0058318d  push edx 
0058318e  call edi 
00583190  lea ecx, [ebp - 0x20] 
00583193  push ecx 
00583194  lea edx, [ebp - 0x4c] 
00583197  mov esi, eax 
00583199  push edx 
0058319a  mov dword ptr [ebp - 0x44], 4 
005831a1  mov dword ptr [ebp - 0x4c], 2 
005831a8  mov eax, dword ptr [esi] 
005831aa  push esi 
005831ab  call dword ptr [eax + 0x24] 
005831ae  test eax, eax 
005831b0  jge 0x5831c1 
005831b2  push 0x24 
005831b4  push 0x40c928 
005831b9  push esi 
005831ba  push eax 
005831bb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005831c1  mov eax, dword ptr [ebp - 0x20] 
005831c4  mov ecx, dword ptr [eax] 
005831c6  lea edx, [ebp - 0x24] 
005831c9  push edx 
005831ca  push eax 
005831cb  mov esi, eax 
005831cd  call dword ptr [ecx + 0x34] 
005831d0  test eax, eax 
005831d2  jge 0x5831e3 
005831d4  push 0x34 
005831d6  push 0x40c970 
005831db  push esi 
005831dc  push eax 
005831dd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005831e3  mov eax, dword ptr [ebp - 0x24] 
005831e6  push eax 
005831e7  lea eax, [ebp - 0x28] 
005831ea  mov dword ptr [ebp - 0x24], 0 
005831f1  mov esi, dword ptr [ebx] 
005831f3  push eax 
005831f4  call edi 
005831f6  push eax 
005831f7  push ebx 
005831f8  call dword ptr [esi + 0x5c] 
005831fb  test eax, eax 
005831fd  jge 0x58320e 
005831ff  push 0x5c 
00583201  push 0x40c980 
00583206  push ebx 
00583207  push eax 
00583208  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058320e  lea ecx, [ebp - 0x2c] 
00583211  push ecx 
00583212  lea edx, [ebp - 0x28] 
00583215  push edx 
00583216  lea eax, [ebp - 0x20] 
00583219  push eax 
0058321a  lea ecx, [ebp - 0x1c] 
0058321d  push ecx 
0058321e  lea edx, [ebp - 0x18] 
00583221  push edx 
00583222  push 5 
00583224  call dword ptr [0x5ea300] __vbaFreeObjList
0058322a  add esp, 0x18 
0058322d  lea eax, [ebp - 0x4c] 
00583230  push eax 
00583231  lea ecx, [ebp - 0x3c] 
00583234  push ecx 
00583235  push 2 
00583237  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058323d  add esp, 0xc 
00583240  xor edi, edi 
00583242  mov dword ptr [ebp - 4], edi 
00583245  push 0x583284 
0058324a  jmp 0x583283 
0058324c  lea edx, [ebp - 0x2c] 
0058324f  push edx 
00583250  lea eax, [ebp - 0x28] 
00583253  push eax 
00583254  lea ecx, [ebp - 0x24] 
00583257  push ecx 
00583258  lea edx, [ebp - 0x20] 
0058325b  push edx 
0058325c  lea eax, [ebp - 0x1c] 
0058325f  push eax 
00583260  lea ecx, [ebp - 0x18] 
00583263  push ecx 
00583264  push 6 
00583266  call dword ptr [0x5ea300] __vbaFreeObjList
0058326c  add esp, 0x1c 
0058326f  lea edx, [ebp - 0x4c] 
00583272  push edx 
00583273  lea eax, [ebp - 0x3c] 
00583276  push eax 
00583277  push 2 
00583279  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058327f  add esp, 0xc 
00583282  ret  
00583283  ret  
00583284  mov eax, dword ptr [ebp + 8] 
00583287  mov ecx, dword ptr [eax] 
00583289  push eax 
0058328a  call dword ptr [ecx + 8] 
0058328d  mov ecx, dword ptr [ebp - 0x14] 
00583290  mov eax, dword ptr [ebp - 4] 
00583293  pop edi 
00583294  pop esi 
00583295  mov dword ptr fs:[0], ecx 
0058329c  pop ebx 
0058329d  mov esp, ebp 
0058329f  pop ebp 
005832a0  ret 0x14 
005832a3  nop  
005832a4  nop  
005832a5  nop  
005832a6  nop  
005832a7  nop  
005832a8  nop  
005832a9  nop  
005832aa  nop  
005832ab  nop  
005832ac  nop  
005832ad  nop  
005832ae  nop  
005832af  nop  
