1000d1b0  sub esp, 0x10
1000d1b3  mov eax, dword ptr [esp + 0x28]
1000d1b7  push 0
1000d1b9  push eax
1000d1ba  call 0x10001370
1000d1bf  fild dword ptr [eax + 0x1a]
1000d1c2  fild dword ptr [eax + 0x1e]
1000d1c5  fild dword ptr [eax + 0x22]
1000d1c8  fxch st(2)
1000d1ca  fst dword ptr [esp + 0x30]
1000d1ce  fxch st(1)
1000d1d0  fst dword ptr [esp + 8]
1000d1d4  fxch st(1)
1000d1d6  fmul dword ptr [esp + 0x30]
1000d1da  fxch st(1)
1000d1dc  fmul dword ptr [esp + 8]
1000d1e0  fld st(2)
1000d1e2  fmul st(3)
1000d1e4  fxch st(1)
1000d1e6  faddp st(2)
1000d1e8  mov edx, dword ptr [esp + 0x20]
1000d1ec  mov eax, dword ptr [esp + 0x1c]
1000d1f0  add esp, 8
1000d1f3  lea ecx, [esp + 4]
1000d1f7  faddp st(1)
1000d1f9  push ecx
1000d1fa  push edx
1000d1fb  push eax
1000d1fc  fsqrt 
1000d1fe  fstp st(1)
1000d200  fmul dword ptr [0x1001a15c]
1000d206  fstp dword ptr [esp + 0x34]
1000d20a  call 0x1000c370
1000d20f  fld dword ptr [esp + 0x10]
1000d213  fmul dword ptr [esp + 0x34]
1000d217  add esp, 0xc
1000d21a  call 0x10019e30
1000d21f  fld dword ptr [esp + 8]
1000d223  mov edx, dword ptr [0x1001bcb8]
1000d229  mov ecx, dword ptr [esp + 0x1c]
1000d22d  fmul dword ptr [esp + 0x28]
1000d231  add eax, edx
1000d233  mov dword ptr [ecx], eax
1000d235  call 0x10019e30
1000d23a  fld dword ptr [esp + 0xc]
1000d23e  mov ecx, dword ptr [0x1001bcbc]
1000d244  mov edx, dword ptr [esp + 0x20]
1000d248  fmul dword ptr [esp + 0x28]
1000d24c  add eax, ecx
1000d24e  mov dword ptr [edx], eax
1000d250  call 0x10019e30
1000d255  mov edx, dword ptr [0x1001bcc0]
1000d25b  mov ecx, eax
1000d25d  fld dword ptr [esp + 0x28]
1000d261  fmul dword ptr [esp + 0x28]
1000d265  add ecx, edx
1000d267  mov edx, dword ptr [esp + 0x24]
1000d26b  mov ax, 7
1000d26f  mov dword ptr [edx], ecx
1000d271  mov ecx, dword ptr [esp + 0x2c]
1000d275  fstp dword ptr [ecx]
1000d277  add esp, 0x10
1000d27a  ret 
