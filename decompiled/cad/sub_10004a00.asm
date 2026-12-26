10004a00  push ebx
10004a01  push esi
10004a02  push 0
10004a04  push 0
10004a06  call 0x10004610
10004a0b  add esp, 8
10004a0e  push 0
10004a10  push 0
10004a12  call 0x10001370
10004a17  mov esi, eax
10004a19  add esp, 8
10004a1c  mov eax, dword ptr [esi + 8]
10004a1f  test eax, eax
10004a21  je 0x10004a48
10004a23  add esi, eax
10004a25  mov bl, 7
10004a27  mov cl, byte ptr [esi + 0x3a]
10004a2a  mov ax, word ptr [esi + 6]
10004a2e  test bl, cl
10004a30  je 0x10004a3d
10004a32  push 0
10004a34  push eax
10004a35  call 0x10004a60
10004a3a  add esp, 8
10004a3d  mov eax, dword ptr [esi + 0xc]
10004a40  test eax, eax
10004a42  je 0x10004a48
10004a44  add esi, eax
10004a46  jmp 0x10004a27
10004a48  call 0x1000b040
10004a4d  call 0x1000a380
10004a52  pop esi
10004a53  pop ebx
10004a54  ret 
