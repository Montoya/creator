005d92a0  push ebp 
005d92a1  mov ebp, esp 
005d92a3  sub esp, 0xc 
005d92a6  push 0x402376 
005d92ab  mov eax, dword ptr fs:[0] 
005d92b1  push eax 
005d92b2  mov dword ptr fs:[0], esp 
005d92b9  sub esp, 0x1f0 
005d92bf  push ebx 
005d92c0  push esi 
005d92c1  mov esi, dword ptr [ebp + 8] 
005d92c4  push edi 
005d92c5  mov eax, esi 
005d92c7  and esi, 0xfffffffe 
005d92ca  mov ecx, dword ptr [esi] 
005d92cc  mov dword ptr [ebp - 0xc], esp 
005d92cf  and eax, 1 
005d92d2  mov dword ptr [ebp - 8], 0x402298 
005d92d9  push esi 
005d92da  mov dword ptr [ebp - 4], eax 
005d92dd  mov dword ptr [ebp + 8], esi 
005d92e0  call dword ptr [ecx + 4] 
005d92e3  mov ecx, dword ptr [0x5e136c] 
005d92e9  xor eax, eax 
005d92eb  cmp ecx, eax 
005d92ed  mov dword ptr [ebp - 0x1c], eax 
005d92f0  mov dword ptr [ebp - 0x20], eax 
005d92f3  mov dword ptr [ebp - 0x24], eax 
005d92f6  mov dword ptr [ebp - 0x34], eax 
005d92f9  mov dword ptr [ebp - 0x44], eax 
005d92fc  mov dword ptr [ebp - 0x48], eax 
005d92ff  mov dword ptr [ebp - 0x58], eax 
005d9302  mov dword ptr [ebp - 0x5c], eax 
005d9305  mov dword ptr [ebp - 0x60], eax 
005d9308  mov dword ptr [ebp - 0x64], eax 
005d930b  mov dword ptr [ebp - 0x68], eax 
005d930e  mov dword ptr [ebp - 0x6c], eax 
005d9311  mov dword ptr [ebp - 0x70], eax 
005d9314  mov dword ptr [ebp - 0x74], eax 
005d9317  mov dword ptr [ebp - 0x78], eax 
005d931a  mov dword ptr [ebp - 0x7c], eax 
005d931d  mov dword ptr [ebp - 0x80], eax 
005d9320  mov dword ptr [ebp - 0x90], eax 
005d9326  mov dword ptr [ebp - 0xa0], eax 
005d932c  mov dword ptr [ebp - 0xb0], eax 
005d9332  mov dword ptr [ebp - 0xc0], eax 
005d9338  mov dword ptr [ebp - 0xd0], eax 
005d933e  mov dword ptr [ebp - 0xe0], eax 
005d9344  mov dword ptr [ebp - 0xf0], eax 
005d934a  mov dword ptr [ebp - 0x100], eax 
005d9350  mov dword ptr [ebp - 0x104], eax 
005d9356  mov dword ptr [ebp - 0x12c], eax 
005d935c  mov dword ptr [ebp - 0x13c], eax 
005d9362  mov dword ptr [ebp - 0x14c], eax 
005d9368  mov dword ptr [ebp - 0x15c], eax 
005d936e  jne 0x5d9380 
005d9370  push 0x5e136c 
005d9375  push 0x40c8e8 
005d937a  call dword ptr [0x5ea460] __vbaNew2
005d9380  mov ebx, dword ptr [0x5e136c] 
005d9386  xor edx, edx 
005d9388  mov dx, word ptr [0x5e0088] 
005d938f  push 0x40c8a4 
005d9394  mov dword ptr [ebp - 0x108], ebx 
005d939a  push edx 
005d939b  call dword ptr [0x5ea2b8] __vbaStrI2
005d93a1  mov edi, dword ptr [0x5ea4e8] 
005d93a7  mov edx, eax 
005d93a9  lea ecx, [ebp - 0x5c] 
005d93ac  call edi 
005d93ae  push eax 
005d93af  call dword ptr [0x5ea318] __vbaStrCat
005d93b5  mov dword ptr [ebp - 0x88], eax 
005d93bb  lea eax, [ebp - 0x6c] 
005d93be  push eax 
005d93bf  lea ecx, [ebp - 0x34] 
005d93c2  mov dword ptr [ebp - 0x90], 8 
005d93cc  mov ebx, dword ptr [ebx] 
005d93ce  push ecx 
005d93cf  call dword ptr [0x5ea450] __vbaI2Var
005d93d5  mov ecx, dword ptr [ebp - 0x8c] 
005d93db  mov dword ptr [ebp - 0x1c0], ebx 
005d93e1  mov ebx, dword ptr [ebp - 0x108] 
005d93e7  push eax 
005d93e8  mov eax, dword ptr [ebp - 0x90] 
005d93ee  sub esp, 0x10 
005d93f1  mov edx, esp 
005d93f3  mov dword ptr [edx], eax 
005d93f5  mov eax, dword ptr [ebp - 0x88] 
005d93fb  mov dword ptr [edx + 4], ecx 
005d93fe  mov ecx, dword ptr [ebp - 0x84] 
005d9404  mov dword ptr [edx + 8], eax 
005d9407  mov dword ptr [edx + 0xc], ecx 
005d940a  mov edx, dword ptr [ebp - 0x1c0] 
005d9410  push ebx 
005d9411  call dword ptr [edx + 0x34] 
005d9414  test eax, eax 
005d9416  jge 0x5d9427 
005d9418  push 0x34 
005d941a  push 0x40c8d8 
005d941f  push ebx 
005d9420  push eax 
005d9421  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9427  mov eax, dword ptr [ebp - 0x6c] 
005d942a  mov ebx, dword ptr [esi] 
005d942c  push eax 
005d942d  lea eax, [ebp - 0x70] 
005d9430  push eax 
005d9431  mov dword ptr [ebp - 0x6c], 0 
005d9438  call dword ptr [0x5ea358] __vbaObjSet
005d943e  push eax 
005d943f  push esi 
005d9440  call dword ptr [ebx + 0x154] 
005d9446  test eax, eax 
005d9448  jge 0x5d945c 
005d944a  push 0x154 
005d944f  push 0x40ecb4 
005d9454  push esi 
005d9455  push eax 
005d9456  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d945c  lea ecx, [ebp - 0x5c] 
005d945f  call dword ptr [0x5ea510] __vbaFreeStr
005d9465  lea ecx, [ebp - 0x70] 
005d9468  call dword ptr [0x5ea514] __vbaFreeObj
005d946e  lea ecx, [ebp - 0x90] 
005d9474  call dword ptr [0x5ea2d8] __vbaFreeVar
005d947a  mov ax, word ptr [0x5e0088] 
005d9480  cmp ax, 0x400 
005d9484  jl 0x5d97a1 
005d948a  lea ebx, [ebp - 0x104] 
005d9490  push ebx 
005d9491  sub esp, 0x10 
005d9494  mov ecx, 3 
005d9499  mov dword ptr [ebp - 0xd8], ecx 
005d949f  mov dword ptr [ebp - 0xe0], ecx 
005d94a5  mov dword ptr [ebp - 0xf0], ecx 
005d94ab  mov ebx, esp 
005d94ad  mov dword ptr [ebx], ecx 
005d94af  mov ecx, dword ptr [ebp - 0xec] 
005d94b5  mov dword ptr [ebx + 4], ecx 
005d94b8  mov eax, 1 
005d94bd  mov dword ptr [ebx + 8], eax 
005d94c0  mov dword ptr [ebp - 0xe8], eax 
005d94c6  mov eax, dword ptr [ebp - 0xe4] 
005d94cc  mov dword ptr [ebx + 0xc], eax 
005d94cf  mov eax, dword ptr [ebp - 0xe0] 
005d94d5  sub esp, 0x10 
005d94d8  mov edx, dword ptr [esi] 
005d94da  mov ecx, esp 
005d94dc  mov dword ptr [ecx], eax 
005d94de  mov eax, dword ptr [ebp - 0xdc] 
005d94e4  mov dword ptr [ecx + 4], eax 
005d94e7  mov eax, dword ptr [ebp - 0xd8] 
005d94ed  mov dword ptr [ecx + 8], eax 
005d94f0  mov eax, dword ptr [ebp - 0xd4] 
005d94f6  mov dword ptr [ecx + 0xc], eax 
005d94f9  mov ecx, dword ptr [0x5e01b0] 
005d94ff  add ecx, 0xb4 
005d9505  jo 0x5db1b6 
005d950b  mov dword ptr [ebp - 0x1c4], ecx 
005d9511  fild dword ptr [ebp - 0x1c4] 
005d9517  fstp dword ptr [ebp - 0x1c8] 
005d951d  mov eax, dword ptr [ebp - 0x1c8] 
005d9523  push eax 
005d9524  push esi 
005d9525  call dword ptr [edx + 0x2e0] 
005d952b  test eax, eax 
005d952d  jge 0x5d9541 
005d952f  push 0x2e0 
005d9534  push 0x40ecb4 
005d9539  push esi 
005d953a  push eax 
005d953b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9541  fld dword ptr [ebp - 0x104] 
005d9547  call dword ptr [0x5ea4c0] __vbaFpI2
005d954d  lea edx, [ebp - 0x104] 
005d9553  push edx 
005d9554  sub esp, 0x10 
005d9557  mov ebx, dword ptr [esi] 
005d9559  mov edx, esp 
005d955b  mov ecx, 3 
005d9560  mov dword ptr [edx], ecx 
005d9562  mov dword ptr [ebp - 0xe8], ecx 
005d9568  mov dword ptr [ebp - 0xf0], ecx 
005d956e  mov dword ptr [ebp - 0x100], ecx 
005d9574  mov ecx, dword ptr [ebp - 0xfc] 
005d957a  mov dword ptr [edx + 4], ecx 
005d957d  mov dword ptr [ebp - 0x1c], eax 
005d9580  mov eax, 1 
005d9585  mov dword ptr [edx + 8], eax 
005d9588  mov dword ptr [ebp - 0xf8], eax 
005d958e  mov eax, dword ptr [ebp - 0xf4] 
005d9594  mov dword ptr [edx + 0xc], eax 
005d9597  mov edx, dword ptr [ebp - 0xf0] 
005d959d  mov eax, dword ptr [ebp - 0xec] 
005d95a3  sub esp, 0x10 
005d95a6  mov ecx, esp 
005d95a8  mov dword ptr [ecx], edx 
005d95aa  mov edx, dword ptr [ebp - 0xe8] 
005d95b0  mov dword ptr [ecx + 4], eax 
005d95b3  mov eax, dword ptr [ebp - 0xe4] 
005d95b9  mov dword ptr [ecx + 8], edx 
005d95bc  mov dword ptr [ecx + 0xc], eax 
005d95bf  lea ecx, [ebp - 0xe0] 
005d95c5  push ecx 
005d95c6  push 0x5e01a0 
005d95cb  lea edx, [ebp - 0x90] 
005d95d1  push edx 
005d95d2  mov dword ptr [ebp - 0xd8], 0 
005d95dc  mov dword ptr [ebp - 0xe0], 2 
005d95e6  call dword ptr [0x5ea4b0] __vbaVarAdd
005d95ec  push eax 
005d95ed  call dword ptr [0x5ea3e0] __vbaR4Var
005d95f3  push ecx 
005d95f4  fstp dword ptr [esp] 
005d95f7  push esi 
005d95f8  call dword ptr [ebx + 0x2dc] 
005d95fe  test eax, eax 
005d9600  jge 0x5d9614 
005d9602  push 0x2dc 
005d9607  push 0x40ecb4 
005d960c  push esi 
005d960d  push eax 
005d960e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9614  fld dword ptr [ebp - 0x104] 
005d961a  mov ebx, dword ptr [0x5ea4c0] 
005d9620  call ebx 
005d9622  lea ecx, [ebp - 0x90] 
005d9628  mov dword ptr [ebp - 0x24], eax 
005d962b  call dword ptr [0x5ea2d8] __vbaFreeVar
005d9631  mov ecx, dword ptr [esi] 
005d9633  lea edx, [ebp - 0x104] 
005d9639  push edx 
005d963a  sub esp, 0x10 
005d963d  mov eax, 3 
005d9642  mov dword ptr [ebp - 0xf0], eax 
005d9648  mov dword ptr [ebp - 0xd8], eax 
005d964e  mov dword ptr [ebp - 0xe0], eax 
005d9654  mov edx, esp 
005d9656  mov dword ptr [edx], eax 
005d9658  mov eax, dword ptr [ebp - 0xec] 
005d965e  mov dword ptr [edx + 4], eax 
005d9661  mov dword ptr [ebp - 0xe8], 1 
005d966b  mov eax, dword ptr [ebp - 0xe8] 
005d9671  mov dword ptr [edx + 8], eax 
005d9674  mov eax, dword ptr [ebp - 0xe4] 
005d967a  mov dword ptr [edx + 0xc], eax 
005d967d  mov eax, dword ptr [ebp - 0xe0] 
005d9683  sub esp, 0x10 
005d9686  mov edx, esp 
005d9688  mov dword ptr [edx], eax 
005d968a  mov eax, dword ptr [ebp - 0xdc] 
005d9690  mov dword ptr [edx + 4], eax 
005d9693  mov eax, dword ptr [ebp - 0xd8] 
005d9699  mov dword ptr [edx + 8], eax 
005d969c  mov eax, dword ptr [ebp - 0xd4] 
005d96a2  push 0x43af0000 
005d96a7  push esi 
005d96a8  mov dword ptr [edx + 0xc], eax 
005d96ab  call dword ptr [ecx + 0x2dc] 
005d96b1  test eax, eax 
005d96b3  jge 0x5d96c7 
005d96b5  push 0x2dc 
005d96ba  push 0x40ecb4 
005d96bf  push esi 
005d96c0  push eax 
005d96c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d96c7  fld dword ptr [ebp - 0x104] 
005d96cd  call ebx 
005d96cf  mov ecx, dword ptr [esi] 
005d96d1  lea edx, [ebp - 0x104] 
005d96d7  push edx 
005d96d8  sub esp, 0x10 
005d96db  mov edx, esp 
005d96dd  mov dword ptr [ebp - 0x48], eax 
005d96e0  mov eax, 3 
005d96e5  mov dword ptr [edx], eax 
005d96e7  mov dword ptr [ebp - 0xf0], eax 
005d96ed  mov dword ptr [ebp - 0xd8], eax 
005d96f3  mov dword ptr [ebp - 0xe0], eax 
005d96f9  mov eax, dword ptr [ebp - 0xec] 
005d96ff  mov dword ptr [edx + 4], eax 
005d9702  mov dword ptr [ebp - 0xe8], 1 
005d970c  mov eax, dword ptr [ebp - 0xe8] 
005d9712  mov dword ptr [edx + 8], eax 
005d9715  mov eax, dword ptr [ebp - 0xe4] 
005d971b  mov dword ptr [edx + 0xc], eax 
005d971e  mov eax, dword ptr [ebp - 0xe0] 
005d9724  sub esp, 0x10 
005d9727  mov edx, esp 
005d9729  mov dword ptr [edx], eax 
005d972b  mov eax, dword ptr [ebp - 0xdc] 
005d9731  mov dword ptr [edx + 4], eax 
005d9734  mov eax, dword ptr [ebp - 0xd8] 
005d973a  mov dword ptr [edx + 8], eax 
005d973d  mov eax, dword ptr [ebp - 0xd4] 
005d9743  push 0x43e58000 
005d9748  push esi 
005d9749  mov dword ptr [edx + 0xc], eax 
005d974c  call dword ptr [ecx + 0x2e0] 
005d9752  test eax, eax 
005d9754  jge 0x5d9768 
005d9756  push 0x2e0 
005d975b  push 0x40ecb4 
005d9760  push esi 
005d9761  push eax 
005d9762  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9768  fld dword ptr [ebp - 0x104] 
005d976e  call ebx 
005d9770  mov ecx, dword ptr [esi] 
005d9772  push esi 
005d9773  mov dword ptr [ebp - 0x20], eax 
005d9776  call dword ptr [ecx + 0x318] 
005d977c  push eax 
005d977d  lea edx, [ebp - 0x6c] 
005d9780  push edx 
005d9781  call dword ptr [0x5ea358] __vbaObjSet
005d9787  mov ebx, eax 
005d9789  mov eax, dword ptr [ebx] 
005d978b  push 0x426c0000 
005d9790  push ebx 
005d9791  call dword ptr [eax + 0x64] 
005d9794  test eax, eax 
005d9796  jge 0x5d9ac8 
005d979c  jmp 0x5d9ab9 
005d97a1  cmp ax, 0x320 
005d97a5  jne 0x5d9ad1 
005d97ab  lea ebx, [ebp - 0x104] 
005d97b1  push ebx 
005d97b2  sub esp, 0x10 
005d97b5  mov ecx, 3 
005d97ba  mov dword ptr [ebp - 0xd8], ecx 
005d97c0  mov dword ptr [ebp - 0xe0], ecx 
005d97c6  mov dword ptr [ebp - 0xf0], ecx 
005d97cc  mov ebx, esp 
005d97ce  mov dword ptr [ebx], ecx 
005d97d0  mov ecx, dword ptr [ebp - 0xec] 
005d97d6  mov dword ptr [ebx + 4], ecx 
005d97d9  mov eax, 1 
005d97de  mov dword ptr [ebx + 8], eax 
005d97e1  mov dword ptr [ebp - 0xe8], eax 
005d97e7  mov eax, dword ptr [ebp - 0xe4] 
005d97ed  mov dword ptr [ebx + 0xc], eax 
005d97f0  mov eax, dword ptr [ebp - 0xe0] 
005d97f6  sub esp, 0x10 
005d97f9  mov edx, dword ptr [esi] 
005d97fb  mov ecx, esp 
005d97fd  mov dword ptr [ecx], eax 
005d97ff  mov eax, dword ptr [ebp - 0xdc] 
005d9805  mov dword ptr [ecx + 4], eax 
005d9808  mov eax, dword ptr [ebp - 0xd8] 
005d980e  mov dword ptr [ecx + 8], eax 
005d9811  mov eax, dword ptr [ebp - 0xd4] 
005d9817  mov dword ptr [ecx + 0xc], eax 
005d981a  mov ecx, dword ptr [0x5e01b0] 
005d9820  add ecx, 0x8c 
005d9826  jo 0x5db1b6 
005d982c  mov dword ptr [ebp - 0x1cc], ecx 
005d9832  fild dword ptr [ebp - 0x1cc] 
005d9838  fstp dword ptr [ebp - 0x1d0] 
005d983e  mov eax, dword ptr [ebp - 0x1d0] 
005d9844  push eax 
005d9845  push esi 
005d9846  call dword ptr [edx + 0x2e0] 
005d984c  test eax, eax 
005d984e  jge 0x5d9862 
005d9850  push 0x2e0 
005d9855  push 0x40ecb4 
005d985a  push esi 
005d985b  push eax 
005d985c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9862  fld dword ptr [ebp - 0x104] 
005d9868  call dword ptr [0x5ea4c0] __vbaFpI2
005d986e  lea edx, [ebp - 0x104] 
005d9874  push edx 
005d9875  sub esp, 0x10 
005d9878  mov ebx, dword ptr [esi] 
005d987a  mov edx, esp 
005d987c  mov ecx, 3 
005d9881  mov dword ptr [edx], ecx 
005d9883  mov dword ptr [ebp - 0xe8], ecx 
005d9889  mov dword ptr [ebp - 0xf0], ecx 
005d988f  mov dword ptr [ebp - 0x100], ecx 
005d9895  mov ecx, dword ptr [ebp - 0xfc] 
005d989b  mov dword ptr [edx + 4], ecx 
005d989e  mov dword ptr [ebp - 0x1c], eax 
005d98a1  mov eax, 1 
005d98a6  mov dword ptr [edx + 8], eax 
005d98a9  mov dword ptr [ebp - 0xf8], eax 
005d98af  mov eax, dword ptr [ebp - 0xf4] 
005d98b5  mov dword ptr [edx + 0xc], eax 
005d98b8  mov edx, dword ptr [ebp - 0xf0] 
005d98be  mov eax, dword ptr [ebp - 0xec] 
005d98c4  sub esp, 0x10 
005d98c7  mov ecx, esp 
005d98c9  mov dword ptr [ecx], edx 
005d98cb  mov edx, dword ptr [ebp - 0xe8] 
005d98d1  mov dword ptr [ecx + 4], eax 
005d98d4  mov eax, dword ptr [ebp - 0xe4] 
005d98da  mov dword ptr [ecx + 8], edx 
005d98dd  mov dword ptr [ecx + 0xc], eax 
005d98e0  lea ecx, [ebp - 0xe0] 
005d98e6  push ecx 
005d98e7  push 0x5e01a0 
005d98ec  lea edx, [ebp - 0x90] 
005d98f2  push edx 
005d98f3  mov dword ptr [ebp - 0xd8], 0 
005d98fd  mov dword ptr [ebp - 0xe0], 2 
005d9907  call dword ptr [0x5ea4b0] __vbaVarAdd
005d990d  push eax 
005d990e  call dword ptr [0x5ea3e0] __vbaR4Var
005d9914  push ecx 
005d9915  fstp dword ptr [esp] 
005d9918  push esi 
005d9919  call dword ptr [ebx + 0x2dc] 
005d991f  test eax, eax 
005d9921  jge 0x5d9935 
005d9923  push 0x2dc 
005d9928  push 0x40ecb4 
005d992d  push esi 
005d992e  push eax 
005d992f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9935  fld dword ptr [ebp - 0x104] 
005d993b  mov ebx, dword ptr [0x5ea4c0] 
005d9941  call ebx 
005d9943  lea ecx, [ebp - 0x90] 
005d9949  mov dword ptr [ebp - 0x24], eax 
005d994c  call dword ptr [0x5ea2d8] __vbaFreeVar
005d9952  mov ecx, dword ptr [esi] 
005d9954  lea edx, [ebp - 0x104] 
005d995a  push edx 
005d995b  sub esp, 0x10 
005d995e  mov eax, 3 
005d9963  mov dword ptr [ebp - 0xf0], eax 
005d9969  mov dword ptr [ebp - 0xd8], eax 
005d996f  mov dword ptr [ebp - 0xe0], eax 
005d9975  mov edx, esp 
005d9977  mov dword ptr [edx], eax 
005d9979  mov eax, dword ptr [ebp - 0xec] 
005d997f  mov dword ptr [edx + 4], eax 
005d9982  mov dword ptr [ebp - 0xe8], 1 
005d998c  mov eax, dword ptr [ebp - 0xe8] 
005d9992  mov dword ptr [edx + 8], eax 
005d9995  mov eax, dword ptr [ebp - 0xe4] 
005d999b  mov dword ptr [edx + 0xc], eax 
005d999e  mov eax, dword ptr [ebp - 0xe0] 
005d99a4  sub esp, 0x10 
005d99a7  mov edx, esp 
005d99a9  mov dword ptr [edx], eax 
005d99ab  mov eax, dword ptr [ebp - 0xdc] 
005d99b1  mov dword ptr [edx + 4], eax 
005d99b4  mov eax, dword ptr [ebp - 0xd8] 
005d99ba  mov dword ptr [edx + 8], eax 
005d99bd  mov eax, dword ptr [ebp - 0xd4] 
005d99c3  push 0x43888000 
005d99c8  push esi 
005d99c9  mov dword ptr [edx + 0xc], eax 
005d99cc  call dword ptr [ecx + 0x2dc] 
005d99d2  test eax, eax 
005d99d4  jge 0x5d99e8 
005d99d6  push 0x2dc 
005d99db  push 0x40ecb4 
005d99e0  push esi 
005d99e1  push eax 
005d99e2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d99e8  fld dword ptr [ebp - 0x104] 
005d99ee  call ebx 
005d99f0  mov ecx, dword ptr [esi] 
005d99f2  lea edx, [ebp - 0x104] 
005d99f8  push edx 
005d99f9  sub esp, 0x10 
005d99fc  mov edx, esp 
005d99fe  mov dword ptr [ebp - 0x48], eax 
005d9a01  mov eax, 3 
005d9a06  mov dword ptr [edx], eax 
005d9a08  mov dword ptr [ebp - 0xf0], eax 
005d9a0e  mov dword ptr [ebp - 0xd8], eax 
005d9a14  mov dword ptr [ebp - 0xe0], eax 
005d9a1a  mov eax, dword ptr [ebp - 0xec] 
005d9a20  mov dword ptr [edx + 4], eax 
005d9a23  mov dword ptr [ebp - 0xe8], 1 
005d9a2d  mov eax, dword ptr [ebp - 0xe8] 
005d9a33  mov dword ptr [edx + 8], eax 
005d9a36  mov eax, dword ptr [ebp - 0xe4] 
005d9a3c  mov dword ptr [edx + 0xc], eax 
005d9a3f  mov eax, dword ptr [ebp - 0xe0] 
005d9a45  sub esp, 0x10 
005d9a48  mov edx, esp 
005d9a4a  mov dword ptr [edx], eax 
005d9a4c  mov eax, dword ptr [ebp - 0xdc] 
005d9a52  mov dword ptr [edx + 4], eax 
005d9a55  mov eax, dword ptr [ebp - 0xd8] 
005d9a5b  mov dword ptr [edx + 8], eax 
005d9a5e  mov eax, dword ptr [ebp - 0xd4] 
005d9a64  push 0x43b38000 
005d9a69  push esi 
005d9a6a  mov dword ptr [edx + 0xc], eax 
005d9a6d  call dword ptr [ecx + 0x2e0] 
005d9a73  test eax, eax 
005d9a75  jge 0x5d9a89 
005d9a77  push 0x2e0 
005d9a7c  push 0x40ecb4 
005d9a81  push esi 
005d9a82  push eax 
005d9a83  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9a89  fld dword ptr [ebp - 0x104] 
005d9a8f  call ebx 
005d9a91  mov ecx, dword ptr [esi] 
005d9a93  push esi 
005d9a94  mov dword ptr [ebp - 0x20], eax 
005d9a97  call dword ptr [ecx + 0x318] 
005d9a9d  push eax 
005d9a9e  lea edx, [ebp - 0x6c] 
005d9aa1  push edx 
005d9aa2  call dword ptr [0x5ea358] __vbaObjSet
005d9aa8  mov ebx, eax 
005d9aaa  mov eax, dword ptr [ebx] 
005d9aac  push 0x426c0000 
005d9ab1  push ebx 
005d9ab2  call dword ptr [eax + 0x64] 
005d9ab5  test eax, eax 
005d9ab7  jge 0x5d9ac8 
005d9ab9  push 0x64 
005d9abb  push 0x40c980 
005d9ac0  push ebx 
005d9ac1  push eax 
005d9ac2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9ac8  lea ecx, [ebp - 0x6c] 
005d9acb  call dword ptr [0x5ea514] __vbaFreeObj
005d9ad1  mov cx, word ptr [ebp - 0x20] 
005d9ad5  mov dx, word ptr [ebp - 0x48] 
005d9ad9  mov word ptr [ebp - 0xf8], cx 
005d9ae0  sub esp, 0x10 
005d9ae3  mov ecx, 2 
005d9ae8  mov eax, ecx 
005d9aea  mov dword ptr [ebp - 0x100], eax 
005d9af0  mov ebx, esp 
005d9af2  mov dword ptr [ebx], eax 
005d9af4  mov eax, dword ptr [ebp - 0xfc] 
005d9afa  mov dword ptr [ebx + 4], eax 
005d9afd  mov eax, dword ptr [ebp - 0xf8] 
005d9b03  mov dword ptr [ebx + 8], eax 
005d9b06  mov eax, dword ptr [ebp - 0xf4] 
005d9b0c  mov dword ptr [ebx + 0xc], eax 
005d9b0f  mov dword ptr [ebp - 0xf0], ecx 
005d9b15  mov dword ptr [ebp - 0xe0], ecx 
005d9b1b  sub esp, 0x10 
005d9b1e  mov eax, esp 
005d9b20  mov dword ptr [eax], ecx 
005d9b22  mov ecx, dword ptr [ebp - 0xec] 
005d9b28  mov dword ptr [eax + 4], ecx 
005d9b2b  mov word ptr [ebp - 0xe8], dx 
005d9b32  mov ecx, dword ptr [ebp - 0xe8] 
005d9b38  mov dx, word ptr [ebp - 0x1c] 
005d9b3c  mov dword ptr [eax + 8], ecx 
005d9b3f  mov ecx, dword ptr [ebp - 0xe4] 
005d9b45  mov dword ptr [eax + 0xc], ecx 
005d9b48  mov ecx, dword ptr [ebp - 0xe0] 
005d9b4e  sub esp, 0x10 
005d9b51  mov eax, esp 
005d9b53  mov dword ptr [eax], ecx 
005d9b55  mov ecx, dword ptr [ebp - 0xdc] 
005d9b5b  mov dword ptr [eax + 4], ecx 
005d9b5e  mov word ptr [ebp - 0xd8], dx 
005d9b65  mov ecx, dword ptr [ebp - 0xd8] 
005d9b6b  mov edx, dword ptr [esi] 
005d9b6d  mov dword ptr [eax + 8], ecx 
005d9b70  mov ecx, dword ptr [ebp - 0xd4] 
005d9b76  mov dword ptr [eax + 0xc], ecx 
005d9b79  movsx eax, word ptr [ebp - 0x24] 
005d9b7d  mov dword ptr [ebp - 0x1d4], eax 
005d9b83  fild dword ptr [ebp - 0x1d4] 
005d9b89  fstp dword ptr [ebp - 0x1d8] 
005d9b8f  mov ecx, dword ptr [ebp - 0x1d8] 
005d9b95  push ecx 
005d9b96  push esi 
005d9b97  call dword ptr [edx + 0x2a4] 
005d9b9d  test eax, eax 
005d9b9f  jge 0x5d9bb3 
005d9ba1  push 0x2a4 
005d9ba6  push 0x40ecb4 
005d9bab  push esi 
005d9bac  push eax 
005d9bad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9bb3  push 0x40c8f8 
005d9bb8  push esi 
005d9bb9  call dword ptr [0x5ea4ec] __vbaCastObj
005d9bbf  mov ebx, dword ptr [0x5ea358] 
005d9bc5  push eax 
005d9bc6  lea edx, [ebp - 0x6c] 
005d9bc9  push edx 
005d9bca  call ebx 
005d9bcc  lea eax, [ebp - 0x6c] 
005d9bcf  push eax 
005d9bd0  lea ecx, [ebp - 0x90] 
005d9bd6  push ecx 
005d9bd7  call 0x5acab0 
005d9bdc  lea ecx, [ebp - 0x6c] 
005d9bdf  call dword ptr [0x5ea514] __vbaFreeObj
005d9be5  lea ecx, [ebp - 0x90] 
005d9beb  call dword ptr [0x5ea2d8] __vbaFreeVar
005d9bf1  mov edx, dword ptr [esi] 
005d9bf3  push esi 
005d9bf4  call dword ptr [edx + 0x318] 
005d9bfa  push eax 
005d9bfb  lea eax, [ebp - 0x74] 
005d9bfe  push eax 
005d9bff  call ebx 
005d9c01  mov dword ptr [ebp - 0x110], eax 
005d9c07  mov eax, dword ptr [0x5e136c] 
005d9c0c  test eax, eax 
005d9c0e  jne 0x5d9c20 
005d9c10  push 0x5e136c 
005d9c15  push 0x40c8e8 
005d9c1a  call dword ptr [0x5ea460] __vbaNew2
005d9c20  mov ebx, dword ptr [0x5e136c] 
005d9c26  xor ecx, ecx 
005d9c28  mov cx, word ptr [0x5e0088] 
005d9c2f  push 0x413304 
005d9c34  mov dword ptr [ebp - 0x108], ebx 
005d9c3a  push ecx 
005d9c3b  call dword ptr [0x5ea2b8] __vbaStrI2
005d9c41  mov edx, eax 
005d9c43  lea ecx, [ebp - 0x5c] 
005d9c46  call edi 
005d9c48  push eax 
005d9c49  call dword ptr [0x5ea318] __vbaStrCat
005d9c4f  mov edx, eax 
005d9c51  lea ecx, [ebp - 0x60] 
005d9c54  call edi 
005d9c56  push eax 
005d9c57  push 0x413314 
005d9c5c  call dword ptr [0x5ea318] __vbaStrCat
005d9c62  mov dword ptr [ebp - 0x88], eax 
005d9c68  lea edx, [ebp - 0x6c] 
005d9c6b  push edx 
005d9c6c  lea eax, [ebp - 0x34] 
005d9c6f  mov dword ptr [ebp - 0x90], 8 
005d9c79  mov ebx, dword ptr [ebx] 
005d9c7b  push eax 
005d9c7c  call dword ptr [0x5ea450] __vbaI2Var
005d9c82  mov edx, dword ptr [ebp - 0x90] 
005d9c88  mov dword ptr [ebp - 0x1dc], ebx 
005d9c8e  mov ebx, dword ptr [ebp - 0x108] 
005d9c94  push eax 
005d9c95  mov eax, dword ptr [ebp - 0x8c] 
005d9c9b  sub esp, 0x10 
005d9c9e  mov ecx, esp 
005d9ca0  mov dword ptr [ecx], edx 
005d9ca2  mov edx, dword ptr [ebp - 0x88] 
005d9ca8  mov dword ptr [ecx + 4], eax 
005d9cab  mov eax, dword ptr [ebp - 0x84] 
005d9cb1  mov dword ptr [ecx + 8], edx 
005d9cb4  mov dword ptr [ecx + 0xc], eax 
005d9cb7  mov ecx, dword ptr [ebp - 0x1dc] 
005d9cbd  push ebx 
005d9cbe  call dword ptr [ecx + 0x34] 
005d9cc1  test eax, eax 
005d9cc3  jge 0x5d9cd4 
005d9cc5  push 0x34 
005d9cc7  push 0x40c8d8 
005d9ccc  push ebx 
005d9ccd  push eax 
005d9cce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9cd4  mov eax, dword ptr [ebp - 0x6c] 
005d9cd7  mov edx, dword ptr [ebp - 0x110] 
005d9cdd  push eax 
005d9cde  lea eax, [ebp - 0x70] 
005d9ce1  mov dword ptr [ebp - 0x6c], 0 
005d9ce8  mov ebx, dword ptr [edx] 
005d9cea  push eax 
005d9ceb  call dword ptr [0x5ea358] __vbaObjSet
005d9cf1  mov dword ptr [ebp - 0x1e0], ebx 
005d9cf7  mov ebx, dword ptr [ebp - 0x110] 
005d9cfd  mov ecx, dword ptr [ebp - 0x1e0] 
005d9d03  push eax 
005d9d04  push ebx 
005d9d05  call dword ptr [ecx + 0x5c] 
005d9d08  test eax, eax 
005d9d0a  jge 0x5d9d1b 
005d9d0c  push 0x5c 
005d9d0e  push 0x40c980 
005d9d13  push ebx 
005d9d14  push eax 
005d9d15  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9d1b  lea edx, [ebp - 0x60] 
005d9d1e  push edx 
005d9d1f  lea eax, [ebp - 0x5c] 
005d9d22  push eax 
005d9d23  mov ebx, 2 
005d9d28  push ebx 
005d9d29  call dword ptr [0x5ea484] __vbaFreeStrList
005d9d2f  add esp, 0xc 
005d9d32  lea ecx, [ebp - 0x74] 
005d9d35  push ecx 
005d9d36  lea edx, [ebp - 0x70] 
005d9d39  push edx 
005d9d3a  push ebx 
005d9d3b  call dword ptr [0x5ea300] __vbaFreeObjList
005d9d41  add esp, 0xc 
005d9d44  lea ecx, [ebp - 0x90] 
005d9d4a  call dword ptr [0x5ea2d8] __vbaFreeVar
005d9d50  lea eax, [ebp - 0xe0] 
005d9d56  push eax 
005d9d57  lea ecx, [ebp - 0xf0] 
005d9d5d  push ecx 
005d9d5e  lea edx, [ebp - 0x100] 
005d9d64  push edx 
005d9d65  lea eax, [ebp - 0x13c] 
005d9d6b  push eax 
005d9d6c  lea ecx, [ebp - 0x12c] 
005d9d72  push ecx 
005d9d73  lea edx, [ebp - 0x44] 
005d9d76  push edx 
005d9d77  mov dword ptr [ebp - 0xd8], 1 
005d9d81  mov dword ptr [ebp - 0xe0], ebx 
005d9d87  mov dword ptr [ebp - 0xe8], 7 
005d9d91  mov dword ptr [ebp - 0xf0], ebx 
005d9d97  mov dword ptr [ebp - 0xf8], 0 
005d9da1  mov dword ptr [ebp - 0x100], ebx 
005d9da7  call dword ptr [0x5ea340] __vbaVarForInit
005d9dad  test eax, eax 
005d9daf  je 0x5d9fdd 
005d9db5  mov eax, dword ptr [esi] 
005d9db7  push esi 
005d9db8  call dword ptr [eax + 0x300] 
005d9dbe  push eax 
005d9dbf  lea ecx, [ebp - 0x70] 
005d9dc2  push ecx 
005d9dc3  call dword ptr [0x5ea358] __vbaObjSet
005d9dc9  mov ebx, dword ptr [eax] 
005d9dcb  lea edx, [ebp - 0x74] 
005d9dce  mov dword ptr [ebp - 0x110], eax 
005d9dd4  push edx 
005d9dd5  lea eax, [ebp - 0x44] 
005d9dd8  push eax 
005d9dd9  call dword ptr [0x5ea450] __vbaI2Var
005d9ddf  mov dword ptr [ebp - 0x1e4], ebx 
005d9de5  mov ebx, dword ptr [ebp - 0x110] 
005d9deb  mov ecx, dword ptr [ebp - 0x1e4] 
005d9df1  push eax 
005d9df2  push ebx 
005d9df3  call dword ptr [ecx + 0x40] 
005d9df6  test eax, eax 
005d9df8  jge 0x5d9e09 
005d9dfa  push 0x40 
005d9dfc  push 0x40dadc 
005d9e01  push ebx 
005d9e02  push eax 
005d9e03  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9e09  mov eax, dword ptr [0x5e136c] 
005d9e0e  test eax, eax 
005d9e10  mov edx, dword ptr [ebp - 0x74] 
005d9e13  mov dword ptr [ebp - 0x118], edx 
005d9e19  jne 0x5d9e2b 
005d9e1b  push 0x5e136c 
005d9e20  push 0x40c8e8 
005d9e25  call dword ptr [0x5ea460] __vbaNew2
005d9e2b  mov eax, dword ptr [0x5e136c] 
005d9e30  xor ecx, ecx 
005d9e32  mov cx, word ptr [0x5e0088] 
005d9e39  push 0x413304 
005d9e3e  mov dword ptr [ebp - 0x108], eax 
005d9e44  mov dword ptr [ebp - 0xd8], 1 
005d9e4e  mov dword ptr [ebp - 0xe0], 2 
005d9e58  push ecx 
005d9e59  call dword ptr [0x5ea2b8] __vbaStrI2
005d9e5f  mov edx, eax 
005d9e61  lea ecx, [ebp - 0x5c] 
005d9e64  call edi 
005d9e66  mov ebx, dword ptr [0x5ea318] 
005d9e6c  push eax 
005d9e6d  call ebx 
005d9e6f  mov edx, eax 
005d9e71  lea ecx, [ebp - 0x60] 
005d9e74  call edi 
005d9e76  push eax 
005d9e77  push 0x413328 
005d9e7c  call ebx 
005d9e7e  mov edx, eax 
005d9e80  lea ecx, [ebp - 0x64] 
005d9e83  call edi 
005d9e85  push eax 
005d9e86  lea edx, [ebp - 0x44] 
005d9e89  push edx 
005d9e8a  lea eax, [ebp - 0xe0] 
005d9e90  push eax 
005d9e91  lea ecx, [ebp - 0x90] 
005d9e97  push ecx 
005d9e98  call dword ptr [0x5ea4b0] __vbaVarAdd
005d9e9e  push eax 
005d9e9f  call dword ptr [0x5ea308] __vbaStrErrVarCopy
005d9ea5  mov edx, eax 
005d9ea7  lea ecx, [ebp - 0x68] 
005d9eaa  call edi 
005d9eac  push eax 
005d9ead  call ebx 
005d9eaf  mov edx, dword ptr [ebp - 0x108] 
005d9eb5  mov dword ptr [ebp - 0x98], eax 
005d9ebb  lea eax, [ebp - 0x6c] 
005d9ebe  push eax 
005d9ebf  lea ecx, [ebp - 0x34] 
005d9ec2  mov dword ptr [ebp - 0xa0], 8 
005d9ecc  mov ebx, dword ptr [edx] 
005d9ece  push ecx 
005d9ecf  call dword ptr [0x5ea450] __vbaI2Var
005d9ed5  mov ecx, dword ptr [ebp - 0x9c] 
005d9edb  mov dword ptr [ebp - 0x1e8], ebx 
005d9ee1  mov ebx, dword ptr [ebp - 0x108] 
005d9ee7  push eax 
005d9ee8  mov eax, dword ptr [ebp - 0xa0] 
005d9eee  sub esp, 0x10 
005d9ef1  mov edx, esp 
005d9ef3  mov dword ptr [edx], eax 
005d9ef5  mov eax, dword ptr [ebp - 0x98] 
005d9efb  mov dword ptr [edx + 4], ecx 
005d9efe  mov ecx, dword ptr [ebp - 0x94] 
005d9f04  mov dword ptr [edx + 8], eax 
005d9f07  mov dword ptr [edx + 0xc], ecx 
005d9f0a  mov edx, dword ptr [ebp - 0x1e8] 
005d9f10  push ebx 
005d9f11  call dword ptr [edx + 0x34] 
005d9f14  test eax, eax 
005d9f16  jge 0x5d9f27 
005d9f18  push 0x34 
005d9f1a  push 0x40c8d8 
005d9f1f  push ebx 
005d9f20  push eax 
005d9f21  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9f27  mov eax, dword ptr [ebp - 0x6c] 
005d9f2a  mov ecx, dword ptr [ebp - 0x118] 
005d9f30  push eax 
005d9f31  lea edx, [ebp - 0x78] 
005d9f34  mov dword ptr [ebp - 0x6c], 0 
005d9f3b  mov ebx, dword ptr [ecx] 
005d9f3d  push edx 
005d9f3e  call dword ptr [0x5ea358] __vbaObjSet
005d9f44  push eax 
005d9f45  mov dword ptr [ebp - 0x1ec], ebx 
005d9f4b  mov ebx, dword ptr [ebp - 0x118] 
005d9f51  mov eax, dword ptr [ebp - 0x1ec] 
005d9f57  push ebx 
005d9f58  call dword ptr [eax + 0x5c] 
005d9f5b  test eax, eax 
005d9f5d  jge 0x5d9f6e 
005d9f5f  push 0x5c 
005d9f61  push 0x40c980 
005d9f66  push ebx 
005d9f67  push eax 
005d9f68  call dword ptr [0x5ea324] __vbaHresultCheckObj
005d9f6e  lea ecx, [ebp - 0x68] 
005d9f71  push ecx 
005d9f72  lea edx, [ebp - 0x64] 
005d9f75  push edx 
005d9f76  lea eax, [ebp - 0x60] 
005d9f79  push eax 
005d9f7a  lea ecx, [ebp - 0x5c] 
005d9f7d  push ecx 
005d9f7e  push 4 
005d9f80  call dword ptr [0x5ea484] __vbaFreeStrList
005d9f86  add esp, 0x14 
005d9f89  lea edx, [ebp - 0x74] 
005d9f8c  push edx 
005d9f8d  lea eax, [ebp - 0x78] 
005d9f90  push eax 
005d9f91  lea ecx, [ebp - 0x70] 
005d9f94  push ecx 
005d9f95  push 3 
005d9f97  call dword ptr [0x5ea300] __vbaFreeObjList
005d9f9d  add esp, 0x10 
005d9fa0  lea edx, [ebp - 0xa0] 
005d9fa6  push edx 
005d9fa7  lea eax, [ebp - 0x90] 
005d9fad  push eax 
005d9fae  lea ecx, [ebp - 0x90] 
005d9fb4  push ecx 
005d9fb5  push 3 
005d9fb7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d9fbd  add esp, 0x10 
005d9fc0  lea edx, [ebp - 0x13c] 
005d9fc6  push edx 
005d9fc7  lea eax, [ebp - 0x12c] 
005d9fcd  push eax 
005d9fce  lea ecx, [ebp - 0x44] 
005d9fd1  push ecx 
005d9fd2  call dword ptr [0x5ea508] __vbaVarForNext
005d9fd8  jmp 0x5d9dad 
005d9fdd  mov eax, dword ptr [0x5e136c] 
005d9fe2  test eax, eax 
005d9fe4  jne 0x5d9ff6 
005d9fe6  push 0x5e136c 
005d9feb  push 0x40c8e8 
005d9ff0  call dword ptr [0x5ea460] __vbaNew2
005d9ff6  mov ebx, dword ptr [0x5e136c] 
005d9ffc  xor edx, edx 
005d9ffe  mov dx, word ptr [0x5e0088] 
005da005  push 0x413304 
005da00a  mov dword ptr [ebp - 0x108], ebx 
005da010  push edx 
005da011  call dword ptr [0x5ea2b8] __vbaStrI2
005da017  mov edx, eax 
005da019  lea ecx, [ebp - 0x5c] 
005da01c  call edi 
005da01e  push eax 
005da01f  call dword ptr [0x5ea318] __vbaStrCat
005da025  mov edx, eax 
005da027  lea ecx, [ebp - 0x60] 
005da02a  call edi 
005da02c  push eax 
005da02d  push 0x41333c 
005da032  call dword ptr [0x5ea318] __vbaStrCat
005da038  mov dword ptr [ebp - 0x88], eax 
005da03e  lea eax, [ebp - 0x6c] 
005da041  push eax 
005da042  lea ecx, [ebp - 0x34] 
005da045  mov dword ptr [ebp - 0x90], 8 
005da04f  mov ebx, dword ptr [ebx] 
005da051  push ecx 
005da052  call dword ptr [0x5ea450] __vbaI2Var
005da058  mov ecx, dword ptr [ebp - 0x8c] 
005da05e  mov dword ptr [ebp - 0x1f0], ebx 
005da064  mov ebx, dword ptr [ebp - 0x108] 
005da06a  push eax 
005da06b  mov eax, dword ptr [ebp - 0x90] 
005da071  sub esp, 0x10 
005da074  mov edx, esp 
005da076  mov dword ptr [edx], eax 
005da078  mov eax, dword ptr [ebp - 0x88] 
005da07e  mov dword ptr [edx + 4], ecx 
005da081  mov ecx, dword ptr [ebp - 0x84] 
005da087  mov dword ptr [edx + 8], eax 
005da08a  mov dword ptr [edx + 0xc], ecx 
005da08d  mov edx, dword ptr [ebp - 0x1f0] 
005da093  push ebx 
005da094  call dword ptr [edx + 0x34] 
005da097  test eax, eax 
005da099  jge 0x5da0aa 
005da09b  push 0x34 
005da09d  push 0x40c8d8 
005da0a2  push ebx 
005da0a3  push eax 
005da0a4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da0aa  mov eax, dword ptr [esi] 
005da0ac  push 0x40c928 
005da0b1  push 0 
005da0b3  push 4 
005da0b5  push esi 
005da0b6  call dword ptr [eax + 0x320] 
005da0bc  mov ebx, dword ptr [0x5ea358] 
005da0c2  push eax 
005da0c3  lea ecx, [ebp - 0x70] 
005da0c6  push ecx 
005da0c7  call ebx 
005da0c9  push eax 
005da0ca  lea edx, [ebp - 0xa0] 
005da0d0  push edx 
005da0d1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005da0d7  add esp, 0x10 
005da0da  push eax 
005da0db  call dword ptr [0x5ea3d4] __vbaCastObjVar
005da0e1  push eax 
005da0e2  lea eax, [ebp - 0x74] 
005da0e5  push eax 
005da0e6  call ebx 
005da0e8  mov ebx, eax 
005da0ea  mov eax, dword ptr [ebp - 0x6c] 
005da0ed  mov dword ptr [ebp - 0xc8], eax 
005da0f3  lea edx, [ebp - 0x78] 
005da0f6  push edx 
005da0f7  lea eax, [ebp - 0xd0] 
005da0fd  push eax 
005da0fe  lea edx, [ebp - 0xc0] 
005da104  push edx 
005da105  lea eax, [ebp - 0xb0] 
005da10b  push eax 
005da10c  mov dword ptr [ebp - 0x6c], 0 
005da113  mov dword ptr [ebp - 0xd0], 9 
005da11d  mov dword ptr [ebp - 0xb8], 0x80020004 
005da127  mov dword ptr [ebp - 0xc0], 0xa 
005da131  mov dword ptr [ebp - 0xa8], 1 
005da13b  mov dword ptr [ebp - 0xb0], 2 
005da145  mov ecx, dword ptr [ebx] 
005da147  push ebx 
005da148  call dword ptr [ecx + 0x2c] 
005da14b  test eax, eax 
005da14d  jge 0x5da15e 
005da14f  push 0x2c 
005da151  push 0x40c928 
005da156  push ebx 
005da157  push eax 
005da158  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da15e  mov eax, dword ptr [ebp - 0x78] 
005da161  push eax 
005da162  lea ecx, [ebp - 0x58] 
005da165  push ecx 
005da166  mov dword ptr [ebp - 0x78], 0 
005da16d  call dword ptr [0x5ea478] __vbaVarSetObj
005da173  lea edx, [ebp - 0x60] 
005da176  push edx 
005da177  lea eax, [ebp - 0x5c] 
005da17a  push eax 
005da17b  push 2 
005da17d  call dword ptr [0x5ea484] __vbaFreeStrList
005da183  add esp, 0xc 
005da186  lea ecx, [ebp - 0x74] 
005da189  push ecx 
005da18a  lea edx, [ebp - 0x70] 
005da18d  push edx 
005da18e  push 2 
005da190  call dword ptr [0x5ea300] __vbaFreeObjList
005da196  add esp, 0xc 
005da199  lea eax, [ebp - 0xd0] 
005da19f  push eax 
005da1a0  lea ecx, [ebp - 0xc0] 
005da1a6  push ecx 
005da1a7  lea edx, [ebp - 0xb0] 
005da1ad  push edx 
005da1ae  lea eax, [ebp - 0xa0] 
005da1b4  push eax 
005da1b5  lea ecx, [ebp - 0x90] 
005da1bb  push ecx 
005da1bc  push 5 
005da1be  call dword ptr [0x5ea2f0] __vbaFreeVarList
005da1c4  mov eax, dword ptr [0x5e136c] 
005da1c9  add esp, 0x18 
005da1cc  test eax, eax 
005da1ce  jne 0x5da1e0 
005da1d0  push 0x5e136c 
005da1d5  push 0x40c8e8 
005da1da  call dword ptr [0x5ea460] __vbaNew2
005da1e0  mov ebx, dword ptr [0x5e136c] 
005da1e6  xor edx, edx 
005da1e8  mov dx, word ptr [0x5e0088] 
005da1ef  push 0x413304 
005da1f4  mov dword ptr [ebp - 0x108], ebx 
005da1fa  push edx 
005da1fb  call dword ptr [0x5ea2b8] __vbaStrI2
005da201  mov edx, eax 
005da203  lea ecx, [ebp - 0x5c] 
005da206  call edi 
005da208  push eax 
005da209  call dword ptr [0x5ea318] __vbaStrCat
005da20f  mov edx, eax 
005da211  lea ecx, [ebp - 0x60] 
005da214  call edi 
005da216  push eax 
005da217  push 0x41335c 
005da21c  call dword ptr [0x5ea318] __vbaStrCat
005da222  mov dword ptr [ebp - 0x88], eax 
005da228  lea eax, [ebp - 0x6c] 
005da22b  push eax 
005da22c  lea ecx, [ebp - 0x34] 
005da22f  mov dword ptr [ebp - 0x90], 8 
005da239  mov ebx, dword ptr [ebx] 
005da23b  push ecx 
005da23c  call dword ptr [0x5ea450] __vbaI2Var
005da242  mov ecx, dword ptr [ebp - 0x8c] 
005da248  mov dword ptr [ebp - 0x1f4], ebx 
005da24e  mov ebx, dword ptr [ebp - 0x108] 
005da254  push eax 
005da255  mov eax, dword ptr [ebp - 0x90] 
005da25b  sub esp, 0x10 
005da25e  mov edx, esp 
005da260  mov dword ptr [edx], eax 
005da262  mov eax, dword ptr [ebp - 0x88] 
005da268  mov dword ptr [edx + 4], ecx 
005da26b  mov ecx, dword ptr [ebp - 0x84] 
005da271  mov dword ptr [edx + 8], eax 
005da274  mov dword ptr [edx + 0xc], ecx 
005da277  mov edx, dword ptr [ebp - 0x1f4] 
005da27d  push ebx 
005da27e  call dword ptr [edx + 0x34] 
005da281  test eax, eax 
005da283  jge 0x5da294 
005da285  push 0x34 
005da287  push 0x40c8d8 
005da28c  push ebx 
005da28d  push eax 
005da28e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da294  mov eax, dword ptr [esi] 
005da296  push 0x40c928 
005da29b  push 0 
005da29d  push 4 
005da29f  push esi 
005da2a0  call dword ptr [eax + 0x320] 
005da2a6  mov ebx, dword ptr [0x5ea358] 
005da2ac  push eax 
005da2ad  lea ecx, [ebp - 0x70] 
005da2b0  push ecx 
005da2b1  call ebx 
005da2b3  push eax 
005da2b4  lea edx, [ebp - 0xa0] 
005da2ba  push edx 
005da2bb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005da2c1  add esp, 0x10 
005da2c4  push eax 
005da2c5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005da2cb  push eax 
005da2cc  lea eax, [ebp - 0x74] 
005da2cf  push eax 
005da2d0  call ebx 
005da2d2  mov ebx, eax 
005da2d4  mov eax, dword ptr [ebp - 0x6c] 
005da2d7  mov dword ptr [ebp - 0xc8], eax 
005da2dd  mov eax, 2 
005da2e2  mov dword ptr [ebp - 0xa8], eax 
005da2e8  mov dword ptr [ebp - 0xb0], eax 
005da2ee  lea edx, [ebp - 0x78] 
005da2f1  push edx 
005da2f2  lea eax, [ebp - 0xd0] 
005da2f8  push eax 
005da2f9  lea edx, [ebp - 0xc0] 
005da2ff  push edx 
005da300  lea eax, [ebp - 0xb0] 
005da306  push eax 
005da307  mov dword ptr [ebp - 0x6c], 0 
005da30e  mov dword ptr [ebp - 0xd0], 9 
005da318  mov dword ptr [ebp - 0xb8], 0x80020004 
005da322  mov dword ptr [ebp - 0xc0], 0xa 
005da32c  mov ecx, dword ptr [ebx] 
005da32e  push ebx 
005da32f  call dword ptr [ecx + 0x2c] 
005da332  test eax, eax 
005da334  jge 0x5da345 
005da336  push 0x2c 
005da338  push 0x40c928 
005da33d  push ebx 
005da33e  push eax 
005da33f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da345  mov eax, dword ptr [ebp - 0x78] 
005da348  push eax 
005da349  lea ecx, [ebp - 0x58] 
005da34c  push ecx 
005da34d  mov dword ptr [ebp - 0x78], 0 
005da354  call dword ptr [0x5ea478] __vbaVarSetObj
005da35a  lea edx, [ebp - 0x60] 
005da35d  push edx 
005da35e  lea eax, [ebp - 0x5c] 
005da361  push eax 
005da362  push 2 
005da364  call dword ptr [0x5ea484] __vbaFreeStrList
005da36a  add esp, 0xc 
005da36d  lea ecx, [ebp - 0x74] 
005da370  push ecx 
005da371  lea edx, [ebp - 0x70] 
005da374  push edx 
005da375  push 2 
005da377  call dword ptr [0x5ea300] __vbaFreeObjList
005da37d  add esp, 0xc 
005da380  lea eax, [ebp - 0xd0] 
005da386  push eax 
005da387  lea ecx, [ebp - 0xc0] 
005da38d  push ecx 
005da38e  lea edx, [ebp - 0xb0] 
005da394  push edx 
005da395  lea eax, [ebp - 0xa0] 
005da39b  push eax 
005da39c  lea ecx, [ebp - 0x90] 
005da3a2  push ecx 
005da3a3  push 5 
005da3a5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005da3ab  mov eax, dword ptr [0x5e136c] 
005da3b0  add esp, 0x18 
005da3b3  test eax, eax 
005da3b5  jne 0x5da3c7 
005da3b7  push 0x5e136c 
005da3bc  push 0x40c8e8 
005da3c1  call dword ptr [0x5ea460] __vbaNew2
005da3c7  mov ebx, dword ptr [0x5e136c] 
005da3cd  xor edx, edx 
005da3cf  mov dx, word ptr [0x5e0088] 
005da3d6  push 0x413304 
005da3db  mov dword ptr [ebp - 0x108], ebx 
005da3e1  push edx 
005da3e2  call dword ptr [0x5ea2b8] __vbaStrI2
005da3e8  mov edx, eax 
005da3ea  lea ecx, [ebp - 0x5c] 
005da3ed  call edi 
005da3ef  push eax 
005da3f0  call dword ptr [0x5ea318] __vbaStrCat
005da3f6  mov edx, eax 
005da3f8  lea ecx, [ebp - 0x60] 
005da3fb  call edi 
005da3fd  push eax 
005da3fe  push 0x41337c 
005da403  call dword ptr [0x5ea318] __vbaStrCat
005da409  mov dword ptr [ebp - 0x88], eax 
005da40f  lea eax, [ebp - 0x6c] 
005da412  push eax 
005da413  lea ecx, [ebp - 0x34] 
005da416  mov dword ptr [ebp - 0x90], 8 
005da420  mov ebx, dword ptr [ebx] 
005da422  push ecx 
005da423  call dword ptr [0x5ea450] __vbaI2Var
005da429  mov ecx, dword ptr [ebp - 0x8c] 
005da42f  mov dword ptr [ebp - 0x1f8], ebx 
005da435  mov ebx, dword ptr [ebp - 0x108] 
005da43b  push eax 
005da43c  mov eax, dword ptr [ebp - 0x90] 
005da442  sub esp, 0x10 
005da445  mov edx, esp 
005da447  mov dword ptr [edx], eax 
005da449  mov eax, dword ptr [ebp - 0x88] 
005da44f  mov dword ptr [edx + 4], ecx 
005da452  mov ecx, dword ptr [ebp - 0x84] 
005da458  mov dword ptr [edx + 8], eax 
005da45b  mov dword ptr [edx + 0xc], ecx 
005da45e  mov edx, dword ptr [ebp - 0x1f8] 
005da464  push ebx 
005da465  call dword ptr [edx + 0x34] 
005da468  test eax, eax 
005da46a  jge 0x5da47b 
005da46c  push 0x34 
005da46e  push 0x40c8d8 
005da473  push ebx 
005da474  push eax 
005da475  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da47b  mov eax, dword ptr [esi] 
005da47d  push 0x40c928 
005da482  push 0 
005da484  push 4 
005da486  push esi 
005da487  call dword ptr [eax + 0x320] 
005da48d  mov ebx, dword ptr [0x5ea358] 
005da493  push eax 
005da494  lea ecx, [ebp - 0x70] 
005da497  push ecx 
005da498  call ebx 
005da49a  push eax 
005da49b  lea edx, [ebp - 0xa0] 
005da4a1  push edx 
005da4a2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005da4a8  add esp, 0x10 
005da4ab  push eax 
005da4ac  call dword ptr [0x5ea3d4] __vbaCastObjVar
005da4b2  push eax 
005da4b3  lea eax, [ebp - 0x74] 
005da4b6  push eax 
005da4b7  call ebx 
005da4b9  mov ebx, eax 
005da4bb  mov eax, dword ptr [ebp - 0x6c] 
005da4be  mov dword ptr [ebp - 0xc8], eax 
005da4c4  lea edx, [ebp - 0x78] 
005da4c7  push edx 
005da4c8  lea eax, [ebp - 0xd0] 
005da4ce  push eax 
005da4cf  lea edx, [ebp - 0xc0] 
005da4d5  push edx 
005da4d6  lea eax, [ebp - 0xb0] 
005da4dc  push eax 
005da4dd  mov dword ptr [ebp - 0x6c], 0 
005da4e4  mov dword ptr [ebp - 0xd0], 9 
005da4ee  mov dword ptr [ebp - 0xb8], 0x80020004 
005da4f8  mov dword ptr [ebp - 0xc0], 0xa 
005da502  mov dword ptr [ebp - 0xa8], 3 
005da50c  mov dword ptr [ebp - 0xb0], 2 
005da516  mov ecx, dword ptr [ebx] 
005da518  push ebx 
005da519  call dword ptr [ecx + 0x2c] 
005da51c  test eax, eax 
005da51e  jge 0x5da52f 
005da520  push 0x2c 
005da522  push 0x40c928 
005da527  push ebx 
005da528  push eax 
005da529  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da52f  mov eax, dword ptr [ebp - 0x78] 
005da532  push eax 
005da533  lea ecx, [ebp - 0x58] 
005da536  push ecx 
005da537  mov dword ptr [ebp - 0x78], 0 
005da53e  call dword ptr [0x5ea478] __vbaVarSetObj
005da544  lea edx, [ebp - 0x60] 
005da547  push edx 
005da548  lea eax, [ebp - 0x5c] 
005da54b  push eax 
005da54c  push 2 
005da54e  call dword ptr [0x5ea484] __vbaFreeStrList
005da554  add esp, 0xc 
005da557  lea ecx, [ebp - 0x74] 
005da55a  push ecx 
005da55b  lea edx, [ebp - 0x70] 
005da55e  push edx 
005da55f  push 2 
005da561  call dword ptr [0x5ea300] __vbaFreeObjList
005da567  add esp, 0xc 
005da56a  lea eax, [ebp - 0xd0] 
005da570  push eax 
005da571  lea ecx, [ebp - 0xc0] 
005da577  push ecx 
005da578  lea edx, [ebp - 0xb0] 
005da57e  push edx 
005da57f  lea eax, [ebp - 0xa0] 
005da585  push eax 
005da586  lea ecx, [ebp - 0x90] 
005da58c  push ecx 
005da58d  push 5 
005da58f  call dword ptr [0x5ea2f0] __vbaFreeVarList
005da595  mov eax, dword ptr [0x5e136c] 
005da59a  add esp, 0x18 
005da59d  test eax, eax 
005da59f  jne 0x5da5b1 
005da5a1  push 0x5e136c 
005da5a6  push 0x40c8e8 
005da5ab  call dword ptr [0x5ea460] __vbaNew2
005da5b1  mov ebx, dword ptr [0x5e136c] 
005da5b7  xor edx, edx 
005da5b9  mov dx, word ptr [0x5e0088] 
005da5c0  push 0x413304 
005da5c5  mov dword ptr [ebp - 0x108], ebx 
005da5cb  push edx 
005da5cc  call dword ptr [0x5ea2b8] __vbaStrI2
005da5d2  mov edx, eax 
005da5d4  lea ecx, [ebp - 0x5c] 
005da5d7  call edi 
005da5d9  push eax 
005da5da  call dword ptr [0x5ea318] __vbaStrCat
005da5e0  mov edx, eax 
005da5e2  lea ecx, [ebp - 0x60] 
005da5e5  call edi 
005da5e7  push eax 
005da5e8  push 0x413398 
005da5ed  call dword ptr [0x5ea318] __vbaStrCat
005da5f3  mov dword ptr [ebp - 0x88], eax 
005da5f9  lea eax, [ebp - 0x6c] 
005da5fc  push eax 
005da5fd  lea ecx, [ebp - 0x34] 
005da600  mov dword ptr [ebp - 0x90], 8 
005da60a  mov ebx, dword ptr [ebx] 
005da60c  push ecx 
005da60d  call dword ptr [0x5ea450] __vbaI2Var
005da613  mov ecx, dword ptr [ebp - 0x8c] 
005da619  mov dword ptr [ebp - 0x1fc], ebx 
005da61f  mov ebx, dword ptr [ebp - 0x108] 
005da625  push eax 
005da626  mov eax, dword ptr [ebp - 0x90] 
005da62c  sub esp, 0x10 
005da62f  mov edx, esp 
005da631  mov dword ptr [edx], eax 
005da633  mov eax, dword ptr [ebp - 0x88] 
005da639  mov dword ptr [edx + 4], ecx 
005da63c  mov ecx, dword ptr [ebp - 0x84] 
005da642  mov dword ptr [edx + 8], eax 
005da645  mov dword ptr [edx + 0xc], ecx 
005da648  mov edx, dword ptr [ebp - 0x1fc] 
005da64e  push ebx 
005da64f  call dword ptr [edx + 0x34] 
005da652  test eax, eax 
005da654  jge 0x5da665 
005da656  push 0x34 
005da658  push 0x40c8d8 
005da65d  push ebx 
005da65e  push eax 
005da65f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da665  mov eax, dword ptr [esi] 
005da667  push 0x40c928 
005da66c  push 0 
005da66e  push 4 
005da670  push esi 
005da671  call dword ptr [eax + 0x320] 
005da677  mov ebx, dword ptr [0x5ea358] 
005da67d  push eax 
005da67e  lea ecx, [ebp - 0x70] 
005da681  push ecx 
005da682  call ebx 
005da684  push eax 
005da685  lea edx, [ebp - 0xa0] 
005da68b  push edx 
005da68c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005da692  add esp, 0x10 
005da695  push eax 
005da696  call dword ptr [0x5ea3d4] __vbaCastObjVar
005da69c  push eax 
005da69d  lea eax, [ebp - 0x74] 
005da6a0  push eax 
005da6a1  call ebx 
005da6a3  mov ebx, eax 
005da6a5  mov eax, dword ptr [ebp - 0x6c] 
005da6a8  mov dword ptr [ebp - 0xc8], eax 
005da6ae  lea edx, [ebp - 0x78] 
005da6b1  push edx 
005da6b2  lea eax, [ebp - 0xd0] 
005da6b8  push eax 
005da6b9  lea edx, [ebp - 0xc0] 
005da6bf  push edx 
005da6c0  lea eax, [ebp - 0xb0] 
005da6c6  push eax 
005da6c7  mov dword ptr [ebp - 0x6c], 0 
005da6ce  mov dword ptr [ebp - 0xd0], 9 
005da6d8  mov dword ptr [ebp - 0xb8], 0x80020004 
005da6e2  mov dword ptr [ebp - 0xc0], 0xa 
005da6ec  mov dword ptr [ebp - 0xa8], 4 
005da6f6  mov dword ptr [ebp - 0xb0], 2 
005da700  mov ecx, dword ptr [ebx] 
005da702  push ebx 
005da703  call dword ptr [ecx + 0x2c] 
005da706  test eax, eax 
005da708  jge 0x5da719 
005da70a  push 0x2c 
005da70c  push 0x40c928 
005da711  push ebx 
005da712  push eax 
005da713  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da719  mov eax, dword ptr [ebp - 0x78] 
005da71c  push eax 
005da71d  lea ecx, [ebp - 0x58] 
005da720  push ecx 
005da721  mov dword ptr [ebp - 0x78], 0 
005da728  call dword ptr [0x5ea478] __vbaVarSetObj
005da72e  lea edx, [ebp - 0x60] 
005da731  push edx 
005da732  lea eax, [ebp - 0x5c] 
005da735  push eax 
005da736  push 2 
005da738  call dword ptr [0x5ea484] __vbaFreeStrList
005da73e  add esp, 0xc 
005da741  lea ecx, [ebp - 0x74] 
005da744  push ecx 
005da745  lea edx, [ebp - 0x70] 
005da748  push edx 
005da749  push 2 
005da74b  call dword ptr [0x5ea300] __vbaFreeObjList
005da751  add esp, 0xc 
005da754  lea eax, [ebp - 0xd0] 
005da75a  push eax 
005da75b  lea ecx, [ebp - 0xc0] 
005da761  push ecx 
005da762  lea edx, [ebp - 0xb0] 
005da768  push edx 
005da769  lea eax, [ebp - 0xa0] 
005da76f  push eax 
005da770  lea ecx, [ebp - 0x90] 
005da776  push ecx 
005da777  push 5 
005da779  call dword ptr [0x5ea2f0] __vbaFreeVarList
005da77f  mov eax, dword ptr [0x5e136c] 
005da784  add esp, 0x18 
005da787  test eax, eax 
005da789  jne 0x5da79b 
005da78b  push 0x5e136c 
005da790  push 0x40c8e8 
005da795  call dword ptr [0x5ea460] __vbaNew2
005da79b  mov ebx, dword ptr [0x5e136c] 
005da7a1  xor edx, edx 
005da7a3  mov dx, word ptr [0x5e0088] 
005da7aa  push 0x413304 
005da7af  mov dword ptr [ebp - 0x108], ebx 
005da7b5  push edx 
005da7b6  call dword ptr [0x5ea2b8] __vbaStrI2
005da7bc  mov edx, eax 
005da7be  lea ecx, [ebp - 0x5c] 
005da7c1  call edi 
005da7c3  push eax 
005da7c4  call dword ptr [0x5ea318] __vbaStrCat
005da7ca  mov edx, eax 
005da7cc  lea ecx, [ebp - 0x60] 
005da7cf  call edi 
005da7d1  push eax 
005da7d2  push 0x4133b4 
005da7d7  call dword ptr [0x5ea318] __vbaStrCat
005da7dd  mov dword ptr [ebp - 0x88], eax 
005da7e3  lea eax, [ebp - 0x6c] 
005da7e6  push eax 
005da7e7  lea ecx, [ebp - 0x34] 
005da7ea  mov dword ptr [ebp - 0x90], 8 
005da7f4  mov ebx, dword ptr [ebx] 
005da7f6  push ecx 
005da7f7  call dword ptr [0x5ea450] __vbaI2Var
005da7fd  mov ecx, dword ptr [ebp - 0x8c] 
005da803  mov dword ptr [ebp - 0x200], ebx 
005da809  mov ebx, dword ptr [ebp - 0x108] 
005da80f  push eax 
005da810  mov eax, dword ptr [ebp - 0x90] 
005da816  sub esp, 0x10 
005da819  mov edx, esp 
005da81b  mov dword ptr [edx], eax 
005da81d  mov eax, dword ptr [ebp - 0x88] 
005da823  mov dword ptr [edx + 4], ecx 
005da826  mov ecx, dword ptr [ebp - 0x84] 
005da82c  mov dword ptr [edx + 8], eax 
005da82f  mov dword ptr [edx + 0xc], ecx 
005da832  mov edx, dword ptr [ebp - 0x200] 
005da838  push ebx 
005da839  call dword ptr [edx + 0x34] 
005da83c  test eax, eax 
005da83e  jge 0x5da84f 
005da840  push 0x34 
005da842  push 0x40c8d8 
005da847  push ebx 
005da848  push eax 
005da849  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da84f  mov eax, dword ptr [esi] 
005da851  push 0x40c928 
005da856  push 0 
005da858  push 4 
005da85a  push esi 
005da85b  call dword ptr [eax + 0x320] 
005da861  mov ebx, dword ptr [0x5ea358] 
005da867  push eax 
005da868  lea ecx, [ebp - 0x70] 
005da86b  push ecx 
005da86c  call ebx 
005da86e  push eax 
005da86f  lea edx, [ebp - 0xa0] 
005da875  push edx 
005da876  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005da87c  add esp, 0x10 
005da87f  push eax 
005da880  call dword ptr [0x5ea3d4] __vbaCastObjVar
005da886  push eax 
005da887  lea eax, [ebp - 0x74] 
005da88a  push eax 
005da88b  call ebx 
005da88d  mov ebx, eax 
005da88f  mov eax, dword ptr [ebp - 0x6c] 
005da892  mov dword ptr [ebp - 0xc8], eax 
005da898  lea edx, [ebp - 0x78] 
005da89b  push edx 
005da89c  lea eax, [ebp - 0xd0] 
005da8a2  push eax 
005da8a3  lea edx, [ebp - 0xc0] 
005da8a9  push edx 
005da8aa  lea eax, [ebp - 0xb0] 
005da8b0  push eax 
005da8b1  mov dword ptr [ebp - 0x6c], 0 
005da8b8  mov dword ptr [ebp - 0xd0], 9 
005da8c2  mov dword ptr [ebp - 0xb8], 0x80020004 
005da8cc  mov dword ptr [ebp - 0xc0], 0xa 
005da8d6  mov dword ptr [ebp - 0xa8], 5 
005da8e0  mov dword ptr [ebp - 0xb0], 2 
005da8ea  mov ecx, dword ptr [ebx] 
005da8ec  push ebx 
005da8ed  call dword ptr [ecx + 0x2c] 
005da8f0  test eax, eax 
005da8f2  jge 0x5da903 
005da8f4  push 0x2c 
005da8f6  push 0x40c928 
005da8fb  push ebx 
005da8fc  push eax 
005da8fd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005da903  mov eax, dword ptr [ebp - 0x78] 
005da906  push eax 
005da907  lea ecx, [ebp - 0x58] 
005da90a  push ecx 
005da90b  mov dword ptr [ebp - 0x78], 0 
005da912  call dword ptr [0x5ea478] __vbaVarSetObj
005da918  lea edx, [ebp - 0x60] 
005da91b  push edx 
005da91c  lea eax, [ebp - 0x5c] 
005da91f  push eax 
005da920  mov ebx, 2 
005da925  push ebx 
005da926  call dword ptr [0x5ea484] __vbaFreeStrList
005da92c  add esp, 0xc 
005da92f  lea ecx, [ebp - 0x74] 
005da932  push ecx 
005da933  lea edx, [ebp - 0x70] 
005da936  push edx 
005da937  push ebx 
005da938  call dword ptr [0x5ea300] __vbaFreeObjList
005da93e  add esp, 0xc 
005da941  lea eax, [ebp - 0xd0] 
005da947  push eax 
005da948  lea ecx, [ebp - 0xc0] 
005da94e  push ecx 
005da94f  lea edx, [ebp - 0xb0] 
005da955  push edx 
005da956  lea eax, [ebp - 0xa0] 
005da95c  push eax 
005da95d  lea ecx, [ebp - 0x90] 
005da963  push ecx 
005da964  push 5 
005da966  call dword ptr [0x5ea2f0] __vbaFreeVarList
005da96c  add esp, 0x18 
005da96f  lea edx, [ebp - 0xe0] 
005da975  push edx 
005da976  lea eax, [ebp - 0xf0] 
005da97c  push eax 
005da97d  lea ecx, [ebp - 0x100] 
005da983  push ecx 
005da984  lea edx, [ebp - 0x15c] 
005da98a  push edx 
005da98b  lea eax, [ebp - 0x14c] 
005da991  push eax 
005da992  lea ecx, [ebp - 0x44] 
005da995  push ecx 
005da996  mov dword ptr [ebp - 0xd8], 1 
005da9a0  mov dword ptr [ebp - 0xe0], ebx 
005da9a6  mov dword ptr [ebp - 0xe8], 8 
005da9b0  mov dword ptr [ebp - 0xf0], ebx 
005da9b6  mov dword ptr [ebp - 0xf8], 0 
005da9c0  mov dword ptr [ebp - 0x100], ebx 
005da9c6  call dword ptr [0x5ea340] __vbaVarForInit
005da9cc  test eax, eax 
005da9ce  mov eax, dword ptr [0x5e136c] 
005da9d3  je 0x5dac03 
005da9d9  test eax, eax 
005da9db  jne 0x5da9ed 
005da9dd  push 0x5e136c 
005da9e2  push 0x40c8e8 
005da9e7  call dword ptr [0x5ea460] __vbaNew2
005da9ed  mov ebx, dword ptr [0x5e136c] 
005da9f3  xor edx, edx 
005da9f5  mov dx, word ptr [0x5e0088] 
005da9fc  push 0x413304 
005daa01  push edx 
005daa02  call dword ptr [0x5ea2b8] __vbaStrI2
005daa08  mov edx, eax 
005daa0a  lea ecx, [ebp - 0x5c] 
005daa0d  call edi 
005daa0f  push eax 
005daa10  call dword ptr [0x5ea318] __vbaStrCat
005daa16  mov edx, eax 
005daa18  lea ecx, [ebp - 0x60] 
005daa1b  call edi 
005daa1d  push eax 
005daa1e  push 0x4133d0 
005daa23  call dword ptr [0x5ea318] __vbaStrCat
005daa29  mov edx, eax 
005daa2b  lea ecx, [ebp - 0x64] 
005daa2e  call edi 
005daa30  push eax 
005daa31  lea eax, [ebp - 0x44] 
005daa34  push eax 
005daa35  call dword ptr [0x5ea308] __vbaStrErrVarCopy
005daa3b  mov edx, eax 
005daa3d  lea ecx, [ebp - 0x68] 
005daa40  call edi 
005daa42  push eax 
005daa43  call dword ptr [0x5ea318] __vbaStrCat
005daa49  lea ecx, [ebp - 0x6c] 
005daa4c  push ecx 
005daa4d  lea edx, [ebp - 0x34] 
005daa50  mov dword ptr [ebp - 0x98], eax 
005daa56  mov dword ptr [ebp - 0xa0], 8 
005daa60  mov edi, dword ptr [ebx] 
005daa62  push edx 
005daa63  call dword ptr [0x5ea450] __vbaI2Var
005daa69  mov ecx, dword ptr [ebp - 0xa0] 
005daa6f  mov edx, dword ptr [ebp - 0x9c] 
005daa75  push eax 
005daa76  sub esp, 0x10 
005daa79  mov eax, esp 
005daa7b  mov dword ptr [eax], ecx 
005daa7d  mov ecx, dword ptr [ebp - 0x98] 
005daa83  mov dword ptr [eax + 4], edx 
005daa86  mov edx, dword ptr [ebp - 0x94] 
005daa8c  mov dword ptr [eax + 8], ecx 
005daa8f  push ebx 
005daa90  mov dword ptr [eax + 0xc], edx 
005daa93  call dword ptr [edi + 0x34] 
005daa96  test eax, eax 
005daa98  jge 0x5daaa9 
005daa9a  push 0x34 
005daa9c  push 0x40c8d8 
005daaa1  push ebx 
005daaa2  push eax 
005daaa3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005daaa9  mov eax, dword ptr [esi] 
005daaab  push 0x40c928 
005daab0  push 0 
005daab2  push 4 
005daab4  push esi 
005daab5  call dword ptr [eax + 0x320] 
005daabb  mov edi, dword ptr [0x5ea358] 
005daac1  push eax 
005daac2  lea ecx, [ebp - 0x70] 
005daac5  push ecx 
005daac6  call edi 
005daac8  push eax 
005daac9  lea edx, [ebp - 0xb0] 
005daacf  push edx 
005daad0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005daad6  add esp, 0x10 
005daad9  push eax 
005daada  call dword ptr [0x5ea3d4] __vbaCastObjVar
005daae0  push eax 
005daae1  lea eax, [ebp - 0x74] 
005daae4  push eax 
005daae5  call edi 
005daae7  mov edi, eax 
005daae9  mov eax, dword ptr [ebp - 0x6c] 
005daaec  lea ecx, [ebp - 0x78] 
005daaef  push ecx 
005daaf0  mov dword ptr [ebp - 0xc8], eax 
005daaf6  lea edx, [ebp - 0xd0] 
005daafc  push edx 
005daafd  lea eax, [ebp - 0xc0] 
005dab03  push eax 
005dab04  lea ecx, [ebp - 0xe0] 
005dab0a  push ecx 
005dab0b  lea edx, [ebp - 0x44] 
005dab0e  push edx 
005dab0f  lea eax, [ebp - 0x90] 
005dab15  mov dword ptr [ebp - 0x6c], 0 
005dab1c  mov dword ptr [ebp - 0xd0], 9 
005dab26  mov dword ptr [ebp - 0xb8], 0x80020004 
005dab30  mov dword ptr [ebp - 0xc0], 0xa 
005dab3a  mov dword ptr [ebp - 0xd8], 6 
005dab44  mov dword ptr [ebp - 0xe0], 2 
005dab4e  mov ebx, dword ptr [edi] 
005dab50  push eax 
005dab51  call dword ptr [0x5ea4b0] __vbaVarAdd
005dab57  push eax 
005dab58  push edi 
005dab59  call dword ptr [ebx + 0x2c] 
005dab5c  test eax, eax 
005dab5e  jge 0x5dab6f 
005dab60  push 0x2c 
005dab62  push 0x40c928 
005dab67  push edi 
005dab68  push eax 
005dab69  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dab6f  mov eax, dword ptr [ebp - 0x78] 
005dab72  push eax 
005dab73  lea ecx, [ebp - 0x58] 
005dab76  push ecx 
005dab77  mov dword ptr [ebp - 0x78], 0 
005dab7e  call dword ptr [0x5ea478] __vbaVarSetObj
005dab84  lea edx, [ebp - 0x68] 
005dab87  push edx 
005dab88  lea eax, [ebp - 0x64] 
005dab8b  push eax 
005dab8c  lea ecx, [ebp - 0x60] 
005dab8f  push ecx 
005dab90  lea edx, [ebp - 0x5c] 
005dab93  push edx 
005dab94  push 4 
005dab96  call dword ptr [0x5ea484] __vbaFreeStrList
005dab9c  add esp, 0x14 
005dab9f  lea eax, [ebp - 0x74] 
005daba2  push eax 
005daba3  lea ecx, [ebp - 0x70] 
005daba6  push ecx 
005daba7  push 2 
005daba9  call dword ptr [0x5ea300] __vbaFreeObjList
005dabaf  add esp, 0xc 
005dabb2  lea edx, [ebp - 0xd0] 
005dabb8  push edx 
005dabb9  lea eax, [ebp - 0xc0] 
005dabbf  push eax 
005dabc0  lea ecx, [ebp - 0x90] 
005dabc6  push ecx 
005dabc7  lea edx, [ebp - 0xb0] 
005dabcd  push edx 
005dabce  lea eax, [ebp - 0xa0] 
005dabd4  push eax 
005dabd5  push 5 
005dabd7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dabdd  add esp, 0x18 
005dabe0  lea ecx, [ebp - 0x15c] 
005dabe6  push ecx 
005dabe7  lea edx, [ebp - 0x14c] 
005dabed  push edx 
005dabee  lea eax, [ebp - 0x44] 
005dabf1  push eax 
005dabf2  call dword ptr [0x5ea508] __vbaVarForNext
005dabf8  mov edi, dword ptr [0x5ea4e8] 
005dabfe  jmp 0x5da9cc 
005dac03  test eax, eax 
005dac05  jne 0x5dac17 
005dac07  push 0x5e136c 
005dac0c  push 0x40c8e8 
005dac11  call dword ptr [0x5ea460] __vbaNew2
005dac17  mov ebx, dword ptr [0x5e136c] 
005dac1d  xor ecx, ecx 
005dac1f  mov cx, word ptr [0x5e0088] 
005dac26  push 0x40c93c 
005dac2b  mov dword ptr [ebp - 0x108], ebx 
005dac31  push ecx 
005dac32  call dword ptr [0x5ea2b8] __vbaStrI2
005dac38  mov edx, eax 
005dac3a  lea ecx, [ebp - 0x5c] 
005dac3d  call edi 
005dac3f  push eax 
005dac40  call dword ptr [0x5ea318] __vbaStrCat
005dac46  mov edx, eax 
005dac48  lea ecx, [ebp - 0x60] 
005dac4b  call edi 
005dac4d  push eax 
005dac4e  push 0x40c94c 
005dac53  call dword ptr [0x5ea318] __vbaStrCat
005dac59  mov dword ptr [ebp - 0x88], eax 
005dac5f  lea edx, [ebp - 0x6c] 
005dac62  push edx 
005dac63  lea eax, [ebp - 0x34] 
005dac66  mov dword ptr [ebp - 0x90], 8 
005dac70  mov ebx, dword ptr [ebx] 
005dac72  push eax 
005dac73  call dword ptr [0x5ea450] __vbaI2Var
005dac79  mov edx, dword ptr [ebp - 0x90] 
005dac7f  mov dword ptr [ebp - 0x204], ebx 
005dac85  mov ebx, dword ptr [ebp - 0x108] 
005dac8b  push eax 
005dac8c  mov eax, dword ptr [ebp - 0x8c] 
005dac92  sub esp, 0x10 
005dac95  mov ecx, esp 
005dac97  mov dword ptr [ecx], edx 
005dac99  mov edx, dword ptr [ebp - 0x88] 
005dac9f  mov dword ptr [ecx + 4], eax 
005daca2  mov eax, dword ptr [ebp - 0x84] 
005daca8  mov dword ptr [ecx + 8], edx 
005dacab  mov dword ptr [ecx + 0xc], eax 
005dacae  mov ecx, dword ptr [ebp - 0x204] 
005dacb4  push ebx 
005dacb5  call dword ptr [ecx + 0x34] 
005dacb8  test eax, eax 
005dacba  jge 0x5daccb 
005dacbc  push 0x34 
005dacbe  push 0x40c8d8 
005dacc3  push ebx 
005dacc4  push eax 
005dacc5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005daccb  mov edx, dword ptr [esi] 
005daccd  push 0x40c928 
005dacd2  push 0 
005dacd4  push 4 
005dacd6  push esi 
005dacd7  call dword ptr [edx + 0x320] 
005dacdd  mov ebx, dword ptr [0x5ea358] 
005dace3  push eax 
005dace4  lea eax, [ebp - 0x70] 
005dace7  push eax 
005dace8  call ebx 
005dacea  push eax 
005daceb  lea ecx, [ebp - 0xa0] 
005dacf1  push ecx 
005dacf2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dacf8  add esp, 0x10 
005dacfb  push eax 
005dacfc  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dad02  push eax 
005dad03  lea edx, [ebp - 0x74] 
005dad06  push edx 
005dad07  call ebx 
005dad09  mov ecx, dword ptr [ebp - 0x6c] 
005dad0c  lea edx, [ebp - 0x78] 
005dad0f  push edx 
005dad10  lea edx, [ebp - 0xd0] 
005dad16  push edx 
005dad17  lea edx, [ebp - 0xc0] 
005dad1d  push edx 
005dad1e  lea edx, [ebp - 0xb0] 
005dad24  push edx 
005dad25  mov dword ptr [ebp - 0x6c], 0 
005dad2c  mov dword ptr [ebp - 0xc8], ecx 
005dad32  mov dword ptr [ebp - 0xd0], 9 
005dad3c  mov dword ptr [ebp - 0xb8], 0x80020004 
005dad46  mov dword ptr [ebp - 0xc0], 0xa 
005dad50  mov dword ptr [ebp - 0xa8], 0xf 
005dad5a  mov dword ptr [ebp - 0xb0], 2 
005dad64  mov ecx, dword ptr [eax] 
005dad66  push eax 
005dad67  mov dword ptr [ebp - 0x110], eax 
005dad6d  call dword ptr [ecx + 0x2c] 
005dad70  test eax, eax 
005dad72  jge 0x5dad89 
005dad74  mov ecx, dword ptr [ebp - 0x110] 
005dad7a  push 0x2c 
005dad7c  push 0x40c928 
005dad81  push ecx 
005dad82  push eax 
005dad83  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dad89  mov eax, dword ptr [ebp - 0x78] 
005dad8c  push eax 
005dad8d  lea edx, [ebp - 0x58] 
005dad90  push edx 
005dad91  mov dword ptr [ebp - 0x78], 0 
005dad98  call dword ptr [0x5ea478] __vbaVarSetObj
005dad9e  lea eax, [ebp - 0x60] 
005dada1  push eax 
005dada2  lea ecx, [ebp - 0x5c] 
005dada5  push ecx 
005dada6  push 2 
005dada8  call dword ptr [0x5ea484] __vbaFreeStrList
005dadae  add esp, 0xc 
005dadb1  lea edx, [ebp - 0x74] 
005dadb4  push edx 
005dadb5  lea eax, [ebp - 0x70] 
005dadb8  push eax 
005dadb9  push 2 
005dadbb  call dword ptr [0x5ea300] __vbaFreeObjList
005dadc1  add esp, 0xc 
005dadc4  lea ecx, [ebp - 0xd0] 
005dadca  push ecx 
005dadcb  lea edx, [ebp - 0xc0] 
005dadd1  push edx 
005dadd2  lea eax, [ebp - 0xb0] 
005dadd8  push eax 
005dadd9  lea ecx, [ebp - 0xa0] 
005daddf  push ecx 
005dade0  lea edx, [ebp - 0x90] 
005dade6  push edx 
005dade7  push 5 
005dade9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dadef  mov eax, dword ptr [0x5e136c] 
005dadf4  add esp, 0x18 
005dadf7  test eax, eax 
005dadf9  jne 0x5dae0b 
005dadfb  push 0x5e136c 
005dae00  push 0x40c8e8 
005dae05  call dword ptr [0x5ea460] __vbaNew2
005dae0b  mov eax, dword ptr [0x5e136c] 
005dae10  xor ecx, ecx 
005dae12  mov cx, word ptr [0x5e0088] 
005dae19  push 0x40c93c 
005dae1e  mov dword ptr [ebp - 0x108], eax 
005dae24  push ecx 
005dae25  call dword ptr [0x5ea2b8] __vbaStrI2
005dae2b  mov edx, eax 
005dae2d  lea ecx, [ebp - 0x5c] 
005dae30  call edi 
005dae32  push eax 
005dae33  call dword ptr [0x5ea318] __vbaStrCat
005dae39  mov edx, eax 
005dae3b  lea ecx, [ebp - 0x60] 
005dae3e  call edi 
005dae40  push eax 
005dae41  push 0x40c960 
005dae46  call dword ptr [0x5ea318] __vbaStrCat
005dae4c  mov edx, dword ptr [ebp - 0x108] 
005dae52  mov dword ptr [ebp - 0x88], eax 
005dae58  lea eax, [ebp - 0x6c] 
005dae5b  push eax 
005dae5c  lea ecx, [ebp - 0x34] 
005dae5f  mov dword ptr [ebp - 0x90], 8 
005dae69  mov edi, dword ptr [edx] 
005dae6b  push ecx 
005dae6c  call dword ptr [0x5ea450] __vbaI2Var
005dae72  mov ecx, dword ptr [ebp - 0x8c] 
005dae78  push eax 
005dae79  mov eax, dword ptr [ebp - 0x90] 
005dae7f  sub esp, 0x10 
005dae82  mov edx, esp 
005dae84  mov dword ptr [edx], eax 
005dae86  mov eax, dword ptr [ebp - 0x88] 
005dae8c  mov dword ptr [edx + 4], ecx 
005dae8f  mov ecx, dword ptr [ebp - 0x84] 
005dae95  mov dword ptr [edx + 8], eax 
005dae98  mov dword ptr [edx + 0xc], ecx 
005dae9b  mov edx, dword ptr [ebp - 0x108] 
005daea1  push edx 
005daea2  call dword ptr [edi + 0x34] 
005daea5  test eax, eax 
005daea7  jge 0x5daebe 
005daea9  mov ecx, dword ptr [ebp - 0x108] 
005daeaf  push 0x34 
005daeb1  push 0x40c8d8 
005daeb6  push ecx 
005daeb7  push eax 
005daeb8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005daebe  mov edx, dword ptr [esi] 
005daec0  push 0x40c928 
005daec5  push 0 
005daec7  push 4 
005daec9  push esi 
005daeca  call dword ptr [edx + 0x320] 
005daed0  push eax 
005daed1  lea eax, [ebp - 0x70] 
005daed4  push eax 
005daed5  call ebx 
005daed7  push eax 
005daed8  lea ecx, [ebp - 0xa0] 
005daede  push ecx 
005daedf  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005daee5  add esp, 0x10 
005daee8  push eax 
005daee9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005daeef  push eax 
005daef0  lea edx, [ebp - 0x74] 
005daef3  push edx 
005daef4  call ebx 
005daef6  lea ecx, [ebp - 0x78] 
005daef9  push ecx 
005daefa  lea edx, [ebp - 0xd0] 
005daf00  push edx 
005daf01  mov edi, eax 
005daf03  mov eax, dword ptr [ebp - 0x6c] 
005daf06  lea ecx, [ebp - 0xc0] 
005daf0c  push ecx 
005daf0d  lea edx, [ebp - 0xb0] 
005daf13  push edx 
005daf14  mov dword ptr [ebp - 0x6c], 0 
005daf1b  mov dword ptr [ebp - 0xc8], eax 
005daf21  mov dword ptr [ebp - 0xd0], 9 
005daf2b  mov dword ptr [ebp - 0xb8], 0x80020004 
005daf35  mov dword ptr [ebp - 0xc0], 0xa 
005daf3f  mov dword ptr [ebp - 0xa8], 0x10 
005daf49  mov dword ptr [ebp - 0xb0], 2 
005daf53  mov eax, dword ptr [edi] 
005daf55  push edi 
005daf56  call dword ptr [eax + 0x2c] 
005daf59  test eax, eax 
005daf5b  jge 0x5daf6c 
005daf5d  push 0x2c 
005daf5f  push 0x40c928 
005daf64  push edi 
005daf65  push eax 
005daf66  call dword ptr [0x5ea324] __vbaHresultCheckObj
005daf6c  mov eax, dword ptr [ebp - 0x78] 
005daf6f  push eax 
005daf70  lea eax, [ebp - 0x58] 
005daf73  push eax 
005daf74  mov dword ptr [ebp - 0x78], 0 
005daf7b  call dword ptr [0x5ea478] __vbaVarSetObj
005daf81  lea ecx, [ebp - 0x60] 
005daf84  push ecx 
005daf85  lea edx, [ebp - 0x5c] 
005daf88  push edx 
005daf89  push 2 
005daf8b  call dword ptr [0x5ea484] __vbaFreeStrList
005daf91  add esp, 0xc 
005daf94  lea eax, [ebp - 0x74] 
005daf97  push eax 
005daf98  lea ecx, [ebp - 0x70] 
005daf9b  push ecx 
005daf9c  push 2 
005daf9e  call dword ptr [0x5ea300] __vbaFreeObjList
005dafa4  add esp, 0xc 
005dafa7  lea edx, [ebp - 0xd0] 
005dafad  push edx 
005dafae  lea eax, [ebp - 0xc0] 
005dafb4  push eax 
005dafb5  lea ecx, [ebp - 0xb0] 
005dafbb  push ecx 
005dafbc  lea edx, [ebp - 0xa0] 
005dafc2  push edx 
005dafc3  lea eax, [ebp - 0x90] 
005dafc9  push eax 
005dafca  push 5 
005dafcc  call dword ptr [0x5ea2f0] __vbaFreeVarList
005dafd2  mov ecx, dword ptr [esi] 
005dafd4  add esp, 0x18 
005dafd7  push esi 
005dafd8  call dword ptr [ecx + 0x31c] 
005dafde  push eax 
005dafdf  lea edx, [ebp - 0x80] 
005dafe2  push edx 
005dafe3  call ebx 
005dafe5  push 0x40c928 
005dafea  push 0 
005dafec  push 4 
005dafee  mov edi, eax 
005daff0  mov eax, dword ptr [esi] 
005daff2  push esi 
005daff3  call dword ptr [eax + 0x320] 
005daff9  push eax 
005daffa  lea ecx, [ebp - 0x6c] 
005daffd  push ecx 
005daffe  call ebx 
005db000  push eax 
005db001  lea edx, [ebp - 0x90] 
005db007  push edx 
005db008  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005db00e  add esp, 0x10 
005db011  push eax 
005db012  call dword ptr [0x5ea3d4] __vbaCastObjVar
005db018  push eax 
005db019  lea eax, [ebp - 0x70] 
005db01c  push eax 
005db01d  call ebx 
005db01f  mov esi, eax 
005db021  lea edx, [ebp - 0x74] 
005db024  push edx 
005db025  lea eax, [ebp - 0xa0] 
005db02b  push eax 
005db02c  mov dword ptr [ebp - 0x98], 0xf 
005db036  mov dword ptr [ebp - 0xa0], 2 
005db040  mov ecx, dword ptr [esi] 
005db042  push esi 
005db043  call dword ptr [ecx + 0x24] 
005db046  test eax, eax 
005db048  jge 0x5db059 
005db04a  push 0x24 
005db04c  push 0x40c928 
005db051  push esi 
005db052  push eax 
005db053  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db059  mov eax, dword ptr [ebp - 0x74] 
005db05c  mov ecx, dword ptr [eax] 
005db05e  lea edx, [ebp - 0x78] 
005db061  push edx 
005db062  push eax 
005db063  mov esi, eax 
005db065  call dword ptr [ecx + 0x34] 
005db068  test eax, eax 
005db06a  jge 0x5db07b 
005db06c  push 0x34 
005db06e  push 0x40c970 
005db073  push esi 
005db074  push eax 
005db075  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db07b  mov eax, dword ptr [ebp - 0x78] 
005db07e  push eax 
005db07f  lea eax, [ebp - 0x7c] 
005db082  mov dword ptr [ebp - 0x78], 0 
005db089  mov esi, dword ptr [edi] 
005db08b  push eax 
005db08c  call ebx 
005db08e  push eax 
005db08f  push edi 
005db090  call dword ptr [esi + 0x5c] 
005db093  test eax, eax 
005db095  jge 0x5db0a6 
005db097  push 0x5c 
005db099  push 0x40c980 
005db09e  push edi 
005db09f  push eax 
005db0a0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005db0a6  lea ecx, [ebp - 0x80] 
005db0a9  push ecx 
005db0aa  lea edx, [ebp - 0x7c] 
005db0ad  push edx 
005db0ae  lea eax, [ebp - 0x74] 
005db0b1  push eax 
005db0b2  lea ecx, [ebp - 0x70] 
005db0b5  push ecx 
005db0b6  lea edx, [ebp - 0x6c] 
005db0b9  push edx 
005db0ba  push 5 
005db0bc  call dword ptr [0x5ea300] __vbaFreeObjList
005db0c2  add esp, 0x18 
005db0c5  lea eax, [ebp - 0xa0] 
005db0cb  push eax 
005db0cc  lea ecx, [ebp - 0x90] 
005db0d2  push ecx 
005db0d3  push 2 
005db0d5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005db0db  add esp, 0xc 
005db0de  mov dword ptr [ebp - 4], 0 
005db0e5  wait  
005db0e6  push 0x5db197 
005db0eb  jmp 0x5db15a 
005db0ed  lea edx, [ebp - 0x68] 
005db0f0  push edx 
005db0f1  lea eax, [ebp - 0x64] 
005db0f4  push eax 
005db0f5  lea ecx, [ebp - 0x60] 
005db0f8  push ecx 
005db0f9  lea edx, [ebp - 0x5c] 
005db0fc  push edx 
005db0fd  push 4 
005db0ff  call dword ptr [0x5ea484] __vbaFreeStrList
005db105  add esp, 0x14 
005db108  lea eax, [ebp - 0x80] 
005db10b  push eax 
005db10c  lea ecx, [ebp - 0x7c] 
005db10f  push ecx 
005db110  lea edx, [ebp - 0x78] 
005db113  push edx 
005db114  lea eax, [ebp - 0x74] 
005db117  push eax 
005db118  lea ecx, [ebp - 0x70] 
005db11b  push ecx 
005db11c  lea edx, [ebp - 0x6c] 
005db11f  push edx 
005db120  push 6 
005db122  call dword ptr [0x5ea300] __vbaFreeObjList
005db128  add esp, 0x1c 
005db12b  lea eax, [ebp - 0xd0] 
005db131  push eax 
005db132  lea ecx, [ebp - 0xc0] 
005db138  push ecx 
005db139  lea edx, [ebp - 0xb0] 
005db13f  push edx 
005db140  lea eax, [ebp - 0xa0] 
005db146  push eax 
005db147  lea ecx, [ebp - 0x90] 
005db14d  push ecx 
005db14e  push 5 
005db150  call dword ptr [0x5ea2f0] __vbaFreeVarList
005db156  add esp, 0x18 
005db159  ret  
005db15a  lea edx, [ebp - 0x15c] 
005db160  push edx 
005db161  lea eax, [ebp - 0x14c] 
005db167  push eax 
005db168  lea ecx, [ebp - 0x13c] 
005db16e  push ecx 
005db16f  lea edx, [ebp - 0x12c] 
005db175  push edx 
005db176  push 4 
005db178  call dword ptr [0x5ea2f0] __vbaFreeVarList
005db17e  mov esi, dword ptr [0x5ea2d8] 
005db184  add esp, 0x14 
005db187  lea ecx, [ebp - 0x34] 
005db18a  call esi 
005db18c  lea ecx, [ebp - 0x44] 
005db18f  call esi 
005db191  lea ecx, [ebp - 0x58] 
005db194  jmp esi 
005db196  ret  
005db197  mov eax, dword ptr [ebp + 8] 
005db19a  mov ecx, dword ptr [eax] 
005db19c  push eax 
005db19d  call dword ptr [ecx + 8] 
005db1a0  mov ecx, dword ptr [ebp - 0x14] 
005db1a3  mov eax, dword ptr [ebp - 4] 
005db1a6  pop edi 
005db1a7  pop esi 
005db1a8  mov dword ptr fs:[0], ecx 
005db1af  pop ebx 
005db1b0  mov esp, ebp 
005db1b2  pop ebp 
005db1b3  ret 4 
005db1b6  call dword ptr [0x5ea458] __vbaErrorOverflow
005db1bc  nop  
005db1bd  nop  
005db1be  nop  
005db1bf  nop  
