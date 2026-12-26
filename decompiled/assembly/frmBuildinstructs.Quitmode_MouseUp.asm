00558ea0  push ebp 
00558ea1  mov ebp, esp 
00558ea3  sub esp, 0xc 
00558ea6  push 0x402376 
00558eab  mov eax, dword ptr fs:[0] 
00558eb1  push eax 
00558eb2  mov dword ptr fs:[0], esp 
00558eb9  sub esp, 0x6c 
00558ebc  push ebx 
00558ebd  push esi 
00558ebe  mov esi, dword ptr [ebp + 8] 
00558ec1  push edi 
00558ec2  mov eax, esi 
00558ec4  and esi, 0xfffffffe 
00558ec7  mov ecx, dword ptr [esi] 
00558ec9  mov dword ptr [ebp - 0xc], esp 
00558ecc  and eax, 1 
00558ecf  mov dword ptr [ebp - 8], 0x4010f0 
00558ed6  push esi 
00558ed7  mov dword ptr [ebp - 4], eax 
00558eda  mov dword ptr [ebp + 8], esi 
00558edd  call dword ptr [ecx + 4] 
00558ee0  xor edi, edi 
00558ee2  push 0x5e017c 
00558ee7  lea edx, [ebp - 0x5c] 
00558eea  mov dword ptr [ebp - 0x5c], edi 
00558eed  push edx 
00558eee  mov dword ptr [ebp - 0x18], edi 
00558ef1  mov dword ptr [ebp - 0x1c], edi 
00558ef4  mov dword ptr [ebp - 0x20], edi 
00558ef7  mov dword ptr [ebp - 0x24], edi 
00558efa  mov dword ptr [ebp - 0x28], edi 
00558efd  mov dword ptr [ebp - 0x2c], edi 
00558f00  mov dword ptr [ebp - 0x3c], edi 
00558f03  mov dword ptr [ebp - 0x4c], edi 
00558f06  mov dword ptr [ebp - 0x54], 1 
00558f0d  mov dword ptr [ebp - 0x5c], 0x8002 
00558f14  call dword ptr [0x5ea49c] __vbaVarTstNe
00558f1a  test ax, ax 
00558f1d  je 0x559022 
00558f23  mov eax, dword ptr [esi] 
00558f25  push esi 
00558f26  call dword ptr [eax + 0x310] 
00558f2c  mov edi, dword ptr [0x5ea358] 
00558f32  push eax 
00558f33  lea ecx, [ebp - 0x2c] 
00558f36  push ecx 
00558f37  call edi 
00558f39  mov edx, dword ptr [esi] 
00558f3b  push 0x40c928 
00558f40  push 0 
00558f42  push 4 
00558f44  push esi 
00558f45  mov ebx, eax 
00558f47  call dword ptr [edx + 0x314] 
00558f4d  push eax 
00558f4e  lea eax, [ebp - 0x18] 
00558f51  push eax 
00558f52  call edi 
00558f54  push eax 
00558f55  lea ecx, [ebp - 0x3c] 
00558f58  push ecx 
00558f59  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00558f5f  add esp, 0x10 
00558f62  push eax 
00558f63  call dword ptr [0x5ea3d4] __vbaCastObjVar
00558f69  push eax 
00558f6a  lea edx, [ebp - 0x1c] 
00558f6d  push edx 
00558f6e  call edi 
00558f70  lea ecx, [ebp - 0x20] 
00558f73  push ecx 
00558f74  lea edx, [ebp - 0x4c] 
00558f77  mov esi, eax 
00558f79  push edx 
00558f7a  mov dword ptr [ebp - 0x44], 5 
00558f81  mov dword ptr [ebp - 0x4c], 2 
00558f88  mov eax, dword ptr [esi] 
00558f8a  push esi 
00558f8b  call dword ptr [eax + 0x24] 
00558f8e  test eax, eax 
00558f90  jge 0x558fa1 
00558f92  push 0x24 
00558f94  push 0x40c928 
00558f99  push esi 
00558f9a  push eax 
00558f9b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558fa1  mov eax, dword ptr [ebp - 0x20] 
00558fa4  mov ecx, dword ptr [eax] 
00558fa6  lea edx, [ebp - 0x24] 
00558fa9  push edx 
00558faa  push eax 
00558fab  mov esi, eax 
00558fad  call dword ptr [ecx + 0x34] 
00558fb0  test eax, eax 
00558fb2  jge 0x558fc3 
00558fb4  push 0x34 
00558fb6  push 0x40c970 
00558fbb  push esi 
00558fbc  push eax 
00558fbd  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558fc3  mov eax, dword ptr [ebp - 0x24] 
00558fc6  push eax 
00558fc7  lea eax, [ebp - 0x28] 
00558fca  mov dword ptr [ebp - 0x24], 0 
00558fd1  mov esi, dword ptr [ebx] 
00558fd3  push eax 
00558fd4  call edi 
00558fd6  push eax 
00558fd7  push ebx 
00558fd8  call dword ptr [esi + 0x5c] 
00558fdb  test eax, eax 
00558fdd  jge 0x558fee 
00558fdf  push 0x5c 
00558fe1  push 0x40c980 
00558fe6  push ebx 
00558fe7  push eax 
00558fe8  call dword ptr [0x5ea324] __vbaHresultCheckObj
00558fee  lea ecx, [ebp - 0x2c] 
00558ff1  push ecx 
00558ff2  lea edx, [ebp - 0x28] 
00558ff5  push edx 
00558ff6  lea eax, [ebp - 0x20] 
00558ff9  push eax 
00558ffa  lea ecx, [ebp - 0x1c] 
00558ffd  push ecx 
00558ffe  lea edx, [ebp - 0x18] 
00559001  push edx 
00559002  push 5 
00559004  call dword ptr [0x5ea300] __vbaFreeObjList
0055900a  add esp, 0x18 
0055900d  lea eax, [ebp - 0x4c] 
00559010  push eax 
00559011  lea ecx, [ebp - 0x3c] 
00559014  push ecx 
00559015  push 2 
00559017  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055901d  add esp, 0xc 
00559020  xor edi, edi 
00559022  mov dword ptr [ebp - 4], edi 
00559025  push 0x559064 
0055902a  jmp 0x559063 
0055902c  lea edx, [ebp - 0x2c] 
0055902f  push edx 
00559030  lea eax, [ebp - 0x28] 
00559033  push eax 
00559034  lea ecx, [ebp - 0x24] 
00559037  push ecx 
00559038  lea edx, [ebp - 0x20] 
0055903b  push edx 
0055903c  lea eax, [ebp - 0x1c] 
0055903f  push eax 
00559040  lea ecx, [ebp - 0x18] 
00559043  push ecx 
00559044  push 6 
00559046  call dword ptr [0x5ea300] __vbaFreeObjList
0055904c  add esp, 0x1c 
0055904f  lea edx, [ebp - 0x4c] 
00559052  push edx 
00559053  lea eax, [ebp - 0x3c] 
00559056  push eax 
00559057  push 2 
00559059  call dword ptr [0x5ea2f0] __vbaFreeVarList
0055905f  add esp, 0xc 
00559062  ret  
00559063  ret  
00559064  mov eax, dword ptr [ebp + 8] 
00559067  mov ecx, dword ptr [eax] 
00559069  push eax 
0055906a  call dword ptr [ecx + 8] 
0055906d  mov ecx, dword ptr [ebp - 0x14] 
00559070  mov eax, dword ptr [ebp - 4] 
00559073  pop edi 
00559074  pop esi 
00559075  mov dword ptr fs:[0], ecx 
0055907c  pop ebx 
0055907d  mov esp, ebp 
0055907f  pop ebp 
00559080  ret 0x14 
00559083  nop  
00559084  nop  
00559085  nop  
00559086  nop  
00559087  nop  
00559088  nop  
00559089  nop  
0055908a  nop  
0055908b  nop  
0055908c  nop  
0055908d  nop  
0055908e  nop  
0055908f  nop  
