00597120  push ebp 
00597121  mov ebp, esp 
00597123  sub esp, 0xc 
00597126  push 0x402376 
0059712b  mov eax, dword ptr fs:[0] 
00597131  push eax 
00597132  mov dword ptr fs:[0], esp 
00597139  sub esp, 0x14 
0059713c  push ebx 
0059713d  push esi 
0059713e  mov esi, dword ptr [ebp + 8] 
00597141  push edi 
00597142  mov eax, esi 
00597144  and esi, 0xfffffffe 
00597147  mov ecx, dword ptr [esi] 
00597149  mov dword ptr [ebp - 0xc], esp 
0059714c  and eax, 1 
0059714f  mov dword ptr [ebp - 8], 0x401970 
00597156  push esi 
00597157  mov dword ptr [ebp - 4], eax 
0059715a  mov dword ptr [ebp + 8], esi 
0059715d  call dword ptr [ecx + 4] 
00597160  mov edx, dword ptr [esi] 
00597162  push esi 
00597163  mov dword ptr [ebp - 0x18], 0 
0059716a  call dword ptr [edx + 0x334] 
00597170  mov ebx, dword ptr [0x5ea358] 
00597176  push eax 
00597177  lea eax, [ebp - 0x18] 
0059717a  push eax 
0059717b  call ebx 
0059717d  mov edi, eax 
0059717f  mov ecx, dword ptr [edi] 
00597181  push 0 
00597183  push edi 
00597184  call dword ptr [ecx + 0x5c] 
00597187  test eax, eax 
00597189  jge 0x59719a 
0059718b  push 0x5c 
0059718d  push 0x40e0fc 
00597192  push edi 
00597193  push eax 
00597194  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059719a  lea ecx, [ebp - 0x18] 
0059719d  call dword ptr [0x5ea514] __vbaFreeObj
005971a3  mov edx, dword ptr [esi] 
005971a5  push esi 
005971a6  call dword ptr [edx + 0x334] 
005971ac  push eax 
005971ad  lea eax, [ebp - 0x18] 
005971b0  push eax 
005971b1  call ebx 
005971b3  mov edi, eax 
005971b5  mov ecx, dword ptr [edi] 
005971b7  push 1 
005971b9  push edi 
005971ba  call dword ptr [ecx + 0x64] 
005971bd  test eax, eax 
005971bf  jge 0x5971d0 
005971c1  push 0x64 
005971c3  push 0x40e0fc 
005971c8  push edi 
005971c9  push eax 
005971ca  call dword ptr [0x5ea324] __vbaHresultCheckObj
005971d0  mov edi, dword ptr [0x5ea514] 
005971d6  lea ecx, [ebp - 0x18] 
005971d9  call edi 
005971db  mov edx, dword ptr [esi] 
005971dd  push esi 
005971de  call dword ptr [edx + 0x334] 
005971e4  push eax 
005971e5  lea eax, [ebp - 0x18] 
005971e8  push eax 
005971e9  call ebx 
005971eb  mov esi, eax 
005971ed  mov ecx, dword ptr [esi] 
005971ef  push 0x40e250 
005971f4  push esi 
005971f5  call dword ptr [ecx + 0x74] 
005971f8  test eax, eax 
005971fa  jge 0x59720b 
005971fc  push 0x74 
005971fe  push 0x40e0fc 
00597203  push esi 
00597204  push eax 
00597205  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059720b  lea ecx, [ebp - 0x18] 
0059720e  call edi 
00597210  mov dword ptr [ebp - 4], 0 
00597217  push 0x597229 
0059721c  jmp 0x597228 
0059721e  lea ecx, [ebp - 0x18] 
00597221  call dword ptr [0x5ea514] __vbaFreeObj
00597227  ret  
00597228  ret  
00597229  mov eax, dword ptr [ebp + 8] 
0059722c  mov edx, dword ptr [eax] 
0059722e  push eax 
0059722f  call dword ptr [edx + 8] 
00597232  mov ecx, dword ptr [ebp - 0x14] 
00597235  mov eax, dword ptr [ebp - 4] 
00597238  pop edi 
00597239  pop esi 
0059723a  mov dword ptr fs:[0], ecx 
00597241  pop ebx 
00597242  mov esp, ebp 
00597244  pop ebp 
00597245  ret 0x18 
00597248  nop  
00597249  nop  
0059724a  nop  
0059724b  nop  
0059724c  nop  
0059724d  nop  
0059724e  nop  
0059724f  nop  
