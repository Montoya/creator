00582ed0  push ebp 
00582ed1  mov ebp, esp 
00582ed3  sub esp, 0xc 
00582ed6  push 0x402376 
00582edb  mov eax, dword ptr fs:[0] 
00582ee1  push eax 
00582ee2  mov dword ptr fs:[0], esp 
00582ee9  sub esp, 0x6c 
00582eec  push ebx 
00582eed  push esi 
00582eee  mov esi, dword ptr [ebp + 8] 
00582ef1  push edi 
00582ef2  mov eax, esi 
00582ef4  and esi, 0xfffffffe 
00582ef7  mov ecx, dword ptr [esi] 
00582ef9  mov dword ptr [ebp - 0xc], esp 
00582efc  and eax, 1 
00582eff  mov dword ptr [ebp - 8], 0x401728 
00582f06  push esi 
00582f07  mov dword ptr [ebp - 4], eax 
00582f0a  mov dword ptr [ebp + 8], esi 
00582f0d  call dword ptr [ecx + 4] 
00582f10  xor edi, edi 
00582f12  push 0x5e017c 
00582f17  lea edx, [ebp - 0x5c] 
00582f1a  mov dword ptr [ebp - 0x5c], edi 
00582f1d  push edx 
00582f1e  mov dword ptr [ebp - 0x18], edi 
00582f21  mov dword ptr [ebp - 0x1c], edi 
00582f24  mov dword ptr [ebp - 0x20], edi 
00582f27  mov dword ptr [ebp - 0x24], edi 
00582f2a  mov dword ptr [ebp - 0x28], edi 
00582f2d  mov dword ptr [ebp - 0x2c], edi 
00582f30  mov dword ptr [ebp - 0x3c], edi 
00582f33  mov dword ptr [ebp - 0x4c], edi 
00582f36  mov dword ptr [ebp - 0x54], 1 
00582f3d  mov dword ptr [ebp - 0x5c], 0x8002 
00582f44  call dword ptr [0x5ea49c] __vbaVarTstNe
00582f4a  test ax, ax 
00582f4d  je 0x583052 
00582f53  mov eax, dword ptr [esi] 
00582f55  push esi 
00582f56  call dword ptr [eax + 0x32c] 
00582f5c  mov edi, dword ptr [0x5ea358] 
00582f62  push eax 
00582f63  lea ecx, [ebp - 0x2c] 
00582f66  push ecx 
00582f67  call edi 
00582f69  mov edx, dword ptr [esi] 
00582f6b  push 0x40c928 
00582f70  push 0 
00582f72  push 4 
00582f74  push esi 
00582f75  mov ebx, eax 
00582f77  call dword ptr [edx + 0x340] 
00582f7d  push eax 
00582f7e  lea eax, [ebp - 0x18] 
00582f81  push eax 
00582f82  call edi 
00582f84  push eax 
00582f85  lea ecx, [ebp - 0x3c] 
00582f88  push ecx 
00582f89  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00582f8f  add esp, 0x10 
00582f92  push eax 
00582f93  call dword ptr [0x5ea3d4] __vbaCastObjVar
00582f99  push eax 
00582f9a  lea edx, [ebp - 0x1c] 
00582f9d  push edx 
00582f9e  call edi 
00582fa0  lea ecx, [ebp - 0x20] 
00582fa3  push ecx 
00582fa4  lea edx, [ebp - 0x4c] 
00582fa7  mov esi, eax 
00582fa9  push edx 
00582faa  mov dword ptr [ebp - 0x44], 3 
00582fb1  mov dword ptr [ebp - 0x4c], 2 
00582fb8  mov eax, dword ptr [esi] 
00582fba  push esi 
00582fbb  call dword ptr [eax + 0x24] 
00582fbe  test eax, eax 
00582fc0  jge 0x582fd1 
00582fc2  push 0x24 
00582fc4  push 0x40c928 
00582fc9  push esi 
00582fca  push eax 
00582fcb  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582fd1  mov eax, dword ptr [ebp - 0x20] 
00582fd4  mov ecx, dword ptr [eax] 
00582fd6  lea edx, [ebp - 0x24] 
00582fd9  push edx 
00582fda  push eax 
00582fdb  mov esi, eax 
00582fdd  call dword ptr [ecx + 0x34] 
00582fe0  test eax, eax 
00582fe2  jge 0x582ff3 
00582fe4  push 0x34 
00582fe6  push 0x40c970 
00582feb  push esi 
00582fec  push eax 
00582fed  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582ff3  mov eax, dword ptr [ebp - 0x24] 
00582ff6  push eax 
00582ff7  lea eax, [ebp - 0x28] 
00582ffa  mov dword ptr [ebp - 0x24], 0 
00583001  mov esi, dword ptr [ebx] 
00583003  push eax 
00583004  call edi 
00583006  push eax 
00583007  push ebx 
00583008  call dword ptr [esi + 0x5c] 
0058300b  test eax, eax 
0058300d  jge 0x58301e 
0058300f  push 0x5c 
00583011  push 0x40c980 
00583016  push ebx 
00583017  push eax 
00583018  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058301e  lea ecx, [ebp - 0x2c] 
00583021  push ecx 
00583022  lea edx, [ebp - 0x28] 
00583025  push edx 
00583026  lea eax, [ebp - 0x20] 
00583029  push eax 
0058302a  lea ecx, [ebp - 0x1c] 
0058302d  push ecx 
0058302e  lea edx, [ebp - 0x18] 
00583031  push edx 
00583032  push 5 
00583034  call dword ptr [0x5ea300] __vbaFreeObjList
0058303a  add esp, 0x18 
0058303d  lea eax, [ebp - 0x4c] 
00583040  push eax 
00583041  lea ecx, [ebp - 0x3c] 
00583044  push ecx 
00583045  push 2 
00583047  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058304d  add esp, 0xc 
00583050  xor edi, edi 
00583052  mov dword ptr [ebp - 4], edi 
00583055  push 0x583094 
0058305a  jmp 0x583093 
0058305c  lea edx, [ebp - 0x2c] 
0058305f  push edx 
00583060  lea eax, [ebp - 0x28] 
00583063  push eax 
00583064  lea ecx, [ebp - 0x24] 
00583067  push ecx 
00583068  lea edx, [ebp - 0x20] 
0058306b  push edx 
0058306c  lea eax, [ebp - 0x1c] 
0058306f  push eax 
00583070  lea ecx, [ebp - 0x18] 
00583073  push ecx 
00583074  push 6 
00583076  call dword ptr [0x5ea300] __vbaFreeObjList
0058307c  add esp, 0x1c 
0058307f  lea edx, [ebp - 0x4c] 
00583082  push edx 
00583083  lea eax, [ebp - 0x3c] 
00583086  push eax 
00583087  push 2 
00583089  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058308f  add esp, 0xc 
00583092  ret  
00583093  ret  
00583094  mov eax, dword ptr [ebp + 8] 
00583097  mov ecx, dword ptr [eax] 
00583099  push eax 
0058309a  call dword ptr [ecx + 8] 
0058309d  mov ecx, dword ptr [ebp - 0x14] 
005830a0  mov eax, dword ptr [ebp - 4] 
005830a3  pop edi 
005830a4  pop esi 
005830a5  mov dword ptr fs:[0], ecx 
005830ac  pop ebx 
005830ad  mov esp, ebp 
005830af  pop ebp 
005830b0  ret 0x14 
005830b3  nop  
005830b4  nop  
005830b5  nop  
005830b6  nop  
005830b7  nop  
005830b8  nop  
005830b9  nop  
005830ba  nop  
005830bb  nop  
005830bc  nop  
005830bd  nop  
005830be  nop  
005830bf  nop  
