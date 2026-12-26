00596f10  push ebp 
00596f11  mov ebp, esp 
00596f13  sub esp, 0xc 
00596f16  push 0x402376 
00596f1b  mov eax, dword ptr fs:[0] 
00596f21  push eax 
00596f22  mov dword ptr fs:[0], esp 
00596f29  sub esp, 0x38 
00596f2c  push ebx 
00596f2d  push esi 
00596f2e  mov esi, dword ptr [ebp + 8] 
00596f31  push edi 
00596f32  mov eax, esi 
00596f34  and esi, 0xfffffffe 
00596f37  mov ecx, dword ptr [esi] 
00596f39  mov dword ptr [ebp - 0xc], esp 
00596f3c  and eax, 1 
00596f3f  mov dword ptr [ebp - 8], 0x401960 
00596f46  push esi 
00596f47  mov dword ptr [ebp - 4], eax 
00596f4a  mov dword ptr [ebp + 8], esi 
00596f4d  call dword ptr [ecx + 4] 
00596f50  xor edi, edi 
00596f52  push 0x5e017c 
00596f57  lea edx, [ebp - 0x3c] 
00596f5a  mov dword ptr [ebp - 0x3c], edi 
00596f5d  push edx 
00596f5e  mov dword ptr [ebp - 0x18], edi 
00596f61  mov dword ptr [ebp - 0x1c], edi 
00596f64  mov dword ptr [ebp - 0x2c], edi 
00596f67  mov dword ptr [ebp - 0x34], 1 
00596f6e  mov dword ptr [ebp - 0x3c], 0x8002 
00596f75  call dword ptr [0x5ea3c0] __vbaVarTstEq
00596f7b  test ax, ax 
00596f7e  je 0x596fa5 
00596f80  mov edx, 0x410534 
00596f85  lea ecx, [ebp - 0x18] 
00596f88  call dword ptr [0x5ea474] __vbaStrCopy
00596f8e  lea eax, [ebp - 0x18] 
00596f91  push eax 
00596f92  call 0x5b0550 
00596f97  lea ecx, [ebp - 0x18] 
00596f9a  call dword ptr [0x5ea510] __vbaFreeStr
00596fa0  jmp 0x5970ce 
00596fa5  mov ecx, dword ptr [esi] 
00596fa7  push esi 
00596fa8  call dword ptr [ecx + 0x334] 
00596fae  mov ebx, dword ptr [0x5ea358] 
00596fb4  push eax 
00596fb5  lea edx, [ebp - 0x1c] 
00596fb8  push edx 
00596fb9  call ebx 
00596fbb  mov edi, eax 
00596fbd  mov eax, dword ptr [edi] 
00596fbf  push 1 
00596fc1  push edi 
00596fc2  call dword ptr [eax + 0x64] 
00596fc5  test eax, eax 
00596fc7  jge 0x596fd8 
00596fc9  push 0x64 
00596fcb  push 0x40e0fc 
00596fd0  push edi 
00596fd1  push eax 
00596fd2  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596fd8  lea ecx, [ebp - 0x1c] 
00596fdb  call dword ptr [0x5ea514] __vbaFreeObj
00596fe1  mov ecx, dword ptr [esi] 
00596fe3  push esi 
00596fe4  call dword ptr [ecx + 0x334] 
00596fea  push eax 
00596feb  lea edx, [ebp - 0x1c] 
00596fee  push edx 
00596fef  call ebx 
00596ff1  mov edi, eax 
00596ff3  mov eax, dword ptr [ebp + 0xc] 
00596ff6  mov ebx, dword ptr [edi] 
00596ff8  xor ecx, ecx 
00596ffa  mov cx, word ptr [eax] 
00596ffd  push ecx 
00596ffe  call dword ptr [0x5ea2b8] __vbaStrI2
00597004  mov edx, eax 
00597006  lea ecx, [ebp - 0x18] 
00597009  call dword ptr [0x5ea4e8] __vbaStrMove
0059700f  push eax 
00597010  push edi 
00597011  call dword ptr [ebx + 0x74] 
00597014  test eax, eax 
00597016  jge 0x59702b 
00597018  mov ebx, dword ptr [0x5ea324] 
0059701e  push 0x74 
00597020  push 0x40e0fc 
00597025  push edi 
00597026  push eax 
00597027  call ebx 
00597029  jmp 0x597031 
0059702b  mov ebx, dword ptr [0x5ea324] 
00597031  lea ecx, [ebp - 0x18] 
00597034  call dword ptr [0x5ea510] __vbaFreeStr
0059703a  mov edi, dword ptr [0x5ea514] 
00597040  lea ecx, [ebp - 0x1c] 
00597043  call edi 
00597045  mov edx, dword ptr [esi] 
00597047  push esi 
00597048  call dword ptr [edx + 0x334] 
0059704e  push eax 
0059704f  lea eax, [ebp - 0x1c] 
00597052  push eax 
00597053  call dword ptr [0x5ea358] __vbaObjSet
00597059  mov esi, eax 
0059705b  mov ecx, dword ptr [esi] 
0059705d  push -1 
0059705f  push esi 
00597060  call dword ptr [ecx + 0x5c] 
00597063  test eax, eax 
00597065  jge 0x597072 
00597067  push 0x5c 
00597069  push 0x40e0fc 
0059706e  push esi 
0059706f  push eax 
00597070  call ebx 
00597072  lea ecx, [ebp - 0x1c] 
00597075  call edi 
00597077  mov eax, dword ptr [0x5e0574] 
0059707c  test eax, eax 
0059707e  jne 0x597090 
00597080  push 0x5e0574 
00597085  push 0x402f1c 
0059708a  call dword ptr [0x5ea460] __vbaNew2
00597090  mov esi, dword ptr [0x5e0574] 
00597096  mov edx, 0x5e0368 
0059709b  lea ecx, [ebp - 0x2c] 
0059709e  call dword ptr [0x5ea4d0] __vbaVarCopy
005970a4  mov edx, dword ptr [esi] 
005970a6  lea eax, [ebp - 0x2c] 
005970a9  push eax 
005970aa  push esi 
005970ab  call dword ptr [edx + 0x6fc] 
005970b1  test eax, eax 
005970b3  jge 0x5970c3 
005970b5  push 0x6fc 
005970ba  push 0x40cbb8 
005970bf  push esi 
005970c0  push eax 
005970c1  call ebx 
005970c3  lea ecx, [ebp - 0x2c] 
005970c6  call dword ptr [0x5ea2d8] __vbaFreeVar
005970cc  xor edi, edi 
005970ce  mov dword ptr [ebp - 4], edi 
005970d1  push 0x5970f5 
005970d6  jmp 0x5970f4 
005970d8  lea ecx, [ebp - 0x18] 
005970db  call dword ptr [0x5ea510] __vbaFreeStr
005970e1  lea ecx, [ebp - 0x1c] 
005970e4  call dword ptr [0x5ea514] __vbaFreeObj
005970ea  lea ecx, [ebp - 0x2c] 
005970ed  call dword ptr [0x5ea2d8] __vbaFreeVar
005970f3  ret  
005970f4  ret  
005970f5  mov eax, dword ptr [ebp + 8] 
005970f8  mov ecx, dword ptr [eax] 
005970fa  push eax 
005970fb  call dword ptr [ecx + 8] 
005970fe  mov ecx, dword ptr [ebp - 0x14] 
00597101  mov eax, dword ptr [ebp - 4] 
00597104  pop edi 
00597105  pop esi 
00597106  mov dword ptr fs:[0], ecx 
0059710d  pop ebx 
0059710e  mov esp, ebp 
00597110  pop ebp 
00597111  ret 0x18 
00597114  nop  
00597115  nop  
00597116  nop  
00597117  nop  
00597118  nop  
00597119  nop  
0059711a  nop  
0059711b  nop  
0059711c  nop  
0059711d  nop  
0059711e  nop  
0059711f  nop  
