005cad20  push ebp 
005cad21  mov ebp, esp 
005cad23  sub esp, 8 
005cad26  push 0x402376 
005cad2b  mov eax, dword ptr fs:[0] 
005cad31  push eax 
005cad32  mov dword ptr fs:[0], esp 
005cad39  sub esp, 0x48 
005cad3c  push ebx 
005cad3d  push esi 
005cad3e  mov esi, dword ptr [0x5ea3c4] 
005cad44  xor eax, eax 
005cad46  push edi 
005cad47  mov dword ptr [ebp - 8], esp 
005cad4a  push eax 
005cad4b  mov dword ptr [ebp - 0x20], eax 
005cad4e  mov dword ptr [ebp - 0x24], eax 
005cad51  mov dword ptr [ebp - 0x34], eax 
005cad54  mov dword ptr [ebp - 0x44], eax 
005cad57  push 0x4130a4 
005cad5c  lea eax, [ebp - 0x20] 
005cad5f  push eax 
005cad60  mov dword ptr [ebp - 4], 0x4020c8 
005cad67  call esi 
005cad69  push eax 
005cad6a  lea ecx, [ebp - 0x34] 
005cad6d  push ecx 
005cad6e  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005cad74  add esp, 0x10 
005cad77  push eax 
005cad78  lea edx, [ebp - 0x24] 
005cad7b  push edx 
005cad7c  call dword ptr [0x5ea444] __vbaStrVarVal
005cad82  push eax 
005cad83  call dword ptr [0x5ea518] rtcR8ValFromBstr
005cad89  fsub qword ptr [0x402070] 
005cad8f  sub esp, 8 
005cad92  fnstsw ax 
005cad94  test al, 0xd 
005cad96  jne 0x5cae68 
005cad9c  fstp qword ptr [esp] 
005cad9f  call dword ptr [0x5ea3ec] __vbaStrR8
005cada5  sub esp, 0x10 
005cada8  mov edx, esp 
005cadaa  mov ecx, 8 
005cadaf  mov dword ptr [edx], ecx 
005cadb1  mov dword ptr [ebp - 0x44], ecx 
005cadb4  mov ecx, dword ptr [ebp - 0x40] 
005cadb7  mov dword ptr [edx + 4], ecx 
005cadba  mov dword ptr [edx + 8], eax 
005cadbd  mov dword ptr [ebp - 0x3c], eax 
005cadc0  mov eax, dword ptr [ebp - 0x38] 
005cadc3  push 0x4130a4 
005cadc8  lea ecx, [ebp - 0x20] 
005cadcb  push ecx 
005cadcc  mov dword ptr [edx + 0xc], eax 
005cadcf  call esi 
005cadd1  mov edi, dword ptr [0x5ea334] 
005cadd7  push eax 
005cadd8  call edi 
005cadda  lea ecx, [ebp - 0x24] 
005caddd  call dword ptr [0x5ea510] __vbaFreeStr
005cade3  lea edx, [ebp - 0x44] 
005cade6  push edx 
005cade7  lea eax, [ebp - 0x34] 
005cadea  push eax 
005cadeb  push 2 
005caded  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cadf3  add esp, 0xc 
005cadf6  sub esp, 0x10 
005cadf9  mov edx, esp 
005cadfb  mov ecx, 2 
005cae00  mov dword ptr [edx], ecx 
005cae02  mov ecx, dword ptr [ebp - 0x50] 
005cae05  mov dword ptr [edx + 4], ecx 
005cae08  mov eax, 0x1f4 
005cae0d  mov dword ptr [edx + 8], eax 
005cae10  mov eax, dword ptr [ebp - 0x48] 
005cae13  push 0x4130ac 
005cae18  lea ecx, [ebp - 0x20] 
005cae1b  push ecx 
005cae1c  mov dword ptr [edx + 0xc], eax 
005cae1f  call esi 
005cae21  push eax 
005cae22  call edi 
005cae24  wait  
005cae25  push 0x5cae53 
005cae2a  jmp 0x5cae49 
005cae2c  lea ecx, [ebp - 0x24] 
005cae2f  call dword ptr [0x5ea510] __vbaFreeStr
005cae35  lea edx, [ebp - 0x44] 
005cae38  push edx 
005cae39  lea eax, [ebp - 0x34] 
005cae3c  push eax 
005cae3d  push 2 
005cae3f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cae45  add esp, 0xc 
005cae48  ret  
005cae49  lea ecx, [ebp - 0x20] 
005cae4c  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005cae52  ret  
005cae53  mov ecx, dword ptr [ebp - 0x10] 
005cae56  pop edi 
005cae57  pop esi 
005cae58  xor eax, eax 
005cae5a  mov dword ptr fs:[0], ecx 
005cae61  pop ebx 
005cae62  mov esp, ebp 
005cae64  pop ebp 
005cae65  ret 4 
005cae68  jmp 0x40237c 
005cae6d  nop  
005cae6e  nop  
005cae6f  nop  
