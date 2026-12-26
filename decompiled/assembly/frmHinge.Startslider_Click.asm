0057b010  push ebp 
0057b011  mov ebp, esp 
0057b013  sub esp, 0xc 
0057b016  push 0x402376 
0057b01b  mov eax, dword ptr fs:[0] 
0057b021  push eax 
0057b022  mov dword ptr fs:[0], esp 
0057b029  sub esp, 0x2c 
0057b02c  mov eax, dword ptr [ebp + 8] 
0057b02f  push ebx 
0057b030  push esi 
0057b031  push edi 
0057b032  mov ecx, eax 
0057b034  and eax, 0xfffffffe 
0057b037  mov edx, dword ptr [eax] 
0057b039  mov dword ptr [ebp - 0xc], esp 
0057b03c  and ecx, 1 
0057b03f  mov dword ptr [ebp - 8], 0x401658 
0057b046  push eax 
0057b047  mov dword ptr [ebp - 4], ecx 
0057b04a  mov dword ptr [ebp + 8], eax 
0057b04d  call dword ptr [edx + 4] 
0057b050  xor esi, esi 
0057b052  push 0x5e017c 
0057b057  lea eax, [ebp - 0x38] 
0057b05a  mov dword ptr [ebp - 0x38], esi 
0057b05d  push eax 
0057b05e  mov dword ptr [ebp - 0x18], esi 
0057b061  mov dword ptr [ebp - 0x28], esi 
0057b064  mov dword ptr [ebp - 0x30], 1 
0057b06b  mov dword ptr [ebp - 0x38], 0x8002 
0057b072  call dword ptr [0x5ea3c0] __vbaVarTstEq
0057b078  test ax, ax 
0057b07b  je 0x57b09d 
0057b07d  mov edx, 0x40f5a8 
0057b082  lea ecx, [ebp - 0x18] 
0057b085  call dword ptr [0x5ea474] __vbaStrCopy
0057b08b  lea ecx, [ebp - 0x18] 
0057b08e  push ecx 
0057b08f  call 0x5b0550 
0057b094  lea ecx, [ebp - 0x18] 
0057b097  call dword ptr [0x5ea510] __vbaFreeStr
0057b09d  mov dword ptr [ebp - 4], esi 
0057b0a0  push 0x57b0bb 
0057b0a5  jmp 0x57b0ba 
0057b0a7  lea ecx, [ebp - 0x18] 
0057b0aa  call dword ptr [0x5ea510] __vbaFreeStr
0057b0b0  lea ecx, [ebp - 0x28] 
0057b0b3  call dword ptr [0x5ea2d8] __vbaFreeVar
0057b0b9  ret  
0057b0ba  ret  
0057b0bb  mov eax, dword ptr [ebp + 8] 
0057b0be  mov edx, dword ptr [eax] 
0057b0c0  push eax 
0057b0c1  call dword ptr [edx + 8] 
0057b0c4  mov ecx, dword ptr [ebp - 0x14] 
0057b0c7  mov eax, dword ptr [ebp - 4] 
0057b0ca  pop edi 
0057b0cb  pop esi 
0057b0cc  mov dword ptr fs:[0], ecx 
0057b0d3  pop ebx 
0057b0d4  mov esp, ebp 
0057b0d6  pop ebp 
0057b0d7  ret 4 
0057b0da  nop  
0057b0db  nop  
0057b0dc  nop  
0057b0dd  nop  
0057b0de  nop  
0057b0df  nop  
