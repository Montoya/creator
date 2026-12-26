10001830  mov eax, dword ptr [0x1001bbe8]
10001835  push esi
10001836  test eax, eax
10001838  jne 0x100018c7
1000183e  mov eax, dword ptr [0x1001b0ac]
10001843  or esi, 0xffffffff
10001846  test eax, eax
10001848  jl 0x1000186b
1000184a  push 0
1000184c  push eax
1000184d  call 0x100017a0
10001852  mov eax, dword ptr [0x1001b0ac]
10001857  add esp, 8
1000185a  push 0
1000185c  push eax
1000185d  call 0x100017d0
10001862  add esp, 8
10001865  mov dword ptr [0x1001b0ac], esi
1000186b  mov eax, dword ptr [0x1001b0b0]
10001870  test eax, eax
10001872  jl 0x10001896
10001874  push 0
10001876  push eax
10001877  call 0x100017a0
1000187c  mov ecx, dword ptr [0x1001b0b0]
10001882  add esp, 8
10001885  push 0
10001887  push ecx
10001888  call 0x100017d0
1000188d  add esp, 8
10001890  mov dword ptr [0x1001b0b0], esi
10001896  mov eax, dword ptr [0x1001b0b4]
1000189b  test eax, eax
1000189d  jl 0x100019d0
100018a3  push 0
100018a5  push eax
100018a6  call 0x100017a0
100018ab  mov edx, dword ptr [0x1001b0b4]
100018b1  add esp, 8
100018b4  push 0
100018b6  push edx
100018b7  call 0x100017d0
100018bc  add esp, 8
100018bf  mov dword ptr [0x1001b0b4], esi
100018c5  pop esi
100018c6  ret 
100018c7  mov eax, dword ptr [0x1001b0ac]
100018cc  test eax, eax
100018ce  jge 0x100018f0
100018d0  push 8
100018d2  push 0x7f
100018d4  push 0x34
100018d6  push 0x24
100018d8  call 0x10001740
100018dd  add esp, 0x10
100018e0  mov dword ptr [0x1001b0ac], eax
100018e5  push 1
100018e7  push eax
100018e8  call 0x100017a0
100018ed  add esp, 8
100018f0  mov eax, dword ptr [0x1001b0b0]
100018f5  test eax, eax
100018f7  jge 0x10001919
100018f9  push 9
100018fb  push 0x7f
100018fd  push 0x34
100018ff  push 0x24
10001901  call 0x10001740
10001906  add esp, 0x10
10001909  mov dword ptr [0x1001b0b0], eax
1000190e  push 1
10001910  push eax
10001911  call 0x100017a0
10001916  add esp, 8
10001919  mov eax, dword ptr [0x1001b0b4]
1000191e  test eax, eax
10001920  jge 0x10001942
10001922  push 0
10001924  push 0x7f
10001926  push 0x34
10001928  push 0x24
1000192a  call 0x10001740
1000192f  add esp, 0x10
10001932  mov dword ptr [0x1001b0b4], eax
10001937  push 1
10001939  push eax
1000193a  call 0x100017a0
1000193f  add esp, 8
10001942  mov eax, dword ptr [0x1001bbe8]
10001947  lea esi, [eax + eax]
1000194a  cmp esi, 0x7f
1000194d  jle 0x10001954
1000194f  mov esi, 0x7f
10001954  mov ecx, dword ptr [0x1001b0ac]
1000195a  push esi
1000195b  push ecx
1000195c  call 0x100017d0
10001961  mov edx, dword ptr [0x1001b0b0]
10001967  add esp, 8
1000196a  push esi
1000196b  push edx
1000196c  call 0x100017d0
10001971  mov eax, dword ptr [0x1001b0b4]
10001976  add esp, 8
10001979  push esi
1000197a  push eax
1000197b  call 0x100017d0
10001980  mov esi, dword ptr [0x1001a090]
10001986  add esp, 8
10001989  call esi
1000198b  mov ecx, dword ptr [0x1001b0ac]
10001991  and eax, 0x1f
10001994  add eax, 0x30
10001997  push eax
10001998  push ecx
10001999  call 0x10001800
1000199e  add esp, 8
100019a1  call esi
100019a3  mov edx, dword ptr [0x1001b0b0]
100019a9  and eax, 0x1f
100019ac  add eax, 0x30
100019af  push eax
100019b0  push edx
100019b1  call 0x10001800
100019b6  add esp, 8
100019b9  call esi
100019bb  and eax, 0x1f
100019be  add eax, 0x30
100019c1  push eax
100019c2  mov eax, dword ptr [0x1001b0b4]
100019c7  push eax
100019c8  call 0x10001800
100019cd  add esp, 8
100019d0  pop esi
100019d1  ret 
