00595fa0  push ebp 
00595fa1  mov ebp, esp 
00595fa3  sub esp, 0xc 
00595fa6  push 0x402376 
00595fab  mov eax, dword ptr fs:[0] 
00595fb1  push eax 
00595fb2  mov dword ptr fs:[0], esp 
00595fb9  sub esp, 0x38 
00595fbc  mov eax, dword ptr [ebp + 8] 
00595fbf  push ebx 
00595fc0  push esi 
00595fc1  push edi 
00595fc2  mov ecx, eax 
00595fc4  and eax, 0xfffffffe 
00595fc7  mov edx, dword ptr [eax] 
00595fc9  mov dword ptr [ebp - 0xc], esp 
00595fcc  and ecx, 1 
00595fcf  mov dword ptr [ebp - 8], 0x401908 
00595fd6  push eax 
00595fd7  mov dword ptr [ebp - 4], ecx 
00595fda  mov dword ptr [ebp + 8], eax 
00595fdd  call dword ptr [edx + 4] 
00595fe0  xor ebx, ebx 
00595fe2  push 0x5e017c 
00595fe7  lea eax, [ebp - 0x38] 
00595fea  mov dword ptr [ebp - 0x38], ebx 
00595fed  push eax 
00595fee  mov dword ptr [ebp - 0x18], ebx 
00595ff1  mov dword ptr [ebp - 0x28], ebx 
00595ff4  mov dword ptr [ebp - 0x3c], ebx 
00595ff7  mov dword ptr [ebp - 0x30], 1 
00595ffe  mov dword ptr [ebp - 0x38], 0x8002 
00596005  call dword ptr [0x5ea3c0] __vbaVarTstEq
0059600b  test ax, ax 
0059600e  je 0x596035 
00596010  mov edx, 0x410928 
00596015  lea ecx, [ebp - 0x18] 
00596018  call dword ptr [0x5ea474] __vbaStrCopy
0059601e  lea ecx, [ebp - 0x18] 
00596021  push ecx 
00596022  call 0x5b0550 
00596027  lea ecx, [ebp - 0x18] 
0059602a  call dword ptr [0x5ea510] __vbaFreeStr
00596030  jmp 0x596120 
00596035  cmp dword ptr [0x5e0574], ebx 
0059603b  jne 0x59604d 
0059603d  push 0x5e0574 
00596042  push 0x402f1c 
00596047  call dword ptr [0x5ea460] __vbaNew2
0059604d  mov edi, dword ptr [0x5ea4d0] 
00596053  mov esi, dword ptr [0x5e0574] 
00596059  mov edx, 0x5e0518 
0059605e  lea ecx, [ebp - 0x28] 
00596061  call edi 
00596063  mov edx, dword ptr [esi] 
00596065  lea eax, [ebp - 0x28] 
00596068  push eax 
00596069  push esi 
0059606a  call dword ptr [edx + 0x6fc] 
00596070  cmp eax, ebx 
00596072  jge 0x596086 
00596074  push 0x6fc 
00596079  push 0x40cbb8 
0059607e  push esi 
0059607f  push eax 
00596080  call dword ptr [0x5ea324] __vbaHresultCheckObj
00596086  mov esi, dword ptr [0x5ea2d8] 
0059608c  lea ecx, [ebp - 0x28] 
0059608f  call esi 
00596091  lea ecx, [ebp - 0x28] 
00596094  push ecx 
00596095  call 0x5bc2b0 
0059609a  lea ecx, [ebp - 0x28] 
0059609d  call esi 
0059609f  mov edx, dword ptr [0x5e0734] 
005960a5  push edx 
005960a6  push 0x40e250 
005960ab  call dword ptr [0x5ea3bc] __vbaStrCmp
005960b1  test eax, eax 
005960b3  jne 0x5960c5 
005960b5  mov edx, 0x410938 
005960ba  mov ecx, 0x5e0734 
005960bf  call dword ptr [0x5ea474] __vbaStrCopy
005960c5  mov eax, dword ptr [0x5e0734] 
005960ca  lea edx, [ebp - 0x38] 
005960cd  mov ecx, 0x5e014c 
005960d2  mov dword ptr [ebp - 0x30], eax 
005960d5  mov dword ptr [ebp - 0x38], 8 
005960dc  call edi 
005960de  lea ecx, [ebp - 0x3c] 
005960e1  push ecx 
005960e2  lea edx, [ebp - 0x28] 
005960e5  push edx 
005960e6  mov dword ptr [ebp - 0x3c], 3 
005960ed  call 0x5bc4d0 
005960f2  lea ecx, [ebp - 0x28] 
005960f5  call esi 
005960f7  mov edx, 0x4108f0 
005960fc  lea ecx, [ebp - 0x18] 
005960ff  call dword ptr [0x5ea474] __vbaStrCopy
00596105  lea eax, [ebp - 0x18] 
00596108  push eax 
00596109  lea ecx, [ebp - 0x28] 
0059610c  push ecx 
0059610d  call 0x5b8ac0 
00596112  lea ecx, [ebp - 0x18] 
00596115  call dword ptr [0x5ea510] __vbaFreeStr
0059611b  lea ecx, [ebp - 0x28] 
0059611e  call esi 
00596120  mov dword ptr [ebp - 4], ebx 
00596123  push 0x59613e 
00596128  jmp 0x59613d 
0059612a  lea ecx, [ebp - 0x18] 
0059612d  call dword ptr [0x5ea510] __vbaFreeStr
00596133  lea ecx, [ebp - 0x28] 
00596136  call dword ptr [0x5ea2d8] __vbaFreeVar
0059613c  ret  
0059613d  ret  
0059613e  mov eax, dword ptr [ebp + 8] 
00596141  mov edx, dword ptr [eax] 
00596143  push eax 
00596144  call dword ptr [edx + 8] 
00596147  mov ecx, dword ptr [ebp - 0x14] 
0059614a  mov eax, dword ptr [ebp - 4] 
0059614d  pop edi 
0059614e  pop esi 
0059614f  mov dword ptr fs:[0], ecx 
00596156  pop ebx 
00596157  mov esp, ebp 
00596159  pop ebp 
0059615a  ret 4 
0059615d  nop  
0059615e  nop  
0059615f  nop  
