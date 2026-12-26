100104a0  mov ax, word ptr [0x1001bce4]
100104a6  test ax, ax
100104a9  jle 0x10010525
100104ab  push 0
100104ad  push eax
100104ae  call 0x10001370
100104b3  add esp, 8
100104b6  test eax, eax
100104b8  je 0x10010525
100104ba  fild dword ptr [eax + 0x26]
100104bd  fstp dword ptr [0x1003c9b0]
100104c3  fild dword ptr [eax + 0x2a]
100104c6  fstp dword ptr [0x1003c9b4]
100104cc  fild dword ptr [eax + 0x2e]
100104cf  mov eax, dword ptr [0x1003d1f0]
100104d4  fstp dword ptr [0x1003c9b8]
100104da  mov ecx, dword ptr [eax + 0x194]
100104e0  mov dword ptr [0x1003c9cc], 0
100104ea  mov dword ptr [0x1001bcd4], ecx
100104f0  call 0x1000e520
100104f5  call 0x1000e490
100104fa  mov dword ptr [0x1003c9bc], eax
100104ff  mov al, byte ptr [0x1001bce8]
10010504  test al, 1
10010506  je 0x10010525
10010508  mov edx, dword ptr [0x1003d1f0]
1001050e  mov eax, dword ptr [edx + 0x2d4]
10010514  mov eax, dword ptr [eax]
10010516  test eax, eax
10010518  je 0x10010525
1001051a  push 0
1001051c  push eax
1001051d  call 0x1000fc50
10010522  add esp, 8
10010525  ret 
