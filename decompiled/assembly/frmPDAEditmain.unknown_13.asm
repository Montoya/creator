00597410  push ebp 
00597411  mov ebp, esp 
00597413  sub esp, 8 
00597416  push 0x402376 
0059741b  mov eax, dword ptr fs:[0] 
00597421  push eax 
00597422  mov dword ptr fs:[0], esp 
00597429  sub esp, 0x38 
0059742c  mov eax, dword ptr [ebp + 8] 
0059742f  mov ecx, dword ptr [eax] 
00597431  push ebx 
00597432  push esi 
00597433  push edi 
00597434  mov dword ptr [ebp - 8], esp 
00597437  push eax 
00597438  mov dword ptr [ebp - 4], 0x4019a0 
0059743f  mov dword ptr [ebp - 0x20], 0 
00597446  mov dword ptr [ebp - 0x24], 0 
0059744d  mov dword ptr [ebp - 0x38], 0 
00597454  call dword ptr [ecx + 0x334] 
0059745a  push eax 
0059745b  lea edx, [ebp - 0x24] 
0059745e  push edx 
0059745f  call dword ptr [0x5ea358] __vbaObjSet
00597465  lea ecx, [ebp - 0x38] 
00597468  mov esi, eax 
0059746a  mov eax, dword ptr [esi] 
0059746c  push ecx 
0059746d  push esi 
0059746e  call dword ptr [eax + 0x58] 
00597471  test eax, eax 
00597473  jge 0x597484 
00597475  push 0x58 
00597477  push 0x40e0fc 
0059747c  push esi 
0059747d  push eax 
0059747e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597484  xor edx, edx 
00597486  cmp word ptr [ebp - 0x38], -1 
0059748b  lea ecx, [ebp - 0x24] 
0059748e  sete dl 
00597491  neg edx 
00597493  mov esi, edx 
00597495  call dword ptr [0x5ea514] __vbaFreeObj
0059749b  test si, si 
0059749e  mov eax, 0x410a7c 
005974a3  jne 0x5974aa 
005974a5  mov eax, 0x410a94 
005974aa  sub esp, 0x10 
005974ad  mov edx, esp 
005974af  mov ecx, 8 
005974b4  mov dword ptr [edx], ecx 
005974b6  mov ecx, dword ptr [ebp - 0x30] 
005974b9  mov dword ptr [edx + 4], ecx 
005974bc  mov dword ptr [edx + 8], eax 
005974bf  mov eax, dword ptr [ebp - 0x28] 
005974c2  push 0x410a84 
005974c7  lea ecx, [ebp - 0x20] 
005974ca  push ecx 
005974cb  mov dword ptr [edx + 0xc], eax 
005974ce  call dword ptr [0x5ea3c4] __vbaObjVar
005974d4  push eax 
005974d5  call dword ptr [0x5ea334] __vbaLateMemSt
005974db  push 0x5974f6 
005974e0  jmp 0x5974ec 
005974e2  lea ecx, [ebp - 0x24] 
005974e5  call dword ptr [0x5ea514] __vbaFreeObj
005974eb  ret  
005974ec  lea ecx, [ebp - 0x20] 
005974ef  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005974f5  ret  
005974f6  mov ecx, dword ptr [ebp - 0x10] 
005974f9  pop edi 
005974fa  pop esi 
005974fb  xor eax, eax 
005974fd  mov dword ptr fs:[0], ecx 
00597504  pop ebx 
00597505  mov esp, ebp 
00597507  pop ebp 
00597508  ret 4 
0059750b  nop  
0059750c  nop  
0059750d  nop  
0059750e  nop  
0059750f  nop  
