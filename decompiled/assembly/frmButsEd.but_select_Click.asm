005656d0  push ebp 
005656d1  mov ebp, esp 
005656d3  sub esp, 0xc 
005656d6  push 0x402376 
005656db  mov eax, dword ptr fs:[0] 
005656e1  push eax 
005656e2  mov dword ptr fs:[0], esp 
005656e9  sub esp, 0x38 
005656ec  push ebx 
005656ed  push esi 
005656ee  push edi 
005656ef  mov edi, dword ptr [ebp + 8] 
005656f2  mov eax, edi 
005656f4  and edi, 0xfffffffe 
005656f7  mov ecx, dword ptr [edi] 
005656f9  mov dword ptr [ebp - 0xc], esp 
005656fc  and eax, 1 
005656ff  mov dword ptr [ebp - 8], 0x401238 
00565706  push edi 
00565707  mov dword ptr [ebp - 4], eax 
0056570a  mov dword ptr [ebp + 8], edi 
0056570d  call dword ptr [ecx + 4] 
00565710  xor esi, esi 
00565712  push 0x5e017c 
00565717  lea edx, [ebp - 0x3c] 
0056571a  mov dword ptr [ebp - 0x3c], esi 
0056571d  push edx 
0056571e  mov dword ptr [ebp - 0x18], esi 
00565721  mov dword ptr [ebp - 0x1c], esi 
00565724  mov dword ptr [ebp - 0x2c], esi 
00565727  mov dword ptr [ebp - 0x34], 1 
0056572e  mov dword ptr [ebp - 0x3c], 0x8002 
00565735  call dword ptr [0x5ea3c0] __vbaVarTstEq
0056573b  test ax, ax 
0056573e  je 0x565765 
00565740  mov edx, 0x40e89c 
00565745  lea ecx, [ebp - 0x18] 
00565748  call dword ptr [0x5ea474] __vbaStrCopy
0056574e  lea eax, [ebp - 0x18] 
00565751  push eax 
00565752  call 0x5b0550 
00565757  lea ecx, [ebp - 0x18] 
0056575a  call dword ptr [0x5ea510] __vbaFreeStr
00565760  jmp 0x5658a2 
00565765  call 0x5abb80 
0056576a  mov eax, dword ptr [0x5e0574] 
0056576f  cmp eax, esi 
00565771  jne 0x565788 
00565773  push 0x5e0574 
00565778  push 0x402f1c 
0056577d  call dword ptr [0x5ea460] __vbaNew2
00565783  mov eax, dword ptr [0x5e0574] 
00565788  mov ecx, dword ptr [eax] 
0056578a  push esi 
0056578b  push 8 
0056578d  push eax 
0056578e  call dword ptr [ecx + 0x2fc] 
00565794  mov ebx, dword ptr [0x5ea358] 
0056579a  push eax 
0056579b  lea edx, [ebp - 0x1c] 
0056579e  push edx 
0056579f  call ebx 
005657a1  push eax 
005657a2  call dword ptr [0x5ea2e4] __vbaLateIdCall
005657a8  add esp, 0xc 
005657ab  lea ecx, [ebp - 0x1c] 
005657ae  call dword ptr [0x5ea514] __vbaFreeObj
005657b4  cmp dword ptr [0x5e0574], esi 
005657ba  jne 0x5657cc 
005657bc  push 0x5e0574 
005657c1  push 0x402f1c 
005657c6  call dword ptr [0x5ea460] __vbaNew2
005657cc  mov esi, dword ptr [0x5e0574] 
005657d2  mov edx, 0x5e04b8 
005657d7  lea ecx, [ebp - 0x2c] 
005657da  call dword ptr [0x5ea4d0] __vbaVarCopy
005657e0  mov eax, dword ptr [esi] 
005657e2  lea ecx, [ebp - 0x2c] 
005657e5  push ecx 
005657e6  push esi 
005657e7  call dword ptr [eax + 0x6fc] 
005657ed  test eax, eax 
005657ef  jge 0x565803 
005657f1  push 0x6fc 
005657f6  push 0x40cbb8 
005657fb  push esi 
005657fc  push eax 
005657fd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565803  lea ecx, [ebp - 0x2c] 
00565806  call dword ptr [0x5ea2d8] __vbaFreeVar
0056580c  cmp word ptr [edi + 0x3e], 0 
00565811  jne 0x5658a0 
00565817  mov edx, dword ptr [edi] 
00565819  push edi 
0056581a  call dword ptr [edx + 0x324] 
00565820  push eax 
00565821  lea eax, [ebp - 0x1c] 
00565824  push eax 
00565825  call ebx 
00565827  mov esi, eax 
00565829  mov ebx, dword ptr [esi] 
0056582b  push 0 
0056582d  call dword ptr [0x5ea2b8] __vbaStrI2
00565833  mov edx, eax 
00565835  lea ecx, [ebp - 0x18] 
00565838  call dword ptr [0x5ea4e8] __vbaStrMove
0056583e  push eax 
0056583f  push esi 
00565840  call dword ptr [ebx + 0x74] 
00565843  test eax, eax 
00565845  jge 0x565856 
00565847  push 0x74 
00565849  push 0x40e0fc 
0056584e  push esi 
0056584f  push eax 
00565850  call dword ptr [0x5ea324] __vbaHresultCheckObj
00565856  lea ecx, [ebp - 0x18] 
00565859  call dword ptr [0x5ea510] __vbaFreeStr
0056585f  mov ebx, dword ptr [0x5ea514] 
00565865  lea ecx, [ebp - 0x1c] 
00565868  call ebx 
0056586a  mov ecx, dword ptr [edi] 
0056586c  push edi 
0056586d  call dword ptr [ecx + 0x324] 
00565873  push eax 
00565874  lea edx, [ebp - 0x1c] 
00565877  push edx 
00565878  call dword ptr [0x5ea358] __vbaObjSet
0056587e  mov esi, eax 
00565880  mov eax, dword ptr [esi] 
00565882  push -1 
00565884  push esi 
00565885  call dword ptr [eax + 0x5c] 
00565888  test eax, eax 
0056588a  jge 0x56589b 
0056588c  push 0x5c 
0056588e  push 0x40e0fc 
00565893  push esi 
00565894  push eax 
00565895  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056589b  lea ecx, [ebp - 0x1c] 
0056589e  call ebx 
005658a0  xor esi, esi 
005658a2  mov dword ptr [ebp - 4], esi 
005658a5  push 0x5658c9 
005658aa  jmp 0x5658c8 
005658ac  lea ecx, [ebp - 0x18] 
005658af  call dword ptr [0x5ea510] __vbaFreeStr
005658b5  lea ecx, [ebp - 0x1c] 
005658b8  call dword ptr [0x5ea514] __vbaFreeObj
005658be  lea ecx, [ebp - 0x2c] 
005658c1  call dword ptr [0x5ea2d8] __vbaFreeVar
005658c7  ret  
005658c8  ret  
005658c9  mov eax, dword ptr [ebp + 8] 
005658cc  mov ecx, dword ptr [eax] 
005658ce  push eax 
005658cf  call dword ptr [ecx + 8] 
005658d2  mov ecx, dword ptr [ebp - 0x14] 
005658d5  mov eax, dword ptr [ebp - 4] 
005658d8  pop edi 
005658d9  pop esi 
005658da  mov dword ptr fs:[0], ecx 
005658e1  pop ebx 
005658e2  mov esp, ebp 
005658e4  pop ebp 
005658e5  ret 4 
005658e8  nop  
005658e9  nop  
005658ea  nop  
005658eb  nop  
005658ec  nop  
005658ed  nop  
005658ee  nop  
005658ef  nop  
