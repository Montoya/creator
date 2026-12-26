005abb80  push ebp 
005abb81  mov ebp, esp 
005abb83  sub esp, 8 
005abb86  push 0x402376 
005abb8b  mov eax, dword ptr fs:[0] 
005abb91  push eax 
005abb92  mov dword ptr fs:[0], esp 
005abb99  sub esp, 0x18 
005abb9c  push ebx 
005abb9d  push esi 
005abb9e  push edi 
005abb9f  mov edx, 0x40d580 
005abba4  lea ecx, [ebp - 0x14] 
005abba7  mov dword ptr [ebp - 8], esp 
005abbaa  mov dword ptr [ebp - 4], 0x401d88 
005abbb1  mov dword ptr [ebp - 0x14], 0 
005abbb8  mov dword ptr [ebp - 0x24], 0 
005abbbf  call dword ptr [0x5ea474] __vbaStrCopy
005abbc5  lea eax, [ebp - 0x14] 
005abbc8  push eax 
005abbc9  call 0x5b50f0 
005abbce  lea ecx, [ebp - 0x14] 
005abbd1  call dword ptr [0x5ea510] __vbaFreeStr
005abbd7  lea edx, [ebp - 0x24] 
005abbda  mov ecx, 0x5e063c 
005abbdf  mov dword ptr [ebp - 0x1c], 0 
005abbe6  mov dword ptr [ebp - 0x24], 2 
005abbed  call dword ptr [0x5ea2cc] __vbaVarMove
005abbf3  push 0x5abc05 
005abbf8  jmp 0x5abc04 
005abbfa  lea ecx, [ebp - 0x14] 
005abbfd  call dword ptr [0x5ea510] __vbaFreeStr
005abc03  ret  
005abc04  ret  
005abc05  mov ecx, dword ptr [ebp - 0x10] 
005abc08  pop edi 
005abc09  pop esi 
005abc0a  mov dword ptr fs:[0], ecx 
005abc11  pop ebx 
005abc12  mov esp, ebp 
005abc14  pop ebp 
005abc15  ret  
005abc16  nop  
005abc17  nop  
005abc18  nop  
005abc19  nop  
005abc1a  nop  
005abc1b  nop  
005abc1c  nop  
005abc1d  nop  
005abc1e  nop  
005abc1f  nop  
