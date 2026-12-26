1000e850  sub esp, 0x10
1000e853  mov eax, dword ptr [0x1003d1f0]
1000e858  mov ecx, dword ptr [eax + 0x194]
1000e85e  mov edx, dword ptr [ecx + 0x42]
1000e861  mov dword ptr [esp + 4], edx
1000e865  mov ecx, dword ptr [eax + 0x194]
1000e86b  mov edx, dword ptr [ecx + 0x46]
1000e86e  mov dword ptr [esp + 8], edx
1000e872  mov ecx, dword ptr [eax + 0x194]
1000e878  mov edx, dword ptr [ecx + 0x4a]
1000e87b  mov ecx, dword ptr [0x1001bbf0]
1000e881  test ecx, ecx
1000e883  mov dword ptr [esp + 0xc], edx
1000e887  jne 0x1000e899
1000e889  mov eax, dword ptr [eax + 0x360]
1000e88f  mov word ptr [eax], 0
1000e894  mov eax, dword ptr [0x1003d1f0]
1000e899  mov ecx, dword ptr [eax + 0x6a0]
1000e89f  call dword ptr [ecx + 0x2c8]
1000e8a5  push 0x41
1000e8a7  call 0x100013d0
1000e8ac  add esp, 4
1000e8af  lea edx, [esp + 2]
1000e8b3  lea ecx, [esp + 2]
1000e8b7  push edx
1000e8b8  push ecx
1000e8b9  mov ecx, dword ptr [0x1003d1f0]
1000e8bf  lea edx, [esp + 0xa]
1000e8c3  push edx
1000e8c4  mov edx, dword ptr [ecx + 0x194]
1000e8ca  mov cl, byte ptr [edx + 0x5a]
1000e8cd  mov dx, word ptr [eax]
1000e8d0  push ecx
1000e8d1  lea eax, [esp + 0x1c]
1000e8d5  push edx
1000e8d6  lea ecx, [esp + 0x1c]
1000e8da  push eax
1000e8db  lea edx, [esp + 0x1c]
1000e8df  push ecx
1000e8e0  push edx
1000e8e1  call 0x10001260
1000e8e6  mov eax, dword ptr [esp + 0x34]
1000e8ea  add esp, 0x20
1000e8ed  test eax, eax
1000e8ef  je 0x1000e8f7
1000e8f1  mov ecx, dword ptr [esp + 4]
1000e8f5  mov dword ptr [eax], ecx
1000e8f7  mov eax, dword ptr [esp + 0x18]
1000e8fb  test eax, eax
1000e8fd  je 0x1000e905
1000e8ff  mov edx, dword ptr [esp + 8]
1000e903  mov dword ptr [eax], edx
1000e905  mov eax, dword ptr [esp + 0x1c]
1000e909  test eax, eax
1000e90b  je 0x1000e913
1000e90d  mov ecx, dword ptr [esp + 0xc]
1000e911  mov dword ptr [eax], ecx
1000e913  add esp, 0x10
1000e916  ret 
