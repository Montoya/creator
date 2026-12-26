10017670  mov eax, dword ptr [0x1003d1f0]
10017675  mov dword ptr [0x1001bbf0], 1
1001767f  push ebx
10017680  push 0
10017682  mov eax, dword ptr [eax + 0x424]
10017688  mov bl, byte ptr [eax]
1001768a  mov byte ptr [eax], 0xff
1001768d  mov eax, dword ptr [0x1003d1f0]
10017692  mov ecx, dword ptr [eax + 0x304]
10017698  mov eax, dword ptr [eax + 0x2b8]
1001769e  movsx edx, word ptr [ecx]
100176a1  mov ecx, dword ptr [eax + edx*4 + 0x180]
100176a8  call dword ptr [ecx + 0x10]
100176ab  mov edx, dword ptr [0x1003d1f0]
100176b1  add esp, 4
100176b4  mov eax, dword ptr [edx + 0x424]
100176ba  mov byte ptr [eax], bl
100176bc  mov dword ptr [0x1001bbf0], 0
100176c6  pop ebx
100176c7  ret 
