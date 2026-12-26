005a2e00  push ebp 
005a2e01  mov ebp, esp 
005a2e03  sub esp, 8 
005a2e06  push 0x402376 
005a2e0b  mov eax, dword ptr fs:[0] 
005a2e11  push eax 
005a2e12  mov dword ptr fs:[0], esp 
005a2e19  sub esp, 0x28 
005a2e1c  mov eax, dword ptr [0x5e0588] 
005a2e21  test eax, eax 
005a2e23  push ebx 
005a2e24  push esi 
005a2e25  push edi 
005a2e26  mov dword ptr [ebp - 8], esp 
005a2e29  mov dword ptr [ebp - 4], 0x401c88 
005a2e30  mov dword ptr [ebp - 0x14], 0 
005a2e37  mov esi, 8 
005a2e3c  mov edi, 2 
005a2e41  mov ebx, 1 
005a2e46  jne 0x5a2e5d 
005a2e48  push 0x5e0588 
005a2e4d  push 0x4090f8 
005a2e52  call dword ptr [0x5ea460] __vbaNew2
005a2e58  mov eax, dword ptr [0x5e0588] 
005a2e5d  mov edx, dword ptr [ebp - 0x20] 
005a2e60  sub esp, 0x10 
005a2e63  mov ecx, esp 
005a2e65  mov dword ptr [ecx], edi 
005a2e67  mov dword ptr [ecx + 4], edx 
005a2e6a  mov edx, dword ptr [ebp - 0x18] 
005a2e6d  mov dword ptr [ecx + 8], esi 
005a2e70  mov dword ptr [ecx + 0xc], edx 
005a2e73  sub esp, 0x10 
005a2e76  mov edx, esp 
005a2e78  mov ecx, 2 
005a2e7d  mov dword ptr [edx], ecx 
005a2e7f  mov ecx, dword ptr [ebp - 0x30] 
005a2e82  mov dword ptr [edx + 4], ecx 
005a2e85  mov ecx, dword ptr [ebp - 0x28] 
005a2e88  push 2 
005a2e8a  mov dword ptr [edx + 8], ebx 
005a2e8d  push 5 
005a2e8f  mov dword ptr [edx + 0xc], ecx 
005a2e92  mov edx, dword ptr [eax] 
005a2e94  push eax 
005a2e95  call dword ptr [edx + 0x34c] 
005a2e9b  push eax 
005a2e9c  lea eax, [ebp - 0x14] 
005a2e9f  push eax 
005a2ea0  call dword ptr [0x5ea358] __vbaObjSet
005a2ea6  push eax 
005a2ea7  call dword ptr [0x5ea2e4] __vbaLateIdCall
005a2ead  add esp, 0x2c 
005a2eb0  lea ecx, [ebp - 0x14] 
005a2eb3  call dword ptr [0x5ea514] __vbaFreeObj
005a2eb9  push 0x5a2ecb 
005a2ebe  jmp 0x5a2eca 
005a2ec0  lea ecx, [ebp - 0x14] 
005a2ec3  call dword ptr [0x5ea514] __vbaFreeObj
005a2ec9  ret  
005a2eca  ret  
005a2ecb  mov ecx, dword ptr [ebp - 0x10] 
005a2ece  pop edi 
005a2ecf  pop esi 
005a2ed0  xor eax, eax 
005a2ed2  mov dword ptr fs:[0], ecx 
005a2ed9  pop ebx 
005a2eda  mov esp, ebp 
005a2edc  pop ebp 
005a2edd  ret 4 
