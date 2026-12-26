00579f10  push ebp 
00579f11  mov ebp, esp 
00579f13  sub esp, 0xc 
00579f16  push 0x402376 
00579f1b  mov eax, dword ptr fs:[0] 
00579f21  push eax 
00579f22  mov dword ptr fs:[0], esp 
00579f29  sub esp, 0x2c 
00579f2c  mov eax, dword ptr [ebp + 8] 
00579f2f  push ebx 
00579f30  push esi 
00579f31  push edi 
00579f32  mov ecx, eax 
00579f34  and eax, 0xfffffffe 
00579f37  mov edx, dword ptr [eax] 
00579f39  mov dword ptr [ebp - 0xc], esp 
00579f3c  and ecx, 1 
00579f3f  mov dword ptr [ebp - 8], 0x4015f8 
00579f46  push eax 
00579f47  mov dword ptr [ebp - 4], ecx 
00579f4a  mov dword ptr [ebp + 8], eax 
00579f4d  call dword ptr [edx + 4] 
00579f50  xor esi, esi 
00579f52  push 0x5e017c 
00579f57  lea eax, [ebp - 0x38] 
00579f5a  mov dword ptr [ebp - 0x38], esi 
00579f5d  push eax 
00579f5e  mov dword ptr [ebp - 0x18], esi 
00579f61  mov dword ptr [ebp - 0x28], esi 
00579f64  mov dword ptr [ebp - 0x30], 1 
00579f6b  mov dword ptr [ebp - 0x38], 0x8002 
00579f72  call dword ptr [0x5ea3c0] __vbaVarTstEq
00579f78  test ax, ax 
00579f7b  je 0x579f9d 
00579f7d  mov edx, 0x40f540 
00579f82  lea ecx, [ebp - 0x18] 
00579f85  call dword ptr [0x5ea474] __vbaStrCopy
00579f8b  lea ecx, [ebp - 0x18] 
00579f8e  push ecx 
00579f8f  call 0x5b0550 
00579f94  lea ecx, [ebp - 0x18] 
00579f97  call dword ptr [0x5ea510] __vbaFreeStr
00579f9d  mov dword ptr [ebp - 4], esi 
00579fa0  push 0x579fbb 
00579fa5  jmp 0x579fba 
00579fa7  lea ecx, [ebp - 0x18] 
00579faa  call dword ptr [0x5ea510] __vbaFreeStr
00579fb0  lea ecx, [ebp - 0x28] 
00579fb3  call dword ptr [0x5ea2d8] __vbaFreeVar
00579fb9  ret  
00579fba  ret  
00579fbb  mov eax, dword ptr [ebp + 8] 
00579fbe  mov edx, dword ptr [eax] 
00579fc0  push eax 
00579fc1  call dword ptr [edx + 8] 
00579fc4  mov ecx, dword ptr [ebp - 0x14] 
00579fc7  mov eax, dword ptr [ebp - 4] 
00579fca  pop edi 
00579fcb  pop esi 
00579fcc  mov dword ptr fs:[0], ecx 
00579fd3  pop ebx 
00579fd4  mov esp, ebp 
00579fd6  pop ebp 
00579fd7  ret 4 
00579fda  nop  
00579fdb  nop  
00579fdc  nop  
00579fdd  nop  
00579fde  nop  
00579fdf  nop  
