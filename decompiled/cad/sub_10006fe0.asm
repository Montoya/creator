10006fe0  mov eax, dword ptr [0x1001bc68]
10006fe5  push esi
10006fe6  mov esi, dword ptr [0x1001bc64]
10006fec  mov ecx, eax
10006fee  sub ecx, esi
10006ff0  mov esi, dword ptr [esp + 8]
10006ff4  cmp ecx, esi
10006ff6  push edi
10006ff7  jge 0x100070d8
10006ffd  cmp esi, 0x1388
10007003  jge 0x1000700c
10007005  mov esi, 0x1388
1000700a  jmp 0x10007012
1000700c  add esi, 0x3e8
10007012  lea edx, [esi + eax]
10007015  mov eax, dword ptr [0x1001bc60]
1000701a  push edx
1000701b  push eax
1000701c  call dword ptr [0x1001a084]
10007022  add esp, 8
10007025  test eax, eax
10007027  jne 0x1000702f
10007029  or eax, 0xffffffff
1000702c  pop edi
1000702d  pop esi
1000702e  ret 
1000702f  mov edi, dword ptr [0x1001bc68]
10007035  mov ecx, dword ptr [0x1001bc60]
1000703b  add edi, esi
1000703d  cmp eax, ecx
1000703f  mov dword ptr [0x1001bc68], edi
10007045  je 0x100070d3
1000704b  mov esi, dword ptr [0x1001bc6c]
10007051  mov edx, eax
10007053  sub edx, ecx
10007055  mov ecx, dword ptr [0x1001bc5c]
1000705b  xor edi, edi
1000705d  test esi, esi
1000705f  jle 0x100070d3
10007061  add ecx, 0x68
10007064  mov esi, dword ptr [ecx - 4]
10007067  test esi, esi
10007069  je 0x10007070
1000706b  add esi, edx
1000706d  mov dword ptr [ecx - 4], esi
10007070  mov esi, dword ptr [ecx]
10007072  test esi, esi
10007074  je 0x1000707a
10007076  add esi, edx
10007078  mov dword ptr [ecx], esi
1000707a  mov esi, dword ptr [ecx + 4]
1000707d  test esi, esi
1000707f  je 0x10007086
10007081  add esi, edx
10007083  mov dword ptr [ecx + 4], esi
10007086  mov esi, dword ptr [ecx + 8]
10007089  test esi, esi
1000708b  je 0x10007092
1000708d  add esi, edx
1000708f  mov dword ptr [ecx + 8], esi
10007092  mov esi, dword ptr [ecx + 0xc]
10007095  test esi, esi
10007097  je 0x1000709e
10007099  add esi, edx
1000709b  mov dword ptr [ecx + 0xc], esi
1000709e  mov esi, dword ptr [ecx + 0x10]
100070a1  test esi, esi
100070a3  je 0x100070aa
100070a5  add esi, edx
100070a7  mov dword ptr [ecx + 0x10], esi
100070aa  mov esi, dword ptr [ecx + 0x18]
100070ad  test esi, esi
100070af  je 0x100070b6
100070b1  add esi, edx
100070b3  mov dword ptr [ecx + 0x18], esi
100070b6  mov esi, dword ptr [ecx + 0x2c]
100070b9  test esi, esi
100070bb  je 0x100070c2
100070bd  add esi, edx
100070bf  mov dword ptr [ecx + 0x2c], esi
100070c2  mov esi, dword ptr [0x1001bc6c]
100070c8  add ecx, 0x98
100070ce  inc edi
100070cf  cmp edi, esi
100070d1  jl 0x10007064
100070d3  mov dword ptr [0x1001bc60], eax
100070d8  pop edi
100070d9  xor eax, eax
100070db  pop esi
100070dc  ret 
