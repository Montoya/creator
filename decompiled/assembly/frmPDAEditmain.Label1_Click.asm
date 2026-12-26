00597250  push ebp 
00597251  mov ebp, esp 
00597253  sub esp, 0xc 
00597256  push 0x402376 
0059725b  mov eax, dword ptr fs:[0] 
00597261  push eax 
00597262  mov dword ptr fs:[0], esp 
00597269  sub esp, 0x14 
0059726c  push ebx 
0059726d  push esi 
0059726e  mov esi, dword ptr [ebp + 8] 
00597271  push edi 
00597272  mov eax, esi 
00597274  and esi, 0xfffffffe 
00597277  mov ecx, dword ptr [esi] 
00597279  mov dword ptr [ebp - 0xc], esp 
0059727c  and eax, 1 
0059727f  mov dword ptr [ebp - 8], 0x401980 
00597286  push esi 
00597287  mov dword ptr [ebp - 4], eax 
0059728a  mov dword ptr [ebp + 8], esi 
0059728d  call dword ptr [ecx + 4] 
00597290  mov edx, dword ptr [esi] 
00597292  push esi 
00597293  mov dword ptr [ebp - 0x18], 0 
0059729a  call dword ptr [edx + 0x310] 
005972a0  push eax 
005972a1  lea eax, [ebp - 0x18] 
005972a4  push eax 
005972a5  call dword ptr [0x5ea358] __vbaObjSet
005972ab  mov esi, eax 
005972ad  mov ecx, dword ptr [esi] 
005972af  push 0 
005972b1  push esi 
005972b2  call dword ptr [ecx + 0x9c] 
005972b8  test eax, eax 
005972ba  jge 0x5972ce 
005972bc  push 0x9c 
005972c1  push 0x4108fc 
005972c6  push esi 
005972c7  push eax 
005972c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005972ce  lea ecx, [ebp - 0x18] 
005972d1  call dword ptr [0x5ea514] __vbaFreeObj
005972d7  mov dword ptr [ebp - 4], 0 
005972de  push 0x5972f0 
005972e3  jmp 0x5972ef 
005972e5  lea ecx, [ebp - 0x18] 
005972e8  call dword ptr [0x5ea514] __vbaFreeObj
005972ee  ret  
005972ef  ret  
005972f0  mov eax, dword ptr [ebp + 8] 
005972f3  mov edx, dword ptr [eax] 
005972f5  push eax 
005972f6  call dword ptr [edx + 8] 
005972f9  mov ecx, dword ptr [ebp - 0x14] 
005972fc  mov eax, dword ptr [ebp - 4] 
005972ff  pop edi 
00597300  pop esi 
00597301  mov dword ptr fs:[0], ecx 
00597308  pop ebx 
00597309  mov esp, ebp 
0059730b  pop ebp 
0059730c  ret 8 
0059730f  nop  
