10003dc0  mov eax, dword ptr [0x1003d1f0]
10003dc5  mov dword ptr [0x1001bbf0], 1
10003dcf  mov ecx, dword ptr [eax + 0x3c8]
10003dd5  mov edx, dword ptr [ecx]
10003dd7  movsx eax, byte ptr [edx + 0x30]
10003ddb  push eax
10003ddc  push 0
10003dde  call 0x10001220
10003de3  add esp, 8
10003de6  mov dword ptr [0x1001bbf0], 0
10003df0  ret 
