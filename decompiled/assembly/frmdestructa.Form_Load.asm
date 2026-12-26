00553e40  push ebp 
00553e41  mov ebp, esp 
00553e43  sub esp, 0xc 
00553e46  push 0x402376 
00553e4b  mov eax, dword ptr fs:[0] 
00553e51  push eax 
00553e52  mov dword ptr fs:[0], esp 
00553e59  sub esp, 0x158 
00553e5f  push ebx 
00553e60  push esi 
00553e61  mov esi, dword ptr [ebp + 8] 
00553e64  push edi 
00553e65  mov eax, esi 
00553e67  and esi, 0xfffffffe 
00553e6a  mov ecx, dword ptr [esi] 
00553e6c  mov dword ptr [ebp - 0xc], esp 
00553e6f  and eax, 1 
00553e72  mov dword ptr [ebp - 8], 0x401020 
00553e79  push esi 
00553e7a  mov dword ptr [ebp - 4], eax 
00553e7d  mov dword ptr [ebp + 8], esi 
00553e80  call dword ptr [ecx + 4] 
00553e83  xor eax, eax 
00553e85  mov word ptr [esi + 0x36], 0x64 
00553e8b  cmp dword ptr [0x5e136c], eax 
00553e91  mov dword ptr [ebp - 0x1c], eax 
00553e94  mov dword ptr [ebp - 0x20], eax 
00553e97  mov dword ptr [ebp - 0x24], eax 
00553e9a  mov dword ptr [ebp - 0x34], eax 
00553e9d  mov dword ptr [ebp - 0x38], eax 
00553ea0  mov dword ptr [ebp - 0x4c], eax 
00553ea3  mov dword ptr [ebp - 0x50], eax 
00553ea6  mov dword ptr [ebp - 0x54], eax 
00553ea9  mov dword ptr [ebp - 0x58], eax 
00553eac  mov dword ptr [ebp - 0x5c], eax 
00553eaf  mov dword ptr [ebp - 0x60], eax 
00553eb2  mov dword ptr [ebp - 0x64], eax 
00553eb5  mov dword ptr [ebp - 0x68], eax 
00553eb8  mov dword ptr [ebp - 0x6c], eax 
00553ebb  mov dword ptr [ebp - 0x70], eax 
00553ebe  mov dword ptr [ebp - 0x74], eax 
00553ec1  mov dword ptr [ebp - 0x84], eax 
00553ec7  mov dword ptr [ebp - 0x94], eax 
00553ecd  mov dword ptr [ebp - 0xa4], eax 
00553ed3  mov dword ptr [ebp - 0xb4], eax 
00553ed9  mov dword ptr [ebp - 0xc4], eax 
00553edf  mov dword ptr [ebp - 0xd4], eax 
00553ee5  mov dword ptr [ebp - 0xf8], eax 
00553eeb  jne 0x553efd 
00553eed  push 0x5e136c 
00553ef2  push 0x40c8e8 
00553ef7  call dword ptr [0x5ea460] __vbaNew2
00553efd  mov ebx, dword ptr [0x5e136c] 
00553f03  xor edx, edx 
00553f05  mov dx, word ptr [0x5e0088] 
00553f0c  push 0x40c8a4 
00553f11  mov dword ptr [ebp - 0xfc], ebx 
00553f17  push edx 
00553f18  call dword ptr [0x5ea2b8] __vbaStrI2
00553f1e  mov edi, dword ptr [0x5ea4e8] 
00553f24  mov edx, eax 
00553f26  lea ecx, [ebp - 0x50] 
00553f29  call edi 
00553f2b  push eax 
00553f2c  call dword ptr [0x5ea318] __vbaStrCat
00553f32  mov dword ptr [ebp - 0x7c], eax 
00553f35  lea eax, [ebp - 0x60] 
00553f38  push eax 
00553f39  lea ecx, [ebp - 0x34] 
00553f3c  mov dword ptr [ebp - 0x84], 8 
00553f46  mov ebx, dword ptr [ebx] 
00553f48  push ecx 
00553f49  call dword ptr [0x5ea450] __vbaI2Var
00553f4f  mov ecx, dword ptr [ebp - 0x80] 
00553f52  mov dword ptr [ebp - 0x144], ebx 
00553f58  mov ebx, dword ptr [ebp - 0xfc] 
00553f5e  push eax 
00553f5f  mov eax, dword ptr [ebp - 0x84] 
00553f65  sub esp, 0x10 
00553f68  mov edx, esp 
00553f6a  mov dword ptr [edx], eax 
00553f6c  mov eax, dword ptr [ebp - 0x7c] 
00553f6f  mov dword ptr [edx + 4], ecx 
00553f72  mov ecx, dword ptr [ebp - 0x78] 
00553f75  mov dword ptr [edx + 8], eax 
00553f78  mov dword ptr [edx + 0xc], ecx 
00553f7b  mov edx, dword ptr [ebp - 0x144] 
00553f81  push ebx 
00553f82  call dword ptr [edx + 0x34] 
00553f85  test eax, eax 
00553f87  jge 0x553f98 
00553f89  push 0x34 
00553f8b  push 0x40c8d8 
00553f90  push ebx 
00553f91  push eax 
00553f92  call dword ptr [0x5ea324] __vbaHresultCheckObj
00553f98  mov eax, dword ptr [ebp - 0x60] 
00553f9b  mov ebx, dword ptr [esi] 
00553f9d  push eax 
00553f9e  lea eax, [ebp - 0x64] 
00553fa1  push eax 
00553fa2  mov dword ptr [ebp - 0x60], 0 
00553fa9  call dword ptr [0x5ea358] __vbaObjSet
00553faf  push eax 
00553fb0  push esi 
00553fb1  call dword ptr [ebx + 0x154] 
00553fb7  xor ebx, ebx 
00553fb9  cmp eax, ebx 
00553fbb  jge 0x553fcf 
00553fbd  push 0x154 
00553fc2  push 0x40c300 
00553fc7  push esi 
00553fc8  push eax 
00553fc9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00553fcf  lea ecx, [ebp - 0x50] 
00553fd2  call dword ptr [0x5ea510] __vbaFreeStr
00553fd8  lea ecx, [ebp - 0x64] 
00553fdb  call dword ptr [0x5ea514] __vbaFreeObj
00553fe1  lea ecx, [ebp - 0x84] 
00553fe7  call dword ptr [0x5ea2d8] __vbaFreeVar
00553fed  mov ax, word ptr [0x5e0088] 
00553ff3  cmp ax, 0x400 
00553ff7  jl 0x5542a4 
00553ffd  mov dword ptr [ebp - 0xcc], ebx 
00554003  lea ebx, [ebp - 0xf8] 
00554009  push ebx 
0055400a  sub esp, 0x10 
0055400d  mov edx, 3 
00554012  mov ebx, esp 
00554014  mov edi, dword ptr [esi] 
00554016  mov ecx, edx 
00554018  mov dword ptr [ebx], ecx 
0055401a  mov ecx, dword ptr [ebp - 0xf0] 
00554020  mov dword ptr [ebx + 4], ecx 
00554023  mov eax, 1 
00554028  mov dword ptr [ebx + 8], eax 
0055402b  mov dword ptr [ebp - 0xec], eax 
00554031  mov eax, dword ptr [ebp - 0xe8] 
00554037  mov dword ptr [ebx + 0xc], eax 
0055403a  mov ebx, dword ptr [ebp - 0xd8] 
00554040  sub esp, 0x10 
00554043  mov ecx, esp 
00554045  mov eax, edx 
00554047  mov dword ptr [ecx], eax 
00554049  mov eax, dword ptr [ebp - 0xe0] 
0055404f  mov dword ptr [ecx + 4], eax 
00554052  mov dword ptr [ecx + 8], edx 
00554055  mov dword ptr [ecx + 0xc], ebx 
00554058  lea ecx, [ebp - 0xd4] 
0055405e  push ecx 
0055405f  mov dword ptr [ebp - 0xe4], edx 
00554065  push 0x5e01a0 
0055406a  lea edx, [ebp - 0x84] 
00554070  push edx 
00554071  mov dword ptr [ebp - 0xd4], 2 
0055407b  call dword ptr [0x5ea4b0] __vbaVarAdd
00554081  push eax 
00554082  call dword ptr [0x5ea3e0] __vbaR4Var
00554088  push ecx 
00554089  fstp dword ptr [esp] 
0055408c  push esi 
0055408d  call dword ptr [edi + 0x2dc] 
00554093  test eax, eax 
00554095  jge 0x5540a9 
00554097  push 0x2dc 
0055409c  push 0x40c300 
005540a1  push esi 
005540a2  push eax 
005540a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005540a9  fld dword ptr [ebp - 0xf8] 
005540af  mov edi, dword ptr [0x5ea4c0] 
005540b5  call edi 
005540b7  lea ecx, [ebp - 0x84] 
005540bd  mov dword ptr [ebp - 0x24], eax 
005540c0  call dword ptr [0x5ea2d8] __vbaFreeVar
005540c6  lea edx, [ebp - 0xf8] 
005540cc  push edx 
005540cd  sub esp, 0x10 
005540d0  mov edx, esp 
005540d2  mov eax, 3 
005540d7  mov dword ptr [edx], eax 
005540d9  mov dword ptr [ebp - 0xcc], eax 
005540df  mov dword ptr [ebp - 0xd4], eax 
005540e5  mov eax, dword ptr [ebp - 0xe0] 
005540eb  mov dword ptr [edx + 4], eax 
005540ee  mov eax, 1 
005540f3  mov dword ptr [edx + 8], eax 
005540f6  mov eax, dword ptr [ebp - 0xd4] 
005540fc  mov dword ptr [edx + 0xc], ebx 
005540ff  sub esp, 0x10 
00554102  mov ecx, dword ptr [esi] 
00554104  mov edx, esp 
00554106  mov dword ptr [edx], eax 
00554108  mov eax, dword ptr [ebp - 0xd0] 
0055410e  mov dword ptr [edx + 4], eax 
00554111  mov eax, dword ptr [ebp - 0xcc] 
00554117  mov dword ptr [edx + 8], eax 
0055411a  mov eax, dword ptr [ebp - 0xc8] 
00554120  mov dword ptr [edx + 0xc], eax 
00554123  mov edx, dword ptr [0x5e01b0] 
00554129  add edx, 0xb4 
0055412f  jo 0x554e61 
00554135  mov dword ptr [ebp - 0x148], edx 
0055413b  fild dword ptr [ebp - 0x148] 
00554141  fstp dword ptr [ebp - 0x14c] 
00554147  mov eax, dword ptr [ebp - 0x14c] 
0055414d  push eax 
0055414e  push esi 
0055414f  call dword ptr [ecx + 0x2e0] 
00554155  test eax, eax 
00554157  jge 0x55416b 
00554159  push 0x2e0 
0055415e  push 0x40c300 
00554163  push esi 
00554164  push eax 
00554165  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055416b  fld dword ptr [ebp - 0xf8] 
00554171  call edi 
00554173  mov ecx, dword ptr [esi] 
00554175  lea edx, [ebp - 0xf8] 
0055417b  push edx 
0055417c  sub esp, 0x10 
0055417f  mov edx, esp 
00554181  mov dword ptr [ebp - 0x1c], eax 
00554184  mov eax, 3 
00554189  mov dword ptr [edx], eax 
0055418b  mov dword ptr [ebp - 0xcc], eax 
00554191  mov dword ptr [ebp - 0xd4], eax 
00554197  mov eax, dword ptr [ebp - 0xe0] 
0055419d  mov dword ptr [edx + 4], eax 
005541a0  mov eax, 1 
005541a5  mov dword ptr [edx + 8], eax 
005541a8  mov eax, dword ptr [ebp - 0xd4] 
005541ae  mov dword ptr [edx + 0xc], ebx 
005541b1  sub esp, 0x10 
005541b4  mov edx, esp 
005541b6  mov dword ptr [edx], eax 
005541b8  mov eax, dword ptr [ebp - 0xd0] 
005541be  mov dword ptr [edx + 4], eax 
005541c1  mov eax, dword ptr [ebp - 0xcc] 
005541c7  mov dword ptr [edx + 8], eax 
005541ca  mov eax, dword ptr [ebp - 0xc8] 
005541d0  push 0x43af0000 
005541d5  push esi 
005541d6  mov dword ptr [edx + 0xc], eax 
005541d9  call dword ptr [ecx + 0x2dc] 
005541df  test eax, eax 
005541e1  jge 0x5541f5 
005541e3  push 0x2dc 
005541e8  push 0x40c300 
005541ed  push esi 
005541ee  push eax 
005541ef  call dword ptr [0x5ea324] __vbaHresultCheckObj
005541f5  fld dword ptr [ebp - 0xf8] 
005541fb  call edi 
005541fd  mov ecx, dword ptr [esi] 
005541ff  lea edx, [ebp - 0xf8] 
00554205  push edx 
00554206  sub esp, 0x10 
00554209  mov edx, esp 
0055420b  mov dword ptr [ebp - 0x38], eax 
0055420e  mov eax, 3 
00554213  mov dword ptr [edx], eax 
00554215  mov dword ptr [ebp - 0xcc], eax 
0055421b  mov dword ptr [ebp - 0xd4], eax 
00554221  mov eax, dword ptr [ebp - 0xe0] 
00554227  mov dword ptr [edx + 4], eax 
0055422a  mov dword ptr [ebp - 0xdc], 1 
00554234  mov eax, dword ptr [ebp - 0xdc] 
0055423a  mov dword ptr [edx + 8], eax 
0055423d  mov eax, dword ptr [ebp - 0xd4] 
00554243  mov dword ptr [edx + 0xc], ebx 
00554246  sub esp, 0x10 
00554249  mov edx, esp 
0055424b  mov dword ptr [edx], eax 
0055424d  mov eax, dword ptr [ebp - 0xd0] 
00554253  mov dword ptr [edx + 4], eax 
00554256  mov eax, dword ptr [ebp - 0xcc] 
0055425c  mov dword ptr [edx + 8], eax 
0055425f  mov eax, dword ptr [ebp - 0xc8] 
00554265  push 0x43e58000 
0055426a  push esi 
0055426b  mov dword ptr [edx + 0xc], eax 
0055426e  call dword ptr [ecx + 0x2e0] 
00554274  test eax, eax 
00554276  jge 0x55453b 
0055427c  push 0x2e0 
00554281  push 0x40c300 
00554286  push esi 
00554287  push eax 
00554288  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055428e  fld dword ptr [ebp - 0xf8] 
00554294  call edi 
00554296  mov edi, dword ptr [0x5ea4e8] 
0055429c  mov dword ptr [ebp - 0x20], eax 
0055429f  jmp 0x554554 
005542a4  cmp ax, 0x320 
005542a8  jne 0x55454e 
005542ae  mov dword ptr [ebp - 0xcc], ebx 
005542b4  lea ebx, [ebp - 0xf8] 
005542ba  push ebx 
005542bb  sub esp, 0x10 
005542be  mov edx, 3 
005542c3  mov ebx, esp 
005542c5  mov edi, dword ptr [esi] 
005542c7  mov ecx, edx 
005542c9  mov dword ptr [ebx], ecx 
005542cb  mov ecx, dword ptr [ebp - 0xf0] 
005542d1  mov dword ptr [ebx + 4], ecx 
005542d4  mov eax, 1 
005542d9  mov dword ptr [ebx + 8], eax 
005542dc  mov dword ptr [ebp - 0xec], eax 
005542e2  mov eax, dword ptr [ebp - 0xe8] 
005542e8  mov dword ptr [ebx + 0xc], eax 
005542eb  mov ebx, dword ptr [ebp - 0xd8] 
005542f1  sub esp, 0x10 
005542f4  mov ecx, esp 
005542f6  mov eax, edx 
005542f8  mov dword ptr [ecx], eax 
005542fa  mov eax, dword ptr [ebp - 0xe0] 
00554300  mov dword ptr [ecx + 4], eax 
00554303  mov dword ptr [ecx + 8], edx 
00554306  mov dword ptr [ecx + 0xc], ebx 
00554309  lea ecx, [ebp - 0xd4] 
0055430f  push ecx 
00554310  mov dword ptr [ebp - 0xe4], edx 
00554316  push 0x5e01a0 
0055431b  lea edx, [ebp - 0x84] 
00554321  push edx 
00554322  mov dword ptr [ebp - 0xd4], 2 
0055432c  call dword ptr [0x5ea4b0] __vbaVarAdd
00554332  push eax 
00554333  call dword ptr [0x5ea3e0] __vbaR4Var
00554339  push ecx 
0055433a  fstp dword ptr [esp] 
0055433d  push esi 
0055433e  call dword ptr [edi + 0x2dc] 
00554344  test eax, eax 
00554346  jge 0x55435a 
00554348  push 0x2dc 
0055434d  push 0x40c300 
00554352  push esi 
00554353  push eax 
00554354  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055435a  fld dword ptr [ebp - 0xf8] 
00554360  mov edi, dword ptr [0x5ea4c0] 
00554366  call edi 
00554368  lea ecx, [ebp - 0x84] 
0055436e  mov dword ptr [ebp - 0x24], eax 
00554371  call dword ptr [0x5ea2d8] __vbaFreeVar
00554377  lea edx, [ebp - 0xf8] 
0055437d  push edx 
0055437e  sub esp, 0x10 
00554381  mov edx, esp 
00554383  mov eax, 3 
00554388  mov dword ptr [edx], eax 
0055438a  mov dword ptr [ebp - 0xcc], eax 
00554390  mov dword ptr [ebp - 0xd4], eax 
00554396  mov eax, dword ptr [ebp - 0xe0] 
0055439c  mov dword ptr [edx + 4], eax 
0055439f  mov eax, 1 
005543a4  mov dword ptr [edx + 8], eax 
005543a7  mov eax, dword ptr [ebp - 0xd4] 
005543ad  mov dword ptr [edx + 0xc], ebx 
005543b0  sub esp, 0x10 
005543b3  mov ecx, dword ptr [esi] 
005543b5  mov edx, esp 
005543b7  mov dword ptr [edx], eax 
005543b9  mov eax, dword ptr [ebp - 0xd0] 
005543bf  mov dword ptr [edx + 4], eax 
005543c2  mov eax, dword ptr [ebp - 0xcc] 
005543c8  mov dword ptr [edx + 8], eax 
005543cb  mov eax, dword ptr [ebp - 0xc8] 
005543d1  mov dword ptr [edx + 0xc], eax 
005543d4  mov edx, dword ptr [0x5e01b0] 
005543da  add edx, 0x8c 
005543e0  jo 0x554e61 
005543e6  mov dword ptr [ebp - 0x150], edx 
005543ec  fild dword ptr [ebp - 0x150] 
005543f2  fstp dword ptr [ebp - 0x154] 
005543f8  mov eax, dword ptr [ebp - 0x154] 
005543fe  push eax 
005543ff  push esi 
00554400  call dword ptr [ecx + 0x2e0] 
00554406  test eax, eax 
00554408  jge 0x55441c 
0055440a  push 0x2e0 
0055440f  push 0x40c300 
00554414  push esi 
00554415  push eax 
00554416  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055441c  fld dword ptr [ebp - 0xf8] 
00554422  call edi 
00554424  mov ecx, dword ptr [esi] 
00554426  lea edx, [ebp - 0xf8] 
0055442c  push edx 
0055442d  sub esp, 0x10 
00554430  mov edx, esp 
00554432  mov dword ptr [ebp - 0x1c], eax 
00554435  mov eax, 3 
0055443a  mov dword ptr [edx], eax 
0055443c  mov dword ptr [ebp - 0xcc], eax 
00554442  mov dword ptr [ebp - 0xd4], eax 
00554448  mov eax, dword ptr [ebp - 0xe0] 
0055444e  mov dword ptr [edx + 4], eax 
00554451  mov eax, 1 
00554456  mov dword ptr [edx + 8], eax 
00554459  mov eax, dword ptr [ebp - 0xd4] 
0055445f  mov dword ptr [edx + 0xc], ebx 
00554462  sub esp, 0x10 
00554465  mov edx, esp 
00554467  mov dword ptr [edx], eax 
00554469  mov eax, dword ptr [ebp - 0xd0] 
0055446f  mov dword ptr [edx + 4], eax 
00554472  mov eax, dword ptr [ebp - 0xcc] 
00554478  mov dword ptr [edx + 8], eax 
0055447b  mov eax, dword ptr [ebp - 0xc8] 
00554481  push 0x43888000 
00554486  push esi 
00554487  mov dword ptr [edx + 0xc], eax 
0055448a  call dword ptr [ecx + 0x2dc] 
00554490  test eax, eax 
00554492  jge 0x5544a6 
00554494  push 0x2dc 
00554499  push 0x40c300 
0055449e  push esi 
0055449f  push eax 
005544a0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005544a6  fld dword ptr [ebp - 0xf8] 
005544ac  call edi 
005544ae  mov ecx, dword ptr [esi] 
005544b0  lea edx, [ebp - 0xf8] 
005544b6  push edx 
005544b7  sub esp, 0x10 
005544ba  mov edx, esp 
005544bc  mov dword ptr [ebp - 0x38], eax 
005544bf  mov eax, 3 
005544c4  mov dword ptr [edx], eax 
005544c6  mov dword ptr [ebp - 0xcc], eax 
005544cc  mov dword ptr [ebp - 0xd4], eax 
005544d2  mov eax, dword ptr [ebp - 0xe0] 
005544d8  mov dword ptr [edx + 4], eax 
005544db  mov dword ptr [ebp - 0xdc], 1 
005544e5  mov eax, dword ptr [ebp - 0xdc] 
005544eb  mov dword ptr [edx + 8], eax 
005544ee  mov eax, dword ptr [ebp - 0xd4] 
005544f4  mov dword ptr [edx + 0xc], ebx 
005544f7  sub esp, 0x10 
005544fa  mov edx, esp 
005544fc  mov dword ptr [edx], eax 
005544fe  mov eax, dword ptr [ebp - 0xd0] 
00554504  mov dword ptr [edx + 4], eax 
00554507  mov eax, dword ptr [ebp - 0xcc] 
0055450d  mov dword ptr [edx + 8], eax 
00554510  mov eax, dword ptr [ebp - 0xc8] 
00554516  push 0x43b38000 
0055451b  push esi 
0055451c  mov dword ptr [edx + 0xc], eax 
0055451f  call dword ptr [ecx + 0x2e0] 
00554525  test eax, eax 
00554527  jge 0x55453b 
00554529  push 0x2e0 
0055452e  push 0x40c300 
00554533  push esi 
00554534  push eax 
00554535  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055453b  fld dword ptr [ebp - 0xf8] 
00554541  call edi 
00554543  mov edi, dword ptr [0x5ea4e8] 
00554549  mov dword ptr [ebp - 0x20], eax 
0055454c  jmp 0x554554 
0055454e  mov ebx, dword ptr [ebp - 0xd8] 
00554554  mov cx, word ptr [ebp - 0x20] 
00554558  mov word ptr [ebp - 0xec], cx 
0055455f  mov cx, word ptr [ebp - 0x1c] 
00554563  mov dx, word ptr [ebp - 0x38] 
00554567  mov word ptr [ebp - 0xcc], cx 
0055456e  sub esp, 0x10 
00554571  mov ecx, esp 
00554573  mov eax, 2 
00554578  mov dword ptr [ecx], eax 
0055457a  mov dword ptr [ebp - 0xd4], eax 
00554580  mov eax, dword ptr [ebp - 0xf0] 
00554586  mov dword ptr [ecx + 4], eax 
00554589  mov eax, dword ptr [ebp - 0xec] 
0055458f  mov dword ptr [ecx + 8], eax 
00554592  mov eax, dword ptr [ebp - 0xe8] 
00554598  mov dword ptr [ecx + 0xc], eax 
0055459b  sub esp, 0x10 
0055459e  mov ecx, esp 
005545a0  mov eax, 2 
005545a5  mov dword ptr [ecx], eax 
005545a7  mov eax, dword ptr [ebp - 0xe0] 
005545ad  mov dword ptr [ecx + 4], eax 
005545b0  mov word ptr [ebp - 0xdc], dx 
005545b7  mov eax, dword ptr [ebp - 0xdc] 
005545bd  mov dword ptr [ecx + 8], eax 
005545c0  mov eax, dword ptr [ebp - 0xd4] 
005545c6  mov dword ptr [ecx + 0xc], ebx 
005545c9  sub esp, 0x10 
005545cc  mov edx, dword ptr [esi] 
005545ce  mov ecx, esp 
005545d0  mov dword ptr [ecx], eax 
005545d2  mov eax, dword ptr [ebp - 0xd0] 
005545d8  mov dword ptr [ecx + 4], eax 
005545db  mov eax, dword ptr [ebp - 0xcc] 
005545e1  mov dword ptr [ecx + 8], eax 
005545e4  mov eax, dword ptr [ebp - 0xc8] 
005545ea  mov dword ptr [ecx + 0xc], eax 
005545ed  movsx ecx, word ptr [ebp - 0x24] 
005545f1  mov dword ptr [ebp - 0x158], ecx 
005545f7  fild dword ptr [ebp - 0x158] 
005545fd  fstp dword ptr [ebp - 0x15c] 
00554603  mov eax, dword ptr [ebp - 0x15c] 
00554609  push eax 
0055460a  push esi 
0055460b  call dword ptr [edx + 0x2a4] 
00554611  test eax, eax 
00554613  jge 0x554627 
00554615  push 0x2a4 
0055461a  push 0x40c300 
0055461f  push esi 
00554620  push eax 
00554621  call dword ptr [0x5ea324] __vbaHresultCheckObj
00554627  push 0x40c8f8 
0055462c  push esi 
0055462d  call dword ptr [0x5ea4ec] __vbaCastObj
00554633  push eax 
00554634  lea ecx, [ebp - 0x60] 
00554637  push ecx 
00554638  call dword ptr [0x5ea358] __vbaObjSet
0055463e  lea edx, [ebp - 0x60] 
00554641  push edx 
00554642  lea eax, [ebp - 0x84] 
00554648  push eax 
00554649  call 0x5acab0 
0055464e  lea ecx, [ebp - 0x60] 
00554651  call dword ptr [0x5ea514] __vbaFreeObj
00554657  lea ecx, [ebp - 0x84] 
0055465d  call dword ptr [0x5ea2d8] __vbaFreeVar
00554663  xor ebx, ebx 
00554665  mov eax, 6 
0055466a  cmp bx, ax 
0055466d  mov eax, dword ptr [0x5e136c] 
00554672  jg 0x5548a1 
00554678  test eax, eax 
0055467a  jne 0x55468c 
0055467c  push 0x5e136c 
00554681  push 0x40c8e8 
00554686  call dword ptr [0x5ea460] __vbaNew2
0055468c  mov ecx, dword ptr [0x5e136c] 
00554692  xor edx, edx 
00554694  mov dx, word ptr [0x5e0088] 
0055469b  push 0x40c90c 
005546a0  mov dword ptr [ebp - 0xfc], ecx 
005546a6  push edx 
005546a7  call dword ptr [0x5ea2b8] __vbaStrI2
005546ad  mov edx, eax 
005546af  lea ecx, [ebp - 0x50] 
005546b2  call edi 
005546b4  push eax 
005546b5  call dword ptr [0x5ea318] __vbaStrCat
005546bb  mov edx, eax 
005546bd  lea ecx, [ebp - 0x54] 
005546c0  call edi 
005546c2  push eax 
005546c3  push 0x40c924 
005546c8  call dword ptr [0x5ea318] __vbaStrCat
005546ce  mov edx, eax 
005546d0  lea ecx, [ebp - 0x58] 
005546d3  call edi 
005546d5  push eax 
005546d6  push ebx 
005546d7  call dword ptr [0x5ea2b8] __vbaStrI2
005546dd  mov edx, eax 
005546df  lea ecx, [ebp - 0x5c] 
005546e2  call edi 
005546e4  push eax 
005546e5  call dword ptr [0x5ea318] __vbaStrCat
005546eb  lea ecx, [ebp - 0x60] 
005546ee  mov dword ptr [ebp - 0x7c], eax 
005546f1  mov eax, dword ptr [ebp - 0xfc] 
005546f7  push ecx 
005546f8  lea edx, [ebp - 0x34] 
005546fb  mov dword ptr [ebp - 0x84], 8 
00554705  mov edi, dword ptr [eax] 
00554707  push edx 
00554708  call dword ptr [0x5ea450] __vbaI2Var
0055470e  mov ecx, dword ptr [ebp - 0x84] 
00554714  mov edx, dword ptr [ebp - 0x80] 
00554717  mov dword ptr [ebp - 0x160], edi 
0055471d  mov edi, dword ptr [ebp - 0xfc] 
00554723  push eax 
00554724  sub esp, 0x10 
00554727  mov eax, esp 
00554729  mov dword ptr [eax], ecx 
0055472b  mov ecx, dword ptr [ebp - 0x7c] 
0055472e  mov dword ptr [eax + 4], edx 
00554731  mov edx, dword ptr [ebp - 0x78] 
00554734  mov dword ptr [eax + 8], ecx 
00554737  mov dword ptr [eax + 0xc], edx 
0055473a  mov eax, dword ptr [ebp - 0x160] 
00554740  push edi 
00554741  call dword ptr [eax + 0x34] 
00554744  test eax, eax 
00554746  jge 0x554757 
00554748  push 0x34 
0055474a  push 0x40c8d8 
0055474f  push edi 
00554750  push eax 
00554751  call dword ptr [0x5ea324] __vbaHresultCheckObj
00554757  mov ecx, dword ptr [esi] 
00554759  push 0x40c928 
0055475e  push 0 
00554760  push 4 
00554762  push esi 
00554763  call dword ptr [ecx + 0x308] 
00554769  mov edi, dword ptr [0x5ea358] 
0055476f  push eax 
00554770  lea edx, [ebp - 0x64] 
00554773  push edx 
00554774  call edi 
00554776  push eax 
00554777  lea eax, [ebp - 0x94] 
0055477d  push eax 
0055477e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00554784  add esp, 0x10 
00554787  push eax 
00554788  call dword ptr [0x5ea3d4] __vbaCastObjVar
0055478e  push eax 
0055478f  lea ecx, [ebp - 0x68] 
00554792  push ecx 
00554793  call edi 
00554795  mov dx, bx 
00554798  add dx, 1 
0055479c  jo 0x554e61 
005547a2  mov word ptr [ebp - 0x9c], dx 
005547a9  lea ecx, [ebp - 0x6c] 
005547ac  push ecx 
005547ad  lea edx, [ebp - 0xc4] 
005547b3  push edx 
005547b4  mov edi, eax 
005547b6  mov eax, dword ptr [ebp - 0x60] 
005547b9  lea ecx, [ebp - 0xb4] 
005547bf  push ecx 
005547c0  lea edx, [ebp - 0xa4] 
005547c6  push edx 
005547c7  mov dword ptr [ebp - 0x60], 0 
005547ce  mov dword ptr [ebp - 0xbc], eax 
005547d4  mov dword ptr [ebp - 0xc4], 9 
005547de  mov dword ptr [ebp - 0xac], 0x80020004 
005547e8  mov dword ptr [ebp - 0xb4], 0xa 
005547f2  mov dword ptr [ebp - 0xa4], 2 
005547fc  mov eax, dword ptr [edi] 
005547fe  push edi 
005547ff  call dword ptr [eax + 0x2c] 
00554802  test eax, eax 
00554804  jge 0x554815 
00554806  push 0x2c 
00554808  push 0x40c928 
0055480d  push edi 
0055480e  push eax 
0055480f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00554815  mov eax, dword ptr [ebp - 0x6c] 
00554818  push eax 
00554819  lea eax, [ebp - 0x4c] 
0055481c  push eax 
0055481d  mov dword ptr [ebp - 0x6c], 0 
00554824  call dword ptr [0x5ea478] __vbaVarSetObj
0055482a  lea ecx, [ebp - 0x5c] 
0055482d  push ecx 
0055482e  lea edx, [ebp - 0x58] 
00554831  push edx 
00554832  lea eax, [ebp - 0x54] 
00554835  push eax 
00554836  lea ecx, [ebp - 0x50] 
00554839  push ecx 
0055483a  push 4 
0055483c  call dword ptr [0x5ea484] __vbaFreeStrList
00554842  add esp, 0x14 
00554845  lea edx, [ebp - 0x68] 
00554848  push edx 
00554849  lea eax, [ebp - 0x64] 
0055484c  push eax 
0055484d  push 2 
0055484f  call dword ptr [0x5ea300] __vbaFreeObjList
00554855  add esp, 0xc 
00554858  lea ecx, [ebp - 0xc4] 
0055485e  push ecx 
0055485f  lea edx, [ebp - 0xb4] 
00554865  push edx 
00554866  lea eax, [ebp - 0xa4] 
0055486c  push eax 
0055486d  lea ecx, [ebp - 0x94] 
00554873  push ecx 
00554874  lea edx, [ebp - 0x84] 
0055487a  push edx 
0055487b  push 5 
0055487d  call dword ptr [0x5ea2f0] __vbaFreeVarList
00554883  mov edi, dword ptr [0x5ea4e8] 
00554889  mov eax, 1 
0055488e  add esp, 0x18 
00554891  add ax, bx 
00554894  jo 0x554e61 
0055489a  mov ebx, eax 
0055489c  jmp 0x554665 
005548a1  test eax, eax 
005548a3  jne 0x5548b5 
005548a5  push 0x5e136c 
005548aa  push 0x40c8e8 
005548af  call dword ptr [0x5ea460] __vbaNew2
005548b5  mov ebx, dword ptr [0x5e136c] 
005548bb  xor eax, eax 
005548bd  mov ax, word ptr [0x5e0088] 
005548c3  push 0x40c93c 
005548c8  mov dword ptr [ebp - 0xfc], ebx 
005548ce  push eax 
005548cf  call dword ptr [0x5ea2b8] __vbaStrI2
005548d5  mov edx, eax 
005548d7  lea ecx, [ebp - 0x50] 
005548da  call edi 
005548dc  push eax 
005548dd  call dword ptr [0x5ea318] __vbaStrCat
005548e3  mov edx, eax 
005548e5  lea ecx, [ebp - 0x54] 
005548e8  call edi 
005548ea  push eax 
005548eb  push 0x40c94c 
005548f0  call dword ptr [0x5ea318] __vbaStrCat
005548f6  lea ecx, [ebp - 0x60] 
005548f9  push ecx 
005548fa  lea edx, [ebp - 0x34] 
005548fd  mov dword ptr [ebp - 0x7c], eax 
00554900  mov dword ptr [ebp - 0x84], 8 
0055490a  mov ebx, dword ptr [ebx] 
0055490c  push edx 
0055490d  call dword ptr [0x5ea450] __vbaI2Var
00554913  mov ecx, dword ptr [ebp - 0x84] 
00554919  mov edx, dword ptr [ebp - 0x80] 
0055491c  mov dword ptr [ebp - 0x164], ebx 
00554922  mov ebx, dword ptr [ebp - 0xfc] 
00554928  push eax 
00554929  sub esp, 0x10 
0055492c  mov eax, esp 
0055492e  mov dword ptr [eax], ecx 
00554930  mov ecx, dword ptr [ebp - 0x7c] 
00554933  mov dword ptr [eax + 4], edx 
00554936  mov edx, dword ptr [ebp - 0x78] 
00554939  mov dword ptr [eax + 8], ecx 
0055493c  mov dword ptr [eax + 0xc], edx 
0055493f  mov eax, dword ptr [ebp - 0x164] 
00554945  push ebx 
00554946  call dword ptr [eax + 0x34] 
00554949  test eax, eax 
0055494b  jge 0x55495c 
0055494d  push 0x34 
0055494f  push 0x40c8d8 
00554954  push ebx 
00554955  push eax 
00554956  call dword ptr [0x5ea324] __vbaHresultCheckObj
0055495c  mov ecx, dword ptr [esi] 
0055495e  push 0x40c928 
00554963  push 0 
00554965  push 4 
00554967  push esi 
00554968  call dword ptr [ecx + 0x308] 
0055496e  mov ebx, dword ptr [0x5ea358] 
00554974  push eax 
00554975  lea edx, [ebp - 0x64] 
00554978  push edx 
00554979  call ebx 
0055497b  push eax 
0055497c  lea eax, [ebp - 0x94] 
00554982  push eax 
00554983  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00554989  add esp, 0x10 
0055498c  push eax 
0055498d  call dword ptr [0x5ea3d4] __vbaCastObjVar
00554993  push eax 
00554994  lea ecx, [ebp - 0x68] 
00554997  push ecx 
00554998  call ebx 
0055499a  mov ecx, dword ptr [ebp - 0x60] 
0055499d  mov dword ptr [ebp - 0xbc], ecx 
005549a3  lea ecx, [ebp - 0x6c] 
005549a6  push ecx 
005549a7  lea ecx, [ebp - 0xc4] 
005549ad  push ecx 
005549ae  lea ecx, [ebp - 0xb4] 
005549b4  push ecx 
005549b5  lea ecx, [ebp - 0xa4] 
005549bb  push ecx 
005549bc  mov dword ptr [ebp - 0x60], 0 
005549c3  mov dword ptr [ebp - 0xc4], 9 
005549cd  mov dword ptr [ebp - 0xac], 0x80020004 
005549d7  mov dword ptr [ebp - 0xb4], 0xa 
005549e1  mov dword ptr [ebp - 0x9c], 8 
005549eb  mov dword ptr [ebp - 0xa4], 2 
005549f5  mov edx, dword ptr [eax] 
005549f7  push eax 
005549f8  mov dword ptr [ebp - 0x104], eax 
005549fe  call dword ptr [edx + 0x2c] 
00554a01  test eax, eax 
00554a03  jge 0x554a1a 
00554a05  mov edx, dword ptr [ebp - 0x104] 
00554a0b  push 0x2c 
00554a0d  push 0x40c928 
00554a12  push edx 
00554a13  push eax 
00554a14  call dword ptr [0x5ea324] __vbaHresultCheckObj
00554a1a  mov eax, dword ptr [ebp - 0x6c] 
00554a1d  push eax 
00554a1e  lea eax, [ebp - 0x4c] 
00554a21  push eax 
00554a22  mov dword ptr [ebp - 0x6c], 0 
00554a29  call dword ptr [0x5ea478] __vbaVarSetObj
00554a2f  lea ecx, [ebp - 0x54] 
00554a32  push ecx 
00554a33  lea edx, [ebp - 0x50] 
00554a36  push edx 
00554a37  push 2 
00554a39  call dword ptr [0x5ea484] __vbaFreeStrList
00554a3f  add esp, 0xc 
00554a42  lea eax, [ebp - 0x68] 
00554a45  push eax 
00554a46  lea ecx, [ebp - 0x64] 
00554a49  push ecx 
00554a4a  push 2 
00554a4c  call dword ptr [0x5ea300] __vbaFreeObjList
00554a52  add esp, 0xc 
00554a55  lea edx, [ebp - 0xc4] 
00554a5b  push edx 
00554a5c  lea eax, [ebp - 0xb4] 
00554a62  push eax 
00554a63  lea ecx, [ebp - 0xa4] 
00554a69  push ecx 
00554a6a  lea edx, [ebp - 0x94] 
00554a70  push edx 
00554a71  lea eax, [ebp - 0x84] 
00554a77  push eax 
00554a78  push 5 
00554a7a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00554a80  mov eax, dword ptr [0x5e136c] 
00554a85  add esp, 0x18 
00554a88  test eax, eax 
00554a8a  jne 0x554a9c 
00554a8c  push 0x5e136c 
00554a91  push 0x40c8e8 
00554a96  call dword ptr [0x5ea460] __vbaNew2
00554a9c  mov ecx, dword ptr [0x5e136c] 
00554aa2  xor edx, edx 
00554aa4  mov dx, word ptr [0x5e0088] 
00554aab  push 0x40c93c 
00554ab0  mov dword ptr [ebp - 0xfc], ecx 
00554ab6  push edx 
00554ab7  call dword ptr [0x5ea2b8] __vbaStrI2
00554abd  mov edx, eax 
00554abf  lea ecx, [ebp - 0x50] 
00554ac2  call edi 
00554ac4  push eax 
00554ac5  call dword ptr [0x5ea318] __vbaStrCat
00554acb  mov edx, eax 
00554acd  lea ecx, [ebp - 0x54] 
00554ad0  call edi 
00554ad2  push eax 
00554ad3  push 0x40c960 
00554ad8  call dword ptr [0x5ea318] __vbaStrCat
00554ade  lea ecx, [ebp - 0x60] 
00554ae1  mov dword ptr [ebp - 0x7c], eax 
00554ae4  mov eax, dword ptr [ebp - 0xfc] 
00554aea  push ecx 
00554aeb  lea edx, [ebp - 0x34] 
00554aee  mov dword ptr [ebp - 0x84], 8 
00554af8  mov edi, dword ptr [eax] 
00554afa  push edx 
00554afb  call dword ptr [0x5ea450] __vbaI2Var
00554b01  mov ecx, dword ptr [ebp - 0x84] 
00554b07  mov edx, dword ptr [ebp - 0x80] 
00554b0a  mov dword ptr [ebp - 0x168], edi 
00554b10  mov edi, dword ptr [ebp - 0xfc] 
00554b16  push eax 
00554b17  sub esp, 0x10 
00554b1a  mov eax, esp 
00554b1c  mov dword ptr [eax], ecx 
00554b1e  mov ecx, dword ptr [ebp - 0x7c] 
00554b21  mov dword ptr [eax + 4], edx 
00554b24  mov edx, dword ptr [ebp - 0x78] 
00554b27  mov dword ptr [eax + 8], ecx 
00554b2a  mov dword ptr [eax + 0xc], edx 
00554b2d  mov eax, dword ptr [ebp - 0x168] 
00554b33  push edi 
00554b34  call dword ptr [eax + 0x34] 
00554b37  test eax, eax 
00554b39  jge 0x554b4a 
00554b3b  push 0x34 
00554b3d  push 0x40c8d8 
00554b42  push edi 
00554b43  push eax 
00554b44  call dword ptr [0x5ea324] __vbaHresultCheckObj
00554b4a  mov ecx, dword ptr [esi] 
00554b4c  push 0x40c928 
00554b51  push 0 
00554b53  push 4 
00554b55  push esi 
00554b56  call dword ptr [ecx + 0x308] 
00554b5c  push eax 
00554b5d  lea edx, [ebp - 0x64] 
00554b60  push edx 
00554b61  call ebx 
00554b63  push eax 
00554b64  lea eax, [ebp - 0x94] 
00554b6a  push eax 
00554b6b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00554b71  add esp, 0x10 
00554b74  push eax 
00554b75  call dword ptr [0x5ea3d4] __vbaCastObjVar
00554b7b  push eax 
00554b7c  lea ecx, [ebp - 0x68] 
00554b7f  push ecx 
00554b80  call ebx 
00554b82  mov edi, eax 
00554b84  mov eax, dword ptr [ebp - 0x60] 
00554b87  mov dword ptr [ebp - 0xbc], eax 
00554b8d  mov eax, 9 
00554b92  mov dword ptr [ebp - 0xc4], eax 
00554b98  mov dword ptr [ebp - 0x9c], eax 
00554b9e  lea eax, [ebp - 0x6c] 
00554ba1  push eax 
00554ba2  lea ecx, [ebp - 0xc4] 
00554ba8  push ecx 
00554ba9  lea eax, [ebp - 0xb4] 
00554baf  push eax 
00554bb0  lea ecx, [ebp - 0xa4] 
00554bb6  push ecx 
00554bb7  mov dword ptr [ebp - 0x60], 0 
00554bbe  mov dword ptr [ebp - 0xac], 0x80020004 
00554bc8  mov dword ptr [ebp - 0xb4], 0xa 
00554bd2  mov dword ptr [ebp - 0xa4], 2 
00554bdc  mov edx, dword ptr [edi] 
00554bde  push edi 
00554bdf  call dword ptr [edx + 0x2c] 
00554be2  test eax, eax 
00554be4  jge 0x554bf5 
00554be6  push 0x2c 
00554be8  push 0x40c928 
00554bed  push edi 
00554bee  push eax 
00554bef  call dword ptr [0x5ea324] __vbaHresultCheckObj
00554bf5  mov eax, dword ptr [ebp - 0x6c] 
00554bf8  push eax 
00554bf9  lea edx, [ebp - 0x4c] 
00554bfc  push edx 
00554bfd  mov dword ptr [ebp - 0x6c], 0 
00554c04  call dword ptr [0x5ea478] __vbaVarSetObj
00554c0a  lea eax, [ebp - 0x54] 
00554c0d  push eax 
00554c0e  lea ecx, [ebp - 0x50] 
00554c11  push ecx 
00554c12  push 2 
00554c14  call dword ptr [0x5ea484] __vbaFreeStrList
00554c1a  add esp, 0xc 
00554c1d  lea edx, [ebp - 0x68] 
00554c20  push edx 
00554c21  lea eax, [ebp - 0x64] 
00554c24  push eax 
00554c25  push 2 
00554c27  call dword ptr [0x5ea300] __vbaFreeObjList
00554c2d  add esp, 0xc 
00554c30  lea ecx, [ebp - 0xc4] 
00554c36  push ecx 
00554c37  lea edx, [ebp - 0xb4] 
00554c3d  push edx 
00554c3e  lea eax, [ebp - 0xa4] 
00554c44  push eax 
00554c45  lea ecx, [ebp - 0x94] 
00554c4b  push ecx 
00554c4c  lea edx, [ebp - 0x84] 
00554c52  push edx 
00554c53  push 5 
00554c55  call dword ptr [0x5ea2f0] __vbaFreeVarList
00554c5b  mov eax, dword ptr [esi] 
00554c5d  add esp, 0x18 
00554c60  push esi 
00554c61  call dword ptr [eax + 0x2fc] 
00554c67  push eax 
00554c68  lea ecx, [ebp - 0x74] 
00554c6b  push ecx 
00554c6c  call ebx 
00554c6e  mov edx, dword ptr [esi] 
00554c70  push 0x40c928 
00554c75  push 0 
00554c77  push 4 
00554c79  push esi 
00554c7a  mov edi, eax 
00554c7c  call dword ptr [edx + 0x308] 
00554c82  push eax 
00554c83  lea eax, [ebp - 0x60] 
00554c86  push eax 
00554c87  call ebx 
00554c89  push eax 
00554c8a  lea ecx, [ebp - 0x84] 
00554c90  push ecx 
00554c91  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00554c97  add esp, 0x10 
00554c9a  push eax 
00554c9b  call dword ptr [0x5ea3d4] __vbaCastObjVar
00554ca1  push eax 
00554ca2  lea edx, [ebp - 0x64] 
00554ca5  push edx 
00554ca6  call ebx 
00554ca8  lea ecx, [ebp - 0x68] 
00554cab  push ecx 
00554cac  lea edx, [ebp - 0x94] 
00554cb2  mov esi, eax 
00554cb4  push edx 
00554cb5  mov dword ptr [ebp - 0x8c], 8 
00554cbf  mov dword ptr [ebp - 0x94], 2 
00554cc9  mov eax, dword ptr [esi] 
00554ccb  push esi 
00554ccc  call dword ptr [eax + 0x24] 
00554ccf  test eax, eax 
00554cd1  jge 0x554ce2 
00554cd3  push 0x24 
00554cd5  push 0x40c928 
00554cda  push esi 
00554cdb  push eax 
00554cdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00554ce2  mov eax, dword ptr [ebp - 0x68] 
00554ce5  mov ecx, dword ptr [eax] 
00554ce7  lea edx, [ebp - 0x6c] 
00554cea  push edx 
00554ceb  push eax 
00554cec  mov esi, eax 
00554cee  call dword ptr [ecx + 0x34] 
00554cf1  test eax, eax 
00554cf3  jge 0x554d08 
00554cf5  push 0x34 
00554cf7  push 0x40c970 
00554cfc  push esi 
00554cfd  mov esi, dword ptr [0x5ea324] 
00554d03  push eax 
00554d04  call esi 
00554d06  jmp 0x554d0e 
00554d08  mov esi, dword ptr [0x5ea324] 
00554d0e  mov eax, dword ptr [ebp - 0x6c] 
00554d11  push eax 
00554d12  mov dword ptr [ebp - 0x6c], 0 
00554d19  mov edx, dword ptr [edi] 
00554d1b  lea eax, [ebp - 0x70] 
00554d1e  push eax 
00554d1f  mov dword ptr [ebp - 0x16c], edx 
00554d25  call ebx 
00554d27  mov ecx, dword ptr [ebp - 0x16c] 
00554d2d  push eax 
00554d2e  push edi 
00554d2f  call dword ptr [ecx + 0x5c] 
00554d32  test eax, eax 
00554d34  jge 0x554d41 
00554d36  push 0x5c 
00554d38  push 0x40c980 
00554d3d  push edi 
00554d3e  push eax 
00554d3f  call esi 
00554d41  lea edx, [ebp - 0x74] 
00554d44  push edx 
00554d45  lea eax, [ebp - 0x70] 
00554d48  push eax 
00554d49  lea ecx, [ebp - 0x68] 
00554d4c  push ecx 
00554d4d  lea edx, [ebp - 0x64] 
00554d50  push edx 
00554d51  lea eax, [ebp - 0x60] 
00554d54  push eax 
00554d55  push 5 
00554d57  call dword ptr [0x5ea300] __vbaFreeObjList
00554d5d  add esp, 0x18 
00554d60  lea ecx, [ebp - 0x94] 
00554d66  push ecx 
00554d67  lea edx, [ebp - 0x84] 
00554d6d  push edx 
00554d6e  push 2 
00554d70  call dword ptr [0x5ea2f0] __vbaFreeVarList
00554d76  mov eax, dword ptr [0x5e0010] 
00554d7b  add esp, 0xc 
00554d7e  test eax, eax 
00554d80  jne 0x554d92 
00554d82  push 0x5e0010 
00554d87  push 0x403c38 
00554d8c  call dword ptr [0x5ea460] __vbaNew2
00554d92  mov edi, dword ptr [0x5e0010] 
00554d98  mov eax, dword ptr [edi] 
00554d9a  push -1 
00554d9c  push edi 
00554d9d  call dword ptr [eax + 0x94] 
00554da3  test eax, eax 
00554da5  jge 0x554db5 
00554da7  push 0x94 
00554dac  push 0x40c300 
00554db1  push edi 
00554db2  push eax 
00554db3  call esi 
00554db5  mov dword ptr [ebp - 4], 0 
00554dbc  wait  
00554dbd  push 0x554e42 
00554dc2  jmp 0x554e31 
00554dc4  lea ecx, [ebp - 0x5c] 
00554dc7  push ecx 
00554dc8  lea edx, [ebp - 0x58] 
00554dcb  push edx 
00554dcc  lea eax, [ebp - 0x54] 
00554dcf  push eax 
00554dd0  lea ecx, [ebp - 0x50] 
00554dd3  push ecx 
00554dd4  push 4 
00554dd6  call dword ptr [0x5ea484] __vbaFreeStrList
00554ddc  add esp, 0x14 
00554ddf  lea edx, [ebp - 0x74] 
00554de2  push edx 
00554de3  lea eax, [ebp - 0x70] 
00554de6  push eax 
00554de7  lea ecx, [ebp - 0x6c] 
00554dea  push ecx 
00554deb  lea edx, [ebp - 0x68] 
00554dee  push edx 
00554def  lea eax, [ebp - 0x64] 
00554df2  push eax 
00554df3  lea ecx, [ebp - 0x60] 
00554df6  push ecx 
00554df7  push 6 
00554df9  call dword ptr [0x5ea300] __vbaFreeObjList
00554dff  add esp, 0x1c 
00554e02  lea edx, [ebp - 0xc4] 
00554e08  push edx 
00554e09  lea eax, [ebp - 0xb4] 
00554e0f  push eax 
00554e10  lea ecx, [ebp - 0xa4] 
00554e16  push ecx 
00554e17  lea edx, [ebp - 0x94] 
00554e1d  push edx 
00554e1e  lea eax, [ebp - 0x84] 
00554e24  push eax 
00554e25  push 5 
00554e27  call dword ptr [0x5ea2f0] __vbaFreeVarList
00554e2d  add esp, 0x18 
00554e30  ret  
00554e31  mov esi, dword ptr [0x5ea2d8] 
00554e37  lea ecx, [ebp - 0x34] 
00554e3a  call esi 
00554e3c  lea ecx, [ebp - 0x4c] 
00554e3f  jmp esi 
00554e41  ret  
00554e42  mov eax, dword ptr [ebp + 8] 
00554e45  mov ecx, dword ptr [eax] 
00554e47  push eax 
00554e48  call dword ptr [ecx + 8] 
00554e4b  mov ecx, dword ptr [ebp - 0x14] 
00554e4e  mov eax, dword ptr [ebp - 4] 
00554e51  pop edi 
00554e52  pop esi 
00554e53  mov dword ptr fs:[0], ecx 
00554e5a  pop ebx 
00554e5b  mov esp, ebp 
00554e5d  pop ebp 
00554e5e  ret 4 
00554e61  call dword ptr [0x5ea458] __vbaErrorOverflow
00554e67  nop  
00554e68  nop  
00554e69  nop  
00554e6a  nop  
00554e6b  nop  
00554e6c  nop  
00554e6d  nop  
00554e6e  nop  
00554e6f  nop  
