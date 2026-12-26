0058bdc0  push ebp 
0058bdc1  mov ebp, esp 
0058bdc3  sub esp, 0xc 
0058bdc6  push 0x402376 
0058bdcb  mov eax, dword ptr fs:[0] 
0058bdd1  push eax 
0058bdd2  mov dword ptr fs:[0], esp 
0058bdd9  sub esp, 0x2c 
0058bddc  mov eax, dword ptr [ebp + 8] 
0058bddf  push ebx 
0058bde0  push esi 
0058bde1  push edi 
0058bde2  mov ecx, eax 
0058bde4  and eax, 0xfffffffe 
0058bde7  mov edx, dword ptr [eax] 
0058bde9  mov dword ptr [ebp - 0xc], esp 
0058bdec  and ecx, 1 
0058bdef  mov dword ptr [ebp - 8], 0x401820 
0058bdf6  push eax 
0058bdf7  mov dword ptr [ebp - 4], ecx 
0058bdfa  mov dword ptr [ebp + 8], eax 
0058bdfd  call dword ptr [edx + 4] 
0058be00  xor esi, esi 
0058be02  push 0x5e017c 
0058be07  lea eax, [ebp - 0x38] 
0058be0a  mov dword ptr [ebp - 0x38], esi 
0058be0d  push eax 
0058be0e  mov dword ptr [ebp - 0x18], esi 
0058be11  mov dword ptr [ebp - 0x28], esi 
0058be14  mov dword ptr [ebp - 0x30], 1 
0058be1b  mov dword ptr [ebp - 0x38], 0x8002 
0058be22  call dword ptr [0x5ea3c0] __vbaVarTstEq
0058be28  test ax, ax 
0058be2b  je 0x58be4d 
0058be2d  mov edx, 0x410350 
0058be32  lea ecx, [ebp - 0x18] 
0058be35  call dword ptr [0x5ea474] __vbaStrCopy
0058be3b  lea ecx, [ebp - 0x18] 
0058be3e  push ecx 
0058be3f  call 0x5b0550 
0058be44  lea ecx, [ebp - 0x18] 
0058be47  call dword ptr [0x5ea510] __vbaFreeStr
0058be4d  mov dword ptr [ebp - 4], esi 
0058be50  push 0x58be6b 
0058be55  jmp 0x58be6a 
0058be57  lea ecx, [ebp - 0x18] 
0058be5a  call dword ptr [0x5ea510] __vbaFreeStr
0058be60  lea ecx, [ebp - 0x28] 
0058be63  call dword ptr [0x5ea2d8] __vbaFreeVar
0058be69  ret  
0058be6a  ret  
0058be6b  mov eax, dword ptr [ebp + 8] 
0058be6e  mov edx, dword ptr [eax] 
0058be70  push eax 
0058be71  call dword ptr [edx + 8] 
0058be74  mov ecx, dword ptr [ebp - 0x14] 
0058be77  mov eax, dword ptr [ebp - 4] 
0058be7a  pop edi 
0058be7b  pop esi 
0058be7c  mov dword ptr fs:[0], ecx 
0058be83  pop ebx 
0058be84  mov esp, ebp 
0058be86  pop ebp 
0058be87  ret 4 
0058be8a  nop  
0058be8b  nop  
0058be8c  nop  
0058be8d  nop  
0058be8e  nop  
0058be8f  nop  
