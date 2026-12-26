10010fe0  sub esp, 0x6c
10010fe3  push ebx
10010fe4  push ebp
10010fe5  mov ebp, dword ptr [esp + 0x78]
10010fe9  push esi
10010fea  push edi
10010feb  mov eax, dword ptr [ebp + 0x3a]
10010fee  mov si, word ptr [ebp + 6]
10010ff2  and eax, 7
10010ff5  cmp eax, 2
10010ff8  je 0x10011022
10010ffa  cmp eax, 6
10010ffd  je 0x10011022
10010fff  mov eax, dword ptr [ebp + 8]
10011002  test eax, eax
10011004  je 0x100113ca
1001100a  add ebp, eax
1001100c  push ebp
1001100d  call 0x10010fe0
10011012  mov eax, dword ptr [ebp + 0xc]
10011015  add esp, 4
10011018  test eax, eax
1001101a  je 0x100113ca
10011020  jmp 0x1001100a
10011022  xor eax, eax
10011024  xor ebx, ebx
10011026  lea edi, [esp + 0x20]
1001102a  jmp 0x1001102e
1001102c  xor eax, eax
1001102e  test bl, 1
10011031  mov dword ptr [esp + 0x18], eax
10011035  mov dword ptr [esp + 0x14], eax
10011039  mov dword ptr [esp + 0x10], eax
1001103d  je 0x10011046
1001103f  mov ecx, dword ptr [ebp + 0x1a]
10011042  mov dword ptr [esp + 0x10], ecx
10011046  test bl, 2
10011049  je 0x10011052
1001104b  mov edx, dword ptr [ebp + 0x22]
1001104e  mov dword ptr [esp + 0x18], edx
10011052  test bl, 4
10011055  je 0x1001105e
10011057  mov ecx, dword ptr [ebp + 0x1e]
1001105a  mov dword ptr [esp + 0x14], ecx
1001105e  lea edx, [esp + 0x80]
10011065  lea ecx, [esp + 0x80]
1001106c  push edx
1001106d  lea edx, [esp + 0x84]
10011074  push ecx
10011075  push edx
10011076  push eax
10011077  mov ax, word ptr [ebp + 6]
1001107b  lea ecx, [esp + 0x28]
1001107f  push eax
10011080  lea edx, [esp + 0x28]
10011084  push ecx
10011085  lea eax, [esp + 0x28]
10011089  push edx
1001108a  push eax
1001108b  call 0x10001260
10011090  fild dword ptr [esp + 0x30]
10011094  add esp, 0x20
10011097  inc ebx
10011098  add edi, 0xc
1001109b  cmp bx, 8
1001109f  fsub dword ptr [0x1003c9b0]
100110a5  fstp dword ptr [edi - 0x10]
100110a8  fild dword ptr [esp + 0x14]
100110ac  fsub dword ptr [0x1003c9b4]
100110b2  fstp dword ptr [edi - 0xc]
100110b5  fild dword ptr [esp + 0x18]
100110b9  fsub dword ptr [0x1003c9b8]
100110bf  fstp dword ptr [edi - 8]
100110c2  jl 0x1001102c
100110c8  mov eax, dword ptr [ebp + 0x1e]
100110cb  test eax, eax
100110cd  jle 0x100112c5
100110d3  mov edi, dword ptr [esp + 0x28]
100110d7  push 1
100110d9  push esi
100110da  push 1
100110dc  mov ebx, dword ptr [esp + 0x38]
100110e0  sub esp, 0xc
100110e3  mov ebp, dword ptr [esp + 0x48]
100110e7  mov ecx, esp
100110e9  mov eax, dword ptr [esp + 0x34]
100110ed  sub esp, 0xc
100110f0  mov dword ptr [ecx], edi
100110f2  mov edx, esp
100110f4  mov dword ptr [ecx + 4], ebx
100110f7  mov dword ptr [ecx + 8], ebp
100110fa  mov ecx, dword ptr [esp + 0x44]
100110fe  mov dword ptr [edx], eax
10011100  mov eax, dword ptr [esp + 0x48]
10011104  mov dword ptr [edx + 4], ecx
10011107  mov dword ptr [edx + 8], eax
1001110a  call 0x10010530
1001110f  add esp, 0x24
10011112  mov edx, dword ptr [esp + 0x58]
10011116  mov eax, dword ptr [esp + 0x5c]
1001111a  push 2
1001111c  push esi
1001111d  push 2
1001111f  sub esp, 0xc
10011122  mov ecx, esp
10011124  sub esp, 0xc
10011127  mov dword ptr [ecx], edx
10011129  mov edx, dword ptr [esp + 0x84]
10011130  mov dword ptr [ecx + 4], eax
10011133  mov eax, esp
10011135  mov dword ptr [ecx + 8], edx
10011138  mov dword ptr [eax], edi
1001113a  mov dword ptr [eax + 4], ebx
1001113d  mov dword ptr [eax + 8], ebp
10011140  call 0x10010530
10011145  add esp, 0x24
10011148  mov edx, dword ptr [esp + 0x1c]
1001114c  mov eax, dword ptr [esp + 0x20]
10011150  push 1
10011152  push esi
10011153  push 1
10011155  sub esp, 0xc
10011158  mov ecx, esp
1001115a  sub esp, 0xc
1001115d  mov dword ptr [ecx], edx
1001115f  mov edx, dword ptr [esp + 0x48]
10011163  mov dword ptr [ecx + 4], eax
10011166  mov eax, esp
10011168  mov dword ptr [ecx + 8], edx
1001116b  mov ecx, dword ptr [esp + 0x70]
1001116f  mov edx, dword ptr [esp + 0x74]
10011173  mov dword ptr [eax], ecx
10011175  mov ecx, dword ptr [esp + 0x78]
10011179  mov dword ptr [eax + 4], edx
1001117c  mov dword ptr [eax + 8], ecx
1001117f  call 0x10010530
10011184  add esp, 0x24
10011187  mov eax, dword ptr [esp + 0x40]
1001118b  mov ecx, dword ptr [esp + 0x44]
1001118f  push 8
10011191  push esi
10011192  push 8
10011194  sub esp, 0xc
10011197  mov edx, esp
10011199  sub esp, 0xc
1001119c  mov dword ptr [edx], eax
1001119e  mov eax, dword ptr [esp + 0x6c]
100111a2  mov dword ptr [edx + 4], ecx
100111a5  mov ecx, esp
100111a7  mov dword ptr [edx + 8], eax
100111aa  mov edx, dword ptr [esp + 0x58]
100111ae  mov eax, dword ptr [esp + 0x5c]
100111b2  mov dword ptr [ecx], edx
100111b4  mov edx, dword ptr [esp + 0x60]
100111b8  mov dword ptr [ecx + 4], eax
100111bb  mov dword ptr [ecx + 8], edx
100111be  call 0x10010530
100111c3  add esp, 0x24
100111c6  mov ecx, dword ptr [esp + 0x70]
100111ca  push 4
100111cc  push esi
100111cd  push 4
100111cf  mov edx, dword ptr [esp + 0x80]
100111d6  sub esp, 0xc
100111d9  mov eax, esp
100111db  sub esp, 0xc
100111de  mov dword ptr [eax], ecx
100111e0  mov ecx, dword ptr [esp + 0x9c]
100111e7  mov dword ptr [eax + 4], edx
100111ea  mov edx, esp
100111ec  mov dword ptr [eax + 8], ecx
100111ef  mov eax, dword ptr [esp + 0x64]
100111f3  mov ecx, dword ptr [esp + 0x68]
100111f7  mov dword ptr [edx], eax
100111f9  mov eax, dword ptr [esp + 0x6c]
100111fd  mov dword ptr [edx + 4], ecx
10011200  mov dword ptr [edx + 8], eax
10011203  call 0x10010530
10011208  add esp, 0x24
1001120b  mov edx, dword ptr [esp + 0x34]
1001120f  mov eax, dword ptr [esp + 0x38]
10011213  push 8
10011215  push esi
10011216  push 8
10011218  sub esp, 0xc
1001121b  mov ecx, esp
1001121d  sub esp, 0xc
10011220  mov dword ptr [ecx], edx
10011222  mov edx, dword ptr [esp + 0x60]
10011226  mov dword ptr [ecx + 4], eax
10011229  mov eax, esp
1001122b  mov dword ptr [ecx + 8], edx
1001122e  mov ecx, dword ptr [esp + 0x88]
10011235  mov edx, dword ptr [esp + 0x8c]
1001123c  mov dword ptr [eax], ecx
1001123e  mov ecx, dword ptr [esp + 0x90]
10011245  mov dword ptr [eax + 4], edx
10011248  mov dword ptr [eax + 8], ecx
1001124b  call 0x10010530
10011250  add esp, 0x24
10011253  mov eax, dword ptr [esp + 0x34]
10011257  mov ecx, dword ptr [esp + 0x38]
1001125b  push 1
1001125d  push esi
1001125e  push 1
10011260  sub esp, 0xc
10011263  mov edx, esp
10011265  sub esp, 0xc
10011268  mov dword ptr [edx], eax
1001126a  mov eax, dword ptr [esp + 0x60]
1001126e  mov dword ptr [edx + 4], ecx
10011271  mov ecx, esp
10011273  mov dword ptr [edx + 8], eax
10011276  mov edx, dword ptr [esp + 0x40]
1001127a  mov eax, dword ptr [esp + 0x44]
1001127e  mov dword ptr [ecx], edx
10011280  mov edx, dword ptr [esp + 0x48]
10011284  mov dword ptr [ecx + 4], eax
10011287  mov dword ptr [ecx + 8], edx
1001128a  call 0x10010530
1001128f  add esp, 0x24
10011292  mov ecx, dword ptr [esp + 0x40]
10011296  mov edx, dword ptr [esp + 0x44]
1001129a  push 2
1001129c  push esi
1001129d  push 2
1001129f  sub esp, 0xc
100112a2  mov eax, esp
100112a4  sub esp, 0xc
100112a7  mov dword ptr [eax], ecx
100112a9  mov ecx, dword ptr [esp + 0x6c]
100112ad  mov dword ptr [eax + 4], edx
100112b0  mov edx, esp
100112b2  mov dword ptr [eax + 8], ecx
100112b5  mov dword ptr [edx], edi
100112b7  mov dword ptr [edx + 4], ebx
100112ba  mov dword ptr [edx + 8], ebp
100112bd  call 0x10010530
100112c2  add esp, 0x24
100112c5  mov ecx, dword ptr [esp + 0x4c]
100112c9  push 2
100112cb  push esi
100112cc  push 2
100112ce  mov edx, dword ptr [esp + 0x5c]
100112d2  sub esp, 0xc
100112d5  mov eax, esp
100112d7  sub esp, 0xc
100112da  mov dword ptr [eax], ecx
100112dc  mov ecx, dword ptr [esp + 0x78]
100112e0  mov dword ptr [eax + 4], edx
100112e3  mov edx, esp
100112e5  mov dword ptr [eax + 8], ecx
100112e8  mov eax, dword ptr [esp + 0x7c]
100112ec  mov ecx, dword ptr [esp + 0x80]
100112f3  mov dword ptr [edx], eax
100112f5  mov eax, dword ptr [esp + 0x84]
100112fc  mov dword ptr [edx + 4], ecx
100112ff  mov dword ptr [edx + 8], eax
10011302  call 0x10010530
10011307  add esp, 0x24
1001130a  mov ebp, dword ptr [esp + 0x64]
1001130e  mov ebx, dword ptr [esp + 0x68]
10011312  mov edi, dword ptr [esp + 0x6c]
10011316  push 4
10011318  push esi
10011319  push 4
1001131b  mov eax, dword ptr [esp + 0x7c]
1001131f  sub esp, 0xc
10011322  mov ecx, esp
10011324  sub esp, 0xc
10011327  mov edx, esp
10011329  mov dword ptr [ecx], ebp
1001132b  mov dword ptr [ecx + 4], ebx
1001132e  mov dword ptr [ecx + 8], edi
10011331  mov ecx, dword ptr [esp + 0x98]
10011338  mov dword ptr [edx], eax
1001133a  mov eax, dword ptr [esp + 0x9c]
10011341  mov dword ptr [edx + 4], ecx
10011344  mov dword ptr [edx + 8], eax
10011347  call 0x10010530
1001134c  add esp, 0x24
1001134f  mov eax, dword ptr [esp + 0x4c]
10011353  push 8
10011355  push esi
10011356  push 8
10011358  sub esp, 0xc
1001135b  mov ecx, esp
1001135d  sub esp, 0xc
10011360  mov edx, esp
10011362  mov dword ptr [ecx], ebp
10011364  mov dword ptr [ecx + 4], ebx
10011367  mov dword ptr [ecx + 8], edi
1001136a  mov ecx, dword ptr [esp + 0x74]
1001136e  mov dword ptr [edx], eax
10011370  mov eax, dword ptr [esp + 0x78]
10011374  mov dword ptr [edx + 4], ecx
10011377  mov dword ptr [edx + 8], eax
1001137a  call 0x10010530
1001137f  add esp, 0x24
10011382  mov edx, dword ptr [esp + 0x70]
10011386  mov eax, dword ptr [esp + 0x74]
1001138a  push 4
1001138c  push esi
1001138d  push 4
1001138f  sub esp, 0xc
10011392  mov ecx, esp
10011394  sub esp, 0xc
10011397  mov dword ptr [ecx], edx
10011399  mov edx, dword ptr [esp + 0x9c]
100113a0  mov dword ptr [ecx + 4], eax
100113a3  mov eax, esp
100113a5  mov dword ptr [ecx + 8], edx
100113a8  mov ecx, dword ptr [esp + 0x7c]
100113ac  mov edx, dword ptr [esp + 0x80]
100113b3  mov dword ptr [eax], ecx
100113b5  mov ecx, dword ptr [esp + 0x84]
100113bc  mov dword ptr [eax + 4], edx
100113bf  mov dword ptr [eax + 8], ecx
100113c2  call 0x10010530
100113c7  add esp, 0x24
100113ca  pop edi
100113cb  pop esi
100113cc  pop ebp
100113cd  pop ebx
100113ce  add esp, 0x6c
100113d1  ret 
