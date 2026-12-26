10008f30  mov eax, dword ptr [esp + 4]
10008f34  push esi
10008f35  push edi
10008f36  xor edi, edi
10008f38  push edi
10008f39  push eax
10008f3a  call 0x10001370
10008f3f  mov esi, eax
10008f41  add esp, 8
10008f44  mov ecx, dword ptr [esi + 0x3a]
10008f47  and ecx, 7
10008f4a  cmp cl, 2
10008f4d  jne 0x10008f57
10008f4f  mov eax, 1
10008f54  pop edi
10008f55  pop esi
10008f56  ret 
10008f57  mov eax, dword ptr [esi + 8]
10008f5a  test eax, eax
10008f5c  je 0x10008f7c
10008f5e  mov dx, word ptr [esi + eax + 6]
10008f63  add esi, eax
10008f65  push edx
10008f66  call 0x10008f30
10008f6b  add edi, eax
10008f6d  mov eax, dword ptr [esi + 0xc]
10008f70  add esp, 4
10008f73  test eax, eax
10008f75  jne 0x10008f5e
10008f77  mov eax, edi
10008f79  pop edi
10008f7a  pop esi
10008f7b  ret 
10008f7c  pop edi
10008f7d  xor eax, eax
10008f7f  pop esi
10008f80  ret 
