100056c0  push esi
100056c1  mov esi, dword ptr [esp + 8]
100056c5  push edi
100056c6  xor edi, edi
100056c8  mov eax, dword ptr [esi + 0x64]
100056cb  cmp eax, edi
100056cd  je 0x100056df
100056cf  mov ecx, dword ptr [esi + 0x4c]
100056d2  shl ecx, 5
100056d5  push ecx
100056d6  push eax
100056d7  call 0x100058e0
100056dc  add esp, 8
100056df  mov eax, dword ptr [esi + 0x68]
100056e2  cmp eax, edi
100056e4  je 0x100056f6
100056e6  mov edx, dword ptr [esi + 0x50]
100056e9  shl edx, 5
100056ec  push edx
100056ed  push eax
100056ee  call 0x100058e0
100056f3  add esp, 8
100056f6  mov eax, dword ptr [esi + 0x6c]
100056f9  cmp eax, edi
100056fb  je 0x1000570d
100056fd  mov ecx, dword ptr [esi + 0x54]
10005700  shl ecx, 5
10005703  push ecx
10005704  push eax
10005705  call 0x100058e0
1000570a  add esp, 8
1000570d  mov eax, dword ptr [esi + 0x70]
10005710  cmp eax, edi
10005712  je 0x10005724
10005714  mov edx, dword ptr [esi + 0x58]
10005717  shl edx, 5
1000571a  push edx
1000571b  push eax
1000571c  call 0x100058e0
10005721  add esp, 8
10005724  mov eax, dword ptr [esi + 0x74]
10005727  cmp eax, edi
10005729  je 0x1000573a
1000572b  mov ecx, dword ptr [esi + 0x5c]
1000572e  shl ecx, 1
10005730  push ecx
10005731  push eax
10005732  call 0x100058e0
10005737  add esp, 8
1000573a  mov eax, dword ptr [esi + 0x78]
1000573d  cmp eax, edi
1000573f  je 0x10005750
10005741  mov edx, dword ptr [esi + 0x60]
10005744  shl edx, 1
10005746  push edx
10005747  push eax
10005748  call 0x100058e0
1000574d  add esp, 8
10005750  mov eax, dword ptr [esi + 0x80]
10005756  cmp eax, edi
10005758  je 0x10005766
1000575a  mov ecx, dword ptr [eax]
1000575c  push ecx
1000575d  push eax
1000575e  call 0x100058e0
10005763  add esp, 8
10005766  mov eax, dword ptr [esi + 0x94]
1000576c  cmp eax, edi
1000576e  je 0x10005782
10005770  mov edx, dword ptr [esi + 0x8c]
10005776  shl edx, 1
10005778  push edx
10005779  push eax
1000577a  call 0x100058e0
1000577f  add esp, 8
10005782  mov dword ptr [esi + 0x90], edi
10005788  mov dword ptr [esi + 0x60], edi
1000578b  mov dword ptr [esi + 0x5c], edi
1000578e  mov dword ptr [esi + 0x8c], edi
10005794  mov dword ptr [esi + 0x88], edi
1000579a  mov dword ptr [esi + 0x7c], edi
1000579d  mov dword ptr [esi + 0x58], edi
100057a0  mov dword ptr [esi + 0x54], edi
100057a3  mov dword ptr [esi + 0x50], edi
100057a6  mov dword ptr [esi + 0x4c], edi
100057a9  mov dword ptr [esi + 0x70], edi
100057ac  mov dword ptr [esi + 0x6c], edi
100057af  mov dword ptr [esi + 0x68], edi
100057b2  mov dword ptr [esi + 0x64], edi
100057b5  mov dword ptr [esi + 0x78], edi
100057b8  mov dword ptr [esi + 0x74], edi
100057bb  mov dword ptr [esi + 0x80], edi
100057c1  mov dword ptr [esi + 0x94], edi
100057c7  pop edi
100057c8  pop esi
100057c9  ret 
