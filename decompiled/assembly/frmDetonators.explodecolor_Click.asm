005dbf60  push ebp 
005dbf61  mov ebp, esp 
005dbf63  sub esp, 0xc 
005dbf66  push 0x402376 
005dbf6b  mov eax, dword ptr fs:[0] 
005dbf71  push eax 
005dbf72  mov dword ptr fs:[0], esp 
005dbf79  sub esp, 0x2c 
005dbf7c  mov eax, dword ptr [ebp + 8] 
005dbf7f  push ebx 
005dbf80  push esi 
005dbf81  push edi 
005dbf82  mov ecx, eax 
005dbf84  and eax, 0xfffffffe 
005dbf87  mov edx, dword ptr [eax] 
005dbf89  mov dword ptr [ebp - 0xc], esp 
005dbf8c  and ecx, 1 
005dbf8f  mov dword ptr [ebp - 8], 0x4022d8 
005dbf96  push eax 
005dbf97  mov dword ptr [ebp - 4], ecx 
005dbf9a  mov dword ptr [ebp + 8], eax 
005dbf9d  call dword ptr [edx + 4] 
005dbfa0  xor esi, esi 
005dbfa2  push 0x5e017c 
005dbfa7  lea eax, [ebp - 0x38] 
005dbfaa  mov dword ptr [ebp - 0x38], esi 
005dbfad  push eax 
005dbfae  mov dword ptr [ebp - 0x18], esi 
005dbfb1  mov dword ptr [ebp - 0x28], esi 
005dbfb4  mov dword ptr [ebp - 0x30], 1 
005dbfbb  mov dword ptr [ebp - 0x38], 0x8002 
005dbfc2  call dword ptr [0x5ea3c0] __vbaVarTstEq
005dbfc8  test ax, ax 
005dbfcb  je 0x5dbfed 
005dbfcd  mov edx, 0x4133f0 
005dbfd2  lea ecx, [ebp - 0x18] 
005dbfd5  call dword ptr [0x5ea474] __vbaStrCopy
005dbfdb  lea ecx, [ebp - 0x18] 
005dbfde  push ecx 
005dbfdf  call 0x5b0550 
005dbfe4  lea ecx, [ebp - 0x18] 
005dbfe7  call dword ptr [0x5ea510] __vbaFreeStr
005dbfed  mov dword ptr [ebp - 4], esi 
005dbff0  push 0x5dc00b 
005dbff5  jmp 0x5dc00a 
005dbff7  lea ecx, [ebp - 0x18] 
005dbffa  call dword ptr [0x5ea510] __vbaFreeStr
005dc000  lea ecx, [ebp - 0x28] 
005dc003  call dword ptr [0x5ea2d8] __vbaFreeVar
005dc009  ret  
005dc00a  ret  
005dc00b  mov eax, dword ptr [ebp + 8] 
005dc00e  mov edx, dword ptr [eax] 
005dc010  push eax 
005dc011  call dword ptr [edx + 8] 
005dc014  mov ecx, dword ptr [ebp - 0x14] 
005dc017  mov eax, dword ptr [ebp - 4] 
005dc01a  pop edi 
005dc01b  pop esi 
005dc01c  mov dword ptr fs:[0], ecx 
005dc023  pop ebx 
005dc024  mov esp, ebp 
005dc026  pop ebp 
005dc027  ret 8 
005dc02a  nop  
005dc02b  nop  
005dc02c  nop  
005dc02d  nop  
005dc02e  nop  
005dc02f  nop  
