005ca830  push ebp 
005ca831  mov ebp, esp 
005ca833  sub esp, 0xc 
005ca836  push 0x402376 
005ca83b  mov eax, dword ptr fs:[0] 
005ca841  push eax 
005ca842  mov dword ptr fs:[0], esp 
005ca849  sub esp, 0x2c 
005ca84c  mov eax, dword ptr [ebp + 8] 
005ca84f  push ebx 
005ca850  push esi 
005ca851  push edi 
005ca852  mov ecx, eax 
005ca854  and eax, 0xfffffffe 
005ca857  mov edx, dword ptr [eax] 
005ca859  mov dword ptr [ebp - 0xc], esp 
005ca85c  and ecx, 1 
005ca85f  mov dword ptr [ebp - 8], 0x402050 
005ca866  push eax 
005ca867  mov dword ptr [ebp - 4], ecx 
005ca86a  mov dword ptr [ebp + 8], eax 
005ca86d  call dword ptr [edx + 4] 
005ca870  xor esi, esi 
005ca872  push 0x5e017c 
005ca877  lea eax, [ebp - 0x38] 
005ca87a  mov dword ptr [ebp - 0x38], esi 
005ca87d  push eax 
005ca87e  mov dword ptr [ebp - 0x18], esi 
005ca881  mov dword ptr [ebp - 0x28], esi 
005ca884  mov dword ptr [ebp - 0x30], 1 
005ca88b  mov dword ptr [ebp - 0x38], 0x8002 
005ca892  call dword ptr [0x5ea3c0] __vbaVarTstEq
005ca898  test ax, ax 
005ca89b  je 0x5ca8bd 
005ca89d  mov edx, 0x413098 
005ca8a2  lea ecx, [ebp - 0x18] 
005ca8a5  call dword ptr [0x5ea474] __vbaStrCopy
005ca8ab  lea ecx, [ebp - 0x18] 
005ca8ae  push ecx 
005ca8af  call 0x5b0550 
005ca8b4  lea ecx, [ebp - 0x18] 
005ca8b7  call dword ptr [0x5ea510] __vbaFreeStr
005ca8bd  mov dword ptr [ebp - 4], esi 
005ca8c0  push 0x5ca8db 
005ca8c5  jmp 0x5ca8da 
005ca8c7  lea ecx, [ebp - 0x18] 
005ca8ca  call dword ptr [0x5ea510] __vbaFreeStr
005ca8d0  lea ecx, [ebp - 0x28] 
005ca8d3  call dword ptr [0x5ea2d8] __vbaFreeVar
005ca8d9  ret  
005ca8da  ret  
005ca8db  mov eax, dword ptr [ebp + 8] 
005ca8de  mov edx, dword ptr [eax] 
005ca8e0  push eax 
005ca8e1  call dword ptr [edx + 8] 
005ca8e4  mov ecx, dword ptr [ebp - 0x14] 
005ca8e7  mov eax, dword ptr [ebp - 4] 
005ca8ea  pop edi 
005ca8eb  pop esi 
005ca8ec  mov dword ptr fs:[0], ecx 
005ca8f3  pop ebx 
005ca8f4  mov esp, ebp 
005ca8f6  pop ebp 
005ca8f7  ret 4 
005ca8fa  nop  
005ca8fb  nop  
005ca8fc  nop  
005ca8fd  nop  
005ca8fe  nop  
005ca8ff  nop  
