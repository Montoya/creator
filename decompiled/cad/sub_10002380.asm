10002380  mov eax, dword ptr [0x1001bbf0]
10002385  test eax, eax
10002387  jne 0x10002399
10002389  mov eax, dword ptr [0x1003d1f0]
1000238e  mov ecx, dword ptr [eax + 0x360]
10002394  mov word ptr [ecx], 0
10002399  mov edx, dword ptr [0x1003d1f0]
1000239f  mov eax, dword ptr [edx + 0x6a0]
100023a5  call dword ptr [eax + 0x274]
100023ab  push 0x43
100023ad  call 0x100013d0
100023b2  mov eax, dword ptr [eax]
100023b4  add esp, 4
100023b7  ret 
