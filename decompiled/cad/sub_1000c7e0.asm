1000c7e0  sub esp, 0x48
1000c7e3  mov ecx, dword ptr [esp + 0x50]
1000c7e7  mov edx, dword ptr [esp + 0x4c]
1000c7eb  lea eax, [esp + 0x30]
1000c7ef  push esi
1000c7f0  push eax
1000c7f1  push ecx
1000c7f2  push edx
1000c7f3  call 0x1000c370
1000c7f8  add esp, 0xc
1000c7fb  lea eax, [esp + 0x40]
1000c7ff  push eax
1000c800  call 0x1000c300
1000c805  fild dword ptr [0x1001bcb8]
1000c80b  mov ecx, dword ptr [esp + 0x5c]
1000c80f  mov esi, dword ptr [esp + 0x60]
1000c813  mov edx, dword ptr [esp + 0x64]
1000c817  add esp, 4
1000c81a  fstp dword ptr [esp + 4]
1000c81e  fild dword ptr [0x1001bcbc]
1000c824  lea eax, [esp + 0x28]
1000c828  mov dword ptr [esp + 0x10], 0
1000c830  push eax
1000c831  mov dword ptr [esp + 0x18], 0x3f800000
1000c839  fstp dword ptr [esp + 0xc]
1000c83d  fild dword ptr [0x1001bcc0]
1000c843  mov dword ptr [esp + 0x1c], 0
1000c84b  fstp dword ptr [esp + 0x10]
1000c84f  fild dword ptr [ecx]
1000c851  lea ecx, [esp + 0x38]
1000c855  push ecx
1000c856  fsubr dword ptr [esp + 0xc]
1000c85a  fstp dword ptr [esp + 0x24]
1000c85e  fild dword ptr [esi]
1000c860  fsubr dword ptr [esp + 0x10]
1000c864  fstp dword ptr [esp + 0x28]
1000c868  fild dword ptr [edx]
1000c86a  lea edx, [esp + 0x18]
1000c86e  push edx
1000c86f  fsubr dword ptr [esp + 0x18]
1000c873  fstp dword ptr [esp + 0x30]
1000c877  call 0x1000c2b0
1000c87c  add esp, 0xc
1000c87f  lea eax, [esp + 0x28]
1000c883  lea ecx, [esp + 0x28]
1000c887  push eax
1000c888  push ecx
1000c889  call 0x1000c280
1000c88e  fst dword ptr [esp + 0x5c]
1000c892  fcomp qword ptr [0x1001a150]
1000c898  add esp, 8
1000c89b  fnstsw ax
1000c89d  test ah, 0x41
1000c8a0  je 0x1000c8aa
1000c8a2  xor ax, ax
1000c8a5  pop esi
1000c8a6  add esp, 0x48
1000c8a9  ret 
1000c8aa  lea edx, [esp + 4]
1000c8ae  lea eax, [esp + 0x34]
1000c8b2  push edx
1000c8b3  lea ecx, [esp + 0x20]
1000c8b7  push eax
1000c8b8  push ecx
1000c8b9  call 0x1000c2b0
1000c8be  add esp, 0xc
1000c8c1  lea edx, [esp + 0x28]
1000c8c5  lea eax, [esp + 4]
1000c8c9  push edx
1000c8ca  push eax
1000c8cb  call 0x1000c280
1000c8d0  fdiv dword ptr [esp + 0x5c]
1000c8d4  add esp, 8
1000c8d7  fild dword ptr [esi]
1000c8d9  fadd st(1)
1000c8db  call 0x10019e30
1000c8e0  mov dword ptr [esi], eax
1000c8e2  mov ax, 1
1000c8e6  fstp st(0)
1000c8e8  pop esi
1000c8e9  add esp, 0x48
1000c8ec  ret 
