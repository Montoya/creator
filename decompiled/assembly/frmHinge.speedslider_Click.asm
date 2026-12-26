0057ab50  push ebp 
0057ab51  mov ebp, esp 
0057ab53  sub esp, 0xc 
0057ab56  push 0x402376 
0057ab5b  mov eax, dword ptr fs:[0] 
0057ab61  push eax 
0057ab62  mov dword ptr fs:[0], esp 
0057ab69  sub esp, 0x2c 
0057ab6c  mov eax, dword ptr [ebp + 8] 
0057ab6f  push ebx 
0057ab70  push esi 
0057ab71  push edi 
0057ab72  mov ecx, eax 
0057ab74  and eax, 0xfffffffe 
0057ab77  mov edx, dword ptr [eax] 
0057ab79  mov dword ptr [ebp - 0xc], esp 
0057ab7c  and ecx, 1 
0057ab7f  mov dword ptr [ebp - 8], 0x401630 
0057ab86  push eax 
0057ab87  mov dword ptr [ebp - 4], ecx 
0057ab8a  mov dword ptr [ebp + 8], eax 
0057ab8d  call dword ptr [edx + 4] 
0057ab90  xor esi, esi 
0057ab92  push 0x5e017c 
0057ab97  lea eax, [ebp - 0x38] 
0057ab9a  mov dword ptr [ebp - 0x38], esi 
0057ab9d  push eax 
0057ab9e  mov dword ptr [ebp - 0x18], esi 
0057aba1  mov dword ptr [ebp - 0x28], esi 
0057aba4  mov dword ptr [ebp - 0x30], 1 
0057abab  mov dword ptr [ebp - 0x38], 0x8002 
0057abb2  call dword ptr [0x5ea3c0] __vbaVarTstEq
0057abb8  test ax, ax 
0057abbb  je 0x57abdd 
0057abbd  mov edx, 0x40f584 
0057abc2  lea ecx, [ebp - 0x18] 
0057abc5  call dword ptr [0x5ea474] __vbaStrCopy
0057abcb  lea ecx, [ebp - 0x18] 
0057abce  push ecx 
0057abcf  call 0x5b0550 
0057abd4  lea ecx, [ebp - 0x18] 
0057abd7  call dword ptr [0x5ea510] __vbaFreeStr
0057abdd  mov dword ptr [ebp - 4], esi 
0057abe0  push 0x57abfb 
0057abe5  jmp 0x57abfa 
0057abe7  lea ecx, [ebp - 0x18] 
0057abea  call dword ptr [0x5ea510] __vbaFreeStr
0057abf0  lea ecx, [ebp - 0x28] 
0057abf3  call dword ptr [0x5ea2d8] __vbaFreeVar
0057abf9  ret  
0057abfa  ret  
0057abfb  mov eax, dword ptr [ebp + 8] 
0057abfe  mov edx, dword ptr [eax] 
0057ac00  push eax 
0057ac01  call dword ptr [edx + 8] 
0057ac04  mov ecx, dword ptr [ebp - 0x14] 
0057ac07  mov eax, dword ptr [ebp - 4] 
0057ac0a  pop edi 
0057ac0b  pop esi 
0057ac0c  mov dword ptr fs:[0], ecx 
0057ac13  pop ebx 
0057ac14  mov esp, ebp 
0057ac16  pop ebp 
0057ac17  ret 4 
0057ac1a  nop  
0057ac1b  nop  
0057ac1c  nop  
0057ac1d  nop  
0057ac1e  nop  
0057ac1f  nop  
