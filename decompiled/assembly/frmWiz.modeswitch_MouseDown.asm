005a8d40  push ebp 
005a8d41  mov ebp, esp 
005a8d43  sub esp, 0xc 
005a8d46  push 0x402376 
005a8d4b  mov eax, dword ptr fs:[0] 
005a8d51  push eax 
005a8d52  mov dword ptr fs:[0], esp 
005a8d59  sub esp, 0x2c 
005a8d5c  push ebx 
005a8d5d  push esi 
005a8d5e  push edi 
005a8d5f  mov edi, dword ptr [ebp + 8] 
005a8d62  mov eax, edi 
005a8d64  and edi, 0xfffffffe 
005a8d67  mov ecx, dword ptr [edi] 
005a8d69  mov dword ptr [ebp - 0xc], esp 
005a8d6c  and eax, 1 
005a8d6f  mov dword ptr [ebp - 8], 0x401d18 
005a8d76  push edi 
005a8d77  mov dword ptr [ebp - 4], eax 
005a8d7a  mov dword ptr [ebp + 8], edi 
005a8d7d  call dword ptr [ecx + 4] 
005a8d80  mov eax, dword ptr [0x5e136c] 
005a8d85  test eax, eax 
005a8d87  mov dword ptr [ebp - 0x18], 0 
005a8d8e  mov dword ptr [ebp - 0x1c], 0 
005a8d95  jne 0x5a8da7 
005a8d97  push 0x5e136c 
005a8d9c  push 0x40c8e8 
005a8da1  call dword ptr [0x5ea460] __vbaNew2
005a8da7  mov esi, dword ptr [0x5e136c] 
005a8dad  mov edx, dword ptr [esi] 
005a8daf  lea eax, [ebp - 0x18] 
005a8db2  push eax 
005a8db3  push esi 
005a8db4  call dword ptr [edx + 0x18] 
005a8db7  test eax, eax 
005a8db9  jge 0x5a8dca 
005a8dbb  push 0x18 
005a8dbd  push 0x40c8d8 
005a8dc2  push esi 
005a8dc3  push eax 
005a8dc4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8dca  mov eax, dword ptr [ebp - 0x18] 
005a8dcd  mov ecx, dword ptr [eax] 
005a8dcf  lea edx, [ebp - 0x1c] 
005a8dd2  push edx 
005a8dd3  push eax 
005a8dd4  mov esi, eax 
005a8dd6  call dword ptr [ecx + 0x80] 
005a8ddc  test eax, eax 
005a8dde  jge 0x5a8df2 
005a8de0  push 0x80 
005a8de5  push 0x40d900 
005a8dea  push esi 
005a8deb  push eax 
005a8dec  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a8df2  movsx eax, word ptr [0x5e0088] 
005a8df9  mov dword ptr [ebp - 0x3c], eax 
005a8dfc  fild dword ptr [ebp - 0x3c] 
005a8dff  fstp dword ptr [ebp - 0x40] 
005a8e02  fld dword ptr [ebp - 0x40] 
005a8e05  cmp dword ptr [0x5e0000], 0 
005a8e0c  jne 0x5a8e16 
005a8e0e  fdiv dword ptr [0x401d00] 
005a8e14  jmp 0x5a8e21 
005a8e16  push dword ptr [0x401d00] 
005a8e1c  call 0x402388 
005a8e21  fmul dword ptr [0x401d04] 
005a8e27  fmul dword ptr [ebp - 0x1c] 
005a8e2a  cmp dword ptr [0x5e0000], 0 
005a8e31  jne 0x5a8e3b 
005a8e33  fdiv dword ptr [0x401d08] 
005a8e39  jmp 0x5a8e46 
005a8e3b  push dword ptr [0x401d08] 
005a8e41  call 0x402388 
005a8e46  fnstsw ax 
005a8e48  test al, 0xd 
005a8e4a  jne 0x5a8ebe 
005a8e4c  call dword ptr [0x5ea374] __vbaFpR4
005a8e52  mov ecx, dword ptr [ebp + 0x14] 
005a8e55  fcomp dword ptr [ecx] 
005a8e57  fnstsw ax 
005a8e59  test ah, 0x41 
005a8e5c  jne 0x5a8e65 
005a8e5e  mov esi, 1 
005a8e63  jmp 0x5a8e67 
005a8e65  xor esi, esi 
005a8e67  lea ecx, [ebp - 0x18] 
005a8e6a  call dword ptr [0x5ea514] __vbaFreeObj
005a8e70  neg esi 
005a8e72  test si, si 
005a8e75  je 0x5a8e7f 
005a8e77  mov word ptr [edi + 0x34], 1 
005a8e7d  jmp 0x5a8e85 
005a8e7f  mov word ptr [edi + 0x34], 2 
005a8e85  mov dword ptr [ebp - 4], 0 
005a8e8c  wait  
005a8e8d  push 0x5a8e9f 
005a8e92  jmp 0x5a8e9e 
005a8e94  lea ecx, [ebp - 0x18] 
005a8e97  call dword ptr [0x5ea514] __vbaFreeObj
005a8e9d  ret  
005a8e9e  ret  
005a8e9f  mov eax, dword ptr [ebp + 8] 
005a8ea2  mov edx, dword ptr [eax] 
005a8ea4  push eax 
005a8ea5  call dword ptr [edx + 8] 
005a8ea8  mov ecx, dword ptr [ebp - 0x14] 
005a8eab  mov eax, dword ptr [ebp - 4] 
005a8eae  pop edi 
005a8eaf  pop esi 
005a8eb0  mov dword ptr fs:[0], ecx 
005a8eb7  pop ebx 
005a8eb8  mov esp, ebp 
005a8eba  pop ebp 
005a8ebb  ret 0x14 
005a8ebe  jmp 0x40237c 
005a8ec3  nop  
005a8ec4  nop  
005a8ec5  nop  
005a8ec6  nop  
005a8ec7  nop  
005a8ec8  nop  
005a8ec9  nop  
005a8eca  nop  
005a8ecb  nop  
005a8ecc  nop  
005a8ecd  nop  
005a8ece  nop  
005a8ecf  nop  
