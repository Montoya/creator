10017dc0  sub esp, 0x60
10017dc3  push ebx
10017dc4  push esi
10017dc5  push edi
10017dc6  fld dword ptr [esp + 0x7c]
10017dca  fld dword ptr [esp + 0x80]
10017dd1  fld dword ptr [esp + 0x84]
10017dd8  fxch st(2)
10017dda  fadd dword ptr [esp + 0x70]
10017dde  fxch st(1)
10017de0  fadd dword ptr [esp + 0x74]
10017de4  fxch st(2)
10017de6  fadd dword ptr [esp + 0x78]
10017dea  fld dword ptr [esp + 0x74]
10017dee  fld dword ptr [esp + 0x74]
10017df2  fld dword ptr [esp + 0x74]
10017df6  fxch st(4)
10017df8  fst dword ptr [esp + 0x60]
10017dfc  fst dword ptr [esp + 0x54]
10017e00  fst dword ptr [esp + 0x48]
10017e04  fstp dword ptr [esp + 0x3c]
10017e08  fld dword ptr [esp + 0x74]
10017e0c  fxch st(2)
10017e0e  fstp dword ptr [esp + 0x4c]
10017e12  fld dword ptr [esp + 0x78]
10017e16  fxch st(1)
10017e18  fstp dword ptr [esp + 0x40]
10017e1c  fld dword ptr [esp + 0x78]
10017e20  fxch st(4)
10017e22  fstp dword ptr [esp + 0x1c]
10017e26  fld dword ptr [esp + 0x78]
10017e2a  fxch st(2)
10017e2c  fstp dword ptr [esp + 0x10]
10017e30  fld dword ptr [esp + 0x78]
10017e34  fxch st(5)
10017e36  fstp dword ptr [esp + 0x64]
10017e3a  fxch st(2)
10017e3c  fst dword ptr [esp + 0x68]
10017e40  fld dword ptr [esp + 0x68]
10017e44  fxch st(3)
10017e46  fstp dword ptr [esp + 0x5c]
10017e4a  fld dword ptr [esp + 0x68]
10017e4e  fxch st(4)
10017e50  fstp dword ptr [esp + 0x44]
10017e54  mov eax, dword ptr [esp + 0x70]
10017e58  fxch st(1)
10017e5a  fstp dword ptr [esp + 0x2c]
10017e5e  fxch st(3)
10017e60  fstp dword ptr [esp + 0x14]
10017e64  fxch st(2)
10017e66  fstp dword ptr [esp + 0x50]
10017e6a  mov ecx, eax
10017e6c  mov edx, eax
10017e6e  mov dword ptr [esp + 0x24], ecx
10017e72  mov ecx, dword ptr [esp + 0x64]
10017e76  fxch st(1)
10017e78  fstp dword ptr [esp + 0x38]
10017e7c  mov dword ptr [esp + 0x30], eax
10017e80  mov dword ptr [esp + 0x18], edx
10017e84  fstp dword ptr [esp + 0x20]
10017e88  mov dword ptr [esp + 0xc], eax
10017e8c  mov edx, ecx
10017e8e  mov eax, ecx
10017e90  mov dword ptr [esp + 0x58], ecx
10017e94  mov dword ptr [esp + 0x34], edx
10017e98  mov dword ptr [esp + 0x28], eax
10017e9c  call 0x1000e490
10017ea1  mov ebx, eax
10017ea3  lea esi, [esp + 0xc]
10017ea7  mov edi, 8
10017eac  push ebx
10017ead  push esi
10017eae  call 0x1000e4a0
10017eb3  add esp, 8
10017eb6  add esi, 0xc
10017eb9  dec edi
10017eba  jne 0x10017eac
10017ebc  fld dword ptr [esp + 0x10]
10017ec0  fld dword ptr [esp + 0xc]
10017ec4  fadd dword ptr [esp + 0x60]
10017ec8  fxch st(1)
10017eca  fadd dword ptr [esp + 0x64]
10017ece  fld dword ptr [esp + 0x14]
10017ed2  fadd dword ptr [esp + 0x68]
10017ed6  fxch st(2)
10017ed8  fmul dword ptr [0x1001a1d8]
10017ede  fxch st(1)
10017ee0  fmul dword ptr [0x1001a1d8]
10017ee6  fxch st(2)
10017ee8  fmul dword ptr [0x1001a1d8]
10017eee  fxch st(1)
10017ef0  fst dword ptr [esp + 0x70]
10017ef4  fxch st(2)
10017ef6  fst dword ptr [esp + 0x74]
10017efa  fxch st(2)
10017efc  fmul dword ptr [esp + 0x70]
10017f00  fxch st(2)
10017f02  fmul dword ptr [esp + 0x74]
10017f06  fld st(1)
10017f08  fmul st(2)
10017f0a  fxch st(1)
10017f0c  faddp st(3)
10017f0e  lea ecx, [esp + 0xc]
10017f12  push 8
10017f14  push ecx
10017f15  faddp st(2)
10017f17  fxch st(1)
10017f19  fstp dword ptr [0x1003ba2c]
10017f1f  fstp st(0)
10017f21  call 0x10017f30
10017f26  add esp, 8
10017f29  pop edi
10017f2a  pop esi
10017f2b  pop ebx
10017f2c  add esp, 0x60
10017f2f  ret 
