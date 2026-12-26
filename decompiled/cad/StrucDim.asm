10004410  sub esp, 8
10004413  push ebx
10004414  push ebp
10004415  push esi
10004416  push edi
10004417  push 0x43
10004419  mov dword ptr [0x1001bbf0], 1
10004423  call 0x100013d0
10004428  add esp, 4
1000442b  mov esi, eax
1000442d  push 0x43
1000442f  call 0x100013d0
10004434  add esp, 4
10004437  mov edi, eax
10004439  push 0x43
1000443b  call 0x100013d0
10004440  add esp, 4
10004443  mov ebx, eax
10004445  push 0x43
10004447  call 0x100013d0
1000444c  add esp, 4
1000444f  mov ebp, eax
10004451  push 0x43
10004453  call 0x100013d0
10004458  add esp, 4
1000445b  mov dword ptr [esp + 0x10], eax
1000445f  push 0x43
10004461  call 0x100013d0
10004466  add esp, 4
10004469  mov dword ptr [esp + 0x14], eax
1000446d  push 1
1000446f  call 0x10001240
10004474  mov ecx, dword ptr [esp + 0x14]
10004478  mov edx, dword ptr [esp + 0x18]
1000447c  add esp, 4
1000447f  push esi
10004480  push edi
10004481  push ebx
10004482  push ebp
10004483  push ecx
10004484  push edx
10004485  push eax
10004486  call 0x1000c060
1000448b  add esp, 0x1c
1000448e  mov dword ptr [0x1001bbf0], 0
10004498  pop edi
10004499  pop esi
1000449a  pop ebp
1000449b  pop ebx
1000449c  add esp, 8
1000449f  ret 
