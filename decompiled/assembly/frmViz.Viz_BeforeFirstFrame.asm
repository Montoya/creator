005cb5e0  push ebp 
005cb5e1  mov ebp, esp 
005cb5e3  sub esp, 0xc 
005cb5e6  push 0x402376 
005cb5eb  mov eax, dword ptr fs:[0] 
005cb5f1  push eax 
005cb5f2  mov dword ptr fs:[0], esp 
005cb5f9  sub esp, 0x1d8 
005cb5ff  push ebx 
005cb600  push esi 
005cb601  mov esi, dword ptr [ebp + 8] 
005cb604  push edi 
005cb605  mov eax, esi 
005cb607  and esi, 0xfffffffe 
005cb60a  mov ecx, dword ptr [esi] 
005cb60c  mov dword ptr [ebp - 0xc], esp 
005cb60f  and eax, 1 
005cb612  mov dword ptr [ebp - 8], 0x4020f8 
005cb619  push esi 
005cb61a  mov dword ptr [ebp - 4], eax 
005cb61d  mov dword ptr [ebp + 8], esi 
005cb620  call dword ptr [ecx + 4] 
005cb623  mov eax, dword ptr [0x5e0588] 
005cb628  xor edi, edi 
005cb62a  cmp eax, edi 
005cb62c  mov dword ptr [ebp - 0x18], edi 
005cb62f  mov dword ptr [ebp - 0x1c], edi 
005cb632  mov dword ptr [ebp - 0x20], edi 
005cb635  mov dword ptr [ebp - 0x24], edi 
005cb638  mov dword ptr [ebp - 0x28], edi 
005cb63b  mov dword ptr [ebp - 0x2c], edi 
005cb63e  mov dword ptr [ebp - 0x30], edi 
005cb641  mov dword ptr [ebp - 0x40], edi 
005cb644  mov dword ptr [ebp - 0x50], edi 
005cb647  mov dword ptr [ebp - 0x60], edi 
005cb64a  mov dword ptr [ebp - 0x70], edi 
005cb64d  mov dword ptr [ebp - 0x80], edi 
005cb650  mov dword ptr [ebp - 0xb0], edi 
005cb656  mov dword ptr [ebp - 0x144], edi 
005cb65c  mov dword ptr [ebp - 0x148], edi 
005cb662  mov dword ptr [ebp - 0x14c], edi 
005cb668  mov dword ptr [ebp - 0x150], edi 
005cb66e  mov dword ptr [ebp - 0x154], edi 
005cb674  mov dword ptr [ebp - 0x158], edi 
005cb67a  mov dword ptr [ebp - 0x15c], edi 
005cb680  mov dword ptr [ebp - 0x160], edi 
005cb686  mov dword ptr [ebp - 0x1a4], edi 
005cb68c  jne 0x5cb69e 
005cb68e  push 0x5e0588 
005cb693  push 0x4090f8 
005cb698  call dword ptr [0x5ea460] __vbaNew2
005cb69e  mov ebx, dword ptr [0x5e0588] 
005cb6a4  mov edx, dword ptr [ebx] 
005cb6a6  lea eax, [ebp - 0x144] 
005cb6ac  push eax 
005cb6ad  push ebx 
005cb6ae  call dword ptr [edx + 0x70] 
005cb6b1  cmp eax, edi 
005cb6b3  jge 0x5cb6c4 
005cb6b5  push 0x70 
005cb6b7  push 0x40cc6c 
005cb6bc  push ebx 
005cb6bd  push eax 
005cb6be  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb6c4  mov eax, dword ptr [0x5e0588] 
005cb6c9  cmp eax, edi 
005cb6cb  jne 0x5cb6e2 
005cb6cd  push 0x5e0588 
005cb6d2  push 0x4090f8 
005cb6d7  call dword ptr [0x5ea460] __vbaNew2
005cb6dd  mov eax, dword ptr [0x5e0588] 
005cb6e2  mov ecx, dword ptr [eax] 
005cb6e4  push edi 
005cb6e5  push 0x80010005 
005cb6ea  push eax 
005cb6eb  call dword ptr [ecx + 0x34c] 
005cb6f1  mov ebx, dword ptr [0x5ea358] 
005cb6f7  push eax 
005cb6f8  lea edx, [ebp - 0x1c] 
005cb6fb  push edx 
005cb6fc  call ebx 
005cb6fe  push eax 
005cb6ff  lea eax, [ebp - 0x50] 
005cb702  push eax 
005cb703  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cb709  add esp, 0x10 
005cb70c  mov edi, dword ptr [esi] 
005cb70e  lea edx, [ebp - 0x148] 
005cb714  push edx 
005cb715  sub esp, 0x10 
005cb718  mov edx, esp 
005cb71a  mov ecx, 3 
005cb71f  mov dword ptr [edx], ecx 
005cb721  mov dword ptr [ebp - 0x90], ecx 
005cb727  mov ecx, dword ptr [ebp - 0x9c] 
005cb72d  mov dword ptr [edx + 4], ecx 
005cb730  mov eax, 1 
005cb735  mov dword ptr [edx + 8], eax 
005cb738  mov eax, dword ptr [ebp - 0x94] 
005cb73e  mov dword ptr [edx + 0xc], eax 
005cb741  mov edx, dword ptr [ebp - 0x90] 
005cb747  mov eax, dword ptr [ebp - 0x8c] 
005cb74d  sub esp, 0x10 
005cb750  mov ecx, esp 
005cb752  mov dword ptr [ecx], edx 
005cb754  mov edx, dword ptr [ebp - 0x84] 
005cb75a  mov dword ptr [ecx + 4], eax 
005cb75d  mov eax, 3 
005cb762  mov dword ptr [ecx + 8], eax 
005cb765  lea eax, [ebp - 0x50] 
005cb768  push eax 
005cb769  mov dword ptr [ecx + 0xc], edx 
005cb76c  call dword ptr [0x5ea3e0] __vbaR4Var
005cb772  push ecx 
005cb773  fstp dword ptr [esp] 
005cb776  push esi 
005cb777  call dword ptr [edi + 0x2dc] 
005cb77d  test eax, eax 
005cb77f  jge 0x5cb793 
005cb781  push 0x2dc 
005cb786  push 0x40cc6c 
005cb78b  push esi 
005cb78c  push eax 
005cb78d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb793  mov eax, dword ptr [0x5e0614] 
005cb798  test eax, eax 
005cb79a  jne 0x5cb7ac 
005cb79c  push 0x5e0614 
005cb7a1  push 0x4039a8 
005cb7a6  call dword ptr [0x5ea460] __vbaNew2
005cb7ac  mov edi, dword ptr [0x5e0614] 
005cb7b2  mov ecx, dword ptr [edi] 
005cb7b4  lea edx, [ebp - 0x14c] 
005cb7ba  push edx 
005cb7bb  push edi 
005cb7bc  call dword ptr [ecx + 0x80] 
005cb7c2  test eax, eax 
005cb7c4  jge 0x5cb7d8 
005cb7c6  push 0x80 
005cb7cb  push 0x40e15c 
005cb7d0  push edi 
005cb7d1  push eax 
005cb7d2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb7d8  mov eax, dword ptr [0x5e0588] 
005cb7dd  test eax, eax 
005cb7df  jne 0x5cb7f1 
005cb7e1  push 0x5e0588 
005cb7e6  push 0x4090f8 
005cb7eb  call dword ptr [0x5ea460] __vbaNew2
005cb7f1  mov edi, dword ptr [0x5e0588] 
005cb7f7  mov eax, dword ptr [edi] 
005cb7f9  lea ecx, [ebp - 0x150] 
005cb7ff  push ecx 
005cb800  push edi 
005cb801  call dword ptr [eax + 0x78] 
005cb804  test eax, eax 
005cb806  jge 0x5cb817 
005cb808  push 0x78 
005cb80a  push 0x40cc6c 
005cb80f  push edi 
005cb810  push eax 
005cb811  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb817  mov eax, dword ptr [0x5e0588] 
005cb81c  test eax, eax 
005cb81e  jne 0x5cb835 
005cb820  push 0x5e0588 
005cb825  push 0x4090f8 
005cb82a  call dword ptr [0x5ea460] __vbaNew2
005cb830  mov eax, dword ptr [0x5e0588] 
005cb835  mov edx, dword ptr [eax] 
005cb837  push 0 
005cb839  push 0x80010006 
005cb83e  push eax 
005cb83f  call dword ptr [edx + 0x34c] 
005cb845  push eax 
005cb846  lea eax, [ebp - 0x20] 
005cb849  push eax 
005cb84a  call ebx 
005cb84c  push eax 
005cb84d  lea ecx, [ebp - 0x70] 
005cb850  push ecx 
005cb851  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cb857  add esp, 0x10 
005cb85a  mov edi, dword ptr [esi] 
005cb85c  lea edx, [ebp - 0x154] 
005cb862  push edx 
005cb863  sub esp, 0x10 
005cb866  mov edx, esp 
005cb868  mov ecx, 3 
005cb86d  mov dword ptr [edx], ecx 
005cb86f  mov dword ptr [ebp - 0xc0], ecx 
005cb875  mov ecx, dword ptr [ebp - 0xcc] 
005cb87b  mov dword ptr [edx + 4], ecx 
005cb87e  mov eax, 1 
005cb883  mov dword ptr [edx + 8], eax 
005cb886  mov eax, dword ptr [ebp - 0xc4] 
005cb88c  mov dword ptr [edx + 0xc], eax 
005cb88f  mov edx, dword ptr [ebp - 0xc0] 
005cb895  mov eax, dword ptr [ebp - 0xbc] 
005cb89b  sub esp, 0x10 
005cb89e  mov ecx, esp 
005cb8a0  mov dword ptr [ecx], edx 
005cb8a2  mov edx, dword ptr [ebp - 0xb4] 
005cb8a8  mov dword ptr [ecx + 4], eax 
005cb8ab  mov eax, 3 
005cb8b0  mov dword ptr [ecx + 8], eax 
005cb8b3  lea eax, [ebp - 0x70] 
005cb8b6  push eax 
005cb8b7  mov dword ptr [ecx + 0xc], edx 
005cb8ba  call dword ptr [0x5ea3e0] __vbaR4Var
005cb8c0  push ecx 
005cb8c1  fstp dword ptr [esp] 
005cb8c4  push esi 
005cb8c5  call dword ptr [edi + 0x2e0] 
005cb8cb  test eax, eax 
005cb8cd  jge 0x5cb8e1 
005cb8cf  push 0x2e0 
005cb8d4  push 0x40cc6c 
005cb8d9  push esi 
005cb8da  push eax 
005cb8db  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb8e1  mov eax, dword ptr [0x5e0614] 
005cb8e6  test eax, eax 
005cb8e8  jne 0x5cb8fa 
005cb8ea  push 0x5e0614 
005cb8ef  push 0x4039a8 
005cb8f4  call dword ptr [0x5ea460] __vbaNew2
005cb8fa  mov edi, dword ptr [0x5e0614] 
005cb900  mov ecx, dword ptr [edi] 
005cb902  lea edx, [ebp - 0x158] 
005cb908  push edx 
005cb909  push edi 
005cb90a  call dword ptr [ecx + 0x88] 
005cb910  test eax, eax 
005cb912  jge 0x5cb926 
005cb914  push 0x88 
005cb919  push 0x40e15c 
005cb91e  push edi 
005cb91f  push eax 
005cb920  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb926  mov edx, dword ptr [esi] 
005cb928  lea edi, [ebp - 0x15c] 
005cb92e  push edi 
005cb92f  sub esp, 0x10 
005cb932  mov edi, esp 
005cb934  mov ecx, 3 
005cb939  mov dword ptr [edi], ecx 
005cb93b  mov ecx, dword ptr [ebp - 0xec] 
005cb941  mov dword ptr [edi + 4], ecx 
005cb944  mov eax, 1 
005cb949  mov dword ptr [edi + 8], eax 
005cb94c  mov eax, dword ptr [ebp - 0xe4] 
005cb952  mov dword ptr [edi + 0xc], eax 
005cb955  sub esp, 0x10 
005cb958  mov ecx, esp 
005cb95a  mov eax, 3 
005cb95f  mov dword ptr [ecx], eax 
005cb961  mov eax, dword ptr [ebp - 0xdc] 
005cb967  mov dword ptr [ecx + 4], eax 
005cb96a  mov eax, 3 
005cb96f  mov dword ptr [ecx + 8], eax 
005cb972  mov eax, dword ptr [ebp - 0xd4] 
005cb978  push 0x437a0000 
005cb97d  push esi 
005cb97e  mov dword ptr [ecx + 0xc], eax 
005cb981  call dword ptr [edx + 0x2dc] 
005cb987  test eax, eax 
005cb989  jge 0x5cb99d 
005cb98b  push 0x2dc 
005cb990  push 0x40cc6c 
005cb995  push esi 
005cb996  push eax 
005cb997  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cb99d  mov eax, dword ptr [0x5e0614] 
005cb9a2  test eax, eax 
005cb9a4  jne 0x5cb9b6 
005cb9a6  push 0x5e0614 
005cb9ab  push 0x4039a8 
005cb9b0  call dword ptr [0x5ea460] __vbaNew2
005cb9b6  mov ecx, dword ptr [0x5e0614] 
005cb9bc  mov edx, dword ptr [esi] 
005cb9be  mov dword ptr [ebp - 0x19c], ecx 
005cb9c4  lea edi, [ebp - 0x160] 
005cb9ca  push edi 
005cb9cb  sub esp, 0x10 
005cb9ce  mov edi, esp 
005cb9d0  mov ecx, 3 
005cb9d5  mov dword ptr [edi], ecx 
005cb9d7  mov dword ptr [ebp - 0x100], ecx 
005cb9dd  mov ecx, dword ptr [ebp - 0x10c] 
005cb9e3  mov dword ptr [edi + 4], ecx 
005cb9e6  mov eax, 1 
005cb9eb  mov dword ptr [edi + 8], eax 
005cb9ee  mov eax, dword ptr [ebp - 0x104] 
005cb9f4  mov dword ptr [edi + 0xc], eax 
005cb9f7  mov eax, dword ptr [ebp - 0x100] 
005cb9fd  sub esp, 0x10 
005cba00  mov ecx, esp 
005cba02  mov dword ptr [ecx], eax 
005cba04  mov eax, dword ptr [ebp - 0xfc] 
005cba0a  mov dword ptr [ecx + 4], eax 
005cba0d  mov eax, 3 
005cba12  mov dword ptr [ecx + 8], eax 
005cba15  mov eax, dword ptr [ebp - 0xf4] 
005cba1b  push 0x43480000 
005cba20  push esi 
005cba21  mov dword ptr [ecx + 0xc], eax 
005cba24  call dword ptr [edx + 0x2e0] 
005cba2a  test eax, eax 
005cba2c  jge 0x5cba40 
005cba2e  push 0x2e0 
005cba33  push 0x40cc6c 
005cba38  push esi 
005cba39  push eax 
005cba3a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cba40  fld dword ptr [ebp - 0x154] 
005cba46  mov ecx, dword ptr [ebp - 0x160] 
005cba4c  cmp dword ptr [0x5e0000], 0 
005cba53  jne 0x5cba5d 
005cba55  fdiv dword ptr [0x402078] 
005cba5b  jmp 0x5cba68 
005cba5d  push dword ptr [0x402078] 
005cba63  call 0x402388 
005cba68  mov edx, dword ptr [ebp - 0x15c] 
005cba6e  mov edi, dword ptr [0x5ea4c0] 
005cba74  mov dword ptr [ebp - 0x138], ecx 
005cba7a  mov dword ptr [ebp - 0x128], edx 
005cba80  fld dword ptr [ebp - 0x158] 
005cba86  cmp dword ptr [0x5e0000], 0 
005cba8d  jne 0x5cba97 
005cba8f  fdiv dword ptr [0x402078] 
005cba95  jmp 0x5cbaa2 
005cba97  push dword ptr [0x402078] 
005cba9d  call 0x402388 
005cbaa2  fsubp st(1) 
005cbaa4  fnstsw ax 
005cbaa6  test al, 0xd 
005cbaa8  jne 0x5cc922 
005cbaae  call edi 
005cbab0  movsx eax, ax 
005cbab3  mov dword ptr [ebp - 0x1b8], eax 
005cbab9  mov ecx, dword ptr [ebp - 0x144] 
005cbabf  mov dword ptr [ebp - 0x78], ecx 
005cbac2  fild dword ptr [ebp - 0x1b8] 
005cbac8  mov dword ptr [ebp - 0x80], 4 
005cbacf  fstp qword ptr [ebp - 0x1c0] 
005cbad5  fld dword ptr [ebp - 0x150] 
005cbadb  fild dword ptr [0x5e01b0] 
005cbae1  fstp qword ptr [ebp - 0x1c8] 
005cbae7  fadd qword ptr [ebp - 0x1c8] 
005cbaed  fadd qword ptr [ebp - 0x1c0] 
005cbaf3  fstp qword ptr [ebp - 0x118] 
005cbaf9  fnstsw ax 
005cbafb  test al, 0xd 
005cbafd  jne 0x5cc922 
005cbb03  fld dword ptr [ebp - 0x148] 
005cbb09  cmp dword ptr [0x5e0000], 0 
005cbb10  jne 0x5cbb1a 
005cbb12  fdiv dword ptr [0x402078] 
005cbb18  jmp 0x5cbb25 
005cbb1a  push dword ptr [0x402078] 
005cbb20  call 0x402388 
005cbb25  fld dword ptr [ebp - 0x14c] 
005cbb2b  cmp dword ptr [0x5e0000], 0 
005cbb32  jne 0x5cbb3c 
005cbb34  fdiv dword ptr [0x402078] 
005cbb3a  jmp 0x5cbb47 
005cbb3c  push dword ptr [0x402078] 
005cbb42  call 0x402388 
005cbb47  fsubp st(1) 
005cbb49  fnstsw ax 
005cbb4b  test al, 0xd 
005cbb4d  jne 0x5cc922 
005cbb53  call edi 
005cbb55  mov edx, dword ptr [ebp - 0x19c] 
005cbb5b  mov word ptr [ebp - 0xa8], ax 
005cbb62  sub esp, 0x10 
005cbb65  mov ecx, esp 
005cbb67  mov eax, 4 
005cbb6c  mov dword ptr [ecx], eax 
005cbb6e  mov eax, dword ptr [ebp - 0x138] 
005cbb74  mov dword ptr [ebp - 0xb0], 2 
005cbb7e  mov edi, dword ptr [edx] 
005cbb80  mov edx, dword ptr [ebp - 0x13c] 
005cbb86  mov dword ptr [ecx + 4], edx 
005cbb89  mov edx, dword ptr [ebp - 0x134] 
005cbb8f  mov dword ptr [ecx + 8], eax 
005cbb92  mov dword ptr [ecx + 0xc], edx 
005cbb95  mov edx, dword ptr [ebp - 0x12c] 
005cbb9b  sub esp, 0x10 
005cbb9e  mov ecx, esp 
005cbba0  mov eax, 4 
005cbba5  mov dword ptr [ecx], eax 
005cbba7  mov eax, dword ptr [ebp - 0x128] 
005cbbad  mov dword ptr [ecx + 4], edx 
005cbbb0  mov edx, dword ptr [ebp - 0x124] 
005cbbb6  mov dword ptr [ecx + 8], eax 
005cbbb9  mov dword ptr [ecx + 0xc], edx 
005cbbbc  mov edx, dword ptr [ebp - 0x11c] 
005cbbc2  sub esp, 0x10 
005cbbc5  mov ecx, esp 
005cbbc7  mov eax, 5 
005cbbcc  mov dword ptr [ecx], eax 
005cbbce  mov eax, dword ptr [ebp - 0x118] 
005cbbd4  mov dword ptr [ecx + 4], edx 
005cbbd7  mov edx, dword ptr [ebp - 0x114] 
005cbbdd  mov dword ptr [ecx + 8], eax 
005cbbe0  lea eax, [ebp - 0x80] 
005cbbe3  push eax 
005cbbe4  mov dword ptr [ecx + 0xc], edx 
005cbbe7  push 0x5e01a0 
005cbbec  lea ecx, [ebp - 0x40] 
005cbbef  push ecx 
005cbbf0  call dword ptr [0x5ea4b0] __vbaVarAdd
005cbbf6  push eax 
005cbbf7  lea edx, [ebp - 0xb0] 
005cbbfd  push edx 
005cbbfe  lea eax, [ebp - 0x60] 
005cbc01  push eax 
005cbc02  call dword ptr [0x5ea4b0] __vbaVarAdd
005cbc08  push eax 
005cbc09  call dword ptr [0x5ea3e0] __vbaR4Var
005cbc0f  push ecx 
005cbc10  mov dword ptr [ebp - 0x1cc], edi 
005cbc16  fstp dword ptr [esp] 
005cbc19  mov edi, dword ptr [ebp - 0x19c] 
005cbc1f  mov ecx, dword ptr [ebp - 0x1cc] 
005cbc25  push edi 
005cbc26  call dword ptr [ecx + 0x2a4] 
005cbc2c  test eax, eax 
005cbc2e  jge 0x5cbc42 
005cbc30  push 0x2a4 
005cbc35  push 0x40e15c 
005cbc3a  push edi 
005cbc3b  push eax 
005cbc3c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cbc42  lea edx, [ebp - 0x20] 
005cbc45  push edx 
005cbc46  lea eax, [ebp - 0x1c] 
005cbc49  push eax 
005cbc4a  push 2 
005cbc4c  call dword ptr [0x5ea300] __vbaFreeObjList
005cbc52  add esp, 0xc 
005cbc55  lea ecx, [ebp - 0x60] 
005cbc58  push ecx 
005cbc59  lea edx, [ebp - 0x70] 
005cbc5c  push edx 
005cbc5d  lea eax, [ebp - 0x40] 
005cbc60  push eax 
005cbc61  lea ecx, [ebp - 0x50] 
005cbc64  push ecx 
005cbc65  push 4 
005cbc67  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cbc6d  mov eax, dword ptr [0x5e0588] 
005cbc72  add esp, 0x14 
005cbc75  test eax, eax 
005cbc77  jne 0x5cbc89 
005cbc79  push 0x5e0588 
005cbc7e  push 0x4090f8 
005cbc83  call dword ptr [0x5ea460] __vbaNew2
005cbc89  mov edi, dword ptr [0x5e0588] 
005cbc8f  mov edx, dword ptr [edi] 
005cbc91  lea eax, [ebp - 0x144] 
005cbc97  push eax 
005cbc98  push edi 
005cbc99  call dword ptr [edx + 0x70] 
005cbc9c  test eax, eax 
005cbc9e  jge 0x5cbcaf 
005cbca0  push 0x70 
005cbca2  push 0x40cc6c 
005cbca7  push edi 
005cbca8  push eax 
005cbca9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cbcaf  mov eax, dword ptr [0x5e0588] 
005cbcb4  test eax, eax 
005cbcb6  jne 0x5cbccd 
005cbcb8  push 0x5e0588 
005cbcbd  push 0x4090f8 
005cbcc2  call dword ptr [0x5ea460] __vbaNew2
005cbcc8  mov eax, dword ptr [0x5e0588] 
005cbccd  mov ecx, dword ptr [eax] 
005cbccf  push 0 
005cbcd1  push 0x80010005 
005cbcd6  push eax 
005cbcd7  call dword ptr [ecx + 0x34c] 
005cbcdd  push eax 
005cbcde  lea edx, [ebp - 0x1c] 
005cbce1  push edx 
005cbce2  call ebx 
005cbce4  push eax 
005cbce5  lea eax, [ebp - 0x50] 
005cbce8  push eax 
005cbce9  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cbcef  add esp, 0x10 
005cbcf2  mov edi, dword ptr [esi] 
005cbcf4  lea edx, [ebp - 0x148] 
005cbcfa  push edx 
005cbcfb  sub esp, 0x10 
005cbcfe  mov ecx, 3 
005cbd03  mov dword ptr [ebp - 0x88], ecx 
005cbd09  mov dword ptr [ebp - 0x90], ecx 
005cbd0f  mov edx, esp 
005cbd11  mov dword ptr [edx], ecx 
005cbd13  mov ecx, dword ptr [ebp - 0x9c] 
005cbd19  mov dword ptr [edx + 4], ecx 
005cbd1c  mov eax, 1 
005cbd21  mov dword ptr [edx + 8], eax 
005cbd24  mov eax, dword ptr [ebp - 0x94] 
005cbd2a  mov dword ptr [edx + 0xc], eax 
005cbd2d  mov edx, dword ptr [ebp - 0x90] 
005cbd33  mov eax, dword ptr [ebp - 0x8c] 
005cbd39  sub esp, 0x10 
005cbd3c  mov ecx, esp 
005cbd3e  mov dword ptr [ecx], edx 
005cbd40  mov edx, dword ptr [ebp - 0x88] 
005cbd46  mov dword ptr [ecx + 4], eax 
005cbd49  mov eax, dword ptr [ebp - 0x84] 
005cbd4f  mov dword ptr [ecx + 8], edx 
005cbd52  mov dword ptr [ecx + 0xc], eax 
005cbd55  lea ecx, [ebp - 0x50] 
005cbd58  push ecx 
005cbd59  call dword ptr [0x5ea3e0] __vbaR4Var
005cbd5f  push ecx 
005cbd60  fstp dword ptr [esp] 
005cbd63  push esi 
005cbd64  call dword ptr [edi + 0x2dc] 
005cbd6a  test eax, eax 
005cbd6c  jge 0x5cbd80 
005cbd6e  push 0x2dc 
005cbd73  push 0x40cc6c 
005cbd78  push esi 
005cbd79  push eax 
005cbd7a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cbd80  mov eax, dword ptr [0x5e07c0] 
005cbd85  test eax, eax 
005cbd87  jne 0x5cbd99 
005cbd89  push 0x5e07c0 
005cbd8e  push 0x40373c 
005cbd93  call dword ptr [0x5ea460] __vbaNew2
005cbd99  mov edi, dword ptr [0x5e07c0] 
005cbd9f  mov edx, dword ptr [edi] 
005cbda1  lea eax, [ebp - 0x14c] 
005cbda7  push eax 
005cbda8  push edi 
005cbda9  call dword ptr [edx + 0x80] 
005cbdaf  test eax, eax 
005cbdb1  jge 0x5cbdc5 
005cbdb3  push 0x80 
005cbdb8  push 0x40eaf0 
005cbdbd  push edi 
005cbdbe  push eax 
005cbdbf  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cbdc5  mov eax, dword ptr [0x5e0588] 
005cbdca  test eax, eax 
005cbdcc  jne 0x5cbdde 
005cbdce  push 0x5e0588 
005cbdd3  push 0x4090f8 
005cbdd8  call dword ptr [0x5ea460] __vbaNew2
005cbdde  mov edi, dword ptr [0x5e0588] 
005cbde4  mov ecx, dword ptr [edi] 
005cbde6  lea edx, [ebp - 0x150] 
005cbdec  push edx 
005cbded  push edi 
005cbdee  call dword ptr [ecx + 0x78] 
005cbdf1  test eax, eax 
005cbdf3  jge 0x5cbe04 
005cbdf5  push 0x78 
005cbdf7  push 0x40cc6c 
005cbdfc  push edi 
005cbdfd  push eax 
005cbdfe  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cbe04  mov eax, dword ptr [0x5e0588] 
005cbe09  test eax, eax 
005cbe0b  jne 0x5cbe22 
005cbe0d  push 0x5e0588 
005cbe12  push 0x4090f8 
005cbe17  call dword ptr [0x5ea460] __vbaNew2
005cbe1d  mov eax, dword ptr [0x5e0588] 
005cbe22  mov ecx, dword ptr [eax] 
005cbe24  push 0 
005cbe26  push 0x80010006 
005cbe2b  push eax 
005cbe2c  call dword ptr [ecx + 0x34c] 
005cbe32  push eax 
005cbe33  lea edx, [ebp - 0x20] 
005cbe36  push edx 
005cbe37  call ebx 
005cbe39  push eax 
005cbe3a  lea eax, [ebp - 0x70] 
005cbe3d  push eax 
005cbe3e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cbe44  add esp, 0x10 
005cbe47  mov edi, dword ptr [esi] 
005cbe49  lea edx, [ebp - 0x154] 
005cbe4f  push edx 
005cbe50  sub esp, 0x10 
005cbe53  mov edx, esp 
005cbe55  mov ecx, 3 
005cbe5a  mov dword ptr [edx], ecx 
005cbe5c  mov dword ptr [ebp - 0xc0], ecx 
005cbe62  mov ecx, dword ptr [ebp - 0xcc] 
005cbe68  mov dword ptr [edx + 4], ecx 
005cbe6b  mov eax, 1 
005cbe70  mov dword ptr [edx + 8], eax 
005cbe73  mov eax, dword ptr [ebp - 0xc4] 
005cbe79  mov dword ptr [edx + 0xc], eax 
005cbe7c  mov edx, dword ptr [ebp - 0xc0] 
005cbe82  mov eax, dword ptr [ebp - 0xbc] 
005cbe88  sub esp, 0x10 
005cbe8b  mov ecx, esp 
005cbe8d  mov dword ptr [ecx], edx 
005cbe8f  mov edx, dword ptr [ebp - 0xb4] 
005cbe95  mov dword ptr [ecx + 4], eax 
005cbe98  mov eax, 3 
005cbe9d  mov dword ptr [ecx + 8], eax 
005cbea0  lea eax, [ebp - 0x70] 
005cbea3  push eax 
005cbea4  mov dword ptr [ecx + 0xc], edx 
005cbea7  call dword ptr [0x5ea3e0] __vbaR4Var
005cbead  push ecx 
005cbeae  fstp dword ptr [esp] 
005cbeb1  push esi 
005cbeb2  call dword ptr [edi + 0x2e0] 
005cbeb8  test eax, eax 
005cbeba  jge 0x5cbece 
005cbebc  push 0x2e0 
005cbec1  push 0x40cc6c 
005cbec6  push esi 
005cbec7  push eax 
005cbec8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cbece  mov eax, dword ptr [0x5e07c0] 
005cbed3  test eax, eax 
005cbed5  jne 0x5cbee7 
005cbed7  push 0x5e07c0 
005cbedc  push 0x40373c 
005cbee1  call dword ptr [0x5ea460] __vbaNew2
005cbee7  mov edi, dword ptr [0x5e07c0] 
005cbeed  mov ecx, dword ptr [edi] 
005cbeef  lea edx, [ebp - 0x158] 
005cbef5  push edx 
005cbef6  push edi 
005cbef7  call dword ptr [ecx + 0x88] 
005cbefd  test eax, eax 
005cbeff  jge 0x5cbf13 
005cbf01  push 0x88 
005cbf06  push 0x40eaf0 
005cbf0b  push edi 
005cbf0c  push eax 
005cbf0d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cbf13  mov edx, dword ptr [esi] 
005cbf15  lea edi, [ebp - 0x15c] 
005cbf1b  push edi 
005cbf1c  sub esp, 0x10 
005cbf1f  mov edi, esp 
005cbf21  mov ecx, 3 
005cbf26  mov dword ptr [edi], ecx 
005cbf28  mov ecx, dword ptr [ebp - 0xec] 
005cbf2e  mov dword ptr [edi + 4], ecx 
005cbf31  mov eax, 1 
005cbf36  mov dword ptr [edi + 8], eax 
005cbf39  mov eax, dword ptr [ebp - 0xe4] 
005cbf3f  mov dword ptr [edi + 0xc], eax 
005cbf42  sub esp, 0x10 
005cbf45  mov ecx, esp 
005cbf47  mov eax, 3 
005cbf4c  mov dword ptr [ecx], eax 
005cbf4e  mov eax, dword ptr [ebp - 0xdc] 
005cbf54  mov dword ptr [ecx + 4], eax 
005cbf57  mov eax, 3 
005cbf5c  mov dword ptr [ecx + 8], eax 
005cbf5f  mov eax, dword ptr [ebp - 0xd4] 
005cbf65  push 0x437a0000 
005cbf6a  push esi 
005cbf6b  mov dword ptr [ecx + 0xc], eax 
005cbf6e  call dword ptr [edx + 0x2dc] 
005cbf74  test eax, eax 
005cbf76  jge 0x5cbf8a 
005cbf78  push 0x2dc 
005cbf7d  push 0x40cc6c 
005cbf82  push esi 
005cbf83  push eax 
005cbf84  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cbf8a  mov eax, dword ptr [0x5e07c0] 
005cbf8f  test eax, eax 
005cbf91  jne 0x5cbfa3 
005cbf93  push 0x5e07c0 
005cbf98  push 0x40373c 
005cbf9d  call dword ptr [0x5ea460] __vbaNew2
005cbfa3  mov ecx, dword ptr [0x5e07c0] 
005cbfa9  mov edx, dword ptr [esi] 
005cbfab  mov dword ptr [ebp - 0x19c], ecx 
005cbfb1  lea edi, [ebp - 0x160] 
005cbfb7  push edi 
005cbfb8  sub esp, 0x10 
005cbfbb  mov edi, esp 
005cbfbd  mov ecx, 3 
005cbfc2  mov dword ptr [edi], ecx 
005cbfc4  mov dword ptr [ebp - 0x100], ecx 
005cbfca  mov ecx, dword ptr [ebp - 0x10c] 
005cbfd0  mov dword ptr [edi + 4], ecx 
005cbfd3  mov eax, 1 
005cbfd8  mov dword ptr [edi + 8], eax 
005cbfdb  mov eax, dword ptr [ebp - 0x104] 
005cbfe1  mov dword ptr [edi + 0xc], eax 
005cbfe4  mov eax, dword ptr [ebp - 0x100] 
005cbfea  sub esp, 0x10 
005cbfed  mov ecx, esp 
005cbfef  mov dword ptr [ecx], eax 
005cbff1  mov eax, dword ptr [ebp - 0xfc] 
005cbff7  mov dword ptr [ecx + 4], eax 
005cbffa  mov eax, 3 
005cbfff  mov dword ptr [ecx + 8], eax 
005cc002  mov eax, dword ptr [ebp - 0xf4] 
005cc008  push 0x43480000 
005cc00d  push esi 
005cc00e  mov dword ptr [ecx + 0xc], eax 
005cc011  call dword ptr [edx + 0x2e0] 
005cc017  test eax, eax 
005cc019  jge 0x5cc02d 
005cc01b  push 0x2e0 
005cc020  push 0x40cc6c 
005cc025  push esi 
005cc026  push eax 
005cc027  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cc02d  fld dword ptr [ebp - 0x154] 
005cc033  mov ecx, dword ptr [ebp - 0x15c] 
005cc039  cmp dword ptr [0x5e0000], 0 
005cc040  jne 0x5cc04a 
005cc042  fdiv dword ptr [0x402078] 
005cc048  jmp 0x5cc055 
005cc04a  push dword ptr [0x402078] 
005cc050  call 0x402388 
005cc055  mov edi, dword ptr [ebp - 0x160] 
005cc05b  mov dword ptr [ebp - 0x128], ecx 
005cc061  fld dword ptr [ebp - 0x158] 
005cc067  cmp dword ptr [0x5e0000], 0 
005cc06e  jne 0x5cc078 
005cc070  fdiv dword ptr [0x402078] 
005cc076  jmp 0x5cc083 
005cc078  push dword ptr [0x402078] 
005cc07e  call 0x402388 
005cc083  fsubp st(1) 
005cc085  fnstsw ax 
005cc087  test al, 0xd 
005cc089  jne 0x5cc922 
005cc08f  call dword ptr [0x5ea4c0] __vbaFpI2
005cc095  movsx edx, ax 
005cc098  mov dword ptr [ebp - 0x1d0], edx 
005cc09e  mov dword ptr [ebp - 0x80], 4 
005cc0a5  fild dword ptr [ebp - 0x1d0] 
005cc0ab  fstp qword ptr [ebp - 0x1d8] 
005cc0b1  fld dword ptr [ebp - 0x150] 
005cc0b7  fild dword ptr [0x5e01b0] 
005cc0bd  fstp qword ptr [ebp - 0x1e0] 
005cc0c3  fadd qword ptr [ebp - 0x1e0] 
005cc0c9  fadd qword ptr [ebp - 0x1d8] 
005cc0cf  fstp qword ptr [ebp - 0x118] 
005cc0d5  fnstsw ax 
005cc0d7  test al, 0xd 
005cc0d9  jne 0x5cc922 
005cc0df  fld dword ptr [ebp - 0x148] 
005cc0e5  cmp dword ptr [0x5e0000], 0 
005cc0ec  jne 0x5cc0f6 
005cc0ee  fdiv dword ptr [0x402078] 
005cc0f4  jmp 0x5cc101 
005cc0f6  push dword ptr [0x402078] 
005cc0fc  call 0x402388 
005cc101  mov eax, dword ptr [ebp - 0x144] 
005cc107  mov dword ptr [ebp - 0x78], eax 
005cc10a  fld dword ptr [ebp - 0x14c] 
005cc110  cmp dword ptr [0x5e0000], 0 
005cc117  jne 0x5cc121 
005cc119  fdiv dword ptr [0x402078] 
005cc11f  jmp 0x5cc12c 
005cc121  push dword ptr [0x402078] 
005cc127  call 0x402388 
005cc12c  fsubp st(1) 
005cc12e  fnstsw ax 
005cc130  test al, 0xd 
005cc132  jne 0x5cc922 
005cc138  call dword ptr [0x5ea4c0] __vbaFpI2
005cc13e  mov ecx, dword ptr [ebp - 0x19c] 
005cc144  mov word ptr [ebp - 0xa8], ax 
005cc14b  sub esp, 0x10 
005cc14e  mov dword ptr [ebp - 0xb0], 2 
005cc158  mov edx, dword ptr [ecx] 
005cc15a  mov ecx, esp 
005cc15c  mov eax, 4 
005cc161  mov dword ptr [ecx], eax 
005cc163  mov eax, dword ptr [ebp - 0x13c] 
005cc169  mov dword ptr [ecx + 4], eax 
005cc16c  mov eax, dword ptr [ebp - 0x134] 
005cc172  mov dword ptr [ecx + 8], edi 
005cc175  mov dword ptr [ecx + 0xc], eax 
005cc178  sub esp, 0x10 
005cc17b  mov ecx, esp 
005cc17d  mov eax, 4 
005cc182  mov dword ptr [ecx], eax 
005cc184  mov eax, dword ptr [ebp - 0x12c] 
005cc18a  mov dword ptr [ecx + 4], eax 
005cc18d  mov eax, dword ptr [ebp - 0x128] 
005cc193  mov dword ptr [ecx + 8], eax 
005cc196  mov eax, dword ptr [ebp - 0x124] 
005cc19c  mov dword ptr [ecx + 0xc], eax 
005cc19f  sub esp, 0x10 
005cc1a2  mov ecx, esp 
005cc1a4  mov eax, 5 
005cc1a9  mov dword ptr [ecx], eax 
005cc1ab  mov eax, dword ptr [ebp - 0x11c] 
005cc1b1  mov dword ptr [ecx + 4], eax 
005cc1b4  mov eax, dword ptr [ebp - 0x118] 
005cc1ba  mov dword ptr [ecx + 8], eax 
005cc1bd  mov eax, dword ptr [ebp - 0x114] 
005cc1c3  mov dword ptr [ecx + 0xc], eax 
005cc1c6  lea ecx, [ebp - 0x80] 
005cc1c9  push ecx 
005cc1ca  push 0x5e01a0 
005cc1cf  lea eax, [ebp - 0x40] 
005cc1d2  push eax 
005cc1d3  mov dword ptr [ebp - 0x1e4], edx 
005cc1d9  call dword ptr [0x5ea4b0] __vbaVarAdd
005cc1df  push eax 
005cc1e0  lea ecx, [ebp - 0xb0] 
005cc1e6  push ecx 
005cc1e7  lea edx, [ebp - 0x60] 
005cc1ea  push edx 
005cc1eb  call dword ptr [0x5ea4b0] __vbaVarAdd
005cc1f1  push eax 
005cc1f2  call dword ptr [0x5ea3e0] __vbaR4Var
005cc1f8  mov edi, dword ptr [ebp - 0x19c] 
005cc1fe  mov eax, dword ptr [ebp - 0x1e4] 
005cc204  push ecx 
005cc205  fstp dword ptr [esp] 
005cc208  push edi 
005cc209  call dword ptr [eax + 0x2a4] 
005cc20f  test eax, eax 
005cc211  jge 0x5cc225 
005cc213  push 0x2a4 
005cc218  push 0x40eaf0 
005cc21d  push edi 
005cc21e  push eax 
005cc21f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cc225  lea ecx, [ebp - 0x20] 
005cc228  push ecx 
005cc229  lea edx, [ebp - 0x1c] 
005cc22c  push edx 
005cc22d  push 2 
005cc22f  call dword ptr [0x5ea300] __vbaFreeObjList
005cc235  add esp, 0xc 
005cc238  lea eax, [ebp - 0x60] 
005cc23b  push eax 
005cc23c  lea ecx, [ebp - 0x70] 
005cc23f  push ecx 
005cc240  lea edx, [ebp - 0x40] 
005cc243  push edx 
005cc244  lea eax, [ebp - 0x50] 
005cc247  push eax 
005cc248  push 4 
005cc24a  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cc250  add esp, 0x14 
005cc253  sub esp, 0x10 
005cc256  mov edx, esp 
005cc258  mov ecx, 8 
005cc25d  mov dword ptr [edx], ecx 
005cc25f  mov dword ptr [ebp - 0x80], ecx 
005cc262  mov ecx, dword ptr [ebp - 0x7c] 
005cc265  mov eax, 0x40ebe0 
005cc26a  mov dword ptr [edx + 4], ecx 
005cc26d  push 0x411fe8 
005cc272  mov dword ptr [edx + 8], eax 
005cc275  mov dword ptr [ebp - 0x78], eax 
005cc278  mov eax, dword ptr [ebp - 0x74] 
005cc27b  push 0x410d70 
005cc280  push 0x410d54 
005cc285  mov dword ptr [edx + 0xc], eax 
005cc288  call dword ptr [0x5ea4a4] rtcGetSetting
005cc28e  mov edx, eax 
005cc290  mov ecx, 0x5e0068 
005cc295  call dword ptr [0x5ea4e8] __vbaStrMove
005cc29b  mov edx, dword ptr [0x5e0068] 
005cc2a1  lea ecx, [ebp - 0x1a4] 
005cc2a7  call dword ptr [0x5ea474] __vbaStrCopy
005cc2ad  mov ecx, dword ptr [ebp - 0x1a4] 
005cc2b3  mov edi, dword ptr [0x5ea3bc] 
005cc2b9  push ecx 
005cc2ba  push 0x40ebe0 
005cc2bf  call edi 
005cc2c1  test eax, eax 
005cc2c3  jne 0x5cc333 
005cc2c5  sub esp, 0x10 
005cc2c8  mov ecx, 8 
005cc2cd  mov dword ptr [ebp - 0x80], ecx 
005cc2d0  mov edi, esp 
005cc2d2  mov dword ptr [edi], ecx 
005cc2d4  mov ecx, dword ptr [ebp - 0x7c] 
005cc2d7  mov dword ptr [edi + 4], ecx 
005cc2da  mov eax, 0x4130c4 
005cc2df  mov dword ptr [edi + 8], eax 
005cc2e2  mov dword ptr [ebp - 0x78], eax 
005cc2e5  mov eax, dword ptr [ebp - 0x74] 
005cc2e8  mov dword ptr [edi + 0xc], eax 
005cc2eb  sub esp, 0x10 
005cc2ee  mov ecx, esp 
005cc2f0  mov eax, 8 
005cc2f5  mov dword ptr [ecx], eax 
005cc2f7  mov eax, dword ptr [ebp - 0x8c] 
005cc2fd  mov dword ptr [ecx + 4], eax 
005cc300  mov edx, 0x4130fc 
005cc305  mov dword ptr [ecx + 8], edx 
005cc308  mov dword ptr [ebp - 0x88], edx 
005cc30e  mov edx, dword ptr [ebp - 0x84] 
005cc314  mov dword ptr [ecx + 0xc], edx 
005cc317  mov edx, dword ptr [ebp - 0x9c] 
005cc31d  sub esp, 0x10 
005cc320  mov eax, 3 
005cc325  mov ecx, esp 
005cc327  mov dword ptr [ecx], eax 
005cc329  mov dword ptr [ecx + 4], edx 
005cc32c  xor eax, eax 
005cc32e  jmp 0x5cc3b5 
005cc333  mov eax, dword ptr [ebp - 0x1a4] 
005cc339  push eax 
005cc33a  push 0x410274 
005cc33f  call edi 
005cc341  test eax, eax 
005cc343  jne 0x5cc3ec 
005cc349  sub esp, 0x10 
005cc34c  mov ecx, 8 
005cc351  mov dword ptr [ebp - 0x80], ecx 
005cc354  mov edi, esp 
005cc356  mov dword ptr [edi], ecx 
005cc358  mov ecx, dword ptr [ebp - 0x7c] 
005cc35b  mov dword ptr [edi + 4], ecx 
005cc35e  mov eax, 0x4130c4 
005cc363  mov dword ptr [edi + 8], eax 
005cc366  mov dword ptr [ebp - 0x78], eax 
005cc369  mov eax, dword ptr [ebp - 0x74] 
005cc36c  mov dword ptr [edi + 0xc], eax 
005cc36f  sub esp, 0x10 
005cc372  mov ecx, esp 
005cc374  mov eax, 8 
005cc379  mov dword ptr [ecx], eax 
005cc37b  mov eax, dword ptr [ebp - 0x8c] 
005cc381  mov dword ptr [ecx + 4], eax 
005cc384  mov edx, 0x4130fc 
005cc389  mov dword ptr [ecx + 8], edx 
005cc38c  mov dword ptr [ebp - 0x88], edx 
005cc392  mov edx, dword ptr [ebp - 0x84] 
005cc398  mov dword ptr [ecx + 0xc], edx 
005cc39b  mov edx, dword ptr [ebp - 0x9c] 
005cc3a1  sub esp, 0x10 
005cc3a4  mov eax, 3 
005cc3a9  mov ecx, esp 
005cc3ab  mov dword ptr [ecx], eax 
005cc3ad  mov dword ptr [ecx + 4], edx 
005cc3b0  mov eax, 1 
005cc3b5  mov dword ptr [ecx + 8], eax 
005cc3b8  mov eax, dword ptr [ebp - 0x94] 
005cc3be  push 3 
005cc3c0  push 0x1d 
005cc3c2  mov dword ptr [ecx + 0xc], eax 
005cc3c5  mov ecx, dword ptr [esi] 
005cc3c7  push esi 
005cc3c8  call dword ptr [ecx + 0x34c] 
005cc3ce  push eax 
005cc3cf  lea edx, [ebp - 0x1c] 
005cc3d2  push edx 
005cc3d3  call ebx 
005cc3d5  push eax 
005cc3d6  call dword ptr [0x5ea2e4] __vbaLateIdCall
005cc3dc  mov edi, dword ptr [0x5ea514] 
005cc3e2  add esp, 0x3c 
005cc3e5  lea ecx, [ebp - 0x1c] 
005cc3e8  call edi 
005cc3ea  jmp 0x5cc3f2 
005cc3ec  mov edi, dword ptr [0x5ea514] 
005cc3f2  sub esp, 0x10 
005cc3f5  mov edx, esp 
005cc3f7  mov ecx, 2 
005cc3fc  mov dword ptr [edx], ecx 
005cc3fe  mov dword ptr [ebp - 0x80], ecx 
005cc401  mov ecx, dword ptr [ebp - 0x7c] 
005cc404  mov eax, 0x50 
005cc409  mov dword ptr [edx + 4], ecx 
005cc40c  push 0x413118 
005cc411  mov dword ptr [edx + 8], eax 
005cc414  mov dword ptr [ebp - 0x78], eax 
005cc417  mov eax, dword ptr [ebp - 0x74] 
005cc41a  push 0x410d70 
005cc41f  push 0x410d54 
005cc424  mov word ptr [esi + 0xa4], 0xffff 
005cc42d  mov dword ptr [edx + 0xc], eax 
005cc430  call dword ptr [0x5ea4a4] rtcGetSetting
005cc436  mov edx, eax 
005cc438  lea ecx, [ebp - 0x18] 
005cc43b  call dword ptr [0x5ea4e8] __vbaStrMove
005cc441  push eax 
005cc442  call dword ptr [0x5ea430] __vbaI2Str
005cc448  mov edx, dword ptr [ebp - 0x8c] 
005cc44e  sub esp, 0x10 
005cc451  mov word ptr [ebp - 0x88], ax 
005cc458  mov ecx, esp 
005cc45a  mov eax, 2 
005cc45f  mov dword ptr [ecx], eax 
005cc461  mov eax, dword ptr [ebp - 0x88] 
005cc467  mov dword ptr [ecx + 4], edx 
005cc46a  mov edx, dword ptr [ebp - 0x84] 
005cc470  mov dword ptr [ecx + 8], eax 
005cc473  mov eax, dword ptr [esi] 
005cc475  push 0x68030000 
005cc47a  push esi 
005cc47b  mov dword ptr [ecx + 0xc], edx 
005cc47e  call dword ptr [eax + 0x354] 
005cc484  push eax 
005cc485  lea ecx, [ebp - 0x1c] 
005cc488  push ecx 
005cc489  call ebx 
005cc48b  push eax 
005cc48c  call dword ptr [0x5ea4fc] __vbaLateIdSt
005cc492  lea ecx, [ebp - 0x18] 
005cc495  call dword ptr [0x5ea510] __vbaFreeStr
005cc49b  lea ecx, [ebp - 0x1c] 
005cc49e  call edi 
005cc4a0  sub esp, 0x10 
005cc4a3  mov edx, esp 
005cc4a5  mov ecx, 2 
005cc4aa  mov dword ptr [edx], ecx 
005cc4ac  mov dword ptr [ebp - 0x80], ecx 
005cc4af  mov ecx, dword ptr [ebp - 0x7c] 
005cc4b2  mov eax, 0x32 
005cc4b7  mov dword ptr [edx + 4], ecx 
005cc4ba  push 0x412000 
005cc4bf  mov dword ptr [edx + 8], eax 
005cc4c2  mov dword ptr [ebp - 0x78], eax 
005cc4c5  mov eax, dword ptr [ebp - 0x74] 
005cc4c8  push 0x410d70 
005cc4cd  push 0x410d54 
005cc4d2  mov word ptr [esi + 0xa4], 0xffff 
005cc4db  mov dword ptr [edx + 0xc], eax 
005cc4de  call dword ptr [0x5ea4a4] rtcGetSetting
005cc4e4  mov edx, eax 
005cc4e6  lea ecx, [ebp - 0x18] 
005cc4e9  call dword ptr [0x5ea4e8] __vbaStrMove
005cc4ef  push eax 
005cc4f0  call dword ptr [0x5ea430] __vbaI2Str
005cc4f6  mov edx, dword ptr [ebp - 0x8c] 
005cc4fc  sub esp, 0x10 
005cc4ff  mov word ptr [ebp - 0x88], ax 
005cc506  mov eax, 2 
005cc50b  mov ecx, esp 
005cc50d  mov dword ptr [ecx], eax 
005cc50f  mov eax, dword ptr [ebp - 0x88] 
005cc515  mov dword ptr [ecx + 4], edx 
005cc518  mov edx, dword ptr [ebp - 0x84] 
005cc51e  mov dword ptr [ecx + 8], eax 
005cc521  mov dword ptr [ecx + 0xc], edx 
005cc524  push 0x68030000 
005cc529  mov eax, dword ptr [esi] 
005cc52b  push esi 
005cc52c  call dword ptr [eax + 0x350] 
005cc532  push eax 
005cc533  lea ecx, [ebp - 0x1c] 
005cc536  push ecx 
005cc537  call ebx 
005cc539  push eax 
005cc53a  call dword ptr [0x5ea4fc] __vbaLateIdSt
005cc540  lea ecx, [ebp - 0x18] 
005cc543  call dword ptr [0x5ea510] __vbaFreeStr
005cc549  lea ecx, [ebp - 0x1c] 
005cc54c  call edi 
005cc54e  mov edx, dword ptr [0x5e0074] 
005cc554  push edx 
005cc555  push 0x413188 
005cc55a  mov dword ptr [ebp - 0x78], 0x41313c 
005cc561  mov dword ptr [ebp - 0x80], 8 
005cc568  call dword ptr [0x5ea318] __vbaStrCat
005cc56e  mov edx, dword ptr [ebp - 0x80] 
005cc571  sub esp, 0x10 
005cc574  mov ecx, esp 
005cc576  mov dword ptr [ecx], edx 
005cc578  mov edx, dword ptr [ebp - 0x7c] 
005cc57b  mov dword ptr [ecx + 4], edx 
005cc57e  mov edx, dword ptr [ebp - 0x78] 
005cc581  mov dword ptr [ecx + 8], edx 
005cc584  mov edx, dword ptr [ebp - 0x74] 
005cc587  mov dword ptr [ecx + 0xc], edx 
005cc58a  sub esp, 0x10 
005cc58d  mov edx, esp 
005cc58f  mov ecx, 8 
005cc594  mov dword ptr [edx], ecx 
005cc596  mov ecx, dword ptr [ebp - 0x8c] 
005cc59c  mov dword ptr [edx + 4], ecx 
005cc59f  mov ecx, 0x41316c 
005cc5a4  mov dword ptr [edx + 8], ecx 
005cc5a7  mov ecx, dword ptr [ebp - 0x84] 
005cc5ad  mov dword ptr [edx + 0xc], ecx 
005cc5b0  sub esp, 0x10 
005cc5b3  mov edx, esp 
005cc5b5  mov dword ptr [ebp - 0x40], 8 
005cc5bc  mov ecx, dword ptr [ebp - 0x40] 
005cc5bf  mov dword ptr [edx], ecx 
005cc5c1  mov ecx, dword ptr [ebp - 0x3c] 
005cc5c4  mov dword ptr [edx + 4], ecx 
005cc5c7  mov ecx, dword ptr [esi] 
005cc5c9  push 3 
005cc5cb  mov dword ptr [edx + 8], eax 
005cc5ce  mov dword ptr [ebp - 0x38], eax 
005cc5d1  mov eax, dword ptr [ebp - 0x34] 
005cc5d4  push 0x21 
005cc5d6  push esi 
005cc5d7  mov dword ptr [edx + 0xc], eax 
005cc5da  call dword ptr [ecx + 0x34c] 
005cc5e0  push eax 
005cc5e1  lea edx, [ebp - 0x1c] 
005cc5e4  push edx 
005cc5e5  call ebx 
005cc5e7  push eax 
005cc5e8  call dword ptr [0x5ea2e4] __vbaLateIdCall
005cc5ee  add esp, 0x3c 
005cc5f1  lea ecx, [ebp - 0x1c] 
005cc5f4  call edi 
005cc5f6  lea ecx, [ebp - 0x40] 
005cc5f9  call dword ptr [0x5ea2d8] __vbaFreeVar
005cc5ff  mov eax, dword ptr [0x5e0068] 
005cc604  push eax 
005cc605  push 0x410c94 
005cc60a  call dword ptr [0x5ea3bc] __vbaStrCmp
005cc610  test eax, eax 
005cc612  jne 0x5cc707 
005cc618  mov ecx, dword ptr [esi] 
005cc61a  push esi 
005cc61b  call dword ptr [ecx + 0x328] 
005cc621  push eax 
005cc622  lea edx, [ebp - 0x30] 
005cc625  push edx 
005cc626  call ebx 
005cc628  push 0x40c928 
005cc62d  push 0 
005cc62f  push 4 
005cc631  mov dword ptr [ebp - 0x17c], eax 
005cc637  mov eax, dword ptr [esi] 
005cc639  push esi 
005cc63a  call dword ptr [eax + 0x358] 
005cc640  push eax 
005cc641  lea ecx, [ebp - 0x1c] 
005cc644  push ecx 
005cc645  call ebx 
005cc647  push eax 
005cc648  lea edx, [ebp - 0x40] 
005cc64b  push edx 
005cc64c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cc652  add esp, 0x10 
005cc655  push eax 
005cc656  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cc65c  push eax 
005cc65d  lea eax, [ebp - 0x20] 
005cc660  push eax 
005cc661  call ebx 
005cc663  lea edx, [ebp - 0x24] 
005cc666  push edx 
005cc667  lea edx, [ebp - 0x50] 
005cc66a  push edx 
005cc66b  mov dword ptr [ebp - 0x48], 6 
005cc672  mov dword ptr [ebp - 0x50], 2 
005cc679  mov ecx, dword ptr [eax] 
005cc67b  push eax 
005cc67c  mov dword ptr [ebp - 0x16c], eax 
005cc682  call dword ptr [ecx + 0x24] 
005cc685  test eax, eax 
005cc687  jge 0x5cc69e 
005cc689  mov ecx, dword ptr [ebp - 0x16c] 
005cc68f  push 0x24 
005cc691  push 0x40c928 
005cc696  push ecx 
005cc697  push eax 
005cc698  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cc69e  mov eax, dword ptr [ebp - 0x24] 
005cc6a1  mov edx, dword ptr [eax] 
005cc6a3  lea ecx, [ebp - 0x28] 
005cc6a6  push ecx 
005cc6a7  push eax 
005cc6a8  mov dword ptr [ebp - 0x174], eax 
005cc6ae  call dword ptr [edx + 0x34] 
005cc6b1  test eax, eax 
005cc6b3  jge 0x5cc6ca 
005cc6b5  mov edx, dword ptr [ebp - 0x174] 
005cc6bb  push 0x34 
005cc6bd  push 0x40c970 
005cc6c2  push edx 
005cc6c3  push eax 
005cc6c4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cc6ca  mov eax, dword ptr [ebp - 0x28] 
005cc6cd  mov ecx, dword ptr [ebp - 0x17c] 
005cc6d3  push eax 
005cc6d4  mov dword ptr [ebp - 0x28], 0 
005cc6db  mov edx, dword ptr [ecx] 
005cc6dd  lea eax, [ebp - 0x2c] 
005cc6e0  push eax 
005cc6e1  mov dword ptr [ebp - 0x1e8], edx 
005cc6e7  call ebx 
005cc6e9  mov ebx, dword ptr [ebp - 0x17c] 
005cc6ef  mov ecx, dword ptr [ebp - 0x1e8] 
005cc6f5  push eax 
005cc6f6  push ebx 
005cc6f7  call dword ptr [ecx + 0x5c] 
005cc6fa  test eax, eax 
005cc6fc  jge 0x5cc822 
005cc702  jmp 0x5cc813 
005cc707  mov eax, dword ptr [0x5e0068] 
005cc70c  push eax 
005cc70d  call dword ptr [0x5ea518] rtcR8ValFromBstr
005cc713  fstp qword ptr [ebp - 0x168] 
005cc719  mov ecx, dword ptr [esi] 
005cc71b  push esi 
005cc71c  call dword ptr [ecx + 0x328] 
005cc722  push eax 
005cc723  lea edx, [ebp - 0x30] 
005cc726  push edx 
005cc727  call ebx 
005cc729  push 0x40c928 
005cc72e  push 0 
005cc730  push 4 
005cc732  mov dword ptr [ebp - 0x17c], eax 
005cc738  mov eax, dword ptr [esi] 
005cc73a  push esi 
005cc73b  call dword ptr [eax + 0x358] 
005cc741  push eax 
005cc742  lea ecx, [ebp - 0x1c] 
005cc745  push ecx 
005cc746  call ebx 
005cc748  push eax 
005cc749  lea edx, [ebp - 0x40] 
005cc74c  push edx 
005cc74d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005cc753  add esp, 0x10 
005cc756  push eax 
005cc757  call dword ptr [0x5ea3d4] __vbaCastObjVar
005cc75d  push eax 
005cc75e  lea eax, [ebp - 0x20] 
005cc761  push eax 
005cc762  call ebx 
005cc764  fld qword ptr [ebp - 0x168] 
005cc76a  fsub qword ptr [0x402080] 
005cc770  mov ecx, eax 
005cc772  mov dword ptr [ebp - 0x50], 5 
005cc779  mov dword ptr [ebp - 0x16c], ecx 
005cc77f  fstp qword ptr [ebp - 0x48] 
005cc782  fnstsw ax 
005cc784  test al, 0xd 
005cc786  jne 0x5cc922 
005cc78c  mov edx, dword ptr [ecx] 
005cc78e  lea eax, [ebp - 0x24] 
005cc791  push eax 
005cc792  lea eax, [ebp - 0x50] 
005cc795  push eax 
005cc796  push ecx 
005cc797  call dword ptr [edx + 0x24] 
005cc79a  test eax, eax 
005cc79c  jge 0x5cc7b3 
005cc79e  mov ecx, dword ptr [ebp - 0x16c] 
005cc7a4  push 0x24 
005cc7a6  push 0x40c928 
005cc7ab  push ecx 
005cc7ac  push eax 
005cc7ad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cc7b3  mov eax, dword ptr [ebp - 0x24] 
005cc7b6  mov edx, dword ptr [eax] 
005cc7b8  lea ecx, [ebp - 0x28] 
005cc7bb  push ecx 
005cc7bc  push eax 
005cc7bd  mov dword ptr [ebp - 0x174], eax 
005cc7c3  call dword ptr [edx + 0x34] 
005cc7c6  test eax, eax 
005cc7c8  jge 0x5cc7df 
005cc7ca  mov edx, dword ptr [ebp - 0x174] 
005cc7d0  push 0x34 
005cc7d2  push 0x40c970 
005cc7d7  push edx 
005cc7d8  push eax 
005cc7d9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cc7df  mov eax, dword ptr [ebp - 0x28] 
005cc7e2  mov ecx, dword ptr [ebp - 0x17c] 
005cc7e8  push eax 
005cc7e9  mov dword ptr [ebp - 0x28], 0 
005cc7f0  mov edx, dword ptr [ecx] 
005cc7f2  lea eax, [ebp - 0x2c] 
005cc7f5  push eax 
005cc7f6  mov dword ptr [ebp - 0x1ec], edx 
005cc7fc  call ebx 
005cc7fe  mov ebx, dword ptr [ebp - 0x17c] 
005cc804  mov ecx, dword ptr [ebp - 0x1ec] 
005cc80a  push eax 
005cc80b  push ebx 
005cc80c  call dword ptr [ecx + 0x5c] 
005cc80f  test eax, eax 
005cc811  jge 0x5cc822 
005cc813  push 0x5c 
005cc815  push 0x40c980 
005cc81a  push ebx 
005cc81b  push eax 
005cc81c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005cc822  lea edx, [ebp - 0x30] 
005cc825  push edx 
005cc826  lea eax, [ebp - 0x2c] 
005cc829  push eax 
005cc82a  lea ecx, [ebp - 0x24] 
005cc82d  push ecx 
005cc82e  lea edx, [ebp - 0x20] 
005cc831  push edx 
005cc832  lea eax, [ebp - 0x1c] 
005cc835  push eax 
005cc836  push 5 
005cc838  call dword ptr [0x5ea300] __vbaFreeObjList
005cc83e  add esp, 0x18 
005cc841  lea ecx, [ebp - 0x50] 
005cc844  push ecx 
005cc845  lea edx, [ebp - 0x40] 
005cc848  push edx 
005cc849  push 2 
005cc84b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cc851  add esp, 0xc 
005cc854  sub esp, 0x10 
005cc857  mov edx, esp 
005cc859  mov ecx, 0xb 
005cc85e  mov dword ptr [edx], ecx 
005cc860  mov dword ptr [ebp - 0x80], ecx 
005cc863  mov ecx, dword ptr [ebp - 0x7c] 
005cc866  or eax, 0xffffffff 
005cc869  mov dword ptr [edx + 4], ecx 
005cc86c  mov ecx, dword ptr [esi] 
005cc86e  push 1 
005cc870  mov dword ptr [edx + 8], eax 
005cc873  mov dword ptr [ebp - 0x78], eax 
005cc876  mov eax, dword ptr [ebp - 0x74] 
005cc879  push 0x24 
005cc87b  push esi 
005cc87c  mov dword ptr [edx + 0xc], eax 
005cc87f  call dword ptr [ecx + 0x34c] 
005cc885  push eax 
005cc886  lea edx, [ebp - 0x1c] 
005cc889  push edx 
005cc88a  call dword ptr [0x5ea358] __vbaObjSet
005cc890  push eax 
005cc891  call dword ptr [0x5ea2e4] __vbaLateIdCall
005cc897  add esp, 0x1c 
005cc89a  lea ecx, [ebp - 0x1c] 
005cc89d  call edi 
005cc89f  mov dword ptr [ebp - 4], 0 
005cc8a6  wait  
005cc8a7  push 0x5cc903 
005cc8ac  jmp 0x5cc8f6 
005cc8ae  lea ecx, [ebp - 0x18] 
005cc8b1  call dword ptr [0x5ea510] __vbaFreeStr
005cc8b7  lea eax, [ebp - 0x30] 
005cc8ba  push eax 
005cc8bb  lea ecx, [ebp - 0x2c] 
005cc8be  push ecx 
005cc8bf  lea edx, [ebp - 0x28] 
005cc8c2  push edx 
005cc8c3  lea eax, [ebp - 0x24] 
005cc8c6  push eax 
005cc8c7  lea ecx, [ebp - 0x20] 
005cc8ca  push ecx 
005cc8cb  lea edx, [ebp - 0x1c] 
005cc8ce  push edx 
005cc8cf  push 6 
005cc8d1  call dword ptr [0x5ea300] __vbaFreeObjList
005cc8d7  add esp, 0x1c 
005cc8da  lea eax, [ebp - 0x70] 
005cc8dd  push eax 
005cc8de  lea ecx, [ebp - 0x60] 
005cc8e1  push ecx 
005cc8e2  lea edx, [ebp - 0x50] 
005cc8e5  push edx 
005cc8e6  lea eax, [ebp - 0x40] 
005cc8e9  push eax 
005cc8ea  push 4 
005cc8ec  call dword ptr [0x5ea2f0] __vbaFreeVarList
005cc8f2  add esp, 0x14 
005cc8f5  ret  
005cc8f6  lea ecx, [ebp - 0x1a4] 
005cc8fc  jmp dword ptr [0x5ea510] __vbaFreeStr
005cc902  ret  
005cc903  mov eax, dword ptr [ebp + 8] 
005cc906  mov ecx, dword ptr [eax] 
005cc908  push eax 
005cc909  call dword ptr [ecx + 8] 
005cc90c  mov ecx, dword ptr [ebp - 0x14] 
005cc90f  mov eax, dword ptr [ebp - 4] 
005cc912  pop edi 
005cc913  pop esi 
005cc914  mov dword ptr fs:[0], ecx 
005cc91b  pop ebx 
005cc91c  mov esp, ebp 
005cc91e  pop ebp 
005cc91f  ret 4 
005cc922  jmp 0x40237c 
005cc927  nop  
005cc928  nop  
005cc929  nop  
005cc92a  nop  
005cc92b  nop  
005cc92c  nop  
005cc92d  nop  
005cc92e  nop  
005cc92f  nop  
