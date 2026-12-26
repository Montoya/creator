00579dd0  push ebp 
00579dd1  mov ebp, esp 
00579dd3  sub esp, 0xc 
00579dd6  push 0x402376 
00579ddb  mov eax, dword ptr fs:[0] 
00579de1  push eax 
00579de2  mov dword ptr fs:[0], esp 
00579de9  sub esp, 0x2c 
00579dec  mov eax, dword ptr [ebp + 8] 
00579def  push ebx 
00579df0  push esi 
00579df1  push edi 
00579df2  mov ecx, eax 
00579df4  and eax, 0xfffffffe 
00579df7  mov edx, dword ptr [eax] 
00579df9  mov dword ptr [ebp - 0xc], esp 
00579dfc  and ecx, 1 
00579dff  mov dword ptr [ebp - 8], 0x4015e0 
00579e06  push eax 
00579e07  mov dword ptr [ebp - 4], ecx 
00579e0a  mov dword ptr [ebp + 8], eax 
00579e0d  call dword ptr [edx + 4] 
00579e10  xor esi, esi 
00579e12  push 0x5e017c 
00579e17  lea eax, [ebp - 0x38] 
00579e1a  mov dword ptr [ebp - 0x38], esi 
00579e1d  push eax 
00579e1e  mov dword ptr [ebp - 0x18], esi 
00579e21  mov dword ptr [ebp - 0x28], esi 
00579e24  mov dword ptr [ebp - 0x30], 1 
00579e2b  mov dword ptr [ebp - 0x38], 0x8002 
00579e32  call dword ptr [0x5ea3c0] __vbaVarTstEq
00579e38  test ax, ax 
00579e3b  je 0x579e5d 
00579e3d  mov edx, 0x40f530 
00579e42  lea ecx, [ebp - 0x18] 
00579e45  call dword ptr [0x5ea474] __vbaStrCopy
00579e4b  lea ecx, [ebp - 0x18] 
00579e4e  push ecx 
00579e4f  call 0x5b0550 
00579e54  lea ecx, [ebp - 0x18] 
00579e57  call dword ptr [0x5ea510] __vbaFreeStr
00579e5d  mov dword ptr [ebp - 4], esi 
00579e60  push 0x579e7b 
00579e65  jmp 0x579e7a 
00579e67  lea ecx, [ebp - 0x18] 
00579e6a  call dword ptr [0x5ea510] __vbaFreeStr
00579e70  lea ecx, [ebp - 0x28] 
00579e73  call dword ptr [0x5ea2d8] __vbaFreeVar
00579e79  ret  
00579e7a  ret  
00579e7b  mov eax, dword ptr [ebp + 8] 
00579e7e  mov edx, dword ptr [eax] 
00579e80  push eax 
00579e81  call dword ptr [edx + 8] 
00579e84  mov ecx, dword ptr [ebp - 0x14] 
00579e87  mov eax, dword ptr [ebp - 4] 
00579e8a  pop edi 
00579e8b  pop esi 
00579e8c  mov dword ptr fs:[0], ecx 
00579e93  pop ebx 
00579e94  mov esp, ebp 
00579e96  pop ebp 
00579e97  ret 4 
00579e9a  nop  
00579e9b  nop  
00579e9c  nop  
00579e9d  nop  
00579e9e  nop  
00579e9f  nop  
