10013ad0  mov eax, dword ptr [esp + 4]
10013ad4  test eax, eax
10013ad6  je 0x10013b02
10013ad8  mov eax, dword ptr [0x1003d1f0]
10013add  push 0
10013adf  mov ecx, dword ptr [eax + 0x5b4]
10013ae5  mov eax, dword ptr [eax + 0x2b8]
10013aeb  movsx edx, word ptr [ecx]
10013aee  mov ecx, dword ptr [eax + edx*4 + 0xc0]
10013af5  call dword ptr [ecx + 0x60]
10013af8  mov edx, dword ptr [esp + 0xc]
10013afc  add esp, 4
10013aff  mov dword ptr [edx], eax
10013b01  ret 
10013b02  mov eax, dword ptr [esp + 8]
10013b06  mov eax, dword ptr [eax]
10013b08  test eax, eax
10013b0a  je 0x10013b2f
10013b0c  mov ecx, dword ptr [0x1003d1f0]
10013b12  push eax
10013b13  mov edx, dword ptr [ecx + 0x5b4]
10013b19  mov ecx, dword ptr [ecx + 0x2b8]
10013b1f  movsx edx, word ptr [edx]
10013b22  mov edx, dword ptr [ecx + edx*4 + 0xc0]
10013b29  call dword ptr [edx + 0x64]
10013b2c  add esp, 4
10013b2f  ret 
