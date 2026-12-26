005d9000  push ebp 
005d9001  mov ebp, esp 
005d9003  sub esp, 0xc 
005d9006  push 0x402376 
005d900b  mov eax, dword ptr fs:[0] 
005d9011  push eax 
005d9012  mov dword ptr fs:[0], esp 
005d9019  sub esp, 0x24 
005d901c  push ebx 
005d901d  mov ebx, dword ptr [ebp + 8] 
005d9020  push esi 
005d9021  push edi 
005d9022  mov eax, ebx 
005d9024  and ebx, 0xfffffffe 
005d9027  mov ecx, dword ptr [ebx] 
005d9029  mov dword ptr [ebp - 0xc], esp 
005d902c  and eax, 1 
005d902f  mov dword ptr [ebp - 8], 0x402278 
005d9036  push ebx 
005d9037  mov dword ptr [ebp - 4], eax 
005d903a  mov dword ptr [ebp + 8], ebx 
005d903d  call dword ptr [ecx + 4] 
005d9040  mov eax, dword ptr [0x5e136c] 
005d9045  xor edi, edi 
005d9047  cmp eax, edi 
005d9049  mov dword ptr [ebp - 0x18], edi 
005d904c  mov dword ptr [ebp - 0x1c], edi 
005d904f  jne 0x5d9061 
005d9051  push 0x5e136c 
005d9056  push 0x40c8e8 
005d905b  call dword ptr [0x5ea460] __vbaNew2
005d9061  mov esi, dword ptr [0x5e136c] 
005d9067  mov edx, dword ptr [esi] 
005d9069  lea eax, [ebp - 0x18] 
005d906c  push eax 
005d906d  push esi 
005d906e  call dword ptr [edx + 0x18] 
005d9071  cmp eax, edi 
005d9073  jge 0x5d9088 
005d9075  mov edi, dword ptr [0x5ea324] 
005d907b  push 0x18 
005d907d  push 0x40c8d8 
005d9082  push esi 
005d9083  push eax 
005d9084  call edi 
005d9086  jmp 0x5d908e 
005d9088  mov edi, dword ptr [0x5ea324] 
005d908e  mov eax, dword ptr [ebp - 0x18] 
005d9091  mov ecx, dword ptr [eax] 
005d9093  lea edx, [ebp - 0x1c] 
005d9096  push edx 
005d9097  push eax 
005d9098  mov esi, eax 
005d909a  call dword ptr [ecx + 0x98] 
005d90a0  test eax, eax 
005d90a2  jge 0x5d90b2 
005d90a4  push 0x98 
005d90a9  push 0x40d900 
005d90ae  push esi 
005d90af  push eax 
005d90b0  call edi 
005d90b2  mov ecx, dword ptr [ebp - 0x1c] 
005d90b5  mov eax, dword ptr [ebx] 
005d90b7  push ecx 
005d90b8  push ebx 
005d90b9  call dword ptr [eax + 0x84] 
005d90bf  test eax, eax 
005d90c1  jge 0x5d90d1 
005d90c3  push 0x84 
005d90c8  push 0x411c0c 
005d90cd  push ebx 
005d90ce  push eax 
005d90cf  call edi 
005d90d1  lea ecx, [ebp - 0x18] 
005d90d4  call dword ptr [0x5ea514] __vbaFreeObj
005d90da  mov eax, dword ptr [0x5e136c] 
005d90df  test eax, eax 
005d90e1  jne 0x5d90f3 
005d90e3  push 0x5e136c 
005d90e8  push 0x40c8e8 
005d90ed  call dword ptr [0x5ea460] __vbaNew2
005d90f3  mov esi, dword ptr [0x5e136c] 
005d90f9  mov edx, dword ptr [esi] 
005d90fb  lea eax, [ebp - 0x18] 
005d90fe  push eax 
005d90ff  push esi 
005d9100  call dword ptr [edx + 0x18] 
005d9103  test eax, eax 
005d9105  jge 0x5d9112 
005d9107  push 0x18 
005d9109  push 0x40c8d8 
005d910e  push esi 
005d910f  push eax 
005d9110  call edi 
005d9112  mov eax, dword ptr [ebp - 0x18] 
005d9115  mov ecx, dword ptr [eax] 
005d9117  lea edx, [ebp - 0x1c] 
005d911a  push edx 
005d911b  push eax 
005d911c  mov esi, eax 
005d911e  call dword ptr [ecx + 0x50] 
005d9121  test eax, eax 
005d9123  jge 0x5d9130 
005d9125  push 0x50 
005d9127  push 0x40d900 
005d912c  push esi 
005d912d  push eax 
005d912e  call edi 
005d9130  mov ecx, dword ptr [ebp - 0x1c] 
005d9133  mov eax, dword ptr [ebx] 
005d9135  push ecx 
005d9136  push ebx 
005d9137  call dword ptr [eax + 0x8c] 
005d913d  test eax, eax 
005d913f  jge 0x5d914f 
005d9141  push 0x8c 
005d9146  push 0x411c0c 
005d914b  push ebx 
005d914c  push eax 
005d914d  call edi 
005d914f  lea ecx, [ebp - 0x18] 
005d9152  call dword ptr [0x5ea514] __vbaFreeObj
005d9158  mov dword ptr [ebp - 4], 0 
005d915f  wait  
005d9160  push 0x5d9172 
005d9165  jmp 0x5d9171 
005d9167  lea ecx, [ebp - 0x18] 
005d916a  call dword ptr [0x5ea514] __vbaFreeObj
005d9170  ret  
005d9171  ret  
005d9172  mov eax, dword ptr [ebp + 8] 
005d9175  mov edx, dword ptr [eax] 
005d9177  push eax 
005d9178  call dword ptr [edx + 8] 
005d917b  mov ecx, dword ptr [ebp - 0x14] 
005d917e  mov eax, dword ptr [ebp - 4] 
005d9181  pop edi 
005d9182  pop esi 
005d9183  mov dword ptr fs:[0], ecx 
005d918a  pop ebx 
005d918b  mov esp, ebp 
005d918d  pop ebp 
005d918e  ret 4 
005d9191  nop  
005d9192  nop  
005d9193  nop  
005d9194  nop  
005d9195  nop  
005d9196  nop  
005d9197  nop  
005d9198  nop  
005d9199  nop  
005d919a  nop  
005d919b  nop  
005d919c  nop  
005d919d  nop  
005d919e  nop  
005d919f  nop  
