00596c90  push ebp 
00596c91  mov ebp, esp 
00596c93  sub esp, 0xc 
00596c96  push 0x402376 
00596c9b  mov eax, dword ptr fs:[0] 
00596ca1  push eax 
00596ca2  mov dword ptr fs:[0], esp 
00596ca9  sub esp, 0x14 
00596cac  push ebx 
00596cad  push esi 
00596cae  mov esi, dword ptr [ebp + 8] 
00596cb1  push edi 
00596cb2  mov eax, esi 
00596cb4  and esi, 0xfffffffe 
00596cb7  mov ecx, dword ptr [esi] 
00596cb9  mov dword ptr [ebp - 0xc], esp 
00596cbc  and eax, 1 
00596cbf  mov dword ptr [ebp - 8], 0x401940 
00596cc6  push esi 
00596cc7  mov dword ptr [ebp - 4], eax 
00596cca  mov dword ptr [ebp + 8], esi 
00596ccd  call dword ptr [ecx + 4] 
00596cd0  mov eax, dword ptr [ebp + 0x10] 
00596cd3  xor edx, edx 
00596cd5  cmp word ptr [eax], 2 
00596cd9  mov eax, dword ptr [ebp + 0x14] 
00596cdc  setne dl 
00596cdf  xor ecx, ecx 
00596ce1  cmp word ptr [eax], 1 
00596ce5  mov dword ptr [ebp - 0x18], 0 
00596cec  setne cl 
00596cef  or edx, ecx 
00596cf1  jne 0x596d33 
00596cf3  mov ecx, dword ptr [esi] 
00596cf5  push esi 
00596cf6  call dword ptr [ecx + 0x310] 
00596cfc  push eax 
00596cfd  lea edx, [ebp - 0x18] 
00596d00  push edx 
00596d01  call dword ptr [0x5ea358] __vbaObjSet
00596d07  mov esi, eax 
00596d09  mov eax, dword ptr [esi] 
00596d0b  push -1 
00596d0d  push esi 
00596d0e  call dword ptr [eax + 0x9c] 
00596d14  test eax, eax 
00596d16  jge 0x596d2a 
00596d18  push 0x9c 
00596d1d  push 0x4108fc 
00596d22  push esi 
00596d23  push eax 
00596d24  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596d2a  lea ecx, [ebp - 0x18] 
00596d2d  call dword ptr [0x5ea514] __vbaFreeObj
00596d33  mov dword ptr [ebp - 4], 0 
00596d3a  push 0x596d4c 
00596d3f  jmp 0x596d4b 
00596d41  lea ecx, [ebp - 0x18] 
00596d44  call dword ptr [0x5ea514] __vbaFreeObj
00596d4a  ret  
00596d4b  ret  
00596d4c  mov eax, dword ptr [ebp + 8] 
00596d4f  mov ecx, dword ptr [eax] 
00596d51  push eax 
00596d52  call dword ptr [ecx + 8] 
00596d55  mov ecx, dword ptr [ebp - 0x14] 
00596d58  mov eax, dword ptr [ebp - 4] 
00596d5b  pop edi 
00596d5c  pop esi 
00596d5d  mov dword ptr fs:[0], ecx 
00596d64  pop ebx 
00596d65  mov esp, ebp 
00596d67  pop ebp 
00596d68  ret 0x18 
00596d6b  nop  
00596d6c  nop  
00596d6d  nop  
00596d6e  nop  
00596d6f  nop  
