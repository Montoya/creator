00597310  push ebp 
00597311  mov ebp, esp 
00597313  sub esp, 0xc 
00597316  push 0x402376 
0059731b  mov eax, dword ptr fs:[0] 
00597321  push eax 
00597322  mov dword ptr fs:[0], esp 
00597329  sub esp, 0x14 
0059732c  push ebx 
0059732d  push esi 
0059732e  mov esi, dword ptr [ebp + 8] 
00597331  push edi 
00597332  mov eax, esi 
00597334  and esi, 0xfffffffe 
00597337  mov ecx, dword ptr [esi] 
00597339  mov dword ptr [ebp - 0xc], esp 
0059733c  and eax, 1 
0059733f  mov dword ptr [ebp - 8], 0x401990 
00597346  push esi 
00597347  mov dword ptr [ebp - 4], eax 
0059734a  mov dword ptr [ebp + 8], esi 
0059734d  call dword ptr [ecx + 4] 
00597350  mov edx, dword ptr [esi] 
00597352  push esi 
00597353  mov dword ptr [ebp - 0x18], 0 
0059735a  call dword ptr [edx + 0x368] 
00597360  mov ebx, dword ptr [0x5ea358] 
00597366  push eax 
00597367  lea eax, [ebp - 0x18] 
0059736a  push eax 
0059736b  call ebx 
0059736d  mov edi, eax 
0059736f  mov ecx, dword ptr [edi] 
00597371  push 0x410a58 
00597376  push edi 
00597377  call dword ptr [ecx + 0xbc] 
0059737d  test eax, eax 
0059737f  jge 0x597393 
00597381  push 0xbc 
00597386  push 0x40c980 
0059738b  push edi 
0059738c  push eax 
0059738d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597393  mov edi, dword ptr [0x5ea514] 
00597399  lea ecx, [ebp - 0x18] 
0059739c  call edi 
0059739e  mov edx, dword ptr [esi] 
005973a0  push esi 
005973a1  call dword ptr [edx + 0x338] 
005973a7  push eax 
005973a8  lea eax, [ebp - 0x18] 
005973ab  push eax 
005973ac  call ebx 
005973ae  mov esi, eax 
005973b0  mov ecx, dword ptr [esi] 
005973b2  push 0 
005973b4  push esi 
005973b5  call dword ptr [ecx + 0x8c] 
005973bb  test eax, eax 
005973bd  jge 0x5973d1 
005973bf  push 0x8c 
005973c4  push 0x410a68 
005973c9  push esi 
005973ca  push eax 
005973cb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005973d1  lea ecx, [ebp - 0x18] 
005973d4  call edi 
005973d6  mov dword ptr [ebp - 4], 0 
005973dd  push 0x5973ef 
005973e2  jmp 0x5973ee 
005973e4  lea ecx, [ebp - 0x18] 
005973e7  call dword ptr [0x5ea514] __vbaFreeObj
005973ed  ret  
005973ee  ret  
005973ef  mov eax, dword ptr [ebp + 8] 
005973f2  mov edx, dword ptr [eax] 
005973f4  push eax 
005973f5  call dword ptr [edx + 8] 
005973f8  mov ecx, dword ptr [ebp - 0x14] 
005973fb  mov eax, dword ptr [ebp - 4] 
005973fe  pop edi 
005973ff  pop esi 
00597400  mov dword ptr fs:[0], ecx 
00597407  pop ebx 
00597408  mov esp, ebp 
0059740a  pop ebp 
0059740b  ret 4 
0059740e  nop  
0059740f  nop  
