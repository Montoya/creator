10013230  push ebx
10013231  mov ebx, dword ptr [esp + 8]
10013235  push ebp
10013236  push esi
10013237  push edi
10013238  push 0
1001323a  push ebx
1001323b  call 0x10001370
10013240  mov edi, dword ptr [eax + 8]
10013243  mov ecx, dword ptr [eax + 0x26]
10013246  mov esi, dword ptr [eax + 0x2e]
10013249  add esp, 8
1001324c  test edi, edi
1001324e  je 0x1001326f
10013250  mov edx, dword ptr [eax + 0x3a]
10013253  and edx, 7
10013256  cmp dl, 2
10013259  je 0x1001326f
1001325b  mov ebp, dword ptr [eax + edi + 0x26]
1001325f  add eax, edi
10013261  add ecx, ebp
10013263  mov edi, dword ptr [eax + 0x2e]
10013266  add esi, edi
10013268  mov edi, dword ptr [eax + 8]
1001326b  test edi, edi
1001326d  jne 0x10013250
1001326f  mov ebp, dword ptr [0x1001bc58]
10013275  xor edx, edx
10013277  mov dx, word ptr [eax + 6]
1001327b  mov edi, dword ptr [ebp + edx*4]
1001327f  test edi, edi
10013281  je 0x10013289
10013283  cmp dword ptr [edi + 0x4c], 0
10013287  jg 0x100132e5
10013289  movsx edi, bx
1001328c  cmp edx, edi
1001328e  je 0x10013318
10013294  mov edx, dword ptr [eax + 0xc]
10013297  mov edi, dword ptr [eax + 0x26]
1001329a  test edx, edx
1001329c  je 0x100132d9
1001329e  sub ecx, edi
100132a0  mov edi, dword ptr [eax + 0x2e]
100132a3  add eax, edx
100132a5  sub esi, edi
100132a7  mov edi, dword ptr [eax + 0x2e]
100132aa  mov edx, dword ptr [eax + 0x26]
100132ad  add esi, edi
100132af  mov edi, dword ptr [eax + 8]
100132b2  add ecx, edx
100132b4  test edi, edi
100132b6  je 0x10013275
100132b8  mov edx, dword ptr [eax + 0x3a]
100132bb  and edx, 7
100132be  cmp dl, 2
100132c1  je 0x10013275
100132c3  mov edx, dword ptr [eax + edi + 0x26]
100132c7  add eax, edi
100132c9  add ecx, edx
100132cb  mov edi, dword ptr [eax + 0x2e]
100132ce  add esi, edi
100132d0  mov edi, dword ptr [eax + 8]
100132d3  test edi, edi
100132d5  jne 0x100132b8
100132d7  jmp 0x10013275
100132d9  mov edx, dword ptr [eax + 0x2e]
100132dc  mov eax, dword ptr [eax + 0x10]
100132df  sub ecx, edi
100132e1  sub esi, edx
100132e3  jmp 0x10013275
100132e5  mov edi, dword ptr [edi + 0x64]
100132e8  mov ebx, dword ptr [0x1001b6d0]
100132ee  mov edx, dword ptr [edi + 0x10]
100132f1  mov eax, dword ptr [edi + 0xc]
100132f4  imul edx, ebx
100132f7  imul eax, ebx
100132fa  add esi, edx
100132fc  add ecx, eax
100132fe  mov eax, esi
10013300  cdq 
10013301  idiv ebx
10013303  mov esi, eax
10013305  mov eax, ecx
10013307  cdq 
10013308  idiv ebx
1001330a  not eax
1001330c  xor esi, eax
1001330e  and esi, 1
10013311  mov eax, esi
10013313  pop edi
10013314  pop esi
10013315  pop ebp
10013316  pop ebx
10013317  ret 
10013318  pop edi
10013319  pop esi
1001331a  pop ebp
1001331b  mov eax, 1
10013320  pop ebx
10013321  ret 
