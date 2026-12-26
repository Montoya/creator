10008310  movsx eax, word ptr [esp + 4]
10008315  push ebx
10008316  push ebp
10008317  push esi
10008318  push edi
10008319  mov edi, dword ptr [0x1001bc58]
1000831f  mov eax, dword ptr [edi + eax*4]
10008322  test eax, eax
10008324  je 0x100083b8
1000832a  mov ecx, dword ptr [esp + 0x18]
1000832e  test ecx, ecx
10008330  je 0x10008371
10008332  mov esi, dword ptr [eax + 0x5c]
10008335  xor edx, edx
10008337  test esi, esi
10008339  jle 0x100083b8
1000833b  mov ecx, dword ptr [eax + 0x74]
1000833e  mov ebp, dword ptr [esp + 0x1c]
10008342  mov bl, 1
10008344  xor eax, eax
10008346  mov ax, word ptr [ecx]
10008349  mov eax, dword ptr [edi + eax*4]
1000834c  test eax, eax
1000834e  je 0x10008361
10008350  cmp dword ptr [eax + 0x2c], 0
10008354  je 0x10008361
10008356  test byte ptr [eax + 0x84], bl
1000835c  jne 0x10008361
1000835e  dec ebp
1000835f  je 0x100083b0
10008361  inc edx
10008362  add ecx, 2
10008365  cmp edx, esi
10008367  jl 0x10008344
10008369  xor ax, ax
1000836c  pop edi
1000836d  pop esi
1000836e  pop ebp
1000836f  pop ebx
10008370  ret 
10008371  mov esi, dword ptr [eax + 0x60]
10008374  xor edx, edx
10008376  test esi, esi
10008378  jle 0x100083b8
1000837a  mov ecx, dword ptr [eax + 0x78]
1000837d  mov ebp, dword ptr [esp + 0x1c]
10008381  mov bl, 1
10008383  xor eax, eax
10008385  mov ax, word ptr [ecx]
10008388  mov eax, dword ptr [edi + eax*4]
1000838b  test eax, eax
1000838d  je 0x100083a0
1000838f  cmp dword ptr [eax + 0x2c], 0
10008393  je 0x100083a0
10008395  test byte ptr [eax + 0x84], bl
1000839b  jne 0x100083a0
1000839d  dec ebp
1000839e  je 0x100083b0
100083a0  inc edx
100083a1  add ecx, 2
100083a4  cmp edx, esi
100083a6  jl 0x10008383
100083a8  xor ax, ax
100083ab  pop edi
100083ac  pop esi
100083ad  pop ebp
100083ae  pop ebx
100083af  ret 
100083b0  mov ax, word ptr [eax]
100083b3  pop edi
100083b4  pop esi
100083b5  pop ebp
100083b6  pop ebx
100083b7  ret 
100083b8  pop edi
100083b9  pop esi
100083ba  pop ebp
100083bb  xor ax, ax
100083be  pop ebx
100083bf  ret 
