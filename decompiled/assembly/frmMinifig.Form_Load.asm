0057d590  push ebp 
0057d591  mov ebp, esp 
0057d593  sub esp, 0xc 
0057d596  push 0x402376 
0057d59b  mov eax, dword ptr fs:[0] 
0057d5a1  push eax 
0057d5a2  mov dword ptr fs:[0], esp 
0057d5a9  sub esp, 0x3a0 
0057d5af  push ebx 
0057d5b0  push esi 
0057d5b1  mov esi, dword ptr [ebp + 8] 
0057d5b4  push edi 
0057d5b5  mov eax, esi 
0057d5b7  and esi, 0xfffffffe 
0057d5ba  mov ecx, dword ptr [esi] 
0057d5bc  mov dword ptr [ebp - 0xc], esp 
0057d5bf  and eax, 1 
0057d5c2  mov dword ptr [ebp - 8], 0x401708 
0057d5c9  push esi 
0057d5ca  mov dword ptr [ebp - 4], eax 
0057d5cd  mov dword ptr [ebp + 8], esi 
0057d5d0  call dword ptr [ecx + 4] 
0057d5d3  mov ax, word ptr [0x5e0088] 
0057d5d9  xor ebx, ebx 
0057d5db  cmp ax, 0x400 
0057d5df  mov dword ptr [ebp - 0x24], ebx 
0057d5e2  mov dword ptr [ebp - 0x2c], ebx 
0057d5e5  mov dword ptr [ebp - 0x30], ebx 
0057d5e8  mov dword ptr [ebp - 0x34], ebx 
0057d5eb  mov dword ptr [ebp - 0x44], ebx 
0057d5ee  mov dword ptr [ebp - 0x54], ebx 
0057d5f1  mov dword ptr [ebp - 0x58], ebx 
0057d5f4  mov dword ptr [ebp - 0x68], ebx 
0057d5f7  mov dword ptr [ebp - 0x6c], ebx 
0057d5fa  mov dword ptr [ebp - 0x70], ebx 
0057d5fd  mov dword ptr [ebp - 0x74], ebx 
0057d600  mov dword ptr [ebp - 0x78], ebx 
0057d603  mov dword ptr [ebp - 0x7c], ebx 
0057d606  mov dword ptr [ebp - 0x80], ebx 
0057d609  mov dword ptr [ebp - 0x84], ebx 
0057d60f  mov dword ptr [ebp - 0x88], ebx 
0057d615  mov dword ptr [ebp - 0x8c], ebx 
0057d61b  mov dword ptr [ebp - 0x9c], ebx 
0057d621  mov dword ptr [ebp - 0xac], ebx 
0057d627  mov dword ptr [ebp - 0xbc], ebx 
0057d62d  mov dword ptr [ebp - 0xcc], ebx 
0057d633  mov dword ptr [ebp - 0xdc], ebx 
0057d639  mov dword ptr [ebp - 0xec], ebx 
0057d63f  mov dword ptr [ebp - 0xfc], ebx 
0057d645  mov dword ptr [ebp - 0x10c], ebx 
0057d64b  mov dword ptr [ebp - 0x110], ebx 
0057d651  mov dword ptr [ebp - 0x140], ebx 
0057d657  mov dword ptr [ebp - 0x150], ebx 
0057d65d  mov dword ptr [ebp - 0x160], ebx 
0057d663  mov dword ptr [ebp - 0x170], ebx 
0057d669  mov dword ptr [ebp - 0x180], ebx 
0057d66f  mov dword ptr [ebp - 0x190], ebx 
0057d675  jl 0x58299a 
0057d67b  lea edi, [ebp - 0x110] 
0057d681  push edi 
0057d682  sub esp, 0x10 
0057d685  mov ecx, 3 
0057d68a  mov dword ptr [ebp - 0xe4], ecx 
0057d690  mov dword ptr [ebp - 0xec], ecx 
0057d696  mov dword ptr [ebp - 0xfc], ecx 
0057d69c  mov edi, esp 
0057d69e  mov dword ptr [edi], ecx 
0057d6a0  mov ecx, dword ptr [ebp - 0xf8] 
0057d6a6  mov dword ptr [edi + 4], ecx 
0057d6a9  mov eax, 1 
0057d6ae  mov dword ptr [edi + 8], eax 
0057d6b1  mov dword ptr [ebp - 0xf4], eax 
0057d6b7  mov eax, dword ptr [ebp - 0xf0] 
0057d6bd  mov dword ptr [edi + 0xc], eax 
0057d6c0  mov eax, dword ptr [ebp - 0xec] 
0057d6c6  sub esp, 0x10 
0057d6c9  mov edx, dword ptr [esi] 
0057d6cb  mov ecx, esp 
0057d6cd  mov dword ptr [ecx], eax 
0057d6cf  mov eax, dword ptr [ebp - 0xe8] 
0057d6d5  mov dword ptr [ecx + 4], eax 
0057d6d8  mov eax, dword ptr [ebp - 0xe4] 
0057d6de  mov dword ptr [ecx + 8], eax 
0057d6e1  mov eax, dword ptr [ebp - 0xe0] 
0057d6e7  mov dword ptr [ecx + 0xc], eax 
0057d6ea  mov ecx, dword ptr [0x5e01b0] 
0057d6f0  add ecx, 0xb4 
0057d6f6  jo 0x582de7 
0057d6fc  mov dword ptr [ebp - 0x2b0], ecx 
0057d702  fild dword ptr [ebp - 0x2b0] 
0057d708  fstp dword ptr [ebp - 0x2b4] 
0057d70e  mov eax, dword ptr [ebp - 0x2b4] 
0057d714  push eax 
0057d715  push esi 
0057d716  call dword ptr [edx + 0x2e0] 
0057d71c  cmp eax, ebx 
0057d71e  jge 0x57d732 
0057d720  push 0x2e0 
0057d725  push 0x40f668 
0057d72a  push esi 
0057d72b  push eax 
0057d72c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d732  fld dword ptr [ebp - 0x110] 
0057d738  call dword ptr [0x5ea4c0] __vbaFpI2
0057d73e  lea edx, [ebp - 0x110] 
0057d744  push edx 
0057d745  sub esp, 0x10 
0057d748  mov edi, dword ptr [esi] 
0057d74a  mov edx, esp 
0057d74c  mov ecx, 3 
0057d751  mov dword ptr [edx], ecx 
0057d753  mov dword ptr [ebp - 0xf4], ecx 
0057d759  mov dword ptr [ebp - 0xfc], ecx 
0057d75f  mov dword ptr [ebp - 0x10c], ecx 
0057d765  mov ecx, dword ptr [ebp - 0x108] 
0057d76b  mov dword ptr [edx + 4], ecx 
0057d76e  mov dword ptr [ebp - 0x2c], eax 
0057d771  mov eax, 1 
0057d776  mov dword ptr [edx + 8], eax 
0057d779  mov dword ptr [ebp - 0x104], eax 
0057d77f  mov eax, dword ptr [ebp - 0x100] 
0057d785  mov dword ptr [edx + 0xc], eax 
0057d788  mov edx, dword ptr [ebp - 0xfc] 
0057d78e  mov eax, dword ptr [ebp - 0xf8] 
0057d794  sub esp, 0x10 
0057d797  mov ecx, esp 
0057d799  mov dword ptr [ecx], edx 
0057d79b  mov edx, dword ptr [ebp - 0xf4] 
0057d7a1  mov dword ptr [ecx + 4], eax 
0057d7a4  mov eax, dword ptr [ebp - 0xf0] 
0057d7aa  mov dword ptr [ecx + 8], edx 
0057d7ad  mov dword ptr [ecx + 0xc], eax 
0057d7b0  lea ecx, [ebp - 0xec] 
0057d7b6  push ecx 
0057d7b7  push 0x5e01a0 
0057d7bc  lea edx, [ebp - 0x9c] 
0057d7c2  push edx 
0057d7c3  mov dword ptr [ebp - 0xe4], ebx 
0057d7c9  mov dword ptr [ebp - 0xec], 2 
0057d7d3  call dword ptr [0x5ea4b0] __vbaVarAdd
0057d7d9  push eax 
0057d7da  call dword ptr [0x5ea3e0] __vbaR4Var
0057d7e0  push ecx 
0057d7e1  fstp dword ptr [esp] 
0057d7e4  push esi 
0057d7e5  call dword ptr [edi + 0x2dc] 
0057d7eb  cmp eax, ebx 
0057d7ed  jge 0x57d801 
0057d7ef  push 0x2dc 
0057d7f4  push 0x40f668 
0057d7f9  push esi 
0057d7fa  push eax 
0057d7fb  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d801  fld dword ptr [ebp - 0x110] 
0057d807  call dword ptr [0x5ea4c0] __vbaFpI2
0057d80d  lea ecx, [ebp - 0x9c] 
0057d813  mov dword ptr [ebp - 0x34], eax 
0057d816  call dword ptr [0x5ea2d8] __vbaFreeVar
0057d81c  mov edx, dword ptr [esi] 
0057d81e  lea edi, [ebp - 0x110] 
0057d824  push edi 
0057d825  sub esp, 0x10 
0057d828  mov ecx, 3 
0057d82d  mov dword ptr [ebp - 0xe4], ecx 
0057d833  mov dword ptr [ebp - 0xec], ecx 
0057d839  mov edi, esp 
0057d83b  mov dword ptr [edi], ecx 
0057d83d  mov dword ptr [ebp - 0xfc], ecx 
0057d843  mov ecx, dword ptr [ebp - 0xf8] 
0057d849  mov dword ptr [edi + 4], ecx 
0057d84c  mov eax, 1 
0057d851  mov dword ptr [edi + 8], eax 
0057d854  mov dword ptr [ebp - 0xf4], eax 
0057d85a  mov eax, dword ptr [ebp - 0xf0] 
0057d860  mov dword ptr [edi + 0xc], eax 
0057d863  mov eax, dword ptr [ebp - 0xec] 
0057d869  sub esp, 0x10 
0057d86c  mov ecx, esp 
0057d86e  mov dword ptr [ecx], eax 
0057d870  mov eax, dword ptr [ebp - 0xe8] 
0057d876  mov dword ptr [ecx + 4], eax 
0057d879  mov eax, dword ptr [ebp - 0xe4] 
0057d87f  mov dword ptr [ecx + 8], eax 
0057d882  mov eax, dword ptr [ebp - 0xe0] 
0057d888  push 0x43af0000 
0057d88d  push esi 
0057d88e  mov dword ptr [ecx + 0xc], eax 
0057d891  call dword ptr [edx + 0x2dc] 
0057d897  cmp eax, ebx 
0057d899  jge 0x57d8ad 
0057d89b  push 0x2dc 
0057d8a0  push 0x40f668 
0057d8a5  push esi 
0057d8a6  push eax 
0057d8a7  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d8ad  fld dword ptr [ebp - 0x110] 
0057d8b3  call dword ptr [0x5ea4c0] __vbaFpI2
0057d8b9  mov edx, dword ptr [esi] 
0057d8bb  lea edi, [ebp - 0x110] 
0057d8c1  push edi 
0057d8c2  sub esp, 0x10 
0057d8c5  mov ecx, 3 
0057d8ca  mov dword ptr [ebp - 0xe4], ecx 
0057d8d0  mov dword ptr [ebp - 0xec], ecx 
0057d8d6  mov edi, esp 
0057d8d8  mov dword ptr [edi], ecx 
0057d8da  mov dword ptr [ebp - 0xfc], ecx 
0057d8e0  mov ecx, dword ptr [ebp - 0xf8] 
0057d8e6  mov dword ptr [ebp - 0x58], eax 
0057d8e9  mov dword ptr [edi + 4], ecx 
0057d8ec  mov eax, 1 
0057d8f1  mov dword ptr [edi + 8], eax 
0057d8f4  mov dword ptr [ebp - 0xf4], eax 
0057d8fa  mov eax, dword ptr [ebp - 0xf0] 
0057d900  mov dword ptr [edi + 0xc], eax 
0057d903  mov eax, dword ptr [ebp - 0xec] 
0057d909  sub esp, 0x10 
0057d90c  mov ecx, esp 
0057d90e  mov dword ptr [ecx], eax 
0057d910  mov eax, dword ptr [ebp - 0xe8] 
0057d916  mov dword ptr [ecx + 4], eax 
0057d919  mov eax, dword ptr [ebp - 0xe4] 
0057d91f  mov dword ptr [ecx + 8], eax 
0057d922  mov eax, dword ptr [ebp - 0xe0] 
0057d928  push 0x43e58000 
0057d92d  push esi 
0057d92e  mov dword ptr [ecx + 0xc], eax 
0057d931  call dword ptr [edx + 0x2e0] 
0057d937  cmp eax, ebx 
0057d939  jge 0x57d94d 
0057d93b  push 0x2e0 
0057d940  push 0x40f668 
0057d945  push esi 
0057d946  push eax 
0057d947  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057d94d  fld dword ptr [ebp - 0x110] 
0057d953  call dword ptr [0x5ea4c0] __vbaFpI2
0057d959  mov dword ptr [ebp - 0x30], eax 
0057d95c  mov edi, dword ptr [0x5ea358] 
0057d962  mov cx, word ptr [ebp - 0x30] 
0057d966  mov word ptr [ebp - 0x104], cx 
0057d96d  mov cx, word ptr [ebp - 0x2c] 
0057d971  mov dx, word ptr [ebp - 0x58] 
0057d975  mov word ptr [ebp - 0xe4], cx 
0057d97c  sub esp, 0x10 
0057d97f  mov ecx, esp 
0057d981  mov eax, 2 
0057d986  mov dword ptr [ecx], eax 
0057d988  mov dword ptr [ebp - 0x10c], eax 
0057d98e  mov dword ptr [ebp - 0xfc], eax 
0057d994  mov dword ptr [ebp - 0xec], eax 
0057d99a  mov eax, dword ptr [ebp - 0x108] 
0057d9a0  mov dword ptr [ecx + 4], eax 
0057d9a3  mov eax, dword ptr [ebp - 0x104] 
0057d9a9  mov dword ptr [ecx + 8], eax 
0057d9ac  mov eax, dword ptr [ebp - 0x100] 
0057d9b2  mov dword ptr [ecx + 0xc], eax 
0057d9b5  mov eax, dword ptr [ebp - 0xfc] 
0057d9bb  sub esp, 0x10 
0057d9be  mov ecx, esp 
0057d9c0  mov dword ptr [ecx], eax 
0057d9c2  mov eax, dword ptr [ebp - 0xf8] 
0057d9c8  mov dword ptr [ecx + 4], eax 
0057d9cb  mov word ptr [ebp - 0xf4], dx 
0057d9d2  mov eax, dword ptr [ebp - 0xf4] 
0057d9d8  mov dword ptr [ecx + 8], eax 
0057d9db  mov eax, dword ptr [ebp - 0xf0] 
0057d9e1  mov dword ptr [ecx + 0xc], eax 
0057d9e4  mov eax, dword ptr [ebp - 0xec] 
0057d9ea  sub esp, 0x10 
0057d9ed  mov edx, dword ptr [esi] 
0057d9ef  mov ecx, esp 
0057d9f1  mov dword ptr [ecx], eax 
0057d9f3  mov eax, dword ptr [ebp - 0xe8] 
0057d9f9  mov dword ptr [ecx + 4], eax 
0057d9fc  mov eax, dword ptr [ebp - 0xe4] 
0057da02  mov dword ptr [ecx + 8], eax 
0057da05  mov eax, dword ptr [ebp - 0xe0] 
0057da0b  mov dword ptr [ecx + 0xc], eax 
0057da0e  movsx ecx, word ptr [ebp - 0x34] 
0057da12  mov dword ptr [ebp - 0x2c4], ecx 
0057da18  fild dword ptr [ebp - 0x2c4] 
0057da1e  fstp dword ptr [ebp - 0x2c8] 
0057da24  mov eax, dword ptr [ebp - 0x2c8] 
0057da2a  push eax 
0057da2b  push esi 
0057da2c  call dword ptr [edx + 0x2a4] 
0057da32  cmp eax, ebx 
0057da34  jge 0x57da48 
0057da36  push 0x2a4 
0057da3b  push 0x40f668 
0057da40  push esi 
0057da41  push eax 
0057da42  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057da48  push 0x40c8f8 
0057da4d  push esi 
0057da4e  call dword ptr [0x5ea4ec] __vbaCastObj
0057da54  push eax 
0057da55  lea ecx, [ebp - 0x74] 
0057da58  push ecx 
0057da59  call edi 
0057da5b  lea edx, [ebp - 0x74] 
0057da5e  push edx 
0057da5f  lea eax, [ebp - 0x9c] 
0057da65  push eax 
0057da66  call 0x5acab0 
0057da6b  lea ecx, [ebp - 0x74] 
0057da6e  call dword ptr [0x5ea514] __vbaFreeObj
0057da74  lea ecx, [ebp - 0x9c] 
0057da7a  call dword ptr [0x5ea2d8] __vbaFreeVar
0057da80  cmp dword ptr [0x5e136c], ebx 
0057da86  jne 0x57da98 
0057da88  push 0x5e136c 
0057da8d  push 0x40c8e8 
0057da92  call dword ptr [0x5ea460] __vbaNew2
0057da98  mov ebx, dword ptr [0x5e136c] 
0057da9e  xor ecx, ecx 
0057daa0  mov cx, word ptr [0x5e0088] 
0057daa7  push 0x40fb38 
0057daac  mov dword ptr [ebp - 0x114], ebx 
0057dab2  push ecx 
0057dab3  call dword ptr [0x5ea2b8] __vbaStrI2
0057dab9  mov edx, eax 
0057dabb  lea ecx, [ebp - 0x6c] 
0057dabe  call dword ptr [0x5ea4e8] __vbaStrMove
0057dac4  push eax 
0057dac5  call dword ptr [0x5ea318] __vbaStrCat
0057dacb  mov dword ptr [ebp - 0x94], eax 
0057dad1  lea edx, [ebp - 0x74] 
0057dad4  push edx 
0057dad5  lea eax, [ebp - 0x44] 
0057dad8  mov dword ptr [ebp - 0x9c], 8 
0057dae2  mov ebx, dword ptr [ebx] 
0057dae4  push eax 
0057dae5  call dword ptr [0x5ea450] __vbaI2Var
0057daeb  mov edx, dword ptr [ebp - 0x9c] 
0057daf1  mov dword ptr [ebp - 0x2cc], ebx 
0057daf7  mov ebx, dword ptr [ebp - 0x114] 
0057dafd  push eax 
0057dafe  mov eax, dword ptr [ebp - 0x98] 
0057db04  sub esp, 0x10 
0057db07  mov ecx, esp 
0057db09  mov dword ptr [ecx], edx 
0057db0b  mov edx, dword ptr [ebp - 0x94] 
0057db11  mov dword ptr [ecx + 4], eax 
0057db14  mov eax, dword ptr [ebp - 0x90] 
0057db1a  mov dword ptr [ecx + 8], edx 
0057db1d  mov dword ptr [ecx + 0xc], eax 
0057db20  mov ecx, dword ptr [ebp - 0x2cc] 
0057db26  push ebx 
0057db27  call dword ptr [ecx + 0x34] 
0057db2a  test eax, eax 
0057db2c  jge 0x57db3d 
0057db2e  push 0x34 
0057db30  push 0x40c8d8 
0057db35  push ebx 
0057db36  push eax 
0057db37  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057db3d  mov eax, dword ptr [ebp - 0x74] 
0057db40  mov ebx, dword ptr [esi] 
0057db42  push eax 
0057db43  lea edx, [ebp - 0x78] 
0057db46  push edx 
0057db47  mov dword ptr [ebp - 0x74], 0 
0057db4e  call edi 
0057db50  push eax 
0057db51  push esi 
0057db52  call dword ptr [ebx + 0x154] 
0057db58  test eax, eax 
0057db5a  jge 0x57db6e 
0057db5c  push 0x154 
0057db61  push 0x40f668 
0057db66  push esi 
0057db67  push eax 
0057db68  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057db6e  lea ecx, [ebp - 0x6c] 
0057db71  call dword ptr [0x5ea510] __vbaFreeStr
0057db77  lea ecx, [ebp - 0x78] 
0057db7a  call dword ptr [0x5ea514] __vbaFreeObj
0057db80  lea ecx, [ebp - 0x9c] 
0057db86  call dword ptr [0x5ea2d8] __vbaFreeVar
0057db8c  mov eax, dword ptr [esi] 
0057db8e  push esi 
0057db8f  call dword ptr [eax + 0x314] 
0057db95  push eax 
0057db96  lea ecx, [ebp - 0x7c] 
0057db99  push ecx 
0057db9a  call edi 
0057db9c  mov dword ptr [ebp - 0x11c], eax 
0057dba2  mov eax, dword ptr [0x5e136c] 
0057dba7  test eax, eax 
0057dba9  jne 0x57dbbb 
0057dbab  push 0x5e136c 
0057dbb0  push 0x40c8e8 
0057dbb5  call dword ptr [0x5ea460] __vbaNew2
0057dbbb  mov ebx, dword ptr [0x5e136c] 
0057dbc1  xor edx, edx 
0057dbc3  mov dx, word ptr [0x5e0088] 
0057dbca  push 0x40fb60 
0057dbcf  mov dword ptr [ebp - 0x114], ebx 
0057dbd5  push edx 
0057dbd6  call dword ptr [0x5ea2b8] __vbaStrI2
0057dbdc  mov edx, eax 
0057dbde  lea ecx, [ebp - 0x6c] 
0057dbe1  call dword ptr [0x5ea4e8] __vbaStrMove
0057dbe7  push eax 
0057dbe8  call dword ptr [0x5ea318] __vbaStrCat
0057dbee  mov dword ptr [ebp - 0x94], eax 
0057dbf4  lea eax, [ebp - 0x74] 
0057dbf7  push eax 
0057dbf8  lea ecx, [ebp - 0x44] 
0057dbfb  mov dword ptr [ebp - 0x9c], 8 
0057dc05  mov ebx, dword ptr [ebx] 
0057dc07  push ecx 
0057dc08  call dword ptr [0x5ea450] __vbaI2Var
0057dc0e  mov ecx, dword ptr [ebp - 0x98] 
0057dc14  mov dword ptr [ebp - 0x2d0], ebx 
0057dc1a  mov ebx, dword ptr [ebp - 0x114] 
0057dc20  push eax 
0057dc21  mov eax, dword ptr [ebp - 0x9c] 
0057dc27  sub esp, 0x10 
0057dc2a  mov edx, esp 
0057dc2c  mov dword ptr [edx], eax 
0057dc2e  mov eax, dword ptr [ebp - 0x94] 
0057dc34  mov dword ptr [edx + 4], ecx 
0057dc37  mov ecx, dword ptr [ebp - 0x90] 
0057dc3d  mov dword ptr [edx + 8], eax 
0057dc40  mov dword ptr [edx + 0xc], ecx 
0057dc43  mov edx, dword ptr [ebp - 0x2d0] 
0057dc49  push ebx 
0057dc4a  call dword ptr [edx + 0x34] 
0057dc4d  test eax, eax 
0057dc4f  jge 0x57dc60 
0057dc51  push 0x34 
0057dc53  push 0x40c8d8 
0057dc58  push ebx 
0057dc59  push eax 
0057dc5a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057dc60  mov eax, dword ptr [ebp - 0x74] 
0057dc63  mov ecx, dword ptr [ebp - 0x11c] 
0057dc69  push eax 
0057dc6a  lea edx, [ebp - 0x78] 
0057dc6d  mov dword ptr [ebp - 0x74], 0 
0057dc74  mov ebx, dword ptr [ecx] 
0057dc76  push edx 
0057dc77  call edi 
0057dc79  push eax 
0057dc7a  mov dword ptr [ebp - 0x2d4], ebx 
0057dc80  mov ebx, dword ptr [ebp - 0x11c] 
0057dc86  mov eax, dword ptr [ebp - 0x2d4] 
0057dc8c  push ebx 
0057dc8d  call dword ptr [eax + 0x64] 
0057dc90  test eax, eax 
0057dc92  jge 0x57dca3 
0057dc94  push 0x64 
0057dc96  push 0x40d8e0 
0057dc9b  push ebx 
0057dc9c  push eax 
0057dc9d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057dca3  lea ecx, [ebp - 0x6c] 
0057dca6  call dword ptr [0x5ea510] __vbaFreeStr
0057dcac  lea ecx, [ebp - 0x7c] 
0057dcaf  push ecx 
0057dcb0  lea edx, [ebp - 0x78] 
0057dcb3  push edx 
0057dcb4  push 2 
0057dcb6  call dword ptr [0x5ea300] __vbaFreeObjList
0057dcbc  add esp, 0xc 
0057dcbf  lea ecx, [ebp - 0x9c] 
0057dcc5  call dword ptr [0x5ea2d8] __vbaFreeVar
0057dccb  mov eax, dword ptr [esi] 
0057dccd  push esi 
0057dcce  call dword ptr [eax + 0x2fc] 
0057dcd4  push eax 
0057dcd5  lea ecx, [ebp - 0x7c] 
0057dcd8  push ecx 
0057dcd9  call edi 
0057dcdb  mov dword ptr [ebp - 0x11c], eax 
0057dce1  mov eax, dword ptr [0x5e136c] 
0057dce6  test eax, eax 
0057dce8  jne 0x57dcfa 
0057dcea  push 0x5e136c 
0057dcef  push 0x40c8e8 
0057dcf4  call dword ptr [0x5ea460] __vbaNew2
0057dcfa  mov ebx, dword ptr [0x5e136c] 
0057dd00  xor edx, edx 
0057dd02  mov dx, word ptr [0x5e0088] 
0057dd09  push 0x40f394 
0057dd0e  mov dword ptr [ebp - 0x114], ebx 
0057dd14  push edx 
0057dd15  call dword ptr [0x5ea2b8] __vbaStrI2
0057dd1b  mov edx, eax 
0057dd1d  lea ecx, [ebp - 0x6c] 
0057dd20  call dword ptr [0x5ea4e8] __vbaStrMove
0057dd26  push eax 
0057dd27  call dword ptr [0x5ea318] __vbaStrCat
0057dd2d  mov dword ptr [ebp - 0x94], eax 
0057dd33  lea eax, [ebp - 0x74] 
0057dd36  push eax 
0057dd37  lea ecx, [ebp - 0x44] 
0057dd3a  mov dword ptr [ebp - 0x9c], 8 
0057dd44  mov ebx, dword ptr [ebx] 
0057dd46  push ecx 
0057dd47  call dword ptr [0x5ea450] __vbaI2Var
0057dd4d  mov ecx, dword ptr [ebp - 0x98] 
0057dd53  mov dword ptr [ebp - 0x2d8], ebx 
0057dd59  mov ebx, dword ptr [ebp - 0x114] 
0057dd5f  push eax 
0057dd60  mov eax, dword ptr [ebp - 0x9c] 
0057dd66  sub esp, 0x10 
0057dd69  mov edx, esp 
0057dd6b  mov dword ptr [edx], eax 
0057dd6d  mov eax, dword ptr [ebp - 0x94] 
0057dd73  mov dword ptr [edx + 4], ecx 
0057dd76  mov ecx, dword ptr [ebp - 0x90] 
0057dd7c  mov dword ptr [edx + 8], eax 
0057dd7f  mov dword ptr [edx + 0xc], ecx 
0057dd82  mov edx, dword ptr [ebp - 0x2d8] 
0057dd88  push ebx 
0057dd89  call dword ptr [edx + 0x34] 
0057dd8c  test eax, eax 
0057dd8e  jge 0x57dd9f 
0057dd90  push 0x34 
0057dd92  push 0x40c8d8 
0057dd97  push ebx 
0057dd98  push eax 
0057dd99  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057dd9f  mov eax, dword ptr [ebp - 0x74] 
0057dda2  mov ecx, dword ptr [ebp - 0x11c] 
0057dda8  push eax 
0057dda9  lea edx, [ebp - 0x78] 
0057ddac  mov dword ptr [ebp - 0x74], 0 
0057ddb3  mov ebx, dword ptr [ecx] 
0057ddb5  push edx 
0057ddb6  call edi 
0057ddb8  push eax 
0057ddb9  mov dword ptr [ebp - 0x2dc], ebx 
0057ddbf  mov ebx, dword ptr [ebp - 0x11c] 
0057ddc5  mov eax, dword ptr [ebp - 0x2dc] 
0057ddcb  push ebx 
0057ddcc  call dword ptr [eax + 0x64] 
0057ddcf  test eax, eax 
0057ddd1  jge 0x57dde2 
0057ddd3  push 0x64 
0057ddd5  push 0x40d8e0 
0057ddda  push ebx 
0057dddb  push eax 
0057dddc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057dde2  lea ecx, [ebp - 0x6c] 
0057dde5  call dword ptr [0x5ea510] __vbaFreeStr
0057ddeb  lea ecx, [ebp - 0x7c] 
0057ddee  push ecx 
0057ddef  lea edx, [ebp - 0x78] 
0057ddf2  push edx 
0057ddf3  push 2 
0057ddf5  call dword ptr [0x5ea300] __vbaFreeObjList
0057ddfb  add esp, 0xc 
0057ddfe  lea ecx, [ebp - 0x9c] 
0057de04  call dword ptr [0x5ea2d8] __vbaFreeVar
0057de0a  mov eax, dword ptr [0x5e136c] 
0057de0f  test eax, eax 
0057de11  jne 0x57de23 
0057de13  push 0x5e136c 
0057de18  push 0x40c8e8 
0057de1d  call dword ptr [0x5ea460] __vbaNew2
0057de23  mov ebx, dword ptr [0x5e136c] 
0057de29  xor eax, eax 
0057de2b  mov ax, word ptr [0x5e0088] 
0057de31  push 0x40e3e0 
0057de36  mov dword ptr [ebp - 0x114], ebx 
0057de3c  push eax 
0057de3d  call dword ptr [0x5ea2b8] __vbaStrI2
0057de43  mov edx, eax 
0057de45  lea ecx, [ebp - 0x6c] 
0057de48  call dword ptr [0x5ea4e8] __vbaStrMove
0057de4e  push eax 
0057de4f  call dword ptr [0x5ea318] __vbaStrCat
0057de55  mov edx, eax 
0057de57  lea ecx, [ebp - 0x70] 
0057de5a  call dword ptr [0x5ea4e8] __vbaStrMove
0057de60  push eax 
0057de61  push 0x40fb88 
0057de66  call dword ptr [0x5ea318] __vbaStrCat
0057de6c  lea ecx, [ebp - 0x74] 
0057de6f  push ecx 
0057de70  lea edx, [ebp - 0x44] 
0057de73  mov dword ptr [ebp - 0x94], eax 
0057de79  mov dword ptr [ebp - 0x9c], 8 
0057de83  mov ebx, dword ptr [ebx] 
0057de85  push edx 
0057de86  call dword ptr [0x5ea450] __vbaI2Var
0057de8c  mov ecx, dword ptr [ebp - 0x9c] 
0057de92  mov edx, dword ptr [ebp - 0x98] 
0057de98  mov dword ptr [ebp - 0x2e0], ebx 
0057de9e  mov ebx, dword ptr [ebp - 0x114] 
0057dea4  push eax 
0057dea5  sub esp, 0x10 
0057dea8  mov eax, esp 
0057deaa  mov dword ptr [eax], ecx 
0057deac  mov ecx, dword ptr [ebp - 0x94] 
0057deb2  mov dword ptr [eax + 4], edx 
0057deb5  mov edx, dword ptr [ebp - 0x90] 
0057debb  mov dword ptr [eax + 8], ecx 
0057debe  mov dword ptr [eax + 0xc], edx 
0057dec1  mov eax, dword ptr [ebp - 0x2e0] 
0057dec7  push ebx 
0057dec8  call dword ptr [eax + 0x34] 
0057decb  test eax, eax 
0057decd  jge 0x57dede 
0057decf  push 0x34 
0057ded1  push 0x40c8d8 
0057ded6  push ebx 
0057ded7  push eax 
0057ded8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057dede  mov ecx, dword ptr [esi] 
0057dee0  push 0x40c928 
0057dee5  push 0 
0057dee7  push 4 
0057dee9  push esi 
0057deea  call dword ptr [ecx + 0x344] 
0057def0  push eax 
0057def1  lea edx, [ebp - 0x78] 
0057def4  push edx 
0057def5  call edi 
0057def7  push eax 
0057def8  lea eax, [ebp - 0xac] 
0057defe  push eax 
0057deff  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057df05  add esp, 0x10 
0057df08  push eax 
0057df09  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057df0f  push eax 
0057df10  lea ecx, [ebp - 0x7c] 
0057df13  push ecx 
0057df14  call edi 
0057df16  mov ebx, eax 
0057df18  mov eax, dword ptr [ebp - 0x74] 
0057df1b  mov dword ptr [ebp - 0xd4], eax 
0057df21  lea eax, [ebp - 0x80] 
0057df24  push eax 
0057df25  lea ecx, [ebp - 0xdc] 
0057df2b  push ecx 
0057df2c  lea eax, [ebp - 0xcc] 
0057df32  push eax 
0057df33  lea ecx, [ebp - 0xbc] 
0057df39  push ecx 
0057df3a  mov dword ptr [ebp - 0x74], 0 
0057df41  mov dword ptr [ebp - 0xdc], 9 
0057df4b  mov dword ptr [ebp - 0xc4], 0x80020004 
0057df55  mov dword ptr [ebp - 0xcc], 0xa 
0057df5f  mov dword ptr [ebp - 0xb4], 1 
0057df69  mov dword ptr [ebp - 0xbc], 2 
0057df73  mov edx, dword ptr [ebx] 
0057df75  push ebx 
0057df76  call dword ptr [edx + 0x2c] 
0057df79  test eax, eax 
0057df7b  jge 0x57df8c 
0057df7d  push 0x2c 
0057df7f  push 0x40c928 
0057df84  push ebx 
0057df85  push eax 
0057df86  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057df8c  mov eax, dword ptr [ebp - 0x80] 
0057df8f  push eax 
0057df90  lea edx, [ebp - 0x68] 
0057df93  push edx 
0057df94  mov dword ptr [ebp - 0x80], 0 
0057df9b  call dword ptr [0x5ea478] __vbaVarSetObj
0057dfa1  lea eax, [ebp - 0x70] 
0057dfa4  push eax 
0057dfa5  lea ecx, [ebp - 0x6c] 
0057dfa8  push ecx 
0057dfa9  push 2 
0057dfab  call dword ptr [0x5ea484] __vbaFreeStrList
0057dfb1  add esp, 0xc 
0057dfb4  lea edx, [ebp - 0x7c] 
0057dfb7  push edx 
0057dfb8  lea eax, [ebp - 0x78] 
0057dfbb  push eax 
0057dfbc  push 2 
0057dfbe  call dword ptr [0x5ea300] __vbaFreeObjList
0057dfc4  add esp, 0xc 
0057dfc7  lea ecx, [ebp - 0xdc] 
0057dfcd  push ecx 
0057dfce  lea edx, [ebp - 0xcc] 
0057dfd4  push edx 
0057dfd5  lea eax, [ebp - 0xbc] 
0057dfdb  push eax 
0057dfdc  lea ecx, [ebp - 0xac] 
0057dfe2  push ecx 
0057dfe3  lea edx, [ebp - 0x9c] 
0057dfe9  push edx 
0057dfea  push 5 
0057dfec  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057dff2  mov eax, dword ptr [0x5e136c] 
0057dff7  add esp, 0x18 
0057dffa  test eax, eax 
0057dffc  jne 0x57e00e 
0057dffe  push 0x5e136c 
0057e003  push 0x40c8e8 
0057e008  call dword ptr [0x5ea460] __vbaNew2
0057e00e  mov ebx, dword ptr [0x5e136c] 
0057e014  xor eax, eax 
0057e016  mov ax, word ptr [0x5e0088] 
0057e01c  push 0x40e3e0 
0057e021  mov dword ptr [ebp - 0x114], ebx 
0057e027  push eax 
0057e028  call dword ptr [0x5ea2b8] __vbaStrI2
0057e02e  mov edx, eax 
0057e030  lea ecx, [ebp - 0x6c] 
0057e033  call dword ptr [0x5ea4e8] __vbaStrMove
0057e039  push eax 
0057e03a  call dword ptr [0x5ea318] __vbaStrCat
0057e040  mov edx, eax 
0057e042  lea ecx, [ebp - 0x70] 
0057e045  call dword ptr [0x5ea4e8] __vbaStrMove
0057e04b  push eax 
0057e04c  push 0x40fba4 
0057e051  call dword ptr [0x5ea318] __vbaStrCat
0057e057  lea ecx, [ebp - 0x74] 
0057e05a  push ecx 
0057e05b  lea edx, [ebp - 0x44] 
0057e05e  mov dword ptr [ebp - 0x94], eax 
0057e064  mov dword ptr [ebp - 0x9c], 8 
0057e06e  mov ebx, dword ptr [ebx] 
0057e070  push edx 
0057e071  call dword ptr [0x5ea450] __vbaI2Var
0057e077  mov ecx, dword ptr [ebp - 0x9c] 
0057e07d  mov edx, dword ptr [ebp - 0x98] 
0057e083  mov dword ptr [ebp - 0x2e4], ebx 
0057e089  mov ebx, dword ptr [ebp - 0x114] 
0057e08f  push eax 
0057e090  sub esp, 0x10 
0057e093  mov eax, esp 
0057e095  mov dword ptr [eax], ecx 
0057e097  mov ecx, dword ptr [ebp - 0x94] 
0057e09d  mov dword ptr [eax + 4], edx 
0057e0a0  mov edx, dword ptr [ebp - 0x90] 
0057e0a6  mov dword ptr [eax + 8], ecx 
0057e0a9  mov dword ptr [eax + 0xc], edx 
0057e0ac  mov eax, dword ptr [ebp - 0x2e4] 
0057e0b2  push ebx 
0057e0b3  call dword ptr [eax + 0x34] 
0057e0b6  test eax, eax 
0057e0b8  jge 0x57e0c9 
0057e0ba  push 0x34 
0057e0bc  push 0x40c8d8 
0057e0c1  push ebx 
0057e0c2  push eax 
0057e0c3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e0c9  mov ecx, dword ptr [esi] 
0057e0cb  push 0x40c928 
0057e0d0  push 0 
0057e0d2  push 4 
0057e0d4  push esi 
0057e0d5  call dword ptr [ecx + 0x344] 
0057e0db  push eax 
0057e0dc  lea edx, [ebp - 0x78] 
0057e0df  push edx 
0057e0e0  call edi 
0057e0e2  push eax 
0057e0e3  lea eax, [ebp - 0xac] 
0057e0e9  push eax 
0057e0ea  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057e0f0  add esp, 0x10 
0057e0f3  push eax 
0057e0f4  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057e0fa  push eax 
0057e0fb  lea ecx, [ebp - 0x7c] 
0057e0fe  push ecx 
0057e0ff  call edi 
0057e101  mov ebx, eax 
0057e103  mov eax, dword ptr [ebp - 0x74] 
0057e106  mov dword ptr [ebp - 0xd4], eax 
0057e10c  mov eax, 2 
0057e111  mov dword ptr [ebp - 0xb4], eax 
0057e117  mov dword ptr [ebp - 0xbc], eax 
0057e11d  lea eax, [ebp - 0x80] 
0057e120  push eax 
0057e121  lea ecx, [ebp - 0xdc] 
0057e127  push ecx 
0057e128  lea eax, [ebp - 0xcc] 
0057e12e  push eax 
0057e12f  lea ecx, [ebp - 0xbc] 
0057e135  push ecx 
0057e136  mov dword ptr [ebp - 0x74], 0 
0057e13d  mov dword ptr [ebp - 0xdc], 9 
0057e147  mov dword ptr [ebp - 0xc4], 0x80020004 
0057e151  mov dword ptr [ebp - 0xcc], 0xa 
0057e15b  mov edx, dword ptr [ebx] 
0057e15d  push ebx 
0057e15e  call dword ptr [edx + 0x2c] 
0057e161  test eax, eax 
0057e163  jge 0x57e174 
0057e165  push 0x2c 
0057e167  push 0x40c928 
0057e16c  push ebx 
0057e16d  push eax 
0057e16e  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e174  mov eax, dword ptr [ebp - 0x80] 
0057e177  push eax 
0057e178  lea edx, [ebp - 0x68] 
0057e17b  push edx 
0057e17c  mov dword ptr [ebp - 0x80], 0 
0057e183  call dword ptr [0x5ea478] __vbaVarSetObj
0057e189  lea eax, [ebp - 0x70] 
0057e18c  push eax 
0057e18d  lea ecx, [ebp - 0x6c] 
0057e190  push ecx 
0057e191  push 2 
0057e193  call dword ptr [0x5ea484] __vbaFreeStrList
0057e199  add esp, 0xc 
0057e19c  lea edx, [ebp - 0x7c] 
0057e19f  push edx 
0057e1a0  lea eax, [ebp - 0x78] 
0057e1a3  push eax 
0057e1a4  push 2 
0057e1a6  call dword ptr [0x5ea300] __vbaFreeObjList
0057e1ac  add esp, 0xc 
0057e1af  lea ecx, [ebp - 0xdc] 
0057e1b5  push ecx 
0057e1b6  lea edx, [ebp - 0xcc] 
0057e1bc  push edx 
0057e1bd  lea eax, [ebp - 0xbc] 
0057e1c3  push eax 
0057e1c4  lea ecx, [ebp - 0xac] 
0057e1ca  push ecx 
0057e1cb  lea edx, [ebp - 0x9c] 
0057e1d1  push edx 
0057e1d2  push 5 
0057e1d4  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057e1da  mov eax, dword ptr [0x5e136c] 
0057e1df  add esp, 0x18 
0057e1e2  test eax, eax 
0057e1e4  jne 0x57e1f6 
0057e1e6  push 0x5e136c 
0057e1eb  push 0x40c8e8 
0057e1f0  call dword ptr [0x5ea460] __vbaNew2
0057e1f6  mov ebx, dword ptr [0x5e136c] 
0057e1fc  xor eax, eax 
0057e1fe  mov ax, word ptr [0x5e0088] 
0057e204  push 0x40fbbc 
0057e209  mov dword ptr [ebp - 0x114], ebx 
0057e20f  push eax 
0057e210  call dword ptr [0x5ea2b8] __vbaStrI2
0057e216  mov edx, eax 
0057e218  lea ecx, [ebp - 0x6c] 
0057e21b  call dword ptr [0x5ea4e8] __vbaStrMove
0057e221  push eax 
0057e222  call dword ptr [0x5ea318] __vbaStrCat
0057e228  mov edx, eax 
0057e22a  lea ecx, [ebp - 0x70] 
0057e22d  call dword ptr [0x5ea4e8] __vbaStrMove
0057e233  push eax 
0057e234  push 0x40fbd4 
0057e239  call dword ptr [0x5ea318] __vbaStrCat
0057e23f  lea ecx, [ebp - 0x74] 
0057e242  push ecx 
0057e243  lea edx, [ebp - 0x44] 
0057e246  mov dword ptr [ebp - 0x94], eax 
0057e24c  mov dword ptr [ebp - 0x9c], 8 
0057e256  mov ebx, dword ptr [ebx] 
0057e258  push edx 
0057e259  call dword ptr [0x5ea450] __vbaI2Var
0057e25f  mov ecx, dword ptr [ebp - 0x9c] 
0057e265  mov edx, dword ptr [ebp - 0x98] 
0057e26b  mov dword ptr [ebp - 0x2e8], ebx 
0057e271  mov ebx, dword ptr [ebp - 0x114] 
0057e277  push eax 
0057e278  sub esp, 0x10 
0057e27b  mov eax, esp 
0057e27d  mov dword ptr [eax], ecx 
0057e27f  mov ecx, dword ptr [ebp - 0x94] 
0057e285  mov dword ptr [eax + 4], edx 
0057e288  mov edx, dword ptr [ebp - 0x90] 
0057e28e  mov dword ptr [eax + 8], ecx 
0057e291  mov dword ptr [eax + 0xc], edx 
0057e294  mov eax, dword ptr [ebp - 0x2e8] 
0057e29a  push ebx 
0057e29b  call dword ptr [eax + 0x34] 
0057e29e  test eax, eax 
0057e2a0  jge 0x57e2b1 
0057e2a2  push 0x34 
0057e2a4  push 0x40c8d8 
0057e2a9  push ebx 
0057e2aa  push eax 
0057e2ab  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e2b1  mov ecx, dword ptr [esi] 
0057e2b3  push 0x40c928 
0057e2b8  push 0 
0057e2ba  push 4 
0057e2bc  push esi 
0057e2bd  call dword ptr [ecx + 0x344] 
0057e2c3  push eax 
0057e2c4  lea edx, [ebp - 0x78] 
0057e2c7  push edx 
0057e2c8  call edi 
0057e2ca  push eax 
0057e2cb  lea eax, [ebp - 0xac] 
0057e2d1  push eax 
0057e2d2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057e2d8  add esp, 0x10 
0057e2db  push eax 
0057e2dc  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057e2e2  push eax 
0057e2e3  lea ecx, [ebp - 0x7c] 
0057e2e6  push ecx 
0057e2e7  call edi 
0057e2e9  mov ebx, eax 
0057e2eb  mov eax, dword ptr [ebp - 0x74] 
0057e2ee  mov dword ptr [ebp - 0xd4], eax 
0057e2f4  lea eax, [ebp - 0x80] 
0057e2f7  push eax 
0057e2f8  lea ecx, [ebp - 0xdc] 
0057e2fe  push ecx 
0057e2ff  lea eax, [ebp - 0xcc] 
0057e305  push eax 
0057e306  lea ecx, [ebp - 0xbc] 
0057e30c  push ecx 
0057e30d  mov dword ptr [ebp - 0x74], 0 
0057e314  mov dword ptr [ebp - 0xdc], 9 
0057e31e  mov dword ptr [ebp - 0xc4], 0x80020004 
0057e328  mov dword ptr [ebp - 0xcc], 0xa 
0057e332  mov dword ptr [ebp - 0xb4], 3 
0057e33c  mov dword ptr [ebp - 0xbc], 2 
0057e346  mov edx, dword ptr [ebx] 
0057e348  push ebx 
0057e349  call dword ptr [edx + 0x2c] 
0057e34c  test eax, eax 
0057e34e  jge 0x57e35f 
0057e350  push 0x2c 
0057e352  push 0x40c928 
0057e357  push ebx 
0057e358  push eax 
0057e359  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e35f  mov eax, dword ptr [ebp - 0x80] 
0057e362  push eax 
0057e363  lea edx, [ebp - 0x68] 
0057e366  push edx 
0057e367  mov dword ptr [ebp - 0x80], 0 
0057e36e  call dword ptr [0x5ea478] __vbaVarSetObj
0057e374  lea eax, [ebp - 0x70] 
0057e377  push eax 
0057e378  lea ecx, [ebp - 0x6c] 
0057e37b  push ecx 
0057e37c  push 2 
0057e37e  call dword ptr [0x5ea484] __vbaFreeStrList
0057e384  add esp, 0xc 
0057e387  lea edx, [ebp - 0x7c] 
0057e38a  push edx 
0057e38b  lea eax, [ebp - 0x78] 
0057e38e  push eax 
0057e38f  push 2 
0057e391  call dword ptr [0x5ea300] __vbaFreeObjList
0057e397  add esp, 0xc 
0057e39a  lea ecx, [ebp - 0xdc] 
0057e3a0  push ecx 
0057e3a1  lea edx, [ebp - 0xcc] 
0057e3a7  push edx 
0057e3a8  lea eax, [ebp - 0xbc] 
0057e3ae  push eax 
0057e3af  lea ecx, [ebp - 0xac] 
0057e3b5  push ecx 
0057e3b6  lea edx, [ebp - 0x9c] 
0057e3bc  push edx 
0057e3bd  push 5 
0057e3bf  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057e3c5  mov eax, dword ptr [0x5e136c] 
0057e3ca  add esp, 0x18 
0057e3cd  test eax, eax 
0057e3cf  jne 0x57e3e1 
0057e3d1  push 0x5e136c 
0057e3d6  push 0x40c8e8 
0057e3db  call dword ptr [0x5ea460] __vbaNew2
0057e3e1  mov ebx, dword ptr [0x5e136c] 
0057e3e7  xor eax, eax 
0057e3e9  mov ax, word ptr [0x5e0088] 
0057e3ef  push 0x40fbbc 
0057e3f4  mov dword ptr [ebp - 0x114], ebx 
0057e3fa  push eax 
0057e3fb  call dword ptr [0x5ea2b8] __vbaStrI2
0057e401  mov edx, eax 
0057e403  lea ecx, [ebp - 0x6c] 
0057e406  call dword ptr [0x5ea4e8] __vbaStrMove
0057e40c  push eax 
0057e40d  call dword ptr [0x5ea318] __vbaStrCat
0057e413  mov edx, eax 
0057e415  lea ecx, [ebp - 0x70] 
0057e418  call dword ptr [0x5ea4e8] __vbaStrMove
0057e41e  push eax 
0057e41f  push 0x40fbec 
0057e424  call dword ptr [0x5ea318] __vbaStrCat
0057e42a  lea ecx, [ebp - 0x74] 
0057e42d  push ecx 
0057e42e  lea edx, [ebp - 0x44] 
0057e431  mov dword ptr [ebp - 0x94], eax 
0057e437  mov dword ptr [ebp - 0x9c], 8 
0057e441  mov ebx, dword ptr [ebx] 
0057e443  push edx 
0057e444  call dword ptr [0x5ea450] __vbaI2Var
0057e44a  mov ecx, dword ptr [ebp - 0x9c] 
0057e450  mov edx, dword ptr [ebp - 0x98] 
0057e456  mov dword ptr [ebp - 0x2ec], ebx 
0057e45c  mov ebx, dword ptr [ebp - 0x114] 
0057e462  push eax 
0057e463  sub esp, 0x10 
0057e466  mov eax, esp 
0057e468  mov dword ptr [eax], ecx 
0057e46a  mov ecx, dword ptr [ebp - 0x94] 
0057e470  mov dword ptr [eax + 4], edx 
0057e473  mov edx, dword ptr [ebp - 0x90] 
0057e479  mov dword ptr [eax + 8], ecx 
0057e47c  mov dword ptr [eax + 0xc], edx 
0057e47f  mov eax, dword ptr [ebp - 0x2ec] 
0057e485  push ebx 
0057e486  call dword ptr [eax + 0x34] 
0057e489  test eax, eax 
0057e48b  jge 0x57e49c 
0057e48d  push 0x34 
0057e48f  push 0x40c8d8 
0057e494  push ebx 
0057e495  push eax 
0057e496  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e49c  mov ecx, dword ptr [esi] 
0057e49e  push 0x40c928 
0057e4a3  push 0 
0057e4a5  push 4 
0057e4a7  push esi 
0057e4a8  call dword ptr [ecx + 0x344] 
0057e4ae  push eax 
0057e4af  lea edx, [ebp - 0x78] 
0057e4b2  push edx 
0057e4b3  call edi 
0057e4b5  push eax 
0057e4b6  lea eax, [ebp - 0xac] 
0057e4bc  push eax 
0057e4bd  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057e4c3  add esp, 0x10 
0057e4c6  push eax 
0057e4c7  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057e4cd  push eax 
0057e4ce  lea ecx, [ebp - 0x7c] 
0057e4d1  push ecx 
0057e4d2  call edi 
0057e4d4  mov ebx, eax 
0057e4d6  mov eax, dword ptr [ebp - 0x74] 
0057e4d9  mov dword ptr [ebp - 0xd4], eax 
0057e4df  lea eax, [ebp - 0x80] 
0057e4e2  push eax 
0057e4e3  lea ecx, [ebp - 0xdc] 
0057e4e9  push ecx 
0057e4ea  lea eax, [ebp - 0xcc] 
0057e4f0  push eax 
0057e4f1  lea ecx, [ebp - 0xbc] 
0057e4f7  push ecx 
0057e4f8  mov dword ptr [ebp - 0x74], 0 
0057e4ff  mov dword ptr [ebp - 0xdc], 9 
0057e509  mov dword ptr [ebp - 0xc4], 0x80020004 
0057e513  mov dword ptr [ebp - 0xcc], 0xa 
0057e51d  mov dword ptr [ebp - 0xb4], 4 
0057e527  mov dword ptr [ebp - 0xbc], 2 
0057e531  mov edx, dword ptr [ebx] 
0057e533  push ebx 
0057e534  call dword ptr [edx + 0x2c] 
0057e537  test eax, eax 
0057e539  jge 0x57e54a 
0057e53b  push 0x2c 
0057e53d  push 0x40c928 
0057e542  push ebx 
0057e543  push eax 
0057e544  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e54a  mov eax, dword ptr [ebp - 0x80] 
0057e54d  push eax 
0057e54e  lea edx, [ebp - 0x68] 
0057e551  push edx 
0057e552  mov dword ptr [ebp - 0x80], 0 
0057e559  call dword ptr [0x5ea478] __vbaVarSetObj
0057e55f  lea eax, [ebp - 0x70] 
0057e562  push eax 
0057e563  lea ecx, [ebp - 0x6c] 
0057e566  push ecx 
0057e567  push 2 
0057e569  call dword ptr [0x5ea484] __vbaFreeStrList
0057e56f  add esp, 0xc 
0057e572  lea edx, [ebp - 0x7c] 
0057e575  push edx 
0057e576  lea eax, [ebp - 0x78] 
0057e579  push eax 
0057e57a  push 2 
0057e57c  call dword ptr [0x5ea300] __vbaFreeObjList
0057e582  add esp, 0xc 
0057e585  lea ecx, [ebp - 0xdc] 
0057e58b  push ecx 
0057e58c  lea edx, [ebp - 0xcc] 
0057e592  push edx 
0057e593  lea eax, [ebp - 0xbc] 
0057e599  push eax 
0057e59a  lea ecx, [ebp - 0xac] 
0057e5a0  push ecx 
0057e5a1  lea edx, [ebp - 0x9c] 
0057e5a7  push edx 
0057e5a8  push 5 
0057e5aa  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057e5b0  mov eax, dword ptr [0x5e136c] 
0057e5b5  add esp, 0x18 
0057e5b8  test eax, eax 
0057e5ba  jne 0x57e5cc 
0057e5bc  push 0x5e136c 
0057e5c1  push 0x40c8e8 
0057e5c6  call dword ptr [0x5ea460] __vbaNew2
0057e5cc  mov ebx, dword ptr [0x5e136c] 
0057e5d2  xor eax, eax 
0057e5d4  mov ax, word ptr [0x5e0088] 
0057e5da  push 0x40fbbc 
0057e5df  mov dword ptr [ebp - 0x114], ebx 
0057e5e5  push eax 
0057e5e6  call dword ptr [0x5ea2b8] __vbaStrI2
0057e5ec  mov edx, eax 
0057e5ee  lea ecx, [ebp - 0x6c] 
0057e5f1  call dword ptr [0x5ea4e8] __vbaStrMove
0057e5f7  push eax 
0057e5f8  call dword ptr [0x5ea318] __vbaStrCat
0057e5fe  mov edx, eax 
0057e600  lea ecx, [ebp - 0x70] 
0057e603  call dword ptr [0x5ea4e8] __vbaStrMove
0057e609  push eax 
0057e60a  push 0x40fc08 
0057e60f  call dword ptr [0x5ea318] __vbaStrCat
0057e615  lea ecx, [ebp - 0x74] 
0057e618  push ecx 
0057e619  lea edx, [ebp - 0x44] 
0057e61c  mov dword ptr [ebp - 0x94], eax 
0057e622  mov dword ptr [ebp - 0x9c], 8 
0057e62c  mov ebx, dword ptr [ebx] 
0057e62e  push edx 
0057e62f  call dword ptr [0x5ea450] __vbaI2Var
0057e635  mov ecx, dword ptr [ebp - 0x9c] 
0057e63b  mov edx, dword ptr [ebp - 0x98] 
0057e641  mov dword ptr [ebp - 0x2f0], ebx 
0057e647  mov ebx, dword ptr [ebp - 0x114] 
0057e64d  push eax 
0057e64e  sub esp, 0x10 
0057e651  mov eax, esp 
0057e653  mov dword ptr [eax], ecx 
0057e655  mov ecx, dword ptr [ebp - 0x94] 
0057e65b  mov dword ptr [eax + 4], edx 
0057e65e  mov edx, dword ptr [ebp - 0x90] 
0057e664  mov dword ptr [eax + 8], ecx 
0057e667  mov dword ptr [eax + 0xc], edx 
0057e66a  mov eax, dword ptr [ebp - 0x2f0] 
0057e670  push ebx 
0057e671  call dword ptr [eax + 0x34] 
0057e674  test eax, eax 
0057e676  jge 0x57e687 
0057e678  push 0x34 
0057e67a  push 0x40c8d8 
0057e67f  push ebx 
0057e680  push eax 
0057e681  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e687  mov ecx, dword ptr [esi] 
0057e689  push 0x40c928 
0057e68e  push 0 
0057e690  push 4 
0057e692  push esi 
0057e693  call dword ptr [ecx + 0x344] 
0057e699  push eax 
0057e69a  lea edx, [ebp - 0x78] 
0057e69d  push edx 
0057e69e  call edi 
0057e6a0  push eax 
0057e6a1  lea eax, [ebp - 0xac] 
0057e6a7  push eax 
0057e6a8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057e6ae  add esp, 0x10 
0057e6b1  push eax 
0057e6b2  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057e6b8  push eax 
0057e6b9  lea ecx, [ebp - 0x7c] 
0057e6bc  push ecx 
0057e6bd  call edi 
0057e6bf  mov ebx, eax 
0057e6c1  mov eax, dword ptr [ebp - 0x74] 
0057e6c4  mov dword ptr [ebp - 0xd4], eax 
0057e6ca  lea eax, [ebp - 0x80] 
0057e6cd  push eax 
0057e6ce  lea ecx, [ebp - 0xdc] 
0057e6d4  push ecx 
0057e6d5  lea eax, [ebp - 0xcc] 
0057e6db  push eax 
0057e6dc  lea ecx, [ebp - 0xbc] 
0057e6e2  push ecx 
0057e6e3  mov dword ptr [ebp - 0x74], 0 
0057e6ea  mov dword ptr [ebp - 0xdc], 9 
0057e6f4  mov dword ptr [ebp - 0xc4], 0x80020004 
0057e6fe  mov dword ptr [ebp - 0xcc], 0xa 
0057e708  mov dword ptr [ebp - 0xb4], 5 
0057e712  mov dword ptr [ebp - 0xbc], 2 
0057e71c  mov edx, dword ptr [ebx] 
0057e71e  push ebx 
0057e71f  call dword ptr [edx + 0x2c] 
0057e722  test eax, eax 
0057e724  jge 0x57e735 
0057e726  push 0x2c 
0057e728  push 0x40c928 
0057e72d  push ebx 
0057e72e  push eax 
0057e72f  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e735  mov eax, dword ptr [ebp - 0x80] 
0057e738  push eax 
0057e739  lea edx, [ebp - 0x68] 
0057e73c  push edx 
0057e73d  mov dword ptr [ebp - 0x80], 0 
0057e744  call dword ptr [0x5ea478] __vbaVarSetObj
0057e74a  lea eax, [ebp - 0x70] 
0057e74d  push eax 
0057e74e  lea ecx, [ebp - 0x6c] 
0057e751  push ecx 
0057e752  push 2 
0057e754  call dword ptr [0x5ea484] __vbaFreeStrList
0057e75a  add esp, 0xc 
0057e75d  lea edx, [ebp - 0x7c] 
0057e760  push edx 
0057e761  lea eax, [ebp - 0x78] 
0057e764  push eax 
0057e765  push 2 
0057e767  call dword ptr [0x5ea300] __vbaFreeObjList
0057e76d  add esp, 0xc 
0057e770  lea ecx, [ebp - 0xdc] 
0057e776  push ecx 
0057e777  lea edx, [ebp - 0xcc] 
0057e77d  push edx 
0057e77e  lea eax, [ebp - 0xbc] 
0057e784  push eax 
0057e785  lea ecx, [ebp - 0xac] 
0057e78b  push ecx 
0057e78c  lea edx, [ebp - 0x9c] 
0057e792  push edx 
0057e793  push 5 
0057e795  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057e79b  mov eax, dword ptr [0x5e136c] 
0057e7a0  add esp, 0x18 
0057e7a3  test eax, eax 
0057e7a5  jne 0x57e7b7 
0057e7a7  push 0x5e136c 
0057e7ac  push 0x40c8e8 
0057e7b1  call dword ptr [0x5ea460] __vbaNew2
0057e7b7  mov ebx, dword ptr [0x5e136c] 
0057e7bd  xor eax, eax 
0057e7bf  mov ax, word ptr [0x5e0088] 
0057e7c5  push 0x40fbbc 
0057e7ca  mov dword ptr [ebp - 0x114], ebx 
0057e7d0  push eax 
0057e7d1  call dword ptr [0x5ea2b8] __vbaStrI2
0057e7d7  mov edx, eax 
0057e7d9  lea ecx, [ebp - 0x6c] 
0057e7dc  call dword ptr [0x5ea4e8] __vbaStrMove
0057e7e2  push eax 
0057e7e3  call dword ptr [0x5ea318] __vbaStrCat
0057e7e9  mov edx, eax 
0057e7eb  lea ecx, [ebp - 0x70] 
0057e7ee  call dword ptr [0x5ea4e8] __vbaStrMove
0057e7f4  push eax 
0057e7f5  push 0x40fc28 
0057e7fa  call dword ptr [0x5ea318] __vbaStrCat
0057e800  lea ecx, [ebp - 0x74] 
0057e803  push ecx 
0057e804  lea edx, [ebp - 0x44] 
0057e807  mov dword ptr [ebp - 0x94], eax 
0057e80d  mov dword ptr [ebp - 0x9c], 8 
0057e817  mov ebx, dword ptr [ebx] 
0057e819  push edx 
0057e81a  call dword ptr [0x5ea450] __vbaI2Var
0057e820  mov ecx, dword ptr [ebp - 0x9c] 
0057e826  mov edx, dword ptr [ebp - 0x98] 
0057e82c  mov dword ptr [ebp - 0x2f4], ebx 
0057e832  mov ebx, dword ptr [ebp - 0x114] 
0057e838  push eax 
0057e839  sub esp, 0x10 
0057e83c  mov eax, esp 
0057e83e  mov dword ptr [eax], ecx 
0057e840  mov ecx, dword ptr [ebp - 0x94] 
0057e846  mov dword ptr [eax + 4], edx 
0057e849  mov edx, dword ptr [ebp - 0x90] 
0057e84f  mov dword ptr [eax + 8], ecx 
0057e852  mov dword ptr [eax + 0xc], edx 
0057e855  mov eax, dword ptr [ebp - 0x2f4] 
0057e85b  push ebx 
0057e85c  call dword ptr [eax + 0x34] 
0057e85f  test eax, eax 
0057e861  jge 0x57e872 
0057e863  push 0x34 
0057e865  push 0x40c8d8 
0057e86a  push ebx 
0057e86b  push eax 
0057e86c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e872  mov ecx, dword ptr [esi] 
0057e874  push 0x40c928 
0057e879  push 0 
0057e87b  push 4 
0057e87d  push esi 
0057e87e  call dword ptr [ecx + 0x344] 
0057e884  push eax 
0057e885  lea edx, [ebp - 0x78] 
0057e888  push edx 
0057e889  call edi 
0057e88b  push eax 
0057e88c  lea eax, [ebp - 0xac] 
0057e892  push eax 
0057e893  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057e899  add esp, 0x10 
0057e89c  push eax 
0057e89d  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057e8a3  push eax 
0057e8a4  lea ecx, [ebp - 0x7c] 
0057e8a7  push ecx 
0057e8a8  call edi 
0057e8aa  mov ebx, eax 
0057e8ac  mov eax, dword ptr [ebp - 0x74] 
0057e8af  mov dword ptr [ebp - 0xd4], eax 
0057e8b5  lea eax, [ebp - 0x80] 
0057e8b8  push eax 
0057e8b9  lea ecx, [ebp - 0xdc] 
0057e8bf  push ecx 
0057e8c0  lea eax, [ebp - 0xcc] 
0057e8c6  push eax 
0057e8c7  lea ecx, [ebp - 0xbc] 
0057e8cd  push ecx 
0057e8ce  mov dword ptr [ebp - 0x74], 0 
0057e8d5  mov dword ptr [ebp - 0xdc], 9 
0057e8df  mov dword ptr [ebp - 0xc4], 0x80020004 
0057e8e9  mov dword ptr [ebp - 0xcc], 0xa 
0057e8f3  mov dword ptr [ebp - 0xb4], 6 
0057e8fd  mov dword ptr [ebp - 0xbc], 2 
0057e907  mov edx, dword ptr [ebx] 
0057e909  push ebx 
0057e90a  call dword ptr [edx + 0x2c] 
0057e90d  test eax, eax 
0057e90f  jge 0x57e920 
0057e911  push 0x2c 
0057e913  push 0x40c928 
0057e918  push ebx 
0057e919  push eax 
0057e91a  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057e920  mov eax, dword ptr [ebp - 0x80] 
0057e923  push eax 
0057e924  lea edx, [ebp - 0x68] 
0057e927  push edx 
0057e928  mov dword ptr [ebp - 0x80], 0 
0057e92f  call dword ptr [0x5ea478] __vbaVarSetObj
0057e935  lea eax, [ebp - 0x70] 
0057e938  push eax 
0057e939  lea ecx, [ebp - 0x6c] 
0057e93c  push ecx 
0057e93d  push 2 
0057e93f  call dword ptr [0x5ea484] __vbaFreeStrList
0057e945  add esp, 0xc 
0057e948  lea edx, [ebp - 0x7c] 
0057e94b  push edx 
0057e94c  lea eax, [ebp - 0x78] 
0057e94f  push eax 
0057e950  push 2 
0057e952  call dword ptr [0x5ea300] __vbaFreeObjList
0057e958  add esp, 0xc 
0057e95b  lea ecx, [ebp - 0xdc] 
0057e961  push ecx 
0057e962  lea edx, [ebp - 0xcc] 
0057e968  push edx 
0057e969  lea eax, [ebp - 0xbc] 
0057e96f  push eax 
0057e970  lea ecx, [ebp - 0xac] 
0057e976  push ecx 
0057e977  lea edx, [ebp - 0x9c] 
0057e97d  push edx 
0057e97e  push 5 
0057e980  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057e986  mov eax, dword ptr [0x5e136c] 
0057e98b  add esp, 0x18 
0057e98e  test eax, eax 
0057e990  jne 0x57e9a2 
0057e992  push 0x5e136c 
0057e997  push 0x40c8e8 
0057e99c  call dword ptr [0x5ea460] __vbaNew2
0057e9a2  mov ebx, dword ptr [0x5e136c] 
0057e9a8  xor eax, eax 
0057e9aa  mov ax, word ptr [0x5e0088] 
0057e9b0  push 0x40fbbc 
0057e9b5  mov dword ptr [ebp - 0x114], ebx 
0057e9bb  push eax 
0057e9bc  call dword ptr [0x5ea2b8] __vbaStrI2
0057e9c2  mov edx, eax 
0057e9c4  lea ecx, [ebp - 0x6c] 
0057e9c7  call dword ptr [0x5ea4e8] __vbaStrMove
0057e9cd  push eax 
0057e9ce  call dword ptr [0x5ea318] __vbaStrCat
0057e9d4  mov edx, eax 
0057e9d6  lea ecx, [ebp - 0x70] 
0057e9d9  call dword ptr [0x5ea4e8] __vbaStrMove
0057e9df  push eax 
0057e9e0  push 0x40fc44 
0057e9e5  call dword ptr [0x5ea318] __vbaStrCat
0057e9eb  lea ecx, [ebp - 0x74] 
0057e9ee  push ecx 
0057e9ef  lea edx, [ebp - 0x44] 
0057e9f2  mov dword ptr [ebp - 0x94], eax 
0057e9f8  mov dword ptr [ebp - 0x9c], 8 
0057ea02  mov ebx, dword ptr [ebx] 
0057ea04  push edx 
0057ea05  call dword ptr [0x5ea450] __vbaI2Var
0057ea0b  mov ecx, dword ptr [ebp - 0x9c] 
0057ea11  mov edx, dword ptr [ebp - 0x98] 
0057ea17  mov dword ptr [ebp - 0x2f8], ebx 
0057ea1d  mov ebx, dword ptr [ebp - 0x114] 
0057ea23  push eax 
0057ea24  sub esp, 0x10 
0057ea27  mov eax, esp 
0057ea29  mov dword ptr [eax], ecx 
0057ea2b  mov ecx, dword ptr [ebp - 0x94] 
0057ea31  mov dword ptr [eax + 4], edx 
0057ea34  mov edx, dword ptr [ebp - 0x90] 
0057ea3a  mov dword ptr [eax + 8], ecx 
0057ea3d  mov dword ptr [eax + 0xc], edx 
0057ea40  mov eax, dword ptr [ebp - 0x2f8] 
0057ea46  push ebx 
0057ea47  call dword ptr [eax + 0x34] 
0057ea4a  test eax, eax 
0057ea4c  jge 0x57ea5d 
0057ea4e  push 0x34 
0057ea50  push 0x40c8d8 
0057ea55  push ebx 
0057ea56  push eax 
0057ea57  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ea5d  mov ecx, dword ptr [esi] 
0057ea5f  push 0x40c928 
0057ea64  push 0 
0057ea66  push 4 
0057ea68  push esi 
0057ea69  call dword ptr [ecx + 0x344] 
0057ea6f  push eax 
0057ea70  lea edx, [ebp - 0x78] 
0057ea73  push edx 
0057ea74  call edi 
0057ea76  push eax 
0057ea77  lea eax, [ebp - 0xac] 
0057ea7d  push eax 
0057ea7e  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057ea84  add esp, 0x10 
0057ea87  push eax 
0057ea88  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057ea8e  push eax 
0057ea8f  lea ecx, [ebp - 0x7c] 
0057ea92  push ecx 
0057ea93  call edi 
0057ea95  mov ebx, eax 
0057ea97  mov eax, dword ptr [ebp - 0x74] 
0057ea9a  mov dword ptr [ebp - 0xd4], eax 
0057eaa0  lea eax, [ebp - 0x80] 
0057eaa3  push eax 
0057eaa4  lea ecx, [ebp - 0xdc] 
0057eaaa  push ecx 
0057eaab  lea eax, [ebp - 0xcc] 
0057eab1  push eax 
0057eab2  lea ecx, [ebp - 0xbc] 
0057eab8  push ecx 
0057eab9  mov dword ptr [ebp - 0x74], 0 
0057eac0  mov dword ptr [ebp - 0xdc], 9 
0057eaca  mov dword ptr [ebp - 0xc4], 0x80020004 
0057ead4  mov dword ptr [ebp - 0xcc], 0xa 
0057eade  mov dword ptr [ebp - 0xb4], 7 
0057eae8  mov dword ptr [ebp - 0xbc], 2 
0057eaf2  mov edx, dword ptr [ebx] 
0057eaf4  push ebx 
0057eaf5  call dword ptr [edx + 0x2c] 
0057eaf8  test eax, eax 
0057eafa  jge 0x57eb0b 
0057eafc  push 0x2c 
0057eafe  push 0x40c928 
0057eb03  push ebx 
0057eb04  push eax 
0057eb05  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057eb0b  mov eax, dword ptr [ebp - 0x80] 
0057eb0e  push eax 
0057eb0f  lea edx, [ebp - 0x68] 
0057eb12  push edx 
0057eb13  mov dword ptr [ebp - 0x80], 0 
0057eb1a  call dword ptr [0x5ea478] __vbaVarSetObj
0057eb20  lea eax, [ebp - 0x70] 
0057eb23  push eax 
0057eb24  lea ecx, [ebp - 0x6c] 
0057eb27  push ecx 
0057eb28  push 2 
0057eb2a  call dword ptr [0x5ea484] __vbaFreeStrList
0057eb30  add esp, 0xc 
0057eb33  lea edx, [ebp - 0x7c] 
0057eb36  push edx 
0057eb37  lea eax, [ebp - 0x78] 
0057eb3a  push eax 
0057eb3b  push 2 
0057eb3d  call dword ptr [0x5ea300] __vbaFreeObjList
0057eb43  add esp, 0xc 
0057eb46  lea ecx, [ebp - 0xdc] 
0057eb4c  push ecx 
0057eb4d  lea edx, [ebp - 0xcc] 
0057eb53  push edx 
0057eb54  lea eax, [ebp - 0xbc] 
0057eb5a  push eax 
0057eb5b  lea ecx, [ebp - 0xac] 
0057eb61  push ecx 
0057eb62  lea edx, [ebp - 0x9c] 
0057eb68  push edx 
0057eb69  push 5 
0057eb6b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057eb71  mov eax, dword ptr [0x5e136c] 
0057eb76  add esp, 0x18 
0057eb79  test eax, eax 
0057eb7b  jne 0x57eb8d 
0057eb7d  push 0x5e136c 
0057eb82  push 0x40c8e8 
0057eb87  call dword ptr [0x5ea460] __vbaNew2
0057eb8d  mov ebx, dword ptr [0x5e136c] 
0057eb93  xor eax, eax 
0057eb95  mov ax, word ptr [0x5e0088] 
0057eb9b  push 0x40fbbc 
0057eba0  mov dword ptr [ebp - 0x114], ebx 
0057eba6  push eax 
0057eba7  call dword ptr [0x5ea2b8] __vbaStrI2
0057ebad  mov edx, eax 
0057ebaf  lea ecx, [ebp - 0x6c] 
0057ebb2  call dword ptr [0x5ea4e8] __vbaStrMove
0057ebb8  push eax 
0057ebb9  call dword ptr [0x5ea318] __vbaStrCat
0057ebbf  mov edx, eax 
0057ebc1  lea ecx, [ebp - 0x70] 
0057ebc4  call dword ptr [0x5ea4e8] __vbaStrMove
0057ebca  push eax 
0057ebcb  push 0x40fa3c 
0057ebd0  call dword ptr [0x5ea318] __vbaStrCat
0057ebd6  lea ecx, [ebp - 0x74] 
0057ebd9  push ecx 
0057ebda  lea edx, [ebp - 0x44] 
0057ebdd  mov dword ptr [ebp - 0x94], eax 
0057ebe3  mov dword ptr [ebp - 0x9c], 8 
0057ebed  mov ebx, dword ptr [ebx] 
0057ebef  push edx 
0057ebf0  call dword ptr [0x5ea450] __vbaI2Var
0057ebf6  mov ecx, dword ptr [ebp - 0x9c] 
0057ebfc  mov edx, dword ptr [ebp - 0x98] 
0057ec02  mov dword ptr [ebp - 0x2fc], ebx 
0057ec08  mov ebx, dword ptr [ebp - 0x114] 
0057ec0e  push eax 
0057ec0f  sub esp, 0x10 
0057ec12  mov eax, esp 
0057ec14  mov dword ptr [eax], ecx 
0057ec16  mov ecx, dword ptr [ebp - 0x94] 
0057ec1c  mov dword ptr [eax + 4], edx 
0057ec1f  mov edx, dword ptr [ebp - 0x90] 
0057ec25  mov dword ptr [eax + 8], ecx 
0057ec28  mov dword ptr [eax + 0xc], edx 
0057ec2b  mov eax, dword ptr [ebp - 0x2fc] 
0057ec31  push ebx 
0057ec32  call dword ptr [eax + 0x34] 
0057ec35  test eax, eax 
0057ec37  jge 0x57ec48 
0057ec39  push 0x34 
0057ec3b  push 0x40c8d8 
0057ec40  push ebx 
0057ec41  push eax 
0057ec42  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ec48  mov ecx, dword ptr [esi] 
0057ec4a  push 0x40c928 
0057ec4f  push 0 
0057ec51  push 4 
0057ec53  push esi 
0057ec54  call dword ptr [ecx + 0x344] 
0057ec5a  push eax 
0057ec5b  lea edx, [ebp - 0x78] 
0057ec5e  push edx 
0057ec5f  call edi 
0057ec61  push eax 
0057ec62  lea eax, [ebp - 0xac] 
0057ec68  push eax 
0057ec69  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057ec6f  add esp, 0x10 
0057ec72  push eax 
0057ec73  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057ec79  push eax 
0057ec7a  lea ecx, [ebp - 0x7c] 
0057ec7d  push ecx 
0057ec7e  call edi 
0057ec80  mov ebx, eax 
0057ec82  mov eax, dword ptr [ebp - 0x74] 
0057ec85  mov dword ptr [ebp - 0xd4], eax 
0057ec8b  lea eax, [ebp - 0x80] 
0057ec8e  push eax 
0057ec8f  lea ecx, [ebp - 0xdc] 
0057ec95  push ecx 
0057ec96  lea eax, [ebp - 0xcc] 
0057ec9c  push eax 
0057ec9d  lea ecx, [ebp - 0xbc] 
0057eca3  push ecx 
0057eca4  mov dword ptr [ebp - 0x74], 0 
0057ecab  mov dword ptr [ebp - 0xdc], 9 
0057ecb5  mov dword ptr [ebp - 0xc4], 0x80020004 
0057ecbf  mov dword ptr [ebp - 0xcc], 0xa 
0057ecc9  mov dword ptr [ebp - 0xb4], 8 
0057ecd3  mov dword ptr [ebp - 0xbc], 2 
0057ecdd  mov edx, dword ptr [ebx] 
0057ecdf  push ebx 
0057ece0  call dword ptr [edx + 0x2c] 
0057ece3  test eax, eax 
0057ece5  jge 0x57ecf6 
0057ece7  push 0x2c 
0057ece9  push 0x40c928 
0057ecee  push ebx 
0057ecef  push eax 
0057ecf0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ecf6  mov eax, dword ptr [ebp - 0x80] 
0057ecf9  push eax 
0057ecfa  lea edx, [ebp - 0x68] 
0057ecfd  push edx 
0057ecfe  mov dword ptr [ebp - 0x80], 0 
0057ed05  call dword ptr [0x5ea478] __vbaVarSetObj
0057ed0b  lea eax, [ebp - 0x70] 
0057ed0e  push eax 
0057ed0f  lea ecx, [ebp - 0x6c] 
0057ed12  push ecx 
0057ed13  push 2 
0057ed15  call dword ptr [0x5ea484] __vbaFreeStrList
0057ed1b  add esp, 0xc 
0057ed1e  lea edx, [ebp - 0x7c] 
0057ed21  push edx 
0057ed22  lea eax, [ebp - 0x78] 
0057ed25  push eax 
0057ed26  push 2 
0057ed28  call dword ptr [0x5ea300] __vbaFreeObjList
0057ed2e  add esp, 0xc 
0057ed31  lea ecx, [ebp - 0xdc] 
0057ed37  push ecx 
0057ed38  lea edx, [ebp - 0xcc] 
0057ed3e  push edx 
0057ed3f  lea eax, [ebp - 0xbc] 
0057ed45  push eax 
0057ed46  lea ecx, [ebp - 0xac] 
0057ed4c  push ecx 
0057ed4d  lea edx, [ebp - 0x9c] 
0057ed53  push edx 
0057ed54  push 5 
0057ed56  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057ed5c  mov eax, dword ptr [0x5e136c] 
0057ed61  add esp, 0x18 
0057ed64  test eax, eax 
0057ed66  jne 0x57ed78 
0057ed68  push 0x5e136c 
0057ed6d  push 0x40c8e8 
0057ed72  call dword ptr [0x5ea460] __vbaNew2
0057ed78  mov ebx, dword ptr [0x5e136c] 
0057ed7e  xor eax, eax 
0057ed80  mov ax, word ptr [0x5e0088] 
0057ed86  push 0x40fbbc 
0057ed8b  mov dword ptr [ebp - 0x114], ebx 
0057ed91  push eax 
0057ed92  call dword ptr [0x5ea2b8] __vbaStrI2
0057ed98  mov edx, eax 
0057ed9a  lea ecx, [ebp - 0x6c] 
0057ed9d  call dword ptr [0x5ea4e8] __vbaStrMove
0057eda3  push eax 
0057eda4  call dword ptr [0x5ea318] __vbaStrCat
0057edaa  mov edx, eax 
0057edac  lea ecx, [ebp - 0x70] 
0057edaf  call dword ptr [0x5ea4e8] __vbaStrMove
0057edb5  push eax 
0057edb6  push 0x40fa54 
0057edbb  call dword ptr [0x5ea318] __vbaStrCat
0057edc1  lea ecx, [ebp - 0x74] 
0057edc4  push ecx 
0057edc5  lea edx, [ebp - 0x44] 
0057edc8  mov dword ptr [ebp - 0x94], eax 
0057edce  mov dword ptr [ebp - 0x9c], 8 
0057edd8  mov ebx, dword ptr [ebx] 
0057edda  push edx 
0057eddb  call dword ptr [0x5ea450] __vbaI2Var
0057ede1  mov ecx, dword ptr [ebp - 0x9c] 
0057ede7  mov edx, dword ptr [ebp - 0x98] 
0057eded  mov dword ptr [ebp - 0x300], ebx 
0057edf3  mov ebx, dword ptr [ebp - 0x114] 
0057edf9  push eax 
0057edfa  sub esp, 0x10 
0057edfd  mov eax, esp 
0057edff  mov dword ptr [eax], ecx 
0057ee01  mov ecx, dword ptr [ebp - 0x94] 
0057ee07  mov dword ptr [eax + 4], edx 
0057ee0a  mov edx, dword ptr [ebp - 0x90] 
0057ee10  mov dword ptr [eax + 8], ecx 
0057ee13  mov dword ptr [eax + 0xc], edx 
0057ee16  mov eax, dword ptr [ebp - 0x300] 
0057ee1c  push ebx 
0057ee1d  call dword ptr [eax + 0x34] 
0057ee20  test eax, eax 
0057ee22  jge 0x57ee33 
0057ee24  push 0x34 
0057ee26  push 0x40c8d8 
0057ee2b  push ebx 
0057ee2c  push eax 
0057ee2d  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ee33  mov ecx, dword ptr [esi] 
0057ee35  push 0x40c928 
0057ee3a  push 0 
0057ee3c  push 4 
0057ee3e  push esi 
0057ee3f  call dword ptr [ecx + 0x344] 
0057ee45  push eax 
0057ee46  lea edx, [ebp - 0x78] 
0057ee49  push edx 
0057ee4a  call edi 
0057ee4c  push eax 
0057ee4d  lea eax, [ebp - 0xac] 
0057ee53  push eax 
0057ee54  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057ee5a  add esp, 0x10 
0057ee5d  push eax 
0057ee5e  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057ee64  push eax 
0057ee65  lea ecx, [ebp - 0x7c] 
0057ee68  push ecx 
0057ee69  call edi 
0057ee6b  mov ebx, eax 
0057ee6d  mov eax, dword ptr [ebp - 0x74] 
0057ee70  mov dword ptr [ebp - 0xd4], eax 
0057ee76  mov eax, 9 
0057ee7b  mov dword ptr [ebp - 0xdc], eax 
0057ee81  mov dword ptr [ebp - 0xb4], eax 
0057ee87  lea eax, [ebp - 0x80] 
0057ee8a  push eax 
0057ee8b  lea ecx, [ebp - 0xdc] 
0057ee91  push ecx 
0057ee92  lea eax, [ebp - 0xcc] 
0057ee98  push eax 
0057ee99  lea ecx, [ebp - 0xbc] 
0057ee9f  push ecx 
0057eea0  mov dword ptr [ebp - 0x74], 0 
0057eea7  mov dword ptr [ebp - 0xc4], 0x80020004 
0057eeb1  mov dword ptr [ebp - 0xcc], 0xa 
0057eebb  mov dword ptr [ebp - 0xbc], 2 
0057eec5  mov edx, dword ptr [ebx] 
0057eec7  push ebx 
0057eec8  call dword ptr [edx + 0x2c] 
0057eecb  test eax, eax 
0057eecd  jge 0x57eede 
0057eecf  push 0x2c 
0057eed1  push 0x40c928 
0057eed6  push ebx 
0057eed7  push eax 
0057eed8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057eede  mov eax, dword ptr [ebp - 0x80] 
0057eee1  push eax 
0057eee2  lea edx, [ebp - 0x68] 
0057eee5  push edx 
0057eee6  mov dword ptr [ebp - 0x80], 0 
0057eeed  call dword ptr [0x5ea478] __vbaVarSetObj
0057eef3  lea eax, [ebp - 0x70] 
0057eef6  push eax 
0057eef7  lea ecx, [ebp - 0x6c] 
0057eefa  push ecx 
0057eefb  push 2 
0057eefd  call dword ptr [0x5ea484] __vbaFreeStrList
0057ef03  add esp, 0xc 
0057ef06  lea edx, [ebp - 0x7c] 
0057ef09  push edx 
0057ef0a  lea eax, [ebp - 0x78] 
0057ef0d  push eax 
0057ef0e  push 2 
0057ef10  call dword ptr [0x5ea300] __vbaFreeObjList
0057ef16  add esp, 0xc 
0057ef19  lea ecx, [ebp - 0xdc] 
0057ef1f  push ecx 
0057ef20  lea edx, [ebp - 0xcc] 
0057ef26  push edx 
0057ef27  lea eax, [ebp - 0xbc] 
0057ef2d  push eax 
0057ef2e  lea ecx, [ebp - 0xac] 
0057ef34  push ecx 
0057ef35  lea edx, [ebp - 0x9c] 
0057ef3b  push edx 
0057ef3c  push 5 
0057ef3e  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057ef44  mov eax, dword ptr [0x5e136c] 
0057ef49  add esp, 0x18 
0057ef4c  test eax, eax 
0057ef4e  jne 0x57ef60 
0057ef50  push 0x5e136c 
0057ef55  push 0x40c8e8 
0057ef5a  call dword ptr [0x5ea460] __vbaNew2
0057ef60  mov ebx, dword ptr [0x5e136c] 
0057ef66  xor eax, eax 
0057ef68  mov ax, word ptr [0x5e0088] 
0057ef6e  push 0x40fbbc 
0057ef73  mov dword ptr [ebp - 0x114], ebx 
0057ef79  push eax 
0057ef7a  call dword ptr [0x5ea2b8] __vbaStrI2
0057ef80  mov edx, eax 
0057ef82  lea ecx, [ebp - 0x6c] 
0057ef85  call dword ptr [0x5ea4e8] __vbaStrMove
0057ef8b  push eax 
0057ef8c  call dword ptr [0x5ea318] __vbaStrCat
0057ef92  mov edx, eax 
0057ef94  lea ecx, [ebp - 0x70] 
0057ef97  call dword ptr [0x5ea4e8] __vbaStrMove
0057ef9d  push eax 
0057ef9e  push 0x40fa6c 
0057efa3  call dword ptr [0x5ea318] __vbaStrCat
0057efa9  lea ecx, [ebp - 0x74] 
0057efac  push ecx 
0057efad  lea edx, [ebp - 0x44] 
0057efb0  mov dword ptr [ebp - 0x94], eax 
0057efb6  mov dword ptr [ebp - 0x9c], 8 
0057efc0  mov ebx, dword ptr [ebx] 
0057efc2  push edx 
0057efc3  call dword ptr [0x5ea450] __vbaI2Var
0057efc9  mov ecx, dword ptr [ebp - 0x9c] 
0057efcf  mov edx, dword ptr [ebp - 0x98] 
0057efd5  mov dword ptr [ebp - 0x304], ebx 
0057efdb  mov ebx, dword ptr [ebp - 0x114] 
0057efe1  push eax 
0057efe2  sub esp, 0x10 
0057efe5  mov eax, esp 
0057efe7  mov dword ptr [eax], ecx 
0057efe9  mov ecx, dword ptr [ebp - 0x94] 
0057efef  mov dword ptr [eax + 4], edx 
0057eff2  mov edx, dword ptr [ebp - 0x90] 
0057eff8  mov dword ptr [eax + 8], ecx 
0057effb  mov dword ptr [eax + 0xc], edx 
0057effe  mov eax, dword ptr [ebp - 0x304] 
0057f004  push ebx 
0057f005  call dword ptr [eax + 0x34] 
0057f008  test eax, eax 
0057f00a  jge 0x57f01b 
0057f00c  push 0x34 
0057f00e  push 0x40c8d8 
0057f013  push ebx 
0057f014  push eax 
0057f015  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f01b  mov ecx, dword ptr [esi] 
0057f01d  push 0x40c928 
0057f022  push 0 
0057f024  push 4 
0057f026  push esi 
0057f027  call dword ptr [ecx + 0x344] 
0057f02d  push eax 
0057f02e  lea edx, [ebp - 0x78] 
0057f031  push edx 
0057f032  call edi 
0057f034  push eax 
0057f035  lea eax, [ebp - 0xac] 
0057f03b  push eax 
0057f03c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057f042  add esp, 0x10 
0057f045  push eax 
0057f046  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057f04c  push eax 
0057f04d  lea ecx, [ebp - 0x7c] 
0057f050  push ecx 
0057f051  call edi 
0057f053  mov ebx, eax 
0057f055  mov eax, dword ptr [ebp - 0x74] 
0057f058  mov dword ptr [ebp - 0xd4], eax 
0057f05e  mov eax, 0xa 
0057f063  mov dword ptr [ebp - 0xcc], eax 
0057f069  mov dword ptr [ebp - 0xb4], eax 
0057f06f  lea eax, [ebp - 0x80] 
0057f072  push eax 
0057f073  lea ecx, [ebp - 0xdc] 
0057f079  push ecx 
0057f07a  lea eax, [ebp - 0xcc] 
0057f080  push eax 
0057f081  lea ecx, [ebp - 0xbc] 
0057f087  push ecx 
0057f088  mov dword ptr [ebp - 0x74], 0 
0057f08f  mov dword ptr [ebp - 0xdc], 9 
0057f099  mov dword ptr [ebp - 0xc4], 0x80020004 
0057f0a3  mov dword ptr [ebp - 0xbc], 2 
0057f0ad  mov edx, dword ptr [ebx] 
0057f0af  push ebx 
0057f0b0  call dword ptr [edx + 0x2c] 
0057f0b3  test eax, eax 
0057f0b5  jge 0x57f0c6 
0057f0b7  push 0x2c 
0057f0b9  push 0x40c928 
0057f0be  push ebx 
0057f0bf  push eax 
0057f0c0  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f0c6  mov eax, dword ptr [ebp - 0x80] 
0057f0c9  push eax 
0057f0ca  lea edx, [ebp - 0x68] 
0057f0cd  push edx 
0057f0ce  mov dword ptr [ebp - 0x80], 0 
0057f0d5  call dword ptr [0x5ea478] __vbaVarSetObj
0057f0db  lea eax, [ebp - 0x70] 
0057f0de  push eax 
0057f0df  lea ecx, [ebp - 0x6c] 
0057f0e2  push ecx 
0057f0e3  push 2 
0057f0e5  call dword ptr [0x5ea484] __vbaFreeStrList
0057f0eb  add esp, 0xc 
0057f0ee  lea edx, [ebp - 0x7c] 
0057f0f1  push edx 
0057f0f2  lea eax, [ebp - 0x78] 
0057f0f5  push eax 
0057f0f6  push 2 
0057f0f8  call dword ptr [0x5ea300] __vbaFreeObjList
0057f0fe  add esp, 0xc 
0057f101  lea ecx, [ebp - 0xdc] 
0057f107  push ecx 
0057f108  lea edx, [ebp - 0xcc] 
0057f10e  push edx 
0057f10f  lea eax, [ebp - 0xbc] 
0057f115  push eax 
0057f116  lea ecx, [ebp - 0xac] 
0057f11c  push ecx 
0057f11d  lea edx, [ebp - 0x9c] 
0057f123  push edx 
0057f124  push 5 
0057f126  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057f12c  mov eax, dword ptr [0x5e136c] 
0057f131  add esp, 0x18 
0057f134  test eax, eax 
0057f136  jne 0x57f148 
0057f138  push 0x5e136c 
0057f13d  push 0x40c8e8 
0057f142  call dword ptr [0x5ea460] __vbaNew2
0057f148  mov ebx, dword ptr [0x5e136c] 
0057f14e  xor eax, eax 
0057f150  mov ax, word ptr [0x5e0088] 
0057f156  push 0x40fbbc 
0057f15b  mov dword ptr [ebp - 0x114], ebx 
0057f161  push eax 
0057f162  call dword ptr [0x5ea2b8] __vbaStrI2
0057f168  mov edx, eax 
0057f16a  lea ecx, [ebp - 0x6c] 
0057f16d  call dword ptr [0x5ea4e8] __vbaStrMove
0057f173  push eax 
0057f174  call dword ptr [0x5ea318] __vbaStrCat
0057f17a  mov edx, eax 
0057f17c  lea ecx, [ebp - 0x70] 
0057f17f  call dword ptr [0x5ea4e8] __vbaStrMove
0057f185  push eax 
0057f186  push 0x40fa84 
0057f18b  call dword ptr [0x5ea318] __vbaStrCat
0057f191  lea ecx, [ebp - 0x74] 
0057f194  push ecx 
0057f195  lea edx, [ebp - 0x44] 
0057f198  mov dword ptr [ebp - 0x94], eax 
0057f19e  mov dword ptr [ebp - 0x9c], 8 
0057f1a8  mov ebx, dword ptr [ebx] 
0057f1aa  push edx 
0057f1ab  call dword ptr [0x5ea450] __vbaI2Var
0057f1b1  mov ecx, dword ptr [ebp - 0x9c] 
0057f1b7  mov edx, dword ptr [ebp - 0x98] 
0057f1bd  mov dword ptr [ebp - 0x308], ebx 
0057f1c3  mov ebx, dword ptr [ebp - 0x114] 
0057f1c9  push eax 
0057f1ca  sub esp, 0x10 
0057f1cd  mov eax, esp 
0057f1cf  mov dword ptr [eax], ecx 
0057f1d1  mov ecx, dword ptr [ebp - 0x94] 
0057f1d7  mov dword ptr [eax + 4], edx 
0057f1da  mov edx, dword ptr [ebp - 0x90] 
0057f1e0  mov dword ptr [eax + 8], ecx 
0057f1e3  mov dword ptr [eax + 0xc], edx 
0057f1e6  mov eax, dword ptr [ebp - 0x308] 
0057f1ec  push ebx 
0057f1ed  call dword ptr [eax + 0x34] 
0057f1f0  test eax, eax 
0057f1f2  jge 0x57f203 
0057f1f4  push 0x34 
0057f1f6  push 0x40c8d8 
0057f1fb  push ebx 
0057f1fc  push eax 
0057f1fd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f203  mov ecx, dword ptr [esi] 
0057f205  push 0x40c928 
0057f20a  push 0 
0057f20c  push 4 
0057f20e  push esi 
0057f20f  call dword ptr [ecx + 0x344] 
0057f215  push eax 
0057f216  lea edx, [ebp - 0x78] 
0057f219  push edx 
0057f21a  call edi 
0057f21c  push eax 
0057f21d  lea eax, [ebp - 0xac] 
0057f223  push eax 
0057f224  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057f22a  add esp, 0x10 
0057f22d  push eax 
0057f22e  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057f234  push eax 
0057f235  lea ecx, [ebp - 0x7c] 
0057f238  push ecx 
0057f239  call edi 
0057f23b  mov ebx, eax 
0057f23d  mov eax, dword ptr [ebp - 0x74] 
0057f240  mov dword ptr [ebp - 0xd4], eax 
0057f246  lea eax, [ebp - 0x80] 
0057f249  push eax 
0057f24a  lea ecx, [ebp - 0xdc] 
0057f250  push ecx 
0057f251  lea eax, [ebp - 0xcc] 
0057f257  push eax 
0057f258  lea ecx, [ebp - 0xbc] 
0057f25e  push ecx 
0057f25f  mov dword ptr [ebp - 0x74], 0 
0057f266  mov dword ptr [ebp - 0xdc], 9 
0057f270  mov dword ptr [ebp - 0xc4], 0x80020004 
0057f27a  mov dword ptr [ebp - 0xcc], 0xa 
0057f284  mov dword ptr [ebp - 0xb4], 0xb 
0057f28e  mov dword ptr [ebp - 0xbc], 2 
0057f298  mov edx, dword ptr [ebx] 
0057f29a  push ebx 
0057f29b  call dword ptr [edx + 0x2c] 
0057f29e  test eax, eax 
0057f2a0  jge 0x57f2b1 
0057f2a2  push 0x2c 
0057f2a4  push 0x40c928 
0057f2a9  push ebx 
0057f2aa  push eax 
0057f2ab  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f2b1  mov eax, dword ptr [ebp - 0x80] 
0057f2b4  push eax 
0057f2b5  lea edx, [ebp - 0x68] 
0057f2b8  push edx 
0057f2b9  mov dword ptr [ebp - 0x80], 0 
0057f2c0  call dword ptr [0x5ea478] __vbaVarSetObj
0057f2c6  lea eax, [ebp - 0x70] 
0057f2c9  push eax 
0057f2ca  lea ecx, [ebp - 0x6c] 
0057f2cd  push ecx 
0057f2ce  push 2 
0057f2d0  call dword ptr [0x5ea484] __vbaFreeStrList
0057f2d6  add esp, 0xc 
0057f2d9  lea edx, [ebp - 0x7c] 
0057f2dc  push edx 
0057f2dd  lea eax, [ebp - 0x78] 
0057f2e0  push eax 
0057f2e1  push 2 
0057f2e3  call dword ptr [0x5ea300] __vbaFreeObjList
0057f2e9  add esp, 0xc 
0057f2ec  lea ecx, [ebp - 0xdc] 
0057f2f2  push ecx 
0057f2f3  lea edx, [ebp - 0xcc] 
0057f2f9  push edx 
0057f2fa  lea eax, [ebp - 0xbc] 
0057f300  push eax 
0057f301  lea ecx, [ebp - 0xac] 
0057f307  push ecx 
0057f308  lea edx, [ebp - 0x9c] 
0057f30e  push edx 
0057f30f  push 5 
0057f311  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057f317  mov eax, dword ptr [0x5e136c] 
0057f31c  add esp, 0x18 
0057f31f  test eax, eax 
0057f321  jne 0x57f333 
0057f323  push 0x5e136c 
0057f328  push 0x40c8e8 
0057f32d  call dword ptr [0x5ea460] __vbaNew2
0057f333  mov ebx, dword ptr [0x5e136c] 
0057f339  xor eax, eax 
0057f33b  mov ax, word ptr [0x5e0088] 
0057f341  push 0x40fbbc 
0057f346  mov dword ptr [ebp - 0x114], ebx 
0057f34c  push eax 
0057f34d  call dword ptr [0x5ea2b8] __vbaStrI2
0057f353  mov edx, eax 
0057f355  lea ecx, [ebp - 0x6c] 
0057f358  call dword ptr [0x5ea4e8] __vbaStrMove
0057f35e  push eax 
0057f35f  call dword ptr [0x5ea318] __vbaStrCat
0057f365  mov edx, eax 
0057f367  lea ecx, [ebp - 0x70] 
0057f36a  call dword ptr [0x5ea4e8] __vbaStrMove
0057f370  push eax 
0057f371  push 0x40fc70 
0057f376  call dword ptr [0x5ea318] __vbaStrCat
0057f37c  lea ecx, [ebp - 0x74] 
0057f37f  push ecx 
0057f380  lea edx, [ebp - 0x44] 
0057f383  mov dword ptr [ebp - 0x94], eax 
0057f389  mov dword ptr [ebp - 0x9c], 8 
0057f393  mov ebx, dword ptr [ebx] 
0057f395  push edx 
0057f396  call dword ptr [0x5ea450] __vbaI2Var
0057f39c  mov ecx, dword ptr [ebp - 0x9c] 
0057f3a2  mov edx, dword ptr [ebp - 0x98] 
0057f3a8  mov dword ptr [ebp - 0x30c], ebx 
0057f3ae  mov ebx, dword ptr [ebp - 0x114] 
0057f3b4  push eax 
0057f3b5  sub esp, 0x10 
0057f3b8  mov eax, esp 
0057f3ba  mov dword ptr [eax], ecx 
0057f3bc  mov ecx, dword ptr [ebp - 0x94] 
0057f3c2  mov dword ptr [eax + 4], edx 
0057f3c5  mov edx, dword ptr [ebp - 0x90] 
0057f3cb  mov dword ptr [eax + 8], ecx 
0057f3ce  mov dword ptr [eax + 0xc], edx 
0057f3d1  mov eax, dword ptr [ebp - 0x30c] 
0057f3d7  push ebx 
0057f3d8  call dword ptr [eax + 0x34] 
0057f3db  test eax, eax 
0057f3dd  jge 0x57f3ee 
0057f3df  push 0x34 
0057f3e1  push 0x40c8d8 
0057f3e6  push ebx 
0057f3e7  push eax 
0057f3e8  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f3ee  mov ecx, dword ptr [esi] 
0057f3f0  push 0x40c928 
0057f3f5  push 0 
0057f3f7  push 4 
0057f3f9  push esi 
0057f3fa  call dword ptr [ecx + 0x344] 
0057f400  push eax 
0057f401  lea edx, [ebp - 0x78] 
0057f404  push edx 
0057f405  call edi 
0057f407  push eax 
0057f408  lea eax, [ebp - 0xac] 
0057f40e  push eax 
0057f40f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057f415  add esp, 0x10 
0057f418  push eax 
0057f419  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057f41f  push eax 
0057f420  lea ecx, [ebp - 0x7c] 
0057f423  push ecx 
0057f424  call edi 
0057f426  mov ebx, eax 
0057f428  mov eax, dword ptr [ebp - 0x74] 
0057f42b  mov dword ptr [ebp - 0xd4], eax 
0057f431  lea eax, [ebp - 0x80] 
0057f434  push eax 
0057f435  lea ecx, [ebp - 0xdc] 
0057f43b  push ecx 
0057f43c  lea eax, [ebp - 0xcc] 
0057f442  push eax 
0057f443  lea ecx, [ebp - 0xbc] 
0057f449  push ecx 
0057f44a  mov dword ptr [ebp - 0x74], 0 
0057f451  mov dword ptr [ebp - 0xdc], 9 
0057f45b  mov dword ptr [ebp - 0xc4], 0x80020004 
0057f465  mov dword ptr [ebp - 0xcc], 0xa 
0057f46f  mov dword ptr [ebp - 0xb4], 0xc 
0057f479  mov dword ptr [ebp - 0xbc], 2 
0057f483  mov edx, dword ptr [ebx] 
0057f485  push ebx 
0057f486  call dword ptr [edx + 0x2c] 
0057f489  test eax, eax 
0057f48b  jge 0x57f49c 
0057f48d  push 0x2c 
0057f48f  push 0x40c928 
0057f494  push ebx 
0057f495  push eax 
0057f496  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f49c  mov eax, dword ptr [ebp - 0x80] 
0057f49f  push eax 
0057f4a0  lea edx, [ebp - 0x68] 
0057f4a3  push edx 
0057f4a4  mov dword ptr [ebp - 0x80], 0 
0057f4ab  call dword ptr [0x5ea478] __vbaVarSetObj
0057f4b1  lea eax, [ebp - 0x70] 
0057f4b4  push eax 
0057f4b5  lea ecx, [ebp - 0x6c] 
0057f4b8  push ecx 
0057f4b9  push 2 
0057f4bb  call dword ptr [0x5ea484] __vbaFreeStrList
0057f4c1  add esp, 0xc 
0057f4c4  lea edx, [ebp - 0x7c] 
0057f4c7  push edx 
0057f4c8  lea eax, [ebp - 0x78] 
0057f4cb  push eax 
0057f4cc  push 2 
0057f4ce  call dword ptr [0x5ea300] __vbaFreeObjList
0057f4d4  add esp, 0xc 
0057f4d7  lea ecx, [ebp - 0xdc] 
0057f4dd  push ecx 
0057f4de  lea edx, [ebp - 0xcc] 
0057f4e4  push edx 
0057f4e5  lea eax, [ebp - 0xbc] 
0057f4eb  push eax 
0057f4ec  lea ecx, [ebp - 0xac] 
0057f4f2  push ecx 
0057f4f3  lea edx, [ebp - 0x9c] 
0057f4f9  push edx 
0057f4fa  push 5 
0057f4fc  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057f502  mov eax, dword ptr [0x5e136c] 
0057f507  add esp, 0x18 
0057f50a  test eax, eax 
0057f50c  jne 0x57f51e 
0057f50e  push 0x5e136c 
0057f513  push 0x40c8e8 
0057f518  call dword ptr [0x5ea460] __vbaNew2
0057f51e  mov ebx, dword ptr [0x5e136c] 
0057f524  xor eax, eax 
0057f526  mov ax, word ptr [0x5e0088] 
0057f52c  push 0x40fbbc 
0057f531  mov dword ptr [ebp - 0x114], ebx 
0057f537  push eax 
0057f538  call dword ptr [0x5ea2b8] __vbaStrI2
0057f53e  mov edx, eax 
0057f540  lea ecx, [ebp - 0x6c] 
0057f543  call dword ptr [0x5ea4e8] __vbaStrMove
0057f549  push eax 
0057f54a  call dword ptr [0x5ea318] __vbaStrCat
0057f550  mov edx, eax 
0057f552  lea ecx, [ebp - 0x70] 
0057f555  call dword ptr [0x5ea4e8] __vbaStrMove
0057f55b  push eax 
0057f55c  push 0x40fc90 
0057f561  call dword ptr [0x5ea318] __vbaStrCat
0057f567  lea ecx, [ebp - 0x74] 
0057f56a  push ecx 
0057f56b  lea edx, [ebp - 0x44] 
0057f56e  mov dword ptr [ebp - 0x94], eax 
0057f574  mov dword ptr [ebp - 0x9c], 8 
0057f57e  mov ebx, dword ptr [ebx] 
0057f580  push edx 
0057f581  call dword ptr [0x5ea450] __vbaI2Var
0057f587  mov ecx, dword ptr [ebp - 0x9c] 
0057f58d  mov edx, dword ptr [ebp - 0x98] 
0057f593  mov dword ptr [ebp - 0x310], ebx 
0057f599  mov ebx, dword ptr [ebp - 0x114] 
0057f59f  push eax 
0057f5a0  sub esp, 0x10 
0057f5a3  mov eax, esp 
0057f5a5  mov dword ptr [eax], ecx 
0057f5a7  mov ecx, dword ptr [ebp - 0x94] 
0057f5ad  mov dword ptr [eax + 4], edx 
0057f5b0  mov edx, dword ptr [ebp - 0x90] 
0057f5b6  mov dword ptr [eax + 8], ecx 
0057f5b9  mov dword ptr [eax + 0xc], edx 
0057f5bc  mov eax, dword ptr [ebp - 0x310] 
0057f5c2  push ebx 
0057f5c3  call dword ptr [eax + 0x34] 
0057f5c6  test eax, eax 
0057f5c8  jge 0x57f5d9 
0057f5ca  push 0x34 
0057f5cc  push 0x40c8d8 
0057f5d1  push ebx 
0057f5d2  push eax 
0057f5d3  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f5d9  mov ecx, dword ptr [esi] 
0057f5db  push 0x40c928 
0057f5e0  push 0 
0057f5e2  push 4 
0057f5e4  push esi 
0057f5e5  call dword ptr [ecx + 0x344] 
0057f5eb  push eax 
0057f5ec  lea edx, [ebp - 0x78] 
0057f5ef  push edx 
0057f5f0  call edi 
0057f5f2  push eax 
0057f5f3  lea eax, [ebp - 0xac] 
0057f5f9  push eax 
0057f5fa  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057f600  add esp, 0x10 
0057f603  push eax 
0057f604  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057f60a  push eax 
0057f60b  lea ecx, [ebp - 0x7c] 
0057f60e  push ecx 
0057f60f  call edi 
0057f611  mov ebx, eax 
0057f613  mov eax, dword ptr [ebp - 0x74] 
0057f616  mov dword ptr [ebp - 0xd4], eax 
0057f61c  lea eax, [ebp - 0x80] 
0057f61f  push eax 
0057f620  lea ecx, [ebp - 0xdc] 
0057f626  push ecx 
0057f627  lea eax, [ebp - 0xcc] 
0057f62d  push eax 
0057f62e  lea ecx, [ebp - 0xbc] 
0057f634  push ecx 
0057f635  mov dword ptr [ebp - 0x74], 0 
0057f63c  mov dword ptr [ebp - 0xdc], 9 
0057f646  mov dword ptr [ebp - 0xc4], 0x80020004 
0057f650  mov dword ptr [ebp - 0xcc], 0xa 
0057f65a  mov dword ptr [ebp - 0xb4], 0xd 
0057f664  mov dword ptr [ebp - 0xbc], 2 
0057f66e  mov edx, dword ptr [ebx] 
0057f670  push ebx 
0057f671  call dword ptr [edx + 0x2c] 
0057f674  test eax, eax 
0057f676  jge 0x57f687 
0057f678  push 0x2c 
0057f67a  push 0x40c928 
0057f67f  push ebx 
0057f680  push eax 
0057f681  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f687  mov eax, dword ptr [ebp - 0x80] 
0057f68a  push eax 
0057f68b  lea edx, [ebp - 0x68] 
0057f68e  push edx 
0057f68f  mov dword ptr [ebp - 0x80], 0 
0057f696  call dword ptr [0x5ea478] __vbaVarSetObj
0057f69c  lea eax, [ebp - 0x70] 
0057f69f  push eax 
0057f6a0  lea ecx, [ebp - 0x6c] 
0057f6a3  push ecx 
0057f6a4  push 2 
0057f6a6  call dword ptr [0x5ea484] __vbaFreeStrList
0057f6ac  add esp, 0xc 
0057f6af  lea edx, [ebp - 0x7c] 
0057f6b2  push edx 
0057f6b3  lea eax, [ebp - 0x78] 
0057f6b6  push eax 
0057f6b7  push 2 
0057f6b9  call dword ptr [0x5ea300] __vbaFreeObjList
0057f6bf  add esp, 0xc 
0057f6c2  lea ecx, [ebp - 0xdc] 
0057f6c8  push ecx 
0057f6c9  lea edx, [ebp - 0xcc] 
0057f6cf  push edx 
0057f6d0  lea eax, [ebp - 0xbc] 
0057f6d6  push eax 
0057f6d7  lea ecx, [ebp - 0xac] 
0057f6dd  push ecx 
0057f6de  lea edx, [ebp - 0x9c] 
0057f6e4  push edx 
0057f6e5  push 5 
0057f6e7  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057f6ed  mov eax, dword ptr [0x5e136c] 
0057f6f2  add esp, 0x18 
0057f6f5  test eax, eax 
0057f6f7  jne 0x57f709 
0057f6f9  push 0x5e136c 
0057f6fe  push 0x40c8e8 
0057f703  call dword ptr [0x5ea460] __vbaNew2
0057f709  mov ebx, dword ptr [0x5e136c] 
0057f70f  xor eax, eax 
0057f711  mov ax, word ptr [0x5e0088] 
0057f717  push 0x40fbbc 
0057f71c  mov dword ptr [ebp - 0x114], ebx 
0057f722  push eax 
0057f723  call dword ptr [0x5ea2b8] __vbaStrI2
0057f729  mov edx, eax 
0057f72b  lea ecx, [ebp - 0x6c] 
0057f72e  call dword ptr [0x5ea4e8] __vbaStrMove
0057f734  push eax 
0057f735  call dword ptr [0x5ea318] __vbaStrCat
0057f73b  mov edx, eax 
0057f73d  lea ecx, [ebp - 0x70] 
0057f740  call dword ptr [0x5ea4e8] __vbaStrMove
0057f746  push eax 
0057f747  push 0x40fcac 
0057f74c  call dword ptr [0x5ea318] __vbaStrCat
0057f752  lea ecx, [ebp - 0x74] 
0057f755  push ecx 
0057f756  lea edx, [ebp - 0x44] 
0057f759  mov dword ptr [ebp - 0x94], eax 
0057f75f  mov dword ptr [ebp - 0x9c], 8 
0057f769  mov ebx, dword ptr [ebx] 
0057f76b  push edx 
0057f76c  call dword ptr [0x5ea450] __vbaI2Var
0057f772  mov ecx, dword ptr [ebp - 0x9c] 
0057f778  mov edx, dword ptr [ebp - 0x98] 
0057f77e  mov dword ptr [ebp - 0x314], ebx 
0057f784  mov ebx, dword ptr [ebp - 0x114] 
0057f78a  push eax 
0057f78b  sub esp, 0x10 
0057f78e  mov eax, esp 
0057f790  mov dword ptr [eax], ecx 
0057f792  mov ecx, dword ptr [ebp - 0x94] 
0057f798  mov dword ptr [eax + 4], edx 
0057f79b  mov edx, dword ptr [ebp - 0x90] 
0057f7a1  mov dword ptr [eax + 8], ecx 
0057f7a4  mov dword ptr [eax + 0xc], edx 
0057f7a7  mov eax, dword ptr [ebp - 0x314] 
0057f7ad  push ebx 
0057f7ae  call dword ptr [eax + 0x34] 
0057f7b1  test eax, eax 
0057f7b3  jge 0x57f7c4 
0057f7b5  push 0x34 
0057f7b7  push 0x40c8d8 
0057f7bc  push ebx 
0057f7bd  push eax 
0057f7be  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f7c4  mov ecx, dword ptr [esi] 
0057f7c6  push 0x40c928 
0057f7cb  push 0 
0057f7cd  push 4 
0057f7cf  push esi 
0057f7d0  call dword ptr [ecx + 0x344] 
0057f7d6  push eax 
0057f7d7  lea edx, [ebp - 0x78] 
0057f7da  push edx 
0057f7db  call edi 
0057f7dd  push eax 
0057f7de  lea eax, [ebp - 0xac] 
0057f7e4  push eax 
0057f7e5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057f7eb  add esp, 0x10 
0057f7ee  push eax 
0057f7ef  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057f7f5  push eax 
0057f7f6  lea ecx, [ebp - 0x7c] 
0057f7f9  push ecx 
0057f7fa  call edi 
0057f7fc  mov ebx, eax 
0057f7fe  mov eax, dword ptr [ebp - 0x74] 
0057f801  mov dword ptr [ebp - 0xd4], eax 
0057f807  lea eax, [ebp - 0x80] 
0057f80a  push eax 
0057f80b  lea ecx, [ebp - 0xdc] 
0057f811  push ecx 
0057f812  lea eax, [ebp - 0xcc] 
0057f818  push eax 
0057f819  lea ecx, [ebp - 0xbc] 
0057f81f  push ecx 
0057f820  mov dword ptr [ebp - 0x74], 0 
0057f827  mov dword ptr [ebp - 0xdc], 9 
0057f831  mov dword ptr [ebp - 0xc4], 0x80020004 
0057f83b  mov dword ptr [ebp - 0xcc], 0xa 
0057f845  mov dword ptr [ebp - 0xb4], 0xe 
0057f84f  mov dword ptr [ebp - 0xbc], 2 
0057f859  mov edx, dword ptr [ebx] 
0057f85b  push ebx 
0057f85c  call dword ptr [edx + 0x2c] 
0057f85f  test eax, eax 
0057f861  jge 0x57f872 
0057f863  push 0x2c 
0057f865  push 0x40c928 
0057f86a  push ebx 
0057f86b  push eax 
0057f86c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f872  mov eax, dword ptr [ebp - 0x80] 
0057f875  push eax 
0057f876  lea edx, [ebp - 0x68] 
0057f879  push edx 
0057f87a  mov dword ptr [ebp - 0x80], 0 
0057f881  call dword ptr [0x5ea478] __vbaVarSetObj
0057f887  lea eax, [ebp - 0x70] 
0057f88a  push eax 
0057f88b  lea ecx, [ebp - 0x6c] 
0057f88e  push ecx 
0057f88f  push 2 
0057f891  call dword ptr [0x5ea484] __vbaFreeStrList
0057f897  add esp, 0xc 
0057f89a  lea edx, [ebp - 0x7c] 
0057f89d  push edx 
0057f89e  lea eax, [ebp - 0x78] 
0057f8a1  push eax 
0057f8a2  push 2 
0057f8a4  call dword ptr [0x5ea300] __vbaFreeObjList
0057f8aa  add esp, 0xc 
0057f8ad  lea ecx, [ebp - 0xdc] 
0057f8b3  push ecx 
0057f8b4  lea edx, [ebp - 0xcc] 
0057f8ba  push edx 
0057f8bb  lea eax, [ebp - 0xbc] 
0057f8c1  push eax 
0057f8c2  lea ecx, [ebp - 0xac] 
0057f8c8  push ecx 
0057f8c9  lea edx, [ebp - 0x9c] 
0057f8cf  push edx 
0057f8d0  push 5 
0057f8d2  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057f8d8  mov eax, dword ptr [0x5e136c] 
0057f8dd  add esp, 0x18 
0057f8e0  test eax, eax 
0057f8e2  jne 0x57f8f4 
0057f8e4  push 0x5e136c 
0057f8e9  push 0x40c8e8 
0057f8ee  call dword ptr [0x5ea460] __vbaNew2
0057f8f4  mov ebx, dword ptr [0x5e136c] 
0057f8fa  xor eax, eax 
0057f8fc  mov ax, word ptr [0x5e0088] 
0057f902  push 0x40fbbc 
0057f907  mov dword ptr [ebp - 0x114], ebx 
0057f90d  push eax 
0057f90e  call dword ptr [0x5ea2b8] __vbaStrI2
0057f914  mov edx, eax 
0057f916  lea ecx, [ebp - 0x6c] 
0057f919  call dword ptr [0x5ea4e8] __vbaStrMove
0057f91f  push eax 
0057f920  call dword ptr [0x5ea318] __vbaStrCat
0057f926  mov edx, eax 
0057f928  lea ecx, [ebp - 0x70] 
0057f92b  call dword ptr [0x5ea4e8] __vbaStrMove
0057f931  push eax 
0057f932  push 0x40fcc8 
0057f937  call dword ptr [0x5ea318] __vbaStrCat
0057f93d  lea ecx, [ebp - 0x74] 
0057f940  push ecx 
0057f941  lea edx, [ebp - 0x44] 
0057f944  mov dword ptr [ebp - 0x94], eax 
0057f94a  mov dword ptr [ebp - 0x9c], 8 
0057f954  mov ebx, dword ptr [ebx] 
0057f956  push edx 
0057f957  call dword ptr [0x5ea450] __vbaI2Var
0057f95d  mov ecx, dword ptr [ebp - 0x9c] 
0057f963  mov edx, dword ptr [ebp - 0x98] 
0057f969  mov dword ptr [ebp - 0x318], ebx 
0057f96f  mov ebx, dword ptr [ebp - 0x114] 
0057f975  push eax 
0057f976  sub esp, 0x10 
0057f979  mov eax, esp 
0057f97b  mov dword ptr [eax], ecx 
0057f97d  mov ecx, dword ptr [ebp - 0x94] 
0057f983  mov dword ptr [eax + 4], edx 
0057f986  mov edx, dword ptr [ebp - 0x90] 
0057f98c  mov dword ptr [eax + 8], ecx 
0057f98f  mov dword ptr [eax + 0xc], edx 
0057f992  mov eax, dword ptr [ebp - 0x318] 
0057f998  push ebx 
0057f999  call dword ptr [eax + 0x34] 
0057f99c  test eax, eax 
0057f99e  jge 0x57f9af 
0057f9a0  push 0x34 
0057f9a2  push 0x40c8d8 
0057f9a7  push ebx 
0057f9a8  push eax 
0057f9a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057f9af  mov ecx, dword ptr [esi] 
0057f9b1  push 0x40c928 
0057f9b6  push 0 
0057f9b8  push 4 
0057f9ba  push esi 
0057f9bb  call dword ptr [ecx + 0x344] 
0057f9c1  push eax 
0057f9c2  lea edx, [ebp - 0x78] 
0057f9c5  push edx 
0057f9c6  call edi 
0057f9c8  push eax 
0057f9c9  lea eax, [ebp - 0xac] 
0057f9cf  push eax 
0057f9d0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057f9d6  add esp, 0x10 
0057f9d9  push eax 
0057f9da  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057f9e0  push eax 
0057f9e1  lea ecx, [ebp - 0x7c] 
0057f9e4  push ecx 
0057f9e5  call edi 
0057f9e7  mov ebx, eax 
0057f9e9  mov eax, dword ptr [ebp - 0x74] 
0057f9ec  mov dword ptr [ebp - 0xd4], eax 
0057f9f2  lea eax, [ebp - 0x80] 
0057f9f5  push eax 
0057f9f6  lea ecx, [ebp - 0xdc] 
0057f9fc  push ecx 
0057f9fd  lea eax, [ebp - 0xcc] 
0057fa03  push eax 
0057fa04  lea ecx, [ebp - 0xbc] 
0057fa0a  push ecx 
0057fa0b  mov dword ptr [ebp - 0x74], 0 
0057fa12  mov dword ptr [ebp - 0xdc], 9 
0057fa1c  mov dword ptr [ebp - 0xc4], 0x80020004 
0057fa26  mov dword ptr [ebp - 0xcc], 0xa 
0057fa30  mov dword ptr [ebp - 0xb4], 0xf 
0057fa3a  mov dword ptr [ebp - 0xbc], 2 
0057fa44  mov edx, dword ptr [ebx] 
0057fa46  push ebx 
0057fa47  call dword ptr [edx + 0x2c] 
0057fa4a  test eax, eax 
0057fa4c  jge 0x57fa5d 
0057fa4e  push 0x2c 
0057fa50  push 0x40c928 
0057fa55  push ebx 
0057fa56  push eax 
0057fa57  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057fa5d  mov eax, dword ptr [ebp - 0x80] 
0057fa60  push eax 
0057fa61  lea edx, [ebp - 0x68] 
0057fa64  push edx 
0057fa65  mov dword ptr [ebp - 0x80], 0 
0057fa6c  call dword ptr [0x5ea478] __vbaVarSetObj
0057fa72  lea eax, [ebp - 0x70] 
0057fa75  push eax 
0057fa76  lea ecx, [ebp - 0x6c] 
0057fa79  push ecx 
0057fa7a  push 2 
0057fa7c  call dword ptr [0x5ea484] __vbaFreeStrList
0057fa82  add esp, 0xc 
0057fa85  lea edx, [ebp - 0x7c] 
0057fa88  push edx 
0057fa89  lea eax, [ebp - 0x78] 
0057fa8c  push eax 
0057fa8d  push 2 
0057fa8f  call dword ptr [0x5ea300] __vbaFreeObjList
0057fa95  add esp, 0xc 
0057fa98  lea ecx, [ebp - 0xdc] 
0057fa9e  push ecx 
0057fa9f  lea edx, [ebp - 0xcc] 
0057faa5  push edx 
0057faa6  lea eax, [ebp - 0xbc] 
0057faac  push eax 
0057faad  lea ecx, [ebp - 0xac] 
0057fab3  push ecx 
0057fab4  lea edx, [ebp - 0x9c] 
0057faba  push edx 
0057fabb  push 5 
0057fabd  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057fac3  mov eax, dword ptr [0x5e136c] 
0057fac8  add esp, 0x18 
0057facb  test eax, eax 
0057facd  jne 0x57fadf 
0057facf  push 0x5e136c 
0057fad4  push 0x40c8e8 
0057fad9  call dword ptr [0x5ea460] __vbaNew2
0057fadf  mov ebx, dword ptr [0x5e136c] 
0057fae5  xor eax, eax 
0057fae7  mov ax, word ptr [0x5e0088] 
0057faed  push 0x40fbbc 
0057faf2  mov dword ptr [ebp - 0x114], ebx 
0057faf8  push eax 
0057faf9  call dword ptr [0x5ea2b8] __vbaStrI2
0057faff  mov edx, eax 
0057fb01  lea ecx, [ebp - 0x6c] 
0057fb04  call dword ptr [0x5ea4e8] __vbaStrMove
0057fb0a  push eax 
0057fb0b  call dword ptr [0x5ea318] __vbaStrCat
0057fb11  mov edx, eax 
0057fb13  lea ecx, [ebp - 0x70] 
0057fb16  call dword ptr [0x5ea4e8] __vbaStrMove
0057fb1c  push eax 
0057fb1d  push 0x40fce0 
0057fb22  call dword ptr [0x5ea318] __vbaStrCat
0057fb28  lea ecx, [ebp - 0x74] 
0057fb2b  push ecx 
0057fb2c  lea edx, [ebp - 0x44] 
0057fb2f  mov dword ptr [ebp - 0x94], eax 
0057fb35  mov dword ptr [ebp - 0x9c], 8 
0057fb3f  mov ebx, dword ptr [ebx] 
0057fb41  push edx 
0057fb42  call dword ptr [0x5ea450] __vbaI2Var
0057fb48  mov ecx, dword ptr [ebp - 0x9c] 
0057fb4e  mov edx, dword ptr [ebp - 0x98] 
0057fb54  mov dword ptr [ebp - 0x31c], ebx 
0057fb5a  mov ebx, dword ptr [ebp - 0x114] 
0057fb60  push eax 
0057fb61  sub esp, 0x10 
0057fb64  mov eax, esp 
0057fb66  mov dword ptr [eax], ecx 
0057fb68  mov ecx, dword ptr [ebp - 0x94] 
0057fb6e  mov dword ptr [eax + 4], edx 
0057fb71  mov edx, dword ptr [ebp - 0x90] 
0057fb77  mov dword ptr [eax + 8], ecx 
0057fb7a  mov dword ptr [eax + 0xc], edx 
0057fb7d  mov eax, dword ptr [ebp - 0x31c] 
0057fb83  push ebx 
0057fb84  call dword ptr [eax + 0x34] 
0057fb87  test eax, eax 
0057fb89  jge 0x57fb9a 
0057fb8b  push 0x34 
0057fb8d  push 0x40c8d8 
0057fb92  push ebx 
0057fb93  push eax 
0057fb94  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057fb9a  mov ecx, dword ptr [esi] 
0057fb9c  push 0x40c928 
0057fba1  push 0 
0057fba3  push 4 
0057fba5  push esi 
0057fba6  call dword ptr [ecx + 0x344] 
0057fbac  push eax 
0057fbad  lea edx, [ebp - 0x78] 
0057fbb0  push edx 
0057fbb1  call edi 
0057fbb3  push eax 
0057fbb4  lea eax, [ebp - 0xac] 
0057fbba  push eax 
0057fbbb  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0057fbc1  add esp, 0x10 
0057fbc4  push eax 
0057fbc5  call dword ptr [0x5ea3d4] __vbaCastObjVar
0057fbcb  push eax 
0057fbcc  lea ecx, [ebp - 0x7c] 
0057fbcf  push ecx 
0057fbd0  call edi 
0057fbd2  mov ebx, eax 
0057fbd4  mov eax, dword ptr [ebp - 0x74] 
0057fbd7  mov dword ptr [ebp - 0xd4], eax 
0057fbdd  lea eax, [ebp - 0x80] 
0057fbe0  push eax 
0057fbe1  lea ecx, [ebp - 0xdc] 
0057fbe7  push ecx 
0057fbe8  lea eax, [ebp - 0xcc] 
0057fbee  push eax 
0057fbef  lea ecx, [ebp - 0xbc] 
0057fbf5  push ecx 
0057fbf6  mov dword ptr [ebp - 0x74], 0 
0057fbfd  mov dword ptr [ebp - 0xdc], 9 
0057fc07  mov dword ptr [ebp - 0xc4], 0x80020004 
0057fc11  mov dword ptr [ebp - 0xcc], 0xa 
0057fc1b  mov dword ptr [ebp - 0xb4], 0x10 
0057fc25  mov dword ptr [ebp - 0xbc], 2 
0057fc2f  mov edx, dword ptr [ebx] 
0057fc31  push ebx 
0057fc32  call dword ptr [edx + 0x2c] 
0057fc35  test eax, eax 
0057fc37  jge 0x57fc48 
0057fc39  push 0x2c 
0057fc3b  push 0x40c928 
0057fc40  push ebx 
0057fc41  push eax 
0057fc42  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057fc48  mov eax, dword ptr [ebp - 0x80] 
0057fc4b  push eax 
0057fc4c  lea edx, [ebp - 0x68] 
0057fc4f  push edx 
0057fc50  mov dword ptr [ebp - 0x80], 0 
0057fc57  call dword ptr [0x5ea478] __vbaVarSetObj
0057fc5d  lea eax, [ebp - 0x70] 
0057fc60  push eax 
0057fc61  lea ecx, [ebp - 0x6c] 
0057fc64  push ecx 
0057fc65  push 2 
0057fc67  call dword ptr [0x5ea484] __vbaFreeStrList
0057fc6d  add esp, 0xc 
0057fc70  lea edx, [ebp - 0x7c] 
0057fc73  push edx 
0057fc74  lea eax, [ebp - 0x78] 
0057fc77  push eax 
0057fc78  push 2 
0057fc7a  call dword ptr [0x5ea300] __vbaFreeObjList
0057fc80  add esp, 0xc 
0057fc83  lea ecx, [ebp - 0xdc] 
0057fc89  push ecx 
0057fc8a  lea edx, [ebp - 0xcc] 
0057fc90  push edx 
0057fc91  lea eax, [ebp - 0xbc] 
0057fc97  push eax 
0057fc98  lea ecx, [ebp - 0xac] 
0057fc9e  push ecx 
0057fc9f  lea edx, [ebp - 0x9c] 
0057fca5  push edx 
0057fca6  push 5 
0057fca8  call dword ptr [0x5ea2f0] __vbaFreeVarList
0057fcae  mov eax, dword ptr [esi] 
0057fcb0  add esp, 0x18 
0057fcb3  push esi 
0057fcb4  call dword ptr [eax + 0x30c] 
0057fcba  push eax 
0057fcbb  lea ecx, [ebp - 0x78] 
0057fcbe  push ecx 
0057fcbf  call edi 
0057fcc1  mov ebx, eax 
0057fcc3  mov edx, dword ptr [ebx] 
0057fcc5  lea eax, [ebp - 0x7c] 
0057fcc8  push eax 
0057fcc9  push 0 
0057fccb  push ebx 
0057fccc  call dword ptr [edx + 0x40] 
0057fccf  test eax, eax 
0057fcd1  jge 0x57fce2 
0057fcd3  push 0x40 
0057fcd5  push 0x40dadc 
0057fcda  push ebx 
0057fcdb  push eax 
0057fcdc  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057fce2  mov eax, dword ptr [0x5e136c] 
0057fce7  test eax, eax 
0057fce9  mov ecx, dword ptr [ebp - 0x7c] 
0057fcec  mov dword ptr [ebp - 0x124], ecx 
0057fcf2  jne 0x57fd04 
0057fcf4  push 0x5e136c 
0057fcf9  push 0x40c8e8 
0057fcfe  call dword ptr [0x5ea460] __vbaNew2
0057fd04  mov ebx, dword ptr [0x5e136c] 
0057fd0a  xor edx, edx 
0057fd0c  mov dx, word ptr [0x5e0088] 
0057fd13  push 0x40fbbc 
0057fd18  mov dword ptr [ebp - 0x114], ebx 
0057fd1e  push edx 
0057fd1f  call dword ptr [0x5ea2b8] __vbaStrI2
0057fd25  mov edx, eax 
0057fd27  lea ecx, [ebp - 0x6c] 
0057fd2a  call dword ptr [0x5ea4e8] __vbaStrMove
0057fd30  push eax 
0057fd31  call dword ptr [0x5ea318] __vbaStrCat
0057fd37  mov edx, eax 
0057fd39  lea ecx, [ebp - 0x70] 
0057fd3c  call dword ptr [0x5ea4e8] __vbaStrMove
0057fd42  push eax 
0057fd43  push 0x40fcf4 
0057fd48  call dword ptr [0x5ea318] __vbaStrCat
0057fd4e  mov dword ptr [ebp - 0x94], eax 
0057fd54  lea eax, [ebp - 0x74] 
0057fd57  push eax 
0057fd58  lea ecx, [ebp - 0x44] 
0057fd5b  mov dword ptr [ebp - 0x9c], 8 
0057fd65  mov ebx, dword ptr [ebx] 
0057fd67  push ecx 
0057fd68  call dword ptr [0x5ea450] __vbaI2Var
0057fd6e  mov ecx, dword ptr [ebp - 0x98] 
0057fd74  mov dword ptr [ebp - 0x320], ebx 
0057fd7a  mov ebx, dword ptr [ebp - 0x114] 
0057fd80  push eax 
0057fd81  mov eax, dword ptr [ebp - 0x9c] 
0057fd87  sub esp, 0x10 
0057fd8a  mov edx, esp 
0057fd8c  mov dword ptr [edx], eax 
0057fd8e  mov eax, dword ptr [ebp - 0x94] 
0057fd94  mov dword ptr [edx + 4], ecx 
0057fd97  mov ecx, dword ptr [ebp - 0x90] 
0057fd9d  mov dword ptr [edx + 8], eax 
0057fda0  mov dword ptr [edx + 0xc], ecx 
0057fda3  mov edx, dword ptr [ebp - 0x320] 
0057fda9  push ebx 
0057fdaa  call dword ptr [edx + 0x34] 
0057fdad  test eax, eax 
0057fdaf  jge 0x57fdc0 
0057fdb1  push 0x34 
0057fdb3  push 0x40c8d8 
0057fdb8  push ebx 
0057fdb9  push eax 
0057fdba  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057fdc0  mov eax, dword ptr [ebp - 0x74] 
0057fdc3  mov ecx, dword ptr [ebp - 0x124] 
0057fdc9  push eax 
0057fdca  lea edx, [ebp - 0x80] 
0057fdcd  mov dword ptr [ebp - 0x74], 0 
0057fdd4  mov ebx, dword ptr [ecx] 
0057fdd6  push edx 
0057fdd7  call edi 
0057fdd9  push eax 
0057fdda  mov dword ptr [ebp - 0x324], ebx 
0057fde0  mov ebx, dword ptr [ebp - 0x124] 
0057fde6  mov eax, dword ptr [ebp - 0x324] 
0057fdec  push ebx 
0057fded  call dword ptr [eax + 0x5c] 
0057fdf0  test eax, eax 
0057fdf2  jge 0x57fe03 
0057fdf4  push 0x5c 
0057fdf6  push 0x40c980 
0057fdfb  push ebx 
0057fdfc  push eax 
0057fdfd  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057fe03  lea ecx, [ebp - 0x70] 
0057fe06  push ecx 
0057fe07  lea edx, [ebp - 0x6c] 
0057fe0a  push edx 
0057fe0b  push 2 
0057fe0d  call dword ptr [0x5ea484] __vbaFreeStrList
0057fe13  add esp, 0xc 
0057fe16  lea eax, [ebp - 0x7c] 
0057fe19  push eax 
0057fe1a  lea ecx, [ebp - 0x80] 
0057fe1d  push ecx 
0057fe1e  lea edx, [ebp - 0x78] 
0057fe21  push edx 
0057fe22  push 3 
0057fe24  call dword ptr [0x5ea300] __vbaFreeObjList
0057fe2a  add esp, 0x10 
0057fe2d  lea ecx, [ebp - 0x9c] 
0057fe33  call dword ptr [0x5ea2d8] __vbaFreeVar
0057fe39  mov eax, dword ptr [esi] 
0057fe3b  push esi 
0057fe3c  call dword ptr [eax + 0x30c] 
0057fe42  push eax 
0057fe43  lea ecx, [ebp - 0x78] 
0057fe46  push ecx 
0057fe47  call edi 
0057fe49  mov ebx, eax 
0057fe4b  mov edx, dword ptr [ebx] 
0057fe4d  lea eax, [ebp - 0x7c] 
0057fe50  push eax 
0057fe51  push 1 
0057fe53  push ebx 
0057fe54  call dword ptr [edx + 0x40] 
0057fe57  test eax, eax 
0057fe59  jge 0x57fe6a 
0057fe5b  push 0x40 
0057fe5d  push 0x40dadc 
0057fe62  push ebx 
0057fe63  push eax 
0057fe64  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057fe6a  mov eax, dword ptr [0x5e136c] 
0057fe6f  test eax, eax 
0057fe71  mov ecx, dword ptr [ebp - 0x7c] 
0057fe74  mov dword ptr [ebp - 0x124], ecx 
0057fe7a  jne 0x57fe8c 
0057fe7c  push 0x5e136c 
0057fe81  push 0x40c8e8 
0057fe86  call dword ptr [0x5ea460] __vbaNew2
0057fe8c  mov ebx, dword ptr [0x5e136c] 
0057fe92  xor edx, edx 
0057fe94  mov dx, word ptr [0x5e0088] 
0057fe9b  push 0x40fbbc 
0057fea0  mov dword ptr [ebp - 0x114], ebx 
0057fea6  push edx 
0057fea7  call dword ptr [0x5ea2b8] __vbaStrI2
0057fead  mov edx, eax 
0057feaf  lea ecx, [ebp - 0x6c] 
0057feb2  call dword ptr [0x5ea4e8] __vbaStrMove
0057feb8  push eax 
0057feb9  call dword ptr [0x5ea318] __vbaStrCat
0057febf  mov edx, eax 
0057fec1  lea ecx, [ebp - 0x70] 
0057fec4  call dword ptr [0x5ea4e8] __vbaStrMove
0057feca  push eax 
0057fecb  push 0x40fd20 
0057fed0  call dword ptr [0x5ea318] __vbaStrCat
0057fed6  mov dword ptr [ebp - 0x94], eax 
0057fedc  lea eax, [ebp - 0x74] 
0057fedf  push eax 
0057fee0  lea ecx, [ebp - 0x44] 
0057fee3  mov dword ptr [ebp - 0x9c], 8 
0057feed  mov ebx, dword ptr [ebx] 
0057feef  push ecx 
0057fef0  call dword ptr [0x5ea450] __vbaI2Var
0057fef6  mov ecx, dword ptr [ebp - 0x98] 
0057fefc  mov dword ptr [ebp - 0x328], ebx 
0057ff02  mov ebx, dword ptr [ebp - 0x114] 
0057ff08  push eax 
0057ff09  mov eax, dword ptr [ebp - 0x9c] 
0057ff0f  sub esp, 0x10 
0057ff12  mov edx, esp 
0057ff14  mov dword ptr [edx], eax 
0057ff16  mov eax, dword ptr [ebp - 0x94] 
0057ff1c  mov dword ptr [edx + 4], ecx 
0057ff1f  mov ecx, dword ptr [ebp - 0x90] 
0057ff25  mov dword ptr [edx + 8], eax 
0057ff28  mov dword ptr [edx + 0xc], ecx 
0057ff2b  mov edx, dword ptr [ebp - 0x328] 
0057ff31  push ebx 
0057ff32  call dword ptr [edx + 0x34] 
0057ff35  test eax, eax 
0057ff37  jge 0x57ff48 
0057ff39  push 0x34 
0057ff3b  push 0x40c8d8 
0057ff40  push ebx 
0057ff41  push eax 
0057ff42  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ff48  mov eax, dword ptr [ebp - 0x74] 
0057ff4b  mov ecx, dword ptr [ebp - 0x124] 
0057ff51  push eax 
0057ff52  lea edx, [ebp - 0x80] 
0057ff55  mov dword ptr [ebp - 0x74], 0 
0057ff5c  mov ebx, dword ptr [ecx] 
0057ff5e  push edx 
0057ff5f  call edi 
0057ff61  push eax 
0057ff62  mov dword ptr [ebp - 0x32c], ebx 
0057ff68  mov ebx, dword ptr [ebp - 0x124] 
0057ff6e  mov eax, dword ptr [ebp - 0x32c] 
0057ff74  push ebx 
0057ff75  call dword ptr [eax + 0x5c] 
0057ff78  test eax, eax 
0057ff7a  jge 0x57ff8b 
0057ff7c  push 0x5c 
0057ff7e  push 0x40c980 
0057ff83  push ebx 
0057ff84  push eax 
0057ff85  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057ff8b  lea ecx, [ebp - 0x70] 
0057ff8e  push ecx 
0057ff8f  lea edx, [ebp - 0x6c] 
0057ff92  push edx 
0057ff93  push 2 
0057ff95  call dword ptr [0x5ea484] __vbaFreeStrList
0057ff9b  add esp, 0xc 
0057ff9e  lea eax, [ebp - 0x7c] 
0057ffa1  push eax 
0057ffa2  lea ecx, [ebp - 0x80] 
0057ffa5  push ecx 
0057ffa6  lea edx, [ebp - 0x78] 
0057ffa9  push edx 
0057ffaa  push 3 
0057ffac  call dword ptr [0x5ea300] __vbaFreeObjList
0057ffb2  add esp, 0x10 
0057ffb5  lea ecx, [ebp - 0x9c] 
0057ffbb  call dword ptr [0x5ea2d8] __vbaFreeVar
0057ffc1  mov eax, dword ptr [esi] 
0057ffc3  push esi 
0057ffc4  call dword ptr [eax + 0x324] 
0057ffca  push eax 
0057ffcb  lea ecx, [ebp - 0x78] 
0057ffce  push ecx 
0057ffcf  call edi 
0057ffd1  mov ebx, eax 
0057ffd3  mov edx, dword ptr [ebx] 
0057ffd5  lea eax, [ebp - 0x7c] 
0057ffd8  push eax 
0057ffd9  push 0 
0057ffdb  push ebx 
0057ffdc  call dword ptr [edx + 0x40] 
0057ffdf  test eax, eax 
0057ffe1  jge 0x57fff2 
0057ffe3  push 0x40 
0057ffe5  push 0x40dadc 
0057ffea  push ebx 
0057ffeb  push eax 
0057ffec  call dword ptr [0x5ea324] __vbaHresultCheckObj
0057fff2  mov eax, dword ptr [0x5e136c] 
0057fff7  test eax, eax 
0057fff9  mov ecx, dword ptr [ebp - 0x7c] 
0057fffc  mov dword ptr [ebp - 0x124], ecx 
00580002  jne 0x580014 
00580004  push 0x5e136c 
00580009  push 0x40c8e8 
0058000e  call dword ptr [0x5ea460] __vbaNew2
00580014  mov ebx, dword ptr [0x5e136c] 
0058001a  xor edx, edx 
0058001c  mov dx, word ptr [0x5e0088] 
00580023  push 0x40fbbc 
00580028  mov dword ptr [ebp - 0x114], ebx 
0058002e  push edx 
0058002f  call dword ptr [0x5ea2b8] __vbaStrI2
00580035  mov edx, eax 
00580037  lea ecx, [ebp - 0x6c] 
0058003a  call dword ptr [0x5ea4e8] __vbaStrMove
00580040  push eax 
00580041  call dword ptr [0x5ea318] __vbaStrCat
00580047  mov edx, eax 
00580049  lea ecx, [ebp - 0x70] 
0058004c  call dword ptr [0x5ea4e8] __vbaStrMove
00580052  push eax 
00580053  push 0x40fd4c 
00580058  call dword ptr [0x5ea318] __vbaStrCat
0058005e  mov dword ptr [ebp - 0x94], eax 
00580064  lea eax, [ebp - 0x74] 
00580067  push eax 
00580068  lea ecx, [ebp - 0x44] 
0058006b  mov dword ptr [ebp - 0x9c], 8 
00580075  mov ebx, dword ptr [ebx] 
00580077  push ecx 
00580078  call dword ptr [0x5ea450] __vbaI2Var
0058007e  mov ecx, dword ptr [ebp - 0x98] 
00580084  mov dword ptr [ebp - 0x330], ebx 
0058008a  mov ebx, dword ptr [ebp - 0x114] 
00580090  push eax 
00580091  mov eax, dword ptr [ebp - 0x9c] 
00580097  sub esp, 0x10 
0058009a  mov edx, esp 
0058009c  mov dword ptr [edx], eax 
0058009e  mov eax, dword ptr [ebp - 0x94] 
005800a4  mov dword ptr [edx + 4], ecx 
005800a7  mov ecx, dword ptr [ebp - 0x90] 
005800ad  mov dword ptr [edx + 8], eax 
005800b0  mov dword ptr [edx + 0xc], ecx 
005800b3  mov edx, dword ptr [ebp - 0x330] 
005800b9  push ebx 
005800ba  call dword ptr [edx + 0x34] 
005800bd  test eax, eax 
005800bf  jge 0x5800d0 
005800c1  push 0x34 
005800c3  push 0x40c8d8 
005800c8  push ebx 
005800c9  push eax 
005800ca  call dword ptr [0x5ea324] __vbaHresultCheckObj
005800d0  mov eax, dword ptr [ebp - 0x74] 
005800d3  mov ecx, dword ptr [ebp - 0x124] 
005800d9  push eax 
005800da  lea edx, [ebp - 0x80] 
005800dd  mov dword ptr [ebp - 0x74], 0 
005800e4  mov ebx, dword ptr [ecx] 
005800e6  push edx 
005800e7  call edi 
005800e9  push eax 
005800ea  mov dword ptr [ebp - 0x334], ebx 
005800f0  mov ebx, dword ptr [ebp - 0x124] 
005800f6  mov eax, dword ptr [ebp - 0x334] 
005800fc  push ebx 
005800fd  call dword ptr [eax + 0x5c] 
00580100  test eax, eax 
00580102  jge 0x580113 
00580104  push 0x5c 
00580106  push 0x40c980 
0058010b  push ebx 
0058010c  push eax 
0058010d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580113  lea ecx, [ebp - 0x70] 
00580116  push ecx 
00580117  lea edx, [ebp - 0x6c] 
0058011a  push edx 
0058011b  push 2 
0058011d  call dword ptr [0x5ea484] __vbaFreeStrList
00580123  add esp, 0xc 
00580126  lea eax, [ebp - 0x7c] 
00580129  push eax 
0058012a  lea ecx, [ebp - 0x80] 
0058012d  push ecx 
0058012e  lea edx, [ebp - 0x78] 
00580131  push edx 
00580132  push 3 
00580134  call dword ptr [0x5ea300] __vbaFreeObjList
0058013a  add esp, 0x10 
0058013d  lea ecx, [ebp - 0x9c] 
00580143  call dword ptr [0x5ea2d8] __vbaFreeVar
00580149  mov eax, dword ptr [esi] 
0058014b  push esi 
0058014c  call dword ptr [eax + 0x324] 
00580152  push eax 
00580153  lea ecx, [ebp - 0x78] 
00580156  push ecx 
00580157  call edi 
00580159  mov ebx, eax 
0058015b  mov edx, dword ptr [ebx] 
0058015d  lea eax, [ebp - 0x7c] 
00580160  push eax 
00580161  push 1 
00580163  push ebx 
00580164  call dword ptr [edx + 0x40] 
00580167  test eax, eax 
00580169  jge 0x58017a 
0058016b  push 0x40 
0058016d  push 0x40dadc 
00580172  push ebx 
00580173  push eax 
00580174  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058017a  mov eax, dword ptr [0x5e136c] 
0058017f  test eax, eax 
00580181  mov ecx, dword ptr [ebp - 0x7c] 
00580184  mov dword ptr [ebp - 0x124], ecx 
0058018a  jne 0x58019c 
0058018c  push 0x5e136c 
00580191  push 0x40c8e8 
00580196  call dword ptr [0x5ea460] __vbaNew2
0058019c  mov ebx, dword ptr [0x5e136c] 
005801a2  xor edx, edx 
005801a4  mov dx, word ptr [0x5e0088] 
005801ab  push 0x40fbbc 
005801b0  mov dword ptr [ebp - 0x114], ebx 
005801b6  push edx 
005801b7  call dword ptr [0x5ea2b8] __vbaStrI2
005801bd  mov edx, eax 
005801bf  lea ecx, [ebp - 0x6c] 
005801c2  call dword ptr [0x5ea4e8] __vbaStrMove
005801c8  push eax 
005801c9  call dword ptr [0x5ea318] __vbaStrCat
005801cf  mov edx, eax 
005801d1  lea ecx, [ebp - 0x70] 
005801d4  call dword ptr [0x5ea4e8] __vbaStrMove
005801da  push eax 
005801db  push 0x40fd64 
005801e0  call dword ptr [0x5ea318] __vbaStrCat
005801e6  mov dword ptr [ebp - 0x94], eax 
005801ec  lea eax, [ebp - 0x74] 
005801ef  push eax 
005801f0  lea ecx, [ebp - 0x44] 
005801f3  mov dword ptr [ebp - 0x9c], 8 
005801fd  mov ebx, dword ptr [ebx] 
005801ff  push ecx 
00580200  call dword ptr [0x5ea450] __vbaI2Var
00580206  mov ecx, dword ptr [ebp - 0x98] 
0058020c  mov dword ptr [ebp - 0x338], ebx 
00580212  mov ebx, dword ptr [ebp - 0x114] 
00580218  push eax 
00580219  mov eax, dword ptr [ebp - 0x9c] 
0058021f  sub esp, 0x10 
00580222  mov edx, esp 
00580224  mov dword ptr [edx], eax 
00580226  mov eax, dword ptr [ebp - 0x94] 
0058022c  mov dword ptr [edx + 4], ecx 
0058022f  mov ecx, dword ptr [ebp - 0x90] 
00580235  mov dword ptr [edx + 8], eax 
00580238  mov dword ptr [edx + 0xc], ecx 
0058023b  mov edx, dword ptr [ebp - 0x338] 
00580241  push ebx 
00580242  call dword ptr [edx + 0x34] 
00580245  test eax, eax 
00580247  jge 0x580258 
00580249  push 0x34 
0058024b  push 0x40c8d8 
00580250  push ebx 
00580251  push eax 
00580252  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580258  mov eax, dword ptr [ebp - 0x74] 
0058025b  mov ecx, dword ptr [ebp - 0x124] 
00580261  push eax 
00580262  lea edx, [ebp - 0x80] 
00580265  mov dword ptr [ebp - 0x74], 0 
0058026c  mov ebx, dword ptr [ecx] 
0058026e  push edx 
0058026f  call edi 
00580271  push eax 
00580272  mov dword ptr [ebp - 0x33c], ebx 
00580278  mov ebx, dword ptr [ebp - 0x124] 
0058027e  mov eax, dword ptr [ebp - 0x33c] 
00580284  push ebx 
00580285  call dword ptr [eax + 0x5c] 
00580288  test eax, eax 
0058028a  jge 0x58029b 
0058028c  push 0x5c 
0058028e  push 0x40c980 
00580293  push ebx 
00580294  push eax 
00580295  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058029b  lea ecx, [ebp - 0x70] 
0058029e  push ecx 
0058029f  lea edx, [ebp - 0x6c] 
005802a2  push edx 
005802a3  push 2 
005802a5  call dword ptr [0x5ea484] __vbaFreeStrList
005802ab  add esp, 0xc 
005802ae  lea eax, [ebp - 0x7c] 
005802b1  push eax 
005802b2  lea ecx, [ebp - 0x80] 
005802b5  push ecx 
005802b6  lea edx, [ebp - 0x78] 
005802b9  push edx 
005802ba  push 3 
005802bc  call dword ptr [0x5ea300] __vbaFreeObjList
005802c2  add esp, 0x10 
005802c5  lea ecx, [ebp - 0x9c] 
005802cb  call dword ptr [0x5ea2d8] __vbaFreeVar
005802d1  mov eax, dword ptr [esi] 
005802d3  push esi 
005802d4  call dword ptr [eax + 0x31c] 
005802da  push eax 
005802db  lea ecx, [ebp - 0x78] 
005802de  push ecx 
005802df  call edi 
005802e1  mov ebx, eax 
005802e3  mov edx, dword ptr [ebx] 
005802e5  lea eax, [ebp - 0x7c] 
005802e8  push eax 
005802e9  push 1 
005802eb  push ebx 
005802ec  call dword ptr [edx + 0x40] 
005802ef  test eax, eax 
005802f1  jge 0x580302 
005802f3  push 0x40 
005802f5  push 0x40dadc 
005802fa  push ebx 
005802fb  push eax 
005802fc  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580302  mov eax, dword ptr [0x5e136c] 
00580307  test eax, eax 
00580309  mov ecx, dword ptr [ebp - 0x7c] 
0058030c  mov dword ptr [ebp - 0x124], ecx 
00580312  jne 0x580324 
00580314  push 0x5e136c 
00580319  push 0x40c8e8 
0058031e  call dword ptr [0x5ea460] __vbaNew2
00580324  mov ebx, dword ptr [0x5e136c] 
0058032a  xor edx, edx 
0058032c  mov dx, word ptr [0x5e0088] 
00580333  push 0x40fbbc 
00580338  mov dword ptr [ebp - 0x114], ebx 
0058033e  push edx 
0058033f  call dword ptr [0x5ea2b8] __vbaStrI2
00580345  mov edx, eax 
00580347  lea ecx, [ebp - 0x6c] 
0058034a  call dword ptr [0x5ea4e8] __vbaStrMove
00580350  push eax 
00580351  call dword ptr [0x5ea318] __vbaStrCat
00580357  mov edx, eax 
00580359  lea ecx, [ebp - 0x70] 
0058035c  call dword ptr [0x5ea4e8] __vbaStrMove
00580362  push eax 
00580363  push 0x40fd78 
00580368  call dword ptr [0x5ea318] __vbaStrCat
0058036e  mov dword ptr [ebp - 0x94], eax 
00580374  lea eax, [ebp - 0x74] 
00580377  push eax 
00580378  lea ecx, [ebp - 0x44] 
0058037b  mov dword ptr [ebp - 0x9c], 8 
00580385  mov ebx, dword ptr [ebx] 
00580387  push ecx 
00580388  call dword ptr [0x5ea450] __vbaI2Var
0058038e  mov ecx, dword ptr [ebp - 0x98] 
00580394  mov dword ptr [ebp - 0x340], ebx 
0058039a  mov ebx, dword ptr [ebp - 0x114] 
005803a0  push eax 
005803a1  mov eax, dword ptr [ebp - 0x9c] 
005803a7  sub esp, 0x10 
005803aa  mov edx, esp 
005803ac  mov dword ptr [edx], eax 
005803ae  mov eax, dword ptr [ebp - 0x94] 
005803b4  mov dword ptr [edx + 4], ecx 
005803b7  mov ecx, dword ptr [ebp - 0x90] 
005803bd  mov dword ptr [edx + 8], eax 
005803c0  mov dword ptr [edx + 0xc], ecx 
005803c3  mov edx, dword ptr [ebp - 0x340] 
005803c9  push ebx 
005803ca  call dword ptr [edx + 0x34] 
005803cd  test eax, eax 
005803cf  jge 0x5803e0 
005803d1  push 0x34 
005803d3  push 0x40c8d8 
005803d8  push ebx 
005803d9  push eax 
005803da  call dword ptr [0x5ea324] __vbaHresultCheckObj
005803e0  mov eax, dword ptr [ebp - 0x74] 
005803e3  mov ecx, dword ptr [ebp - 0x124] 
005803e9  push eax 
005803ea  lea edx, [ebp - 0x80] 
005803ed  mov dword ptr [ebp - 0x74], 0 
005803f4  mov ebx, dword ptr [ecx] 
005803f6  push edx 
005803f7  call edi 
005803f9  push eax 
005803fa  mov dword ptr [ebp - 0x344], ebx 
00580400  mov ebx, dword ptr [ebp - 0x124] 
00580406  mov eax, dword ptr [ebp - 0x344] 
0058040c  push ebx 
0058040d  call dword ptr [eax + 0x5c] 
00580410  test eax, eax 
00580412  jge 0x580423 
00580414  push 0x5c 
00580416  push 0x40c980 
0058041b  push ebx 
0058041c  push eax 
0058041d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580423  lea ecx, [ebp - 0x70] 
00580426  push ecx 
00580427  lea edx, [ebp - 0x6c] 
0058042a  push edx 
0058042b  push 2 
0058042d  call dword ptr [0x5ea484] __vbaFreeStrList
00580433  add esp, 0xc 
00580436  lea eax, [ebp - 0x7c] 
00580439  push eax 
0058043a  lea ecx, [ebp - 0x80] 
0058043d  push ecx 
0058043e  lea edx, [ebp - 0x78] 
00580441  push edx 
00580442  push 3 
00580444  call dword ptr [0x5ea300] __vbaFreeObjList
0058044a  add esp, 0x10 
0058044d  lea ecx, [ebp - 0x9c] 
00580453  call dword ptr [0x5ea2d8] __vbaFreeVar
00580459  mov eax, dword ptr [esi] 
0058045b  push esi 
0058045c  call dword ptr [eax + 0x31c] 
00580462  push eax 
00580463  lea ecx, [ebp - 0x78] 
00580466  push ecx 
00580467  call edi 
00580469  mov ebx, eax 
0058046b  mov edx, dword ptr [ebx] 
0058046d  lea eax, [ebp - 0x7c] 
00580470  push eax 
00580471  push 2 
00580473  push ebx 
00580474  call dword ptr [edx + 0x40] 
00580477  test eax, eax 
00580479  jge 0x58048a 
0058047b  push 0x40 
0058047d  push 0x40dadc 
00580482  push ebx 
00580483  push eax 
00580484  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058048a  mov eax, dword ptr [0x5e136c] 
0058048f  test eax, eax 
00580491  mov ecx, dword ptr [ebp - 0x7c] 
00580494  mov dword ptr [ebp - 0x124], ecx 
0058049a  jne 0x5804ac 
0058049c  push 0x5e136c 
005804a1  push 0x40c8e8 
005804a6  call dword ptr [0x5ea460] __vbaNew2
005804ac  mov ebx, dword ptr [0x5e136c] 
005804b2  xor edx, edx 
005804b4  mov dx, word ptr [0x5e0088] 
005804bb  push 0x40fbbc 
005804c0  mov dword ptr [ebp - 0x114], ebx 
005804c6  push edx 
005804c7  call dword ptr [0x5ea2b8] __vbaStrI2
005804cd  mov edx, eax 
005804cf  lea ecx, [ebp - 0x6c] 
005804d2  call dword ptr [0x5ea4e8] __vbaStrMove
005804d8  push eax 
005804d9  call dword ptr [0x5ea318] __vbaStrCat
005804df  mov edx, eax 
005804e1  lea ecx, [ebp - 0x70] 
005804e4  call dword ptr [0x5ea4e8] __vbaStrMove
005804ea  push eax 
005804eb  push 0x40fd90 
005804f0  call dword ptr [0x5ea318] __vbaStrCat
005804f6  mov dword ptr [ebp - 0x94], eax 
005804fc  lea eax, [ebp - 0x74] 
005804ff  push eax 
00580500  lea ecx, [ebp - 0x44] 
00580503  mov dword ptr [ebp - 0x9c], 8 
0058050d  mov ebx, dword ptr [ebx] 
0058050f  push ecx 
00580510  call dword ptr [0x5ea450] __vbaI2Var
00580516  mov ecx, dword ptr [ebp - 0x98] 
0058051c  mov dword ptr [ebp - 0x348], ebx 
00580522  mov ebx, dword ptr [ebp - 0x114] 
00580528  push eax 
00580529  mov eax, dword ptr [ebp - 0x9c] 
0058052f  sub esp, 0x10 
00580532  mov edx, esp 
00580534  mov dword ptr [edx], eax 
00580536  mov eax, dword ptr [ebp - 0x94] 
0058053c  mov dword ptr [edx + 4], ecx 
0058053f  mov ecx, dword ptr [ebp - 0x90] 
00580545  mov dword ptr [edx + 8], eax 
00580548  mov dword ptr [edx + 0xc], ecx 
0058054b  mov edx, dword ptr [ebp - 0x348] 
00580551  push ebx 
00580552  call dword ptr [edx + 0x34] 
00580555  test eax, eax 
00580557  jge 0x580568 
00580559  push 0x34 
0058055b  push 0x40c8d8 
00580560  push ebx 
00580561  push eax 
00580562  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580568  mov eax, dword ptr [ebp - 0x74] 
0058056b  mov ecx, dword ptr [ebp - 0x124] 
00580571  push eax 
00580572  lea edx, [ebp - 0x80] 
00580575  mov dword ptr [ebp - 0x74], 0 
0058057c  mov ebx, dword ptr [ecx] 
0058057e  push edx 
0058057f  call edi 
00580581  push eax 
00580582  mov dword ptr [ebp - 0x34c], ebx 
00580588  mov ebx, dword ptr [ebp - 0x124] 
0058058e  mov eax, dword ptr [ebp - 0x34c] 
00580594  push ebx 
00580595  call dword ptr [eax + 0x5c] 
00580598  test eax, eax 
0058059a  jge 0x5805ab 
0058059c  push 0x5c 
0058059e  push 0x40c980 
005805a3  push ebx 
005805a4  push eax 
005805a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005805ab  lea ecx, [ebp - 0x70] 
005805ae  push ecx 
005805af  lea edx, [ebp - 0x6c] 
005805b2  push edx 
005805b3  push 2 
005805b5  call dword ptr [0x5ea484] __vbaFreeStrList
005805bb  add esp, 0xc 
005805be  lea eax, [ebp - 0x7c] 
005805c1  push eax 
005805c2  lea ecx, [ebp - 0x80] 
005805c5  push ecx 
005805c6  lea edx, [ebp - 0x78] 
005805c9  push edx 
005805ca  push 3 
005805cc  call dword ptr [0x5ea300] __vbaFreeObjList
005805d2  add esp, 0x10 
005805d5  lea ecx, [ebp - 0x9c] 
005805db  call dword ptr [0x5ea2d8] __vbaFreeVar
005805e1  mov eax, dword ptr [esi] 
005805e3  push esi 
005805e4  call dword ptr [eax + 0x31c] 
005805ea  push eax 
005805eb  lea ecx, [ebp - 0x78] 
005805ee  push ecx 
005805ef  call edi 
005805f1  mov ebx, eax 
005805f3  mov edx, dword ptr [ebx] 
005805f5  lea eax, [ebp - 0x7c] 
005805f8  push eax 
005805f9  push 3 
005805fb  push ebx 
005805fc  call dword ptr [edx + 0x40] 
005805ff  test eax, eax 
00580601  jge 0x580612 
00580603  push 0x40 
00580605  push 0x40dadc 
0058060a  push ebx 
0058060b  push eax 
0058060c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580612  mov eax, dword ptr [0x5e136c] 
00580617  test eax, eax 
00580619  mov ecx, dword ptr [ebp - 0x7c] 
0058061c  mov dword ptr [ebp - 0x124], ecx 
00580622  jne 0x580634 
00580624  push 0x5e136c 
00580629  push 0x40c8e8 
0058062e  call dword ptr [0x5ea460] __vbaNew2
00580634  mov ebx, dword ptr [0x5e136c] 
0058063a  xor edx, edx 
0058063c  mov dx, word ptr [0x5e0088] 
00580643  push 0x40fbbc 
00580648  mov dword ptr [ebp - 0x114], ebx 
0058064e  push edx 
0058064f  call dword ptr [0x5ea2b8] __vbaStrI2
00580655  mov edx, eax 
00580657  lea ecx, [ebp - 0x6c] 
0058065a  call dword ptr [0x5ea4e8] __vbaStrMove
00580660  push eax 
00580661  call dword ptr [0x5ea318] __vbaStrCat
00580667  mov edx, eax 
00580669  lea ecx, [ebp - 0x70] 
0058066c  call dword ptr [0x5ea4e8] __vbaStrMove
00580672  push eax 
00580673  push 0x40fda4 
00580678  call dword ptr [0x5ea318] __vbaStrCat
0058067e  mov dword ptr [ebp - 0x94], eax 
00580684  lea eax, [ebp - 0x74] 
00580687  push eax 
00580688  lea ecx, [ebp - 0x44] 
0058068b  mov dword ptr [ebp - 0x9c], 8 
00580695  mov ebx, dword ptr [ebx] 
00580697  push ecx 
00580698  call dword ptr [0x5ea450] __vbaI2Var
0058069e  mov ecx, dword ptr [ebp - 0x98] 
005806a4  mov dword ptr [ebp - 0x350], ebx 
005806aa  mov ebx, dword ptr [ebp - 0x114] 
005806b0  push eax 
005806b1  mov eax, dword ptr [ebp - 0x9c] 
005806b7  sub esp, 0x10 
005806ba  mov edx, esp 
005806bc  mov dword ptr [edx], eax 
005806be  mov eax, dword ptr [ebp - 0x94] 
005806c4  mov dword ptr [edx + 4], ecx 
005806c7  mov ecx, dword ptr [ebp - 0x90] 
005806cd  mov dword ptr [edx + 8], eax 
005806d0  mov dword ptr [edx + 0xc], ecx 
005806d3  mov edx, dword ptr [ebp - 0x350] 
005806d9  push ebx 
005806da  call dword ptr [edx + 0x34] 
005806dd  test eax, eax 
005806df  jge 0x5806f0 
005806e1  push 0x34 
005806e3  push 0x40c8d8 
005806e8  push ebx 
005806e9  push eax 
005806ea  call dword ptr [0x5ea324] __vbaHresultCheckObj
005806f0  mov eax, dword ptr [ebp - 0x74] 
005806f3  mov ecx, dword ptr [ebp - 0x124] 
005806f9  push eax 
005806fa  lea edx, [ebp - 0x80] 
005806fd  mov dword ptr [ebp - 0x74], 0 
00580704  mov ebx, dword ptr [ecx] 
00580706  push edx 
00580707  call edi 
00580709  push eax 
0058070a  mov dword ptr [ebp - 0x354], ebx 
00580710  mov ebx, dword ptr [ebp - 0x124] 
00580716  mov eax, dword ptr [ebp - 0x354] 
0058071c  push ebx 
0058071d  call dword ptr [eax + 0x5c] 
00580720  test eax, eax 
00580722  jge 0x580733 
00580724  push 0x5c 
00580726  push 0x40c980 
0058072b  push ebx 
0058072c  push eax 
0058072d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580733  lea ecx, [ebp - 0x70] 
00580736  push ecx 
00580737  lea edx, [ebp - 0x6c] 
0058073a  push edx 
0058073b  push 2 
0058073d  call dword ptr [0x5ea484] __vbaFreeStrList
00580743  add esp, 0xc 
00580746  lea eax, [ebp - 0x7c] 
00580749  push eax 
0058074a  lea ecx, [ebp - 0x80] 
0058074d  push ecx 
0058074e  lea edx, [ebp - 0x78] 
00580751  push edx 
00580752  push 3 
00580754  call dword ptr [0x5ea300] __vbaFreeObjList
0058075a  add esp, 0x10 
0058075d  lea ecx, [ebp - 0x9c] 
00580763  call dword ptr [0x5ea2d8] __vbaFreeVar
00580769  mov eax, dword ptr [esi] 
0058076b  push esi 
0058076c  call dword ptr [eax + 0x320] 
00580772  push eax 
00580773  lea ecx, [ebp - 0x78] 
00580776  push ecx 
00580777  call edi 
00580779  mov ebx, eax 
0058077b  mov edx, dword ptr [ebx] 
0058077d  lea eax, [ebp - 0x7c] 
00580780  push eax 
00580781  push 0 
00580783  push ebx 
00580784  call dword ptr [edx + 0x40] 
00580787  test eax, eax 
00580789  jge 0x58079a 
0058078b  push 0x40 
0058078d  push 0x40dadc 
00580792  push ebx 
00580793  push eax 
00580794  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058079a  mov eax, dword ptr [0x5e136c] 
0058079f  test eax, eax 
005807a1  mov ecx, dword ptr [ebp - 0x7c] 
005807a4  mov dword ptr [ebp - 0x124], ecx 
005807aa  jne 0x5807bc 
005807ac  push 0x5e136c 
005807b1  push 0x40c8e8 
005807b6  call dword ptr [0x5ea460] __vbaNew2
005807bc  mov ebx, dword ptr [0x5e136c] 
005807c2  xor edx, edx 
005807c4  mov dx, word ptr [0x5e0088] 
005807cb  push 0x40fbbc 
005807d0  mov dword ptr [ebp - 0x114], ebx 
005807d6  push edx 
005807d7  call dword ptr [0x5ea2b8] __vbaStrI2
005807dd  mov edx, eax 
005807df  lea ecx, [ebp - 0x6c] 
005807e2  call dword ptr [0x5ea4e8] __vbaStrMove
005807e8  push eax 
005807e9  call dword ptr [0x5ea318] __vbaStrCat
005807ef  mov edx, eax 
005807f1  lea ecx, [ebp - 0x70] 
005807f4  call dword ptr [0x5ea4e8] __vbaStrMove
005807fa  push eax 
005807fb  push 0x40fdb8 
00580800  call dword ptr [0x5ea318] __vbaStrCat
00580806  mov dword ptr [ebp - 0x94], eax 
0058080c  lea eax, [ebp - 0x74] 
0058080f  push eax 
00580810  lea ecx, [ebp - 0x44] 
00580813  mov dword ptr [ebp - 0x9c], 8 
0058081d  mov ebx, dword ptr [ebx] 
0058081f  push ecx 
00580820  call dword ptr [0x5ea450] __vbaI2Var
00580826  mov ecx, dword ptr [ebp - 0x98] 
0058082c  mov dword ptr [ebp - 0x358], ebx 
00580832  mov ebx, dword ptr [ebp - 0x114] 
00580838  push eax 
00580839  mov eax, dword ptr [ebp - 0x9c] 
0058083f  sub esp, 0x10 
00580842  mov edx, esp 
00580844  mov dword ptr [edx], eax 
00580846  mov eax, dword ptr [ebp - 0x94] 
0058084c  mov dword ptr [edx + 4], ecx 
0058084f  mov ecx, dword ptr [ebp - 0x90] 
00580855  mov dword ptr [edx + 8], eax 
00580858  mov dword ptr [edx + 0xc], ecx 
0058085b  mov edx, dword ptr [ebp - 0x358] 
00580861  push ebx 
00580862  call dword ptr [edx + 0x34] 
00580865  test eax, eax 
00580867  jge 0x580878 
00580869  push 0x34 
0058086b  push 0x40c8d8 
00580870  push ebx 
00580871  push eax 
00580872  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580878  mov eax, dword ptr [ebp - 0x74] 
0058087b  mov ecx, dword ptr [ebp - 0x124] 
00580881  push eax 
00580882  lea edx, [ebp - 0x80] 
00580885  mov dword ptr [ebp - 0x74], 0 
0058088c  mov ebx, dword ptr [ecx] 
0058088e  push edx 
0058088f  call edi 
00580891  push eax 
00580892  mov dword ptr [ebp - 0x35c], ebx 
00580898  mov ebx, dword ptr [ebp - 0x124] 
0058089e  mov eax, dword ptr [ebp - 0x35c] 
005808a4  push ebx 
005808a5  call dword ptr [eax + 0x5c] 
005808a8  test eax, eax 
005808aa  jge 0x5808bb 
005808ac  push 0x5c 
005808ae  push 0x40c980 
005808b3  push ebx 
005808b4  push eax 
005808b5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005808bb  lea ecx, [ebp - 0x70] 
005808be  push ecx 
005808bf  lea edx, [ebp - 0x6c] 
005808c2  push edx 
005808c3  push 2 
005808c5  call dword ptr [0x5ea484] __vbaFreeStrList
005808cb  add esp, 0xc 
005808ce  lea eax, [ebp - 0x7c] 
005808d1  push eax 
005808d2  lea ecx, [ebp - 0x80] 
005808d5  push ecx 
005808d6  lea edx, [ebp - 0x78] 
005808d9  push edx 
005808da  push 3 
005808dc  call dword ptr [0x5ea300] __vbaFreeObjList
005808e2  add esp, 0x10 
005808e5  lea ecx, [ebp - 0x9c] 
005808eb  call dword ptr [0x5ea2d8] __vbaFreeVar
005808f1  mov eax, dword ptr [esi] 
005808f3  push esi 
005808f4  call dword ptr [eax + 0x320] 
005808fa  push eax 
005808fb  lea ecx, [ebp - 0x78] 
005808fe  push ecx 
005808ff  call edi 
00580901  mov ebx, eax 
00580903  mov edx, dword ptr [ebx] 
00580905  lea eax, [ebp - 0x7c] 
00580908  push eax 
00580909  push 1 
0058090b  push ebx 
0058090c  call dword ptr [edx + 0x40] 
0058090f  test eax, eax 
00580911  jge 0x580922 
00580913  push 0x40 
00580915  push 0x40dadc 
0058091a  push ebx 
0058091b  push eax 
0058091c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580922  mov eax, dword ptr [0x5e136c] 
00580927  test eax, eax 
00580929  mov ecx, dword ptr [ebp - 0x7c] 
0058092c  mov dword ptr [ebp - 0x124], ecx 
00580932  jne 0x580944 
00580934  push 0x5e136c 
00580939  push 0x40c8e8 
0058093e  call dword ptr [0x5ea460] __vbaNew2
00580944  mov ebx, dword ptr [0x5e136c] 
0058094a  xor edx, edx 
0058094c  mov dx, word ptr [0x5e0088] 
00580953  push 0x40fbbc 
00580958  mov dword ptr [ebp - 0x114], ebx 
0058095e  push edx 
0058095f  call dword ptr [0x5ea2b8] __vbaStrI2
00580965  mov edx, eax 
00580967  lea ecx, [ebp - 0x6c] 
0058096a  call dword ptr [0x5ea4e8] __vbaStrMove
00580970  push eax 
00580971  call dword ptr [0x5ea318] __vbaStrCat
00580977  mov edx, eax 
00580979  lea ecx, [ebp - 0x70] 
0058097c  call dword ptr [0x5ea4e8] __vbaStrMove
00580982  push eax 
00580983  push 0x40fdcc 
00580988  call dword ptr [0x5ea318] __vbaStrCat
0058098e  mov dword ptr [ebp - 0x94], eax 
00580994  lea eax, [ebp - 0x74] 
00580997  push eax 
00580998  lea ecx, [ebp - 0x44] 
0058099b  mov dword ptr [ebp - 0x9c], 8 
005809a5  mov ebx, dword ptr [ebx] 
005809a7  push ecx 
005809a8  call dword ptr [0x5ea450] __vbaI2Var
005809ae  mov ecx, dword ptr [ebp - 0x98] 
005809b4  mov dword ptr [ebp - 0x360], ebx 
005809ba  mov ebx, dword ptr [ebp - 0x114] 
005809c0  push eax 
005809c1  mov eax, dword ptr [ebp - 0x9c] 
005809c7  sub esp, 0x10 
005809ca  mov edx, esp 
005809cc  mov dword ptr [edx], eax 
005809ce  mov eax, dword ptr [ebp - 0x94] 
005809d4  mov dword ptr [edx + 4], ecx 
005809d7  mov ecx, dword ptr [ebp - 0x90] 
005809dd  mov dword ptr [edx + 8], eax 
005809e0  mov dword ptr [edx + 0xc], ecx 
005809e3  mov edx, dword ptr [ebp - 0x360] 
005809e9  push ebx 
005809ea  call dword ptr [edx + 0x34] 
005809ed  test eax, eax 
005809ef  jge 0x580a00 
005809f1  push 0x34 
005809f3  push 0x40c8d8 
005809f8  push ebx 
005809f9  push eax 
005809fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580a00  mov eax, dword ptr [ebp - 0x74] 
00580a03  mov ecx, dword ptr [ebp - 0x124] 
00580a09  push eax 
00580a0a  lea edx, [ebp - 0x80] 
00580a0d  mov dword ptr [ebp - 0x74], 0 
00580a14  mov ebx, dword ptr [ecx] 
00580a16  push edx 
00580a17  call edi 
00580a19  push eax 
00580a1a  mov dword ptr [ebp - 0x364], ebx 
00580a20  mov ebx, dword ptr [ebp - 0x124] 
00580a26  mov eax, dword ptr [ebp - 0x364] 
00580a2c  push ebx 
00580a2d  call dword ptr [eax + 0x5c] 
00580a30  test eax, eax 
00580a32  jge 0x580a43 
00580a34  push 0x5c 
00580a36  push 0x40c980 
00580a3b  push ebx 
00580a3c  push eax 
00580a3d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580a43  lea ecx, [ebp - 0x70] 
00580a46  push ecx 
00580a47  lea edx, [ebp - 0x6c] 
00580a4a  push edx 
00580a4b  push 2 
00580a4d  call dword ptr [0x5ea484] __vbaFreeStrList
00580a53  add esp, 0xc 
00580a56  lea eax, [ebp - 0x7c] 
00580a59  push eax 
00580a5a  lea ecx, [ebp - 0x80] 
00580a5d  push ecx 
00580a5e  lea edx, [ebp - 0x78] 
00580a61  push edx 
00580a62  push 3 
00580a64  call dword ptr [0x5ea300] __vbaFreeObjList
00580a6a  add esp, 0x10 
00580a6d  lea ecx, [ebp - 0x9c] 
00580a73  call dword ptr [0x5ea2d8] __vbaFreeVar
00580a79  mov eax, dword ptr [esi] 
00580a7b  push esi 
00580a7c  call dword ptr [eax + 0x320] 
00580a82  push eax 
00580a83  lea ecx, [ebp - 0x78] 
00580a86  push ecx 
00580a87  call edi 
00580a89  mov ebx, eax 
00580a8b  mov edx, dword ptr [ebx] 
00580a8d  lea eax, [ebp - 0x7c] 
00580a90  push eax 
00580a91  push 2 
00580a93  push ebx 
00580a94  call dword ptr [edx + 0x40] 
00580a97  test eax, eax 
00580a99  jge 0x580aaa 
00580a9b  push 0x40 
00580a9d  push 0x40dadc 
00580aa2  push ebx 
00580aa3  push eax 
00580aa4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580aaa  mov eax, dword ptr [0x5e136c] 
00580aaf  test eax, eax 
00580ab1  mov ecx, dword ptr [ebp - 0x7c] 
00580ab4  mov dword ptr [ebp - 0x124], ecx 
00580aba  jne 0x580acc 
00580abc  push 0x5e136c 
00580ac1  push 0x40c8e8 
00580ac6  call dword ptr [0x5ea460] __vbaNew2
00580acc  mov ebx, dword ptr [0x5e136c] 
00580ad2  xor edx, edx 
00580ad4  mov dx, word ptr [0x5e0088] 
00580adb  push 0x40fbbc 
00580ae0  mov dword ptr [ebp - 0x114], ebx 
00580ae6  push edx 
00580ae7  call dword ptr [0x5ea2b8] __vbaStrI2
00580aed  mov edx, eax 
00580aef  lea ecx, [ebp - 0x6c] 
00580af2  call dword ptr [0x5ea4e8] __vbaStrMove
00580af8  push eax 
00580af9  call dword ptr [0x5ea318] __vbaStrCat
00580aff  mov edx, eax 
00580b01  lea ecx, [ebp - 0x70] 
00580b04  call dword ptr [0x5ea4e8] __vbaStrMove
00580b0a  push eax 
00580b0b  push 0x40fde0 
00580b10  call dword ptr [0x5ea318] __vbaStrCat
00580b16  mov dword ptr [ebp - 0x94], eax 
00580b1c  lea eax, [ebp - 0x74] 
00580b1f  push eax 
00580b20  lea ecx, [ebp - 0x44] 
00580b23  mov dword ptr [ebp - 0x9c], 8 
00580b2d  mov ebx, dword ptr [ebx] 
00580b2f  push ecx 
00580b30  call dword ptr [0x5ea450] __vbaI2Var
00580b36  mov ecx, dword ptr [ebp - 0x98] 
00580b3c  mov dword ptr [ebp - 0x368], ebx 
00580b42  mov ebx, dword ptr [ebp - 0x114] 
00580b48  push eax 
00580b49  mov eax, dword ptr [ebp - 0x9c] 
00580b4f  sub esp, 0x10 
00580b52  mov edx, esp 
00580b54  mov dword ptr [edx], eax 
00580b56  mov eax, dword ptr [ebp - 0x94] 
00580b5c  mov dword ptr [edx + 4], ecx 
00580b5f  mov ecx, dword ptr [ebp - 0x90] 
00580b65  mov dword ptr [edx + 8], eax 
00580b68  mov dword ptr [edx + 0xc], ecx 
00580b6b  mov edx, dword ptr [ebp - 0x368] 
00580b71  push ebx 
00580b72  call dword ptr [edx + 0x34] 
00580b75  test eax, eax 
00580b77  jge 0x580b88 
00580b79  push 0x34 
00580b7b  push 0x40c8d8 
00580b80  push ebx 
00580b81  push eax 
00580b82  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580b88  mov eax, dword ptr [ebp - 0x74] 
00580b8b  mov ecx, dword ptr [ebp - 0x124] 
00580b91  push eax 
00580b92  lea edx, [ebp - 0x80] 
00580b95  mov dword ptr [ebp - 0x74], 0 
00580b9c  mov ebx, dword ptr [ecx] 
00580b9e  push edx 
00580b9f  call edi 
00580ba1  push eax 
00580ba2  mov dword ptr [ebp - 0x36c], ebx 
00580ba8  mov ebx, dword ptr [ebp - 0x124] 
00580bae  mov eax, dword ptr [ebp - 0x36c] 
00580bb4  push ebx 
00580bb5  call dword ptr [eax + 0x5c] 
00580bb8  test eax, eax 
00580bba  jge 0x580bcb 
00580bbc  push 0x5c 
00580bbe  push 0x40c980 
00580bc3  push ebx 
00580bc4  push eax 
00580bc5  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580bcb  lea ecx, [ebp - 0x70] 
00580bce  push ecx 
00580bcf  lea edx, [ebp - 0x6c] 
00580bd2  push edx 
00580bd3  push 2 
00580bd5  call dword ptr [0x5ea484] __vbaFreeStrList
00580bdb  add esp, 0xc 
00580bde  lea eax, [ebp - 0x7c] 
00580be1  push eax 
00580be2  lea ecx, [ebp - 0x80] 
00580be5  push ecx 
00580be6  lea edx, [ebp - 0x78] 
00580be9  push edx 
00580bea  push 3 
00580bec  call dword ptr [0x5ea300] __vbaFreeObjList
00580bf2  add esp, 0x10 
00580bf5  lea ecx, [ebp - 0x9c] 
00580bfb  call dword ptr [0x5ea2d8] __vbaFreeVar
00580c01  mov eax, dword ptr [0x5e136c] 
00580c06  test eax, eax 
00580c08  jne 0x580c1a 
00580c0a  push 0x5e136c 
00580c0f  push 0x40c8e8 
00580c14  call dword ptr [0x5ea460] __vbaNew2
00580c1a  mov ebx, dword ptr [0x5e136c] 
00580c20  xor eax, eax 
00580c22  mov ax, word ptr [0x5e0088] 
00580c28  push 0x40fbbc 
00580c2d  mov dword ptr [ebp - 0x114], ebx 
00580c33  push eax 
00580c34  call dword ptr [0x5ea2b8] __vbaStrI2
00580c3a  mov edx, eax 
00580c3c  lea ecx, [ebp - 0x6c] 
00580c3f  call dword ptr [0x5ea4e8] __vbaStrMove
00580c45  push eax 
00580c46  call dword ptr [0x5ea318] __vbaStrCat
00580c4c  mov edx, eax 
00580c4e  lea ecx, [ebp - 0x70] 
00580c51  call dword ptr [0x5ea4e8] __vbaStrMove
00580c57  push eax 
00580c58  push 0x40fdfc 
00580c5d  call dword ptr [0x5ea318] __vbaStrCat
00580c63  lea ecx, [ebp - 0x74] 
00580c66  push ecx 
00580c67  lea edx, [ebp - 0x44] 
00580c6a  mov dword ptr [ebp - 0x94], eax 
00580c70  mov dword ptr [ebp - 0x9c], 8 
00580c7a  mov ebx, dword ptr [ebx] 
00580c7c  push edx 
00580c7d  call dword ptr [0x5ea450] __vbaI2Var
00580c83  mov ecx, dword ptr [ebp - 0x9c] 
00580c89  mov edx, dword ptr [ebp - 0x98] 
00580c8f  mov dword ptr [ebp - 0x370], ebx 
00580c95  mov ebx, dword ptr [ebp - 0x114] 
00580c9b  push eax 
00580c9c  sub esp, 0x10 
00580c9f  mov eax, esp 
00580ca1  mov dword ptr [eax], ecx 
00580ca3  mov ecx, dword ptr [ebp - 0x94] 
00580ca9  mov dword ptr [eax + 4], edx 
00580cac  mov edx, dword ptr [ebp - 0x90] 
00580cb2  mov dword ptr [eax + 8], ecx 
00580cb5  mov dword ptr [eax + 0xc], edx 
00580cb8  mov eax, dword ptr [ebp - 0x370] 
00580cbe  push ebx 
00580cbf  call dword ptr [eax + 0x34] 
00580cc2  test eax, eax 
00580cc4  jge 0x580cd5 
00580cc6  push 0x34 
00580cc8  push 0x40c8d8 
00580ccd  push ebx 
00580cce  push eax 
00580ccf  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580cd5  mov ecx, dword ptr [esi] 
00580cd7  push 0x40c928 
00580cdc  push 0 
00580cde  push 4 
00580ce0  push esi 
00580ce1  call dword ptr [ecx + 0x340] 
00580ce7  push eax 
00580ce8  lea edx, [ebp - 0x78] 
00580ceb  push edx 
00580cec  call edi 
00580cee  push eax 
00580cef  lea eax, [ebp - 0xac] 
00580cf5  push eax 
00580cf6  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00580cfc  add esp, 0x10 
00580cff  push eax 
00580d00  call dword ptr [0x5ea3d4] __vbaCastObjVar
00580d06  push eax 
00580d07  lea ecx, [ebp - 0x7c] 
00580d0a  push ecx 
00580d0b  call edi 
00580d0d  mov ebx, eax 
00580d0f  mov eax, dword ptr [ebp - 0x74] 
00580d12  mov dword ptr [ebp - 0xd4], eax 
00580d18  lea eax, [ebp - 0x80] 
00580d1b  push eax 
00580d1c  lea ecx, [ebp - 0xdc] 
00580d22  push ecx 
00580d23  lea eax, [ebp - 0xcc] 
00580d29  push eax 
00580d2a  lea ecx, [ebp - 0xbc] 
00580d30  push ecx 
00580d31  mov dword ptr [ebp - 0x74], 0 
00580d38  mov dword ptr [ebp - 0xdc], 9 
00580d42  mov dword ptr [ebp - 0xc4], 0x80020004 
00580d4c  mov dword ptr [ebp - 0xcc], 0xa 
00580d56  mov dword ptr [ebp - 0xb4], 1 
00580d60  mov dword ptr [ebp - 0xbc], 2 
00580d6a  mov edx, dword ptr [ebx] 
00580d6c  push ebx 
00580d6d  call dword ptr [edx + 0x2c] 
00580d70  test eax, eax 
00580d72  jge 0x580d83 
00580d74  push 0x2c 
00580d76  push 0x40c928 
00580d7b  push ebx 
00580d7c  push eax 
00580d7d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580d83  mov eax, dword ptr [ebp - 0x80] 
00580d86  push eax 
00580d87  lea edx, [ebp - 0x68] 
00580d8a  push edx 
00580d8b  mov dword ptr [ebp - 0x80], 0 
00580d92  call dword ptr [0x5ea478] __vbaVarSetObj
00580d98  lea eax, [ebp - 0x70] 
00580d9b  push eax 
00580d9c  lea ecx, [ebp - 0x6c] 
00580d9f  push ecx 
00580da0  push 2 
00580da2  call dword ptr [0x5ea484] __vbaFreeStrList
00580da8  add esp, 0xc 
00580dab  lea edx, [ebp - 0x7c] 
00580dae  push edx 
00580daf  lea eax, [ebp - 0x78] 
00580db2  push eax 
00580db3  push 2 
00580db5  call dword ptr [0x5ea300] __vbaFreeObjList
00580dbb  add esp, 0xc 
00580dbe  lea ecx, [ebp - 0xdc] 
00580dc4  push ecx 
00580dc5  lea edx, [ebp - 0xcc] 
00580dcb  push edx 
00580dcc  lea eax, [ebp - 0xbc] 
00580dd2  push eax 
00580dd3  lea ecx, [ebp - 0xac] 
00580dd9  push ecx 
00580dda  lea edx, [ebp - 0x9c] 
00580de0  push edx 
00580de1  push 5 
00580de3  call dword ptr [0x5ea2f0] __vbaFreeVarList
00580de9  mov eax, dword ptr [0x5e136c] 
00580dee  add esp, 0x18 
00580df1  test eax, eax 
00580df3  jne 0x580e05 
00580df5  push 0x5e136c 
00580dfa  push 0x40c8e8 
00580dff  call dword ptr [0x5ea460] __vbaNew2
00580e05  mov ebx, dword ptr [0x5e136c] 
00580e0b  xor eax, eax 
00580e0d  mov ax, word ptr [0x5e0088] 
00580e13  push 0x40fbbc 
00580e18  mov dword ptr [ebp - 0x114], ebx 
00580e1e  push eax 
00580e1f  call dword ptr [0x5ea2b8] __vbaStrI2
00580e25  mov edx, eax 
00580e27  lea ecx, [ebp - 0x6c] 
00580e2a  call dword ptr [0x5ea4e8] __vbaStrMove
00580e30  push eax 
00580e31  call dword ptr [0x5ea318] __vbaStrCat
00580e37  mov edx, eax 
00580e39  lea ecx, [ebp - 0x70] 
00580e3c  call dword ptr [0x5ea4e8] __vbaStrMove
00580e42  push eax 
00580e43  push 0x40fe20 
00580e48  call dword ptr [0x5ea318] __vbaStrCat
00580e4e  lea ecx, [ebp - 0x74] 
00580e51  push ecx 
00580e52  lea edx, [ebp - 0x44] 
00580e55  mov dword ptr [ebp - 0x94], eax 
00580e5b  mov dword ptr [ebp - 0x9c], 8 
00580e65  mov ebx, dword ptr [ebx] 
00580e67  push edx 
00580e68  call dword ptr [0x5ea450] __vbaI2Var
00580e6e  mov ecx, dword ptr [ebp - 0x9c] 
00580e74  mov edx, dword ptr [ebp - 0x98] 
00580e7a  mov dword ptr [ebp - 0x374], ebx 
00580e80  mov ebx, dword ptr [ebp - 0x114] 
00580e86  push eax 
00580e87  sub esp, 0x10 
00580e8a  mov eax, esp 
00580e8c  mov dword ptr [eax], ecx 
00580e8e  mov ecx, dword ptr [ebp - 0x94] 
00580e94  mov dword ptr [eax + 4], edx 
00580e97  mov edx, dword ptr [ebp - 0x90] 
00580e9d  mov dword ptr [eax + 8], ecx 
00580ea0  mov dword ptr [eax + 0xc], edx 
00580ea3  mov eax, dword ptr [ebp - 0x374] 
00580ea9  push ebx 
00580eaa  call dword ptr [eax + 0x34] 
00580ead  test eax, eax 
00580eaf  jge 0x580ec0 
00580eb1  push 0x34 
00580eb3  push 0x40c8d8 
00580eb8  push ebx 
00580eb9  push eax 
00580eba  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580ec0  mov ecx, dword ptr [esi] 
00580ec2  push 0x40c928 
00580ec7  push 0 
00580ec9  push 4 
00580ecb  push esi 
00580ecc  call dword ptr [ecx + 0x340] 
00580ed2  push eax 
00580ed3  lea edx, [ebp - 0x78] 
00580ed6  push edx 
00580ed7  call edi 
00580ed9  push eax 
00580eda  lea eax, [ebp - 0xac] 
00580ee0  push eax 
00580ee1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00580ee7  add esp, 0x10 
00580eea  push eax 
00580eeb  call dword ptr [0x5ea3d4] __vbaCastObjVar
00580ef1  push eax 
00580ef2  lea ecx, [ebp - 0x7c] 
00580ef5  push ecx 
00580ef6  call edi 
00580ef8  mov ebx, eax 
00580efa  mov eax, dword ptr [ebp - 0x74] 
00580efd  mov dword ptr [ebp - 0xd4], eax 
00580f03  mov eax, 2 
00580f08  mov dword ptr [ebp - 0xb4], eax 
00580f0e  mov dword ptr [ebp - 0xbc], eax 
00580f14  lea eax, [ebp - 0x80] 
00580f17  push eax 
00580f18  lea ecx, [ebp - 0xdc] 
00580f1e  push ecx 
00580f1f  lea eax, [ebp - 0xcc] 
00580f25  push eax 
00580f26  lea ecx, [ebp - 0xbc] 
00580f2c  push ecx 
00580f2d  mov dword ptr [ebp - 0x74], 0 
00580f34  mov dword ptr [ebp - 0xdc], 9 
00580f3e  mov dword ptr [ebp - 0xc4], 0x80020004 
00580f48  mov dword ptr [ebp - 0xcc], 0xa 
00580f52  mov edx, dword ptr [ebx] 
00580f54  push ebx 
00580f55  call dword ptr [edx + 0x2c] 
00580f58  test eax, eax 
00580f5a  jge 0x580f6b 
00580f5c  push 0x2c 
00580f5e  push 0x40c928 
00580f63  push ebx 
00580f64  push eax 
00580f65  call dword ptr [0x5ea324] __vbaHresultCheckObj
00580f6b  mov eax, dword ptr [ebp - 0x80] 
00580f6e  push eax 
00580f6f  lea edx, [ebp - 0x68] 
00580f72  push edx 
00580f73  mov dword ptr [ebp - 0x80], 0 
00580f7a  call dword ptr [0x5ea478] __vbaVarSetObj
00580f80  lea eax, [ebp - 0x70] 
00580f83  push eax 
00580f84  lea ecx, [ebp - 0x6c] 
00580f87  push ecx 
00580f88  push 2 
00580f8a  call dword ptr [0x5ea484] __vbaFreeStrList
00580f90  add esp, 0xc 
00580f93  lea edx, [ebp - 0x7c] 
00580f96  push edx 
00580f97  lea eax, [ebp - 0x78] 
00580f9a  push eax 
00580f9b  push 2 
00580f9d  call dword ptr [0x5ea300] __vbaFreeObjList
00580fa3  add esp, 0xc 
00580fa6  lea ecx, [ebp - 0xdc] 
00580fac  push ecx 
00580fad  lea edx, [ebp - 0xcc] 
00580fb3  push edx 
00580fb4  lea eax, [ebp - 0xbc] 
00580fba  push eax 
00580fbb  lea ecx, [ebp - 0xac] 
00580fc1  push ecx 
00580fc2  lea edx, [ebp - 0x9c] 
00580fc8  push edx 
00580fc9  push 5 
00580fcb  call dword ptr [0x5ea2f0] __vbaFreeVarList
00580fd1  mov eax, dword ptr [esi] 
00580fd3  add esp, 0x18 
00580fd6  push esi 
00580fd7  call dword ptr [eax + 0x310] 
00580fdd  push eax 
00580fde  lea ecx, [ebp - 0x84] 
00580fe4  push ecx 
00580fe5  call edi 
00580fe7  mov ebx, eax 
00580fe9  mov edx, dword ptr [ebx] 
00580feb  lea eax, [ebp - 0x88] 
00580ff1  push eax 
00580ff2  push 0 
00580ff4  push ebx 
00580ff5  call dword ptr [edx + 0x40] 
00580ff8  test eax, eax 
00580ffa  jge 0x58100b 
00580ffc  push 0x40 
00580ffe  push 0x40dadc 
00581003  push ebx 
00581004  push eax 
00581005  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058100b  mov ecx, dword ptr [ebp - 0x88] 
00581011  mov edx, dword ptr [esi] 
00581013  push 0x40c928 
00581018  push 0 
0058101a  push 4 
0058101c  push esi 
0058101d  mov dword ptr [ebp - 0x12c], ecx 
00581023  call dword ptr [edx + 0x340] 
00581029  push eax 
0058102a  lea eax, [ebp - 0x74] 
0058102d  push eax 
0058102e  call edi 
00581030  push eax 
00581031  lea ecx, [ebp - 0x9c] 
00581037  push ecx 
00581038  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058103e  add esp, 0x10 
00581041  push eax 
00581042  call dword ptr [0x5ea3d4] __vbaCastObjVar
00581048  push eax 
00581049  lea edx, [ebp - 0x78] 
0058104c  push edx 
0058104d  call edi 
0058104f  lea ecx, [ebp - 0x7c] 
00581052  push ecx 
00581053  lea edx, [ebp - 0xac] 
00581059  mov ebx, eax 
0058105b  push edx 
0058105c  mov dword ptr [ebp - 0xa4], 1 
00581066  mov dword ptr [ebp - 0xac], 2 
00581070  mov eax, dword ptr [ebx] 
00581072  push ebx 
00581073  call dword ptr [eax + 0x24] 
00581076  test eax, eax 
00581078  jge 0x581089 
0058107a  push 0x24 
0058107c  push 0x40c928 
00581081  push ebx 
00581082  push eax 
00581083  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581089  mov eax, dword ptr [ebp - 0x7c] 
0058108c  mov ecx, dword ptr [eax] 
0058108e  lea edx, [ebp - 0x80] 
00581091  push edx 
00581092  push eax 
00581093  mov ebx, eax 
00581095  call dword ptr [ecx + 0x34] 
00581098  test eax, eax 
0058109a  jge 0x5810ab 
0058109c  push 0x34 
0058109e  push 0x40c970 
005810a3  push ebx 
005810a4  push eax 
005810a5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005810ab  mov eax, dword ptr [ebp - 0x80] 
005810ae  mov ecx, dword ptr [ebp - 0x12c] 
005810b4  push eax 
005810b5  lea edx, [ebp - 0x8c] 
005810bb  mov dword ptr [ebp - 0x80], 0 
005810c2  mov ebx, dword ptr [ecx] 
005810c4  push edx 
005810c5  call edi 
005810c7  push eax 
005810c8  mov dword ptr [ebp - 0x378], ebx 
005810ce  mov ebx, dword ptr [ebp - 0x12c] 
005810d4  mov eax, dword ptr [ebp - 0x378] 
005810da  push ebx 
005810db  call dword ptr [eax + 0x5c] 
005810de  test eax, eax 
005810e0  jge 0x5810f1 
005810e2  push 0x5c 
005810e4  push 0x40c980 
005810e9  push ebx 
005810ea  push eax 
005810eb  call dword ptr [0x5ea324] __vbaHresultCheckObj
005810f1  lea ecx, [ebp - 0x88] 
005810f7  push ecx 
005810f8  lea edx, [ebp - 0x8c] 
005810fe  push edx 
005810ff  lea eax, [ebp - 0x84] 
00581105  push eax 
00581106  lea ecx, [ebp - 0x7c] 
00581109  push ecx 
0058110a  lea edx, [ebp - 0x78] 
0058110d  push edx 
0058110e  lea eax, [ebp - 0x74] 
00581111  push eax 
00581112  push 6 
00581114  call dword ptr [0x5ea300] __vbaFreeObjList
0058111a  add esp, 0x1c 
0058111d  lea ecx, [ebp - 0xac] 
00581123  push ecx 
00581124  lea edx, [ebp - 0x9c] 
0058112a  push edx 
0058112b  push 2 
0058112d  call dword ptr [0x5ea2f0] __vbaFreeVarList
00581133  mov eax, dword ptr [esi] 
00581135  add esp, 0xc 
00581138  push esi 
00581139  call dword ptr [eax + 0x310] 
0058113f  push eax 
00581140  lea ecx, [ebp - 0x84] 
00581146  push ecx 
00581147  call edi 
00581149  mov ebx, eax 
0058114b  mov edx, dword ptr [ebx] 
0058114d  lea eax, [ebp - 0x88] 
00581153  push eax 
00581154  push 1 
00581156  push ebx 
00581157  call dword ptr [edx + 0x40] 
0058115a  test eax, eax 
0058115c  jge 0x58116d 
0058115e  push 0x40 
00581160  push 0x40dadc 
00581165  push ebx 
00581166  push eax 
00581167  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058116d  mov ecx, dword ptr [ebp - 0x88] 
00581173  mov edx, dword ptr [esi] 
00581175  push 0x40c928 
0058117a  push 0 
0058117c  push 4 
0058117e  push esi 
0058117f  mov dword ptr [ebp - 0x12c], ecx 
00581185  call dword ptr [edx + 0x340] 
0058118b  push eax 
0058118c  lea eax, [ebp - 0x74] 
0058118f  push eax 
00581190  call edi 
00581192  push eax 
00581193  lea ecx, [ebp - 0x9c] 
00581199  push ecx 
0058119a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005811a0  add esp, 0x10 
005811a3  push eax 
005811a4  call dword ptr [0x5ea3d4] __vbaCastObjVar
005811aa  push eax 
005811ab  lea edx, [ebp - 0x78] 
005811ae  push edx 
005811af  call edi 
005811b1  lea ecx, [ebp - 0x7c] 
005811b4  push ecx 
005811b5  lea edx, [ebp - 0xac] 
005811bb  mov ebx, eax 
005811bd  push edx 
005811be  mov dword ptr [ebp - 0xa4], 1 
005811c8  mov dword ptr [ebp - 0xac], 2 
005811d2  mov eax, dword ptr [ebx] 
005811d4  push ebx 
005811d5  call dword ptr [eax + 0x24] 
005811d8  test eax, eax 
005811da  jge 0x5811eb 
005811dc  push 0x24 
005811de  push 0x40c928 
005811e3  push ebx 
005811e4  push eax 
005811e5  call dword ptr [0x5ea324] __vbaHresultCheckObj
005811eb  mov eax, dword ptr [ebp - 0x7c] 
005811ee  mov ecx, dword ptr [eax] 
005811f0  lea edx, [ebp - 0x80] 
005811f3  push edx 
005811f4  push eax 
005811f5  mov ebx, eax 
005811f7  call dword ptr [ecx + 0x34] 
005811fa  test eax, eax 
005811fc  jge 0x58120d 
005811fe  push 0x34 
00581200  push 0x40c970 
00581205  push ebx 
00581206  push eax 
00581207  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058120d  mov eax, dword ptr [ebp - 0x80] 
00581210  mov ecx, dword ptr [ebp - 0x12c] 
00581216  push eax 
00581217  lea edx, [ebp - 0x8c] 
0058121d  mov dword ptr [ebp - 0x80], 0 
00581224  mov ebx, dword ptr [ecx] 
00581226  push edx 
00581227  call edi 
00581229  push eax 
0058122a  mov dword ptr [ebp - 0x37c], ebx 
00581230  mov ebx, dword ptr [ebp - 0x12c] 
00581236  mov eax, dword ptr [ebp - 0x37c] 
0058123c  push ebx 
0058123d  call dword ptr [eax + 0x5c] 
00581240  test eax, eax 
00581242  jge 0x581253 
00581244  push 0x5c 
00581246  push 0x40c980 
0058124b  push ebx 
0058124c  push eax 
0058124d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581253  lea ecx, [ebp - 0x88] 
00581259  push ecx 
0058125a  lea edx, [ebp - 0x8c] 
00581260  push edx 
00581261  lea eax, [ebp - 0x84] 
00581267  push eax 
00581268  lea ecx, [ebp - 0x7c] 
0058126b  push ecx 
0058126c  lea edx, [ebp - 0x78] 
0058126f  push edx 
00581270  lea eax, [ebp - 0x74] 
00581273  push eax 
00581274  push 6 
00581276  call dword ptr [0x5ea300] __vbaFreeObjList
0058127c  add esp, 0x1c 
0058127f  lea ecx, [ebp - 0xac] 
00581285  push ecx 
00581286  lea edx, [ebp - 0x9c] 
0058128c  push edx 
0058128d  push 2 
0058128f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00581295  mov eax, dword ptr [esi] 
00581297  add esp, 0xc 
0058129a  push esi 
0058129b  call dword ptr [eax + 0x310] 
005812a1  push eax 
005812a2  lea ecx, [ebp - 0x84] 
005812a8  push ecx 
005812a9  call edi 
005812ab  mov ebx, eax 
005812ad  mov edx, dword ptr [ebx] 
005812af  lea eax, [ebp - 0x88] 
005812b5  push eax 
005812b6  push 2 
005812b8  push ebx 
005812b9  call dword ptr [edx + 0x40] 
005812bc  test eax, eax 
005812be  jge 0x5812cf 
005812c0  push 0x40 
005812c2  push 0x40dadc 
005812c7  push ebx 
005812c8  push eax 
005812c9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005812cf  mov ecx, dword ptr [ebp - 0x88] 
005812d5  mov edx, dword ptr [esi] 
005812d7  push 0x40c928 
005812dc  push 0 
005812de  push 4 
005812e0  push esi 
005812e1  mov dword ptr [ebp - 0x12c], ecx 
005812e7  call dword ptr [edx + 0x340] 
005812ed  push eax 
005812ee  lea eax, [ebp - 0x74] 
005812f1  push eax 
005812f2  call edi 
005812f4  push eax 
005812f5  lea ecx, [ebp - 0x9c] 
005812fb  push ecx 
005812fc  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00581302  add esp, 0x10 
00581305  push eax 
00581306  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058130c  push eax 
0058130d  lea edx, [ebp - 0x78] 
00581310  push edx 
00581311  call edi 
00581313  lea ecx, [ebp - 0x7c] 
00581316  push ecx 
00581317  lea edx, [ebp - 0xac] 
0058131d  mov ebx, eax 
0058131f  push edx 
00581320  mov dword ptr [ebp - 0xa4], 1 
0058132a  mov dword ptr [ebp - 0xac], 2 
00581334  mov eax, dword ptr [ebx] 
00581336  push ebx 
00581337  call dword ptr [eax + 0x24] 
0058133a  test eax, eax 
0058133c  jge 0x58134d 
0058133e  push 0x24 
00581340  push 0x40c928 
00581345  push ebx 
00581346  push eax 
00581347  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058134d  mov eax, dword ptr [ebp - 0x7c] 
00581350  mov ecx, dword ptr [eax] 
00581352  lea edx, [ebp - 0x80] 
00581355  push edx 
00581356  push eax 
00581357  mov ebx, eax 
00581359  call dword ptr [ecx + 0x34] 
0058135c  test eax, eax 
0058135e  jge 0x58136f 
00581360  push 0x34 
00581362  push 0x40c970 
00581367  push ebx 
00581368  push eax 
00581369  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058136f  mov eax, dword ptr [ebp - 0x80] 
00581372  mov ecx, dword ptr [ebp - 0x12c] 
00581378  push eax 
00581379  lea edx, [ebp - 0x8c] 
0058137f  mov dword ptr [ebp - 0x80], 0 
00581386  mov ebx, dword ptr [ecx] 
00581388  push edx 
00581389  call edi 
0058138b  push eax 
0058138c  mov dword ptr [ebp - 0x380], ebx 
00581392  mov ebx, dword ptr [ebp - 0x12c] 
00581398  mov eax, dword ptr [ebp - 0x380] 
0058139e  push ebx 
0058139f  call dword ptr [eax + 0x5c] 
005813a2  test eax, eax 
005813a4  jge 0x5813b5 
005813a6  push 0x5c 
005813a8  push 0x40c980 
005813ad  push ebx 
005813ae  push eax 
005813af  call dword ptr [0x5ea324] __vbaHresultCheckObj
005813b5  lea ecx, [ebp - 0x88] 
005813bb  push ecx 
005813bc  lea edx, [ebp - 0x8c] 
005813c2  push edx 
005813c3  lea eax, [ebp - 0x84] 
005813c9  push eax 
005813ca  lea ecx, [ebp - 0x7c] 
005813cd  push ecx 
005813ce  lea edx, [ebp - 0x78] 
005813d1  push edx 
005813d2  lea eax, [ebp - 0x74] 
005813d5  push eax 
005813d6  push 6 
005813d8  call dword ptr [0x5ea300] __vbaFreeObjList
005813de  add esp, 0x1c 
005813e1  lea ecx, [ebp - 0xac] 
005813e7  push ecx 
005813e8  lea edx, [ebp - 0x9c] 
005813ee  push edx 
005813ef  push 2 
005813f1  call dword ptr [0x5ea2f0] __vbaFreeVarList
005813f7  mov eax, dword ptr [esi] 
005813f9  add esp, 0xc 
005813fc  push esi 
005813fd  call dword ptr [eax + 0x310] 
00581403  push eax 
00581404  lea ecx, [ebp - 0x78] 
00581407  push ecx 
00581408  call edi 
0058140a  mov ebx, eax 
0058140c  mov edx, dword ptr [ebx] 
0058140e  lea eax, [ebp - 0x7c] 
00581411  push eax 
00581412  push 3 
00581414  push ebx 
00581415  call dword ptr [edx + 0x40] 
00581418  test eax, eax 
0058141a  jge 0x58142b 
0058141c  push 0x40 
0058141e  push 0x40dadc 
00581423  push ebx 
00581424  push eax 
00581425  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058142b  mov eax, dword ptr [0x5e136c] 
00581430  test eax, eax 
00581432  mov ecx, dword ptr [ebp - 0x7c] 
00581435  mov dword ptr [ebp - 0x124], ecx 
0058143b  jne 0x58144d 
0058143d  push 0x5e136c 
00581442  push 0x40c8e8 
00581447  call dword ptr [0x5ea460] __vbaNew2
0058144d  mov ebx, dword ptr [0x5e136c] 
00581453  xor edx, edx 
00581455  mov dx, word ptr [0x5e0088] 
0058145c  push 0x40fbbc 
00581461  mov dword ptr [ebp - 0x114], ebx 
00581467  push edx 
00581468  call dword ptr [0x5ea2b8] __vbaStrI2
0058146e  mov edx, eax 
00581470  lea ecx, [ebp - 0x6c] 
00581473  call dword ptr [0x5ea4e8] __vbaStrMove
00581479  push eax 
0058147a  call dword ptr [0x5ea318] __vbaStrCat
00581480  mov edx, eax 
00581482  lea ecx, [ebp - 0x70] 
00581485  call dword ptr [0x5ea4e8] __vbaStrMove
0058148b  push eax 
0058148c  push 0x40fe40 
00581491  call dword ptr [0x5ea318] __vbaStrCat
00581497  mov dword ptr [ebp - 0x94], eax 
0058149d  lea eax, [ebp - 0x74] 
005814a0  push eax 
005814a1  lea ecx, [ebp - 0x44] 
005814a4  mov dword ptr [ebp - 0x9c], 8 
005814ae  mov ebx, dword ptr [ebx] 
005814b0  push ecx 
005814b1  call dword ptr [0x5ea450] __vbaI2Var
005814b7  mov ecx, dword ptr [ebp - 0x98] 
005814bd  mov dword ptr [ebp - 0x384], ebx 
005814c3  mov ebx, dword ptr [ebp - 0x114] 
005814c9  push eax 
005814ca  mov eax, dword ptr [ebp - 0x9c] 
005814d0  sub esp, 0x10 
005814d3  mov edx, esp 
005814d5  mov dword ptr [edx], eax 
005814d7  mov eax, dword ptr [ebp - 0x94] 
005814dd  mov dword ptr [edx + 4], ecx 
005814e0  mov ecx, dword ptr [ebp - 0x90] 
005814e6  mov dword ptr [edx + 8], eax 
005814e9  mov dword ptr [edx + 0xc], ecx 
005814ec  mov edx, dword ptr [ebp - 0x384] 
005814f2  push ebx 
005814f3  call dword ptr [edx + 0x34] 
005814f6  test eax, eax 
005814f8  jge 0x581509 
005814fa  push 0x34 
005814fc  push 0x40c8d8 
00581501  push ebx 
00581502  push eax 
00581503  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581509  mov eax, dword ptr [ebp - 0x74] 
0058150c  mov ecx, dword ptr [ebp - 0x124] 
00581512  push eax 
00581513  lea edx, [ebp - 0x80] 
00581516  mov dword ptr [ebp - 0x74], 0 
0058151d  mov ebx, dword ptr [ecx] 
0058151f  push edx 
00581520  call edi 
00581522  push eax 
00581523  mov dword ptr [ebp - 0x388], ebx 
00581529  mov ebx, dword ptr [ebp - 0x124] 
0058152f  mov eax, dword ptr [ebp - 0x388] 
00581535  push ebx 
00581536  call dword ptr [eax + 0x5c] 
00581539  test eax, eax 
0058153b  jge 0x58154c 
0058153d  push 0x5c 
0058153f  push 0x40c980 
00581544  push ebx 
00581545  push eax 
00581546  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058154c  lea ecx, [ebp - 0x70] 
0058154f  push ecx 
00581550  lea edx, [ebp - 0x6c] 
00581553  push edx 
00581554  push 2 
00581556  call dword ptr [0x5ea484] __vbaFreeStrList
0058155c  add esp, 0xc 
0058155f  lea eax, [ebp - 0x7c] 
00581562  push eax 
00581563  lea ecx, [ebp - 0x80] 
00581566  push ecx 
00581567  lea edx, [ebp - 0x78] 
0058156a  push edx 
0058156b  push 3 
0058156d  call dword ptr [0x5ea300] __vbaFreeObjList
00581573  add esp, 0x10 
00581576  lea ecx, [ebp - 0x9c] 
0058157c  call dword ptr [0x5ea2d8] __vbaFreeVar
00581582  mov eax, dword ptr [esi] 
00581584  push esi 
00581585  call dword ptr [eax + 0x310] 
0058158b  push eax 
0058158c  lea ecx, [ebp - 0x78] 
0058158f  push ecx 
00581590  call edi 
00581592  mov ebx, eax 
00581594  mov edx, dword ptr [ebx] 
00581596  lea eax, [ebp - 0x7c] 
00581599  push eax 
0058159a  push 4 
0058159c  push ebx 
0058159d  call dword ptr [edx + 0x40] 
005815a0  test eax, eax 
005815a2  jge 0x5815b3 
005815a4  push 0x40 
005815a6  push 0x40dadc 
005815ab  push ebx 
005815ac  push eax 
005815ad  call dword ptr [0x5ea324] __vbaHresultCheckObj
005815b3  mov eax, dword ptr [0x5e136c] 
005815b8  test eax, eax 
005815ba  mov ecx, dword ptr [ebp - 0x7c] 
005815bd  mov dword ptr [ebp - 0x124], ecx 
005815c3  jne 0x5815d5 
005815c5  push 0x5e136c 
005815ca  push 0x40c8e8 
005815cf  call dword ptr [0x5ea460] __vbaNew2
005815d5  mov ebx, dword ptr [0x5e136c] 
005815db  xor edx, edx 
005815dd  mov dx, word ptr [0x5e0088] 
005815e4  push 0x40fbbc 
005815e9  mov dword ptr [ebp - 0x114], ebx 
005815ef  push edx 
005815f0  call dword ptr [0x5ea2b8] __vbaStrI2
005815f6  mov edx, eax 
005815f8  lea ecx, [ebp - 0x6c] 
005815fb  call dword ptr [0x5ea4e8] __vbaStrMove
00581601  push eax 
00581602  call dword ptr [0x5ea318] __vbaStrCat
00581608  mov edx, eax 
0058160a  lea ecx, [ebp - 0x70] 
0058160d  call dword ptr [0x5ea4e8] __vbaStrMove
00581613  push eax 
00581614  push 0x40fe58 
00581619  call dword ptr [0x5ea318] __vbaStrCat
0058161f  mov dword ptr [ebp - 0x94], eax 
00581625  lea eax, [ebp - 0x74] 
00581628  push eax 
00581629  lea ecx, [ebp - 0x44] 
0058162c  mov dword ptr [ebp - 0x9c], 8 
00581636  mov ebx, dword ptr [ebx] 
00581638  push ecx 
00581639  call dword ptr [0x5ea450] __vbaI2Var
0058163f  mov ecx, dword ptr [ebp - 0x98] 
00581645  mov dword ptr [ebp - 0x38c], ebx 
0058164b  mov ebx, dword ptr [ebp - 0x114] 
00581651  push eax 
00581652  mov eax, dword ptr [ebp - 0x9c] 
00581658  sub esp, 0x10 
0058165b  mov edx, esp 
0058165d  mov dword ptr [edx], eax 
0058165f  mov eax, dword ptr [ebp - 0x94] 
00581665  mov dword ptr [edx + 4], ecx 
00581668  mov ecx, dword ptr [ebp - 0x90] 
0058166e  mov dword ptr [edx + 8], eax 
00581671  mov dword ptr [edx + 0xc], ecx 
00581674  mov edx, dword ptr [ebp - 0x38c] 
0058167a  push ebx 
0058167b  call dword ptr [edx + 0x34] 
0058167e  test eax, eax 
00581680  jge 0x581691 
00581682  push 0x34 
00581684  push 0x40c8d8 
00581689  push ebx 
0058168a  push eax 
0058168b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581691  mov eax, dword ptr [ebp - 0x74] 
00581694  mov ecx, dword ptr [ebp - 0x124] 
0058169a  push eax 
0058169b  lea edx, [ebp - 0x80] 
0058169e  mov dword ptr [ebp - 0x74], 0 
005816a5  mov ebx, dword ptr [ecx] 
005816a7  push edx 
005816a8  call edi 
005816aa  push eax 
005816ab  mov dword ptr [ebp - 0x390], ebx 
005816b1  mov ebx, dword ptr [ebp - 0x124] 
005816b7  mov eax, dword ptr [ebp - 0x390] 
005816bd  push ebx 
005816be  call dword ptr [eax + 0x5c] 
005816c1  test eax, eax 
005816c3  jge 0x5816d4 
005816c5  push 0x5c 
005816c7  push 0x40c980 
005816cc  push ebx 
005816cd  push eax 
005816ce  call dword ptr [0x5ea324] __vbaHresultCheckObj
005816d4  lea ecx, [ebp - 0x70] 
005816d7  push ecx 
005816d8  lea edx, [ebp - 0x6c] 
005816db  push edx 
005816dc  push 2 
005816de  call dword ptr [0x5ea484] __vbaFreeStrList
005816e4  add esp, 0xc 
005816e7  lea eax, [ebp - 0x7c] 
005816ea  push eax 
005816eb  lea ecx, [ebp - 0x80] 
005816ee  push ecx 
005816ef  lea edx, [ebp - 0x78] 
005816f2  push edx 
005816f3  push 3 
005816f5  call dword ptr [0x5ea300] __vbaFreeObjList
005816fb  add esp, 0x10 
005816fe  lea ecx, [ebp - 0x9c] 
00581704  call dword ptr [0x5ea2d8] __vbaFreeVar
0058170a  mov eax, dword ptr [esi] 
0058170c  push esi 
0058170d  call dword ptr [eax + 0x310] 
00581713  push eax 
00581714  lea ecx, [ebp - 0x78] 
00581717  push ecx 
00581718  call edi 
0058171a  mov ebx, eax 
0058171c  mov edx, dword ptr [ebx] 
0058171e  lea eax, [ebp - 0x7c] 
00581721  push eax 
00581722  push 5 
00581724  push ebx 
00581725  call dword ptr [edx + 0x40] 
00581728  test eax, eax 
0058172a  jge 0x58173b 
0058172c  push 0x40 
0058172e  push 0x40dadc 
00581733  push ebx 
00581734  push eax 
00581735  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058173b  mov eax, dword ptr [0x5e136c] 
00581740  test eax, eax 
00581742  mov ecx, dword ptr [ebp - 0x7c] 
00581745  mov dword ptr [ebp - 0x124], ecx 
0058174b  jne 0x58175d 
0058174d  push 0x5e136c 
00581752  push 0x40c8e8 
00581757  call dword ptr [0x5ea460] __vbaNew2
0058175d  mov ebx, dword ptr [0x5e136c] 
00581763  xor edx, edx 
00581765  mov dx, word ptr [0x5e0088] 
0058176c  push 0x40fbbc 
00581771  mov dword ptr [ebp - 0x114], ebx 
00581777  push edx 
00581778  call dword ptr [0x5ea2b8] __vbaStrI2
0058177e  mov edx, eax 
00581780  lea ecx, [ebp - 0x6c] 
00581783  call dword ptr [0x5ea4e8] __vbaStrMove
00581789  push eax 
0058178a  call dword ptr [0x5ea318] __vbaStrCat
00581790  mov edx, eax 
00581792  lea ecx, [ebp - 0x70] 
00581795  call dword ptr [0x5ea4e8] __vbaStrMove
0058179b  push eax 
0058179c  push 0x40fe6c 
005817a1  call dword ptr [0x5ea318] __vbaStrCat
005817a7  mov dword ptr [ebp - 0x94], eax 
005817ad  lea eax, [ebp - 0x74] 
005817b0  push eax 
005817b1  lea ecx, [ebp - 0x44] 
005817b4  mov dword ptr [ebp - 0x9c], 8 
005817be  mov ebx, dword ptr [ebx] 
005817c0  push ecx 
005817c1  call dword ptr [0x5ea450] __vbaI2Var
005817c7  mov ecx, dword ptr [ebp - 0x98] 
005817cd  mov dword ptr [ebp - 0x394], ebx 
005817d3  mov ebx, dword ptr [ebp - 0x114] 
005817d9  push eax 
005817da  mov eax, dword ptr [ebp - 0x9c] 
005817e0  sub esp, 0x10 
005817e3  mov edx, esp 
005817e5  mov dword ptr [edx], eax 
005817e7  mov eax, dword ptr [ebp - 0x94] 
005817ed  mov dword ptr [edx + 4], ecx 
005817f0  mov ecx, dword ptr [ebp - 0x90] 
005817f6  mov dword ptr [edx + 8], eax 
005817f9  mov dword ptr [edx + 0xc], ecx 
005817fc  mov edx, dword ptr [ebp - 0x394] 
00581802  push ebx 
00581803  call dword ptr [edx + 0x34] 
00581806  test eax, eax 
00581808  jge 0x581819 
0058180a  push 0x34 
0058180c  push 0x40c8d8 
00581811  push ebx 
00581812  push eax 
00581813  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581819  mov eax, dword ptr [ebp - 0x74] 
0058181c  mov ecx, dword ptr [ebp - 0x124] 
00581822  push eax 
00581823  lea edx, [ebp - 0x80] 
00581826  mov dword ptr [ebp - 0x74], 0 
0058182d  mov ebx, dword ptr [ecx] 
0058182f  push edx 
00581830  call edi 
00581832  push eax 
00581833  mov dword ptr [ebp - 0x398], ebx 
00581839  mov ebx, dword ptr [ebp - 0x124] 
0058183f  mov eax, dword ptr [ebp - 0x398] 
00581845  push ebx 
00581846  call dword ptr [eax + 0x5c] 
00581849  test eax, eax 
0058184b  jge 0x58185c 
0058184d  push 0x5c 
0058184f  push 0x40c980 
00581854  push ebx 
00581855  push eax 
00581856  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058185c  lea ecx, [ebp - 0x70] 
0058185f  push ecx 
00581860  lea edx, [ebp - 0x6c] 
00581863  push edx 
00581864  push 2 
00581866  call dword ptr [0x5ea484] __vbaFreeStrList
0058186c  add esp, 0xc 
0058186f  lea eax, [ebp - 0x7c] 
00581872  push eax 
00581873  lea ecx, [ebp - 0x80] 
00581876  push ecx 
00581877  lea edx, [ebp - 0x78] 
0058187a  push edx 
0058187b  push 3 
0058187d  call dword ptr [0x5ea300] __vbaFreeObjList
00581883  add esp, 0x10 
00581886  lea ecx, [ebp - 0x9c] 
0058188c  call dword ptr [0x5ea2d8] __vbaFreeVar
00581892  mov eax, dword ptr [0x5e136c] 
00581897  test eax, eax 
00581899  jne 0x5818ab 
0058189b  push 0x5e136c 
005818a0  push 0x40c8e8 
005818a5  call dword ptr [0x5ea460] __vbaNew2
005818ab  mov ebx, dword ptr [0x5e136c] 
005818b1  xor eax, eax 
005818b3  mov ax, word ptr [0x5e0088] 
005818b9  push 0x40c93c 
005818be  mov dword ptr [ebp - 0x114], ebx 
005818c4  push eax 
005818c5  call dword ptr [0x5ea2b8] __vbaStrI2
005818cb  mov edx, eax 
005818cd  lea ecx, [ebp - 0x6c] 
005818d0  call dword ptr [0x5ea4e8] __vbaStrMove
005818d6  push eax 
005818d7  call dword ptr [0x5ea318] __vbaStrCat
005818dd  mov edx, eax 
005818df  lea ecx, [ebp - 0x70] 
005818e2  call dword ptr [0x5ea4e8] __vbaStrMove
005818e8  push eax 
005818e9  push 0x40c94c 
005818ee  call dword ptr [0x5ea318] __vbaStrCat
005818f4  lea ecx, [ebp - 0x74] 
005818f7  push ecx 
005818f8  lea edx, [ebp - 0x44] 
005818fb  mov dword ptr [ebp - 0x94], eax 
00581901  mov dword ptr [ebp - 0x9c], 8 
0058190b  mov ebx, dword ptr [ebx] 
0058190d  push edx 
0058190e  call dword ptr [0x5ea450] __vbaI2Var
00581914  mov ecx, dword ptr [ebp - 0x9c] 
0058191a  mov edx, dword ptr [ebp - 0x98] 
00581920  mov dword ptr [ebp - 0x39c], ebx 
00581926  mov ebx, dword ptr [ebp - 0x114] 
0058192c  push eax 
0058192d  sub esp, 0x10 
00581930  mov eax, esp 
00581932  mov dword ptr [eax], ecx 
00581934  mov ecx, dword ptr [ebp - 0x94] 
0058193a  mov dword ptr [eax + 4], edx 
0058193d  mov edx, dword ptr [ebp - 0x90] 
00581943  mov dword ptr [eax + 8], ecx 
00581946  mov dword ptr [eax + 0xc], edx 
00581949  mov eax, dword ptr [ebp - 0x39c] 
0058194f  push ebx 
00581950  call dword ptr [eax + 0x34] 
00581953  test eax, eax 
00581955  jge 0x581966 
00581957  push 0x34 
00581959  push 0x40c8d8 
0058195e  push ebx 
0058195f  push eax 
00581960  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581966  mov ecx, dword ptr [esi] 
00581968  push 0x40c928 
0058196d  push 0 
0058196f  push 4 
00581971  push esi 
00581972  call dword ptr [ecx + 0x340] 
00581978  push eax 
00581979  lea edx, [ebp - 0x78] 
0058197c  push edx 
0058197d  call edi 
0058197f  push eax 
00581980  lea eax, [ebp - 0xac] 
00581986  push eax 
00581987  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058198d  add esp, 0x10 
00581990  push eax 
00581991  call dword ptr [0x5ea3d4] __vbaCastObjVar
00581997  push eax 
00581998  lea ecx, [ebp - 0x7c] 
0058199b  push ecx 
0058199c  call edi 
0058199e  mov ebx, eax 
005819a0  mov eax, dword ptr [ebp - 0x74] 
005819a3  mov dword ptr [ebp - 0xd4], eax 
005819a9  lea eax, [ebp - 0x80] 
005819ac  push eax 
005819ad  lea ecx, [ebp - 0xdc] 
005819b3  push ecx 
005819b4  lea eax, [ebp - 0xcc] 
005819ba  push eax 
005819bb  lea ecx, [ebp - 0xbc] 
005819c1  push ecx 
005819c2  mov dword ptr [ebp - 0x74], 0 
005819c9  mov dword ptr [ebp - 0xdc], 9 
005819d3  mov dword ptr [ebp - 0xc4], 0x80020004 
005819dd  mov dword ptr [ebp - 0xcc], 0xa 
005819e7  mov dword ptr [ebp - 0xb4], 3 
005819f1  mov dword ptr [ebp - 0xbc], 2 
005819fb  mov edx, dword ptr [ebx] 
005819fd  push ebx 
005819fe  call dword ptr [edx + 0x2c] 
00581a01  test eax, eax 
00581a03  jge 0x581a14 
00581a05  push 0x2c 
00581a07  push 0x40c928 
00581a0c  push ebx 
00581a0d  push eax 
00581a0e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581a14  mov eax, dword ptr [ebp - 0x80] 
00581a17  push eax 
00581a18  lea edx, [ebp - 0x68] 
00581a1b  push edx 
00581a1c  mov dword ptr [ebp - 0x80], 0 
00581a23  call dword ptr [0x5ea478] __vbaVarSetObj
00581a29  lea eax, [ebp - 0x70] 
00581a2c  push eax 
00581a2d  lea ecx, [ebp - 0x6c] 
00581a30  push ecx 
00581a31  push 2 
00581a33  call dword ptr [0x5ea484] __vbaFreeStrList
00581a39  add esp, 0xc 
00581a3c  lea edx, [ebp - 0x7c] 
00581a3f  push edx 
00581a40  lea eax, [ebp - 0x78] 
00581a43  push eax 
00581a44  push 2 
00581a46  call dword ptr [0x5ea300] __vbaFreeObjList
00581a4c  add esp, 0xc 
00581a4f  lea ecx, [ebp - 0xdc] 
00581a55  push ecx 
00581a56  lea edx, [ebp - 0xcc] 
00581a5c  push edx 
00581a5d  lea eax, [ebp - 0xbc] 
00581a63  push eax 
00581a64  lea ecx, [ebp - 0xac] 
00581a6a  push ecx 
00581a6b  lea edx, [ebp - 0x9c] 
00581a71  push edx 
00581a72  push 5 
00581a74  call dword ptr [0x5ea2f0] __vbaFreeVarList
00581a7a  mov eax, dword ptr [0x5e136c] 
00581a7f  add esp, 0x18 
00581a82  test eax, eax 
00581a84  jne 0x581a96 
00581a86  push 0x5e136c 
00581a8b  push 0x40c8e8 
00581a90  call dword ptr [0x5ea460] __vbaNew2
00581a96  mov ebx, dword ptr [0x5e136c] 
00581a9c  xor eax, eax 
00581a9e  mov ax, word ptr [0x5e0088] 
00581aa4  push 0x40c93c 
00581aa9  mov dword ptr [ebp - 0x114], ebx 
00581aaf  push eax 
00581ab0  call dword ptr [0x5ea2b8] __vbaStrI2
00581ab6  mov edx, eax 
00581ab8  lea ecx, [ebp - 0x6c] 
00581abb  call dword ptr [0x5ea4e8] __vbaStrMove
00581ac1  push eax 
00581ac2  call dword ptr [0x5ea318] __vbaStrCat
00581ac8  mov edx, eax 
00581aca  lea ecx, [ebp - 0x70] 
00581acd  call dword ptr [0x5ea4e8] __vbaStrMove
00581ad3  push eax 
00581ad4  push 0x40fe80 
00581ad9  call dword ptr [0x5ea318] __vbaStrCat
00581adf  lea ecx, [ebp - 0x74] 
00581ae2  push ecx 
00581ae3  lea edx, [ebp - 0x44] 
00581ae6  mov dword ptr [ebp - 0x94], eax 
00581aec  mov dword ptr [ebp - 0x9c], 8 
00581af6  mov ebx, dword ptr [ebx] 
00581af8  push edx 
00581af9  call dword ptr [0x5ea450] __vbaI2Var
00581aff  mov ecx, dword ptr [ebp - 0x9c] 
00581b05  mov edx, dword ptr [ebp - 0x98] 
00581b0b  mov dword ptr [ebp - 0x3a0], ebx 
00581b11  mov ebx, dword ptr [ebp - 0x114] 
00581b17  push eax 
00581b18  sub esp, 0x10 
00581b1b  mov eax, esp 
00581b1d  mov dword ptr [eax], ecx 
00581b1f  mov ecx, dword ptr [ebp - 0x94] 
00581b25  mov dword ptr [eax + 4], edx 
00581b28  mov edx, dword ptr [ebp - 0x90] 
00581b2e  mov dword ptr [eax + 8], ecx 
00581b31  mov dword ptr [eax + 0xc], edx 
00581b34  mov eax, dword ptr [ebp - 0x3a0] 
00581b3a  push ebx 
00581b3b  call dword ptr [eax + 0x34] 
00581b3e  test eax, eax 
00581b40  jge 0x581b51 
00581b42  push 0x34 
00581b44  push 0x40c8d8 
00581b49  push ebx 
00581b4a  push eax 
00581b4b  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581b51  mov ecx, dword ptr [esi] 
00581b53  push 0x40c928 
00581b58  push 0 
00581b5a  push 4 
00581b5c  push esi 
00581b5d  call dword ptr [ecx + 0x340] 
00581b63  push eax 
00581b64  lea edx, [ebp - 0x78] 
00581b67  push edx 
00581b68  call edi 
00581b6a  push eax 
00581b6b  lea eax, [ebp - 0xac] 
00581b71  push eax 
00581b72  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00581b78  add esp, 0x10 
00581b7b  push eax 
00581b7c  call dword ptr [0x5ea3d4] __vbaCastObjVar
00581b82  push eax 
00581b83  lea ecx, [ebp - 0x7c] 
00581b86  push ecx 
00581b87  call edi 
00581b89  mov ebx, eax 
00581b8b  mov eax, dword ptr [ebp - 0x74] 
00581b8e  mov dword ptr [ebp - 0xd4], eax 
00581b94  lea eax, [ebp - 0x80] 
00581b97  push eax 
00581b98  lea ecx, [ebp - 0xdc] 
00581b9e  push ecx 
00581b9f  lea eax, [ebp - 0xcc] 
00581ba5  push eax 
00581ba6  lea ecx, [ebp - 0xbc] 
00581bac  push ecx 
00581bad  mov dword ptr [ebp - 0x74], 0 
00581bb4  mov dword ptr [ebp - 0xdc], 9 
00581bbe  mov dword ptr [ebp - 0xc4], 0x80020004 
00581bc8  mov dword ptr [ebp - 0xcc], 0xa 
00581bd2  mov dword ptr [ebp - 0xb4], 4 
00581bdc  mov dword ptr [ebp - 0xbc], 2 
00581be6  mov edx, dword ptr [ebx] 
00581be8  push ebx 
00581be9  call dword ptr [edx + 0x2c] 
00581bec  test eax, eax 
00581bee  jge 0x581bff 
00581bf0  push 0x2c 
00581bf2  push 0x40c928 
00581bf7  push ebx 
00581bf8  push eax 
00581bf9  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581bff  mov eax, dword ptr [ebp - 0x80] 
00581c02  push eax 
00581c03  lea edx, [ebp - 0x68] 
00581c06  push edx 
00581c07  mov dword ptr [ebp - 0x80], 0 
00581c0e  call dword ptr [0x5ea478] __vbaVarSetObj
00581c14  lea eax, [ebp - 0x70] 
00581c17  push eax 
00581c18  lea ecx, [ebp - 0x6c] 
00581c1b  push ecx 
00581c1c  push 2 
00581c1e  call dword ptr [0x5ea484] __vbaFreeStrList
00581c24  add esp, 0xc 
00581c27  lea edx, [ebp - 0x7c] 
00581c2a  push edx 
00581c2b  lea eax, [ebp - 0x78] 
00581c2e  push eax 
00581c2f  push 2 
00581c31  call dword ptr [0x5ea300] __vbaFreeObjList
00581c37  add esp, 0xc 
00581c3a  lea ecx, [ebp - 0xdc] 
00581c40  push ecx 
00581c41  lea edx, [ebp - 0xcc] 
00581c47  push edx 
00581c48  lea eax, [ebp - 0xbc] 
00581c4e  push eax 
00581c4f  lea ecx, [ebp - 0xac] 
00581c55  push ecx 
00581c56  lea edx, [ebp - 0x9c] 
00581c5c  push edx 
00581c5d  push 5 
00581c5f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00581c65  mov eax, dword ptr [0x5e136c] 
00581c6a  add esp, 0x18 
00581c6d  test eax, eax 
00581c6f  jne 0x581c81 
00581c71  push 0x5e136c 
00581c76  push 0x40c8e8 
00581c7b  call dword ptr [0x5ea460] __vbaNew2
00581c81  mov ebx, dword ptr [0x5e136c] 
00581c87  xor eax, eax 
00581c89  mov ax, word ptr [0x5e0088] 
00581c8f  push 0x40c93c 
00581c94  mov dword ptr [ebp - 0x114], ebx 
00581c9a  push eax 
00581c9b  call dword ptr [0x5ea2b8] __vbaStrI2
00581ca1  mov edx, eax 
00581ca3  lea ecx, [ebp - 0x6c] 
00581ca6  call dword ptr [0x5ea4e8] __vbaStrMove
00581cac  push eax 
00581cad  call dword ptr [0x5ea318] __vbaStrCat
00581cb3  mov edx, eax 
00581cb5  lea ecx, [ebp - 0x70] 
00581cb8  call dword ptr [0x5ea4e8] __vbaStrMove
00581cbe  push eax 
00581cbf  push 0x40fe94 
00581cc4  call dword ptr [0x5ea318] __vbaStrCat
00581cca  lea ecx, [ebp - 0x74] 
00581ccd  push ecx 
00581cce  lea edx, [ebp - 0x44] 
00581cd1  mov dword ptr [ebp - 0x94], eax 
00581cd7  mov dword ptr [ebp - 0x9c], 8 
00581ce1  mov ebx, dword ptr [ebx] 
00581ce3  push edx 
00581ce4  call dword ptr [0x5ea450] __vbaI2Var
00581cea  mov ecx, dword ptr [ebp - 0x9c] 
00581cf0  mov edx, dword ptr [ebp - 0x98] 
00581cf6  mov dword ptr [ebp - 0x3a4], ebx 
00581cfc  mov ebx, dword ptr [ebp - 0x114] 
00581d02  push eax 
00581d03  sub esp, 0x10 
00581d06  mov eax, esp 
00581d08  mov dword ptr [eax], ecx 
00581d0a  mov ecx, dword ptr [ebp - 0x94] 
00581d10  mov dword ptr [eax + 4], edx 
00581d13  mov edx, dword ptr [ebp - 0x90] 
00581d19  mov dword ptr [eax + 8], ecx 
00581d1c  mov dword ptr [eax + 0xc], edx 
00581d1f  mov eax, dword ptr [ebp - 0x3a4] 
00581d25  push ebx 
00581d26  call dword ptr [eax + 0x34] 
00581d29  test eax, eax 
00581d2b  jge 0x581d3c 
00581d2d  push 0x34 
00581d2f  push 0x40c8d8 
00581d34  push ebx 
00581d35  push eax 
00581d36  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581d3c  mov ecx, dword ptr [esi] 
00581d3e  push 0x40c928 
00581d43  push 0 
00581d45  push 4 
00581d47  push esi 
00581d48  call dword ptr [ecx + 0x340] 
00581d4e  push eax 
00581d4f  lea edx, [ebp - 0x78] 
00581d52  push edx 
00581d53  call edi 
00581d55  push eax 
00581d56  lea eax, [ebp - 0xac] 
00581d5c  push eax 
00581d5d  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00581d63  add esp, 0x10 
00581d66  push eax 
00581d67  call dword ptr [0x5ea3d4] __vbaCastObjVar
00581d6d  push eax 
00581d6e  lea ecx, [ebp - 0x7c] 
00581d71  push ecx 
00581d72  call edi 
00581d74  mov ebx, eax 
00581d76  mov eax, dword ptr [ebp - 0x74] 
00581d79  mov dword ptr [ebp - 0xd4], eax 
00581d7f  lea eax, [ebp - 0x80] 
00581d82  push eax 
00581d83  lea ecx, [ebp - 0xdc] 
00581d89  push ecx 
00581d8a  lea eax, [ebp - 0xcc] 
00581d90  push eax 
00581d91  lea ecx, [ebp - 0xbc] 
00581d97  push ecx 
00581d98  mov dword ptr [ebp - 0x74], 0 
00581d9f  mov dword ptr [ebp - 0xdc], 9 
00581da9  mov dword ptr [ebp - 0xc4], 0x80020004 
00581db3  mov dword ptr [ebp - 0xcc], 0xa 
00581dbd  mov dword ptr [ebp - 0xb4], 5 
00581dc7  mov dword ptr [ebp - 0xbc], 2 
00581dd1  mov edx, dword ptr [ebx] 
00581dd3  push ebx 
00581dd4  call dword ptr [edx + 0x2c] 
00581dd7  test eax, eax 
00581dd9  jge 0x581dea 
00581ddb  push 0x2c 
00581ddd  push 0x40c928 
00581de2  push ebx 
00581de3  push eax 
00581de4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581dea  mov eax, dword ptr [ebp - 0x80] 
00581ded  push eax 
00581dee  lea edx, [ebp - 0x68] 
00581df1  push edx 
00581df2  mov dword ptr [ebp - 0x80], 0 
00581df9  call dword ptr [0x5ea478] __vbaVarSetObj
00581dff  lea eax, [ebp - 0x70] 
00581e02  push eax 
00581e03  lea ecx, [ebp - 0x6c] 
00581e06  push ecx 
00581e07  push 2 
00581e09  call dword ptr [0x5ea484] __vbaFreeStrList
00581e0f  add esp, 0xc 
00581e12  lea edx, [ebp - 0x7c] 
00581e15  push edx 
00581e16  lea eax, [ebp - 0x78] 
00581e19  push eax 
00581e1a  push 2 
00581e1c  call dword ptr [0x5ea300] __vbaFreeObjList
00581e22  add esp, 0xc 
00581e25  lea ecx, [ebp - 0xdc] 
00581e2b  push ecx 
00581e2c  lea edx, [ebp - 0xcc] 
00581e32  push edx 
00581e33  lea eax, [ebp - 0xbc] 
00581e39  push eax 
00581e3a  lea ecx, [ebp - 0xac] 
00581e40  push ecx 
00581e41  lea edx, [ebp - 0x9c] 
00581e47  push edx 
00581e48  push 5 
00581e4a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00581e50  mov eax, dword ptr [0x5e136c] 
00581e55  add esp, 0x18 
00581e58  test eax, eax 
00581e5a  jne 0x581e6c 
00581e5c  push 0x5e136c 
00581e61  push 0x40c8e8 
00581e66  call dword ptr [0x5ea460] __vbaNew2
00581e6c  mov ebx, dword ptr [0x5e136c] 
00581e72  xor eax, eax 
00581e74  mov ax, word ptr [0x5e0088] 
00581e7a  push 0x40c93c 
00581e7f  mov dword ptr [ebp - 0x114], ebx 
00581e85  push eax 
00581e86  call dword ptr [0x5ea2b8] __vbaStrI2
00581e8c  mov edx, eax 
00581e8e  lea ecx, [ebp - 0x6c] 
00581e91  call dword ptr [0x5ea4e8] __vbaStrMove
00581e97  push eax 
00581e98  call dword ptr [0x5ea318] __vbaStrCat
00581e9e  mov edx, eax 
00581ea0  lea ecx, [ebp - 0x70] 
00581ea3  call dword ptr [0x5ea4e8] __vbaStrMove
00581ea9  push eax 
00581eaa  push 0x40feb0 
00581eaf  call dword ptr [0x5ea318] __vbaStrCat
00581eb5  lea ecx, [ebp - 0x74] 
00581eb8  push ecx 
00581eb9  lea edx, [ebp - 0x44] 
00581ebc  mov dword ptr [ebp - 0x94], eax 
00581ec2  mov dword ptr [ebp - 0x9c], 8 
00581ecc  mov ebx, dword ptr [ebx] 
00581ece  push edx 
00581ecf  call dword ptr [0x5ea450] __vbaI2Var
00581ed5  mov ecx, dword ptr [ebp - 0x9c] 
00581edb  mov edx, dword ptr [ebp - 0x98] 
00581ee1  mov dword ptr [ebp - 0x3a8], ebx 
00581ee7  mov ebx, dword ptr [ebp - 0x114] 
00581eed  push eax 
00581eee  sub esp, 0x10 
00581ef1  mov eax, esp 
00581ef3  mov dword ptr [eax], ecx 
00581ef5  mov ecx, dword ptr [ebp - 0x94] 
00581efb  mov dword ptr [eax + 4], edx 
00581efe  mov edx, dword ptr [ebp - 0x90] 
00581f04  mov dword ptr [eax + 8], ecx 
00581f07  mov dword ptr [eax + 0xc], edx 
00581f0a  mov eax, dword ptr [ebp - 0x3a8] 
00581f10  push ebx 
00581f11  call dword ptr [eax + 0x34] 
00581f14  test eax, eax 
00581f16  jge 0x581f27 
00581f18  push 0x34 
00581f1a  push 0x40c8d8 
00581f1f  push ebx 
00581f20  push eax 
00581f21  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581f27  mov ecx, dword ptr [esi] 
00581f29  push 0x40c928 
00581f2e  push 0 
00581f30  push 4 
00581f32  push esi 
00581f33  call dword ptr [ecx + 0x340] 
00581f39  push eax 
00581f3a  lea edx, [ebp - 0x78] 
00581f3d  push edx 
00581f3e  call edi 
00581f40  push eax 
00581f41  lea eax, [ebp - 0xac] 
00581f47  push eax 
00581f48  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00581f4e  add esp, 0x10 
00581f51  push eax 
00581f52  call dword ptr [0x5ea3d4] __vbaCastObjVar
00581f58  push eax 
00581f59  lea ecx, [ebp - 0x7c] 
00581f5c  push ecx 
00581f5d  call edi 
00581f5f  mov ebx, eax 
00581f61  mov eax, dword ptr [ebp - 0x74] 
00581f64  mov dword ptr [ebp - 0xd4], eax 
00581f6a  lea eax, [ebp - 0x80] 
00581f6d  push eax 
00581f6e  lea ecx, [ebp - 0xdc] 
00581f74  push ecx 
00581f75  lea eax, [ebp - 0xcc] 
00581f7b  push eax 
00581f7c  lea ecx, [ebp - 0xbc] 
00581f82  push ecx 
00581f83  mov dword ptr [ebp - 0x74], 0 
00581f8a  mov dword ptr [ebp - 0xdc], 9 
00581f94  mov dword ptr [ebp - 0xc4], 0x80020004 
00581f9e  mov dword ptr [ebp - 0xcc], 0xa 
00581fa8  mov dword ptr [ebp - 0xb4], 6 
00581fb2  mov dword ptr [ebp - 0xbc], 2 
00581fbc  mov edx, dword ptr [ebx] 
00581fbe  push ebx 
00581fbf  call dword ptr [edx + 0x2c] 
00581fc2  test eax, eax 
00581fc4  jge 0x581fd5 
00581fc6  push 0x2c 
00581fc8  push 0x40c928 
00581fcd  push ebx 
00581fce  push eax 
00581fcf  call dword ptr [0x5ea324] __vbaHresultCheckObj
00581fd5  mov eax, dword ptr [ebp - 0x80] 
00581fd8  push eax 
00581fd9  lea edx, [ebp - 0x68] 
00581fdc  push edx 
00581fdd  mov dword ptr [ebp - 0x80], 0 
00581fe4  call dword ptr [0x5ea478] __vbaVarSetObj
00581fea  lea eax, [ebp - 0x70] 
00581fed  push eax 
00581fee  lea ecx, [ebp - 0x6c] 
00581ff1  push ecx 
00581ff2  push 2 
00581ff4  call dword ptr [0x5ea484] __vbaFreeStrList
00581ffa  add esp, 0xc 
00581ffd  lea edx, [ebp - 0x7c] 
00582000  push edx 
00582001  lea eax, [ebp - 0x78] 
00582004  push eax 
00582005  push 2 
00582007  call dword ptr [0x5ea300] __vbaFreeObjList
0058200d  add esp, 0xc 
00582010  lea ecx, [ebp - 0xdc] 
00582016  push ecx 
00582017  lea edx, [ebp - 0xcc] 
0058201d  push edx 
0058201e  lea eax, [ebp - 0xbc] 
00582024  push eax 
00582025  lea ecx, [ebp - 0xac] 
0058202b  push ecx 
0058202c  lea edx, [ebp - 0x9c] 
00582032  push edx 
00582033  push 5 
00582035  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058203b  mov eax, dword ptr [esi] 
0058203d  add esp, 0x18 
00582040  push esi 
00582041  call dword ptr [eax + 0x30c] 
00582047  push eax 
00582048  lea ecx, [ebp - 0x84] 
0058204e  push ecx 
0058204f  call edi 
00582051  mov ebx, eax 
00582053  mov edx, dword ptr [ebx] 
00582055  lea eax, [ebp - 0x88] 
0058205b  push eax 
0058205c  push 2 
0058205e  push ebx 
0058205f  call dword ptr [edx + 0x40] 
00582062  test eax, eax 
00582064  jge 0x582075 
00582066  push 0x40 
00582068  push 0x40dadc 
0058206d  push ebx 
0058206e  push eax 
0058206f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582075  mov ecx, dword ptr [ebp - 0x88] 
0058207b  mov edx, dword ptr [esi] 
0058207d  push 0x40c928 
00582082  push 0 
00582084  push 4 
00582086  push esi 
00582087  mov dword ptr [ebp - 0x12c], ecx 
0058208d  call dword ptr [edx + 0x340] 
00582093  push eax 
00582094  lea eax, [ebp - 0x74] 
00582097  push eax 
00582098  call edi 
0058209a  push eax 
0058209b  lea ecx, [ebp - 0x9c] 
005820a1  push ecx 
005820a2  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005820a8  add esp, 0x10 
005820ab  push eax 
005820ac  call dword ptr [0x5ea3d4] __vbaCastObjVar
005820b2  push eax 
005820b3  lea edx, [ebp - 0x78] 
005820b6  push edx 
005820b7  call edi 
005820b9  lea ecx, [ebp - 0x7c] 
005820bc  push ecx 
005820bd  lea edx, [ebp - 0xac] 
005820c3  mov ebx, eax 
005820c5  push edx 
005820c6  mov dword ptr [ebp - 0xa4], 5 
005820d0  mov dword ptr [ebp - 0xac], 2 
005820da  mov eax, dword ptr [ebx] 
005820dc  push ebx 
005820dd  call dword ptr [eax + 0x24] 
005820e0  test eax, eax 
005820e2  jge 0x5820f3 
005820e4  push 0x24 
005820e6  push 0x40c928 
005820eb  push ebx 
005820ec  push eax 
005820ed  call dword ptr [0x5ea324] __vbaHresultCheckObj
005820f3  mov eax, dword ptr [ebp - 0x7c] 
005820f6  mov ecx, dword ptr [eax] 
005820f8  lea edx, [ebp - 0x80] 
005820fb  push edx 
005820fc  push eax 
005820fd  mov ebx, eax 
005820ff  call dword ptr [ecx + 0x34] 
00582102  test eax, eax 
00582104  jge 0x582115 
00582106  push 0x34 
00582108  push 0x40c970 
0058210d  push ebx 
0058210e  push eax 
0058210f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582115  mov eax, dword ptr [ebp - 0x80] 
00582118  mov ecx, dword ptr [ebp - 0x12c] 
0058211e  push eax 
0058211f  lea edx, [ebp - 0x8c] 
00582125  mov dword ptr [ebp - 0x80], 0 
0058212c  mov ebx, dword ptr [ecx] 
0058212e  push edx 
0058212f  call edi 
00582131  push eax 
00582132  mov dword ptr [ebp - 0x3ac], ebx 
00582138  mov ebx, dword ptr [ebp - 0x12c] 
0058213e  mov eax, dword ptr [ebp - 0x3ac] 
00582144  push ebx 
00582145  call dword ptr [eax + 0x5c] 
00582148  test eax, eax 
0058214a  jge 0x58215b 
0058214c  push 0x5c 
0058214e  push 0x40c980 
00582153  push ebx 
00582154  push eax 
00582155  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058215b  lea ecx, [ebp - 0x88] 
00582161  push ecx 
00582162  lea edx, [ebp - 0x8c] 
00582168  push edx 
00582169  lea eax, [ebp - 0x84] 
0058216f  push eax 
00582170  lea ecx, [ebp - 0x7c] 
00582173  push ecx 
00582174  lea edx, [ebp - 0x78] 
00582177  push edx 
00582178  lea eax, [ebp - 0x74] 
0058217b  push eax 
0058217c  push 6 
0058217e  call dword ptr [0x5ea300] __vbaFreeObjList
00582184  add esp, 0x1c 
00582187  lea ecx, [ebp - 0xac] 
0058218d  push ecx 
0058218e  lea edx, [ebp - 0x9c] 
00582194  push edx 
00582195  push 2 
00582197  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058219d  mov eax, dword ptr [esi] 
0058219f  add esp, 0xc 
005821a2  push esi 
005821a3  call dword ptr [eax + 0x30c] 
005821a9  push eax 
005821aa  lea ecx, [ebp - 0x84] 
005821b0  push ecx 
005821b1  call edi 
005821b3  mov ebx, eax 
005821b5  mov edx, dword ptr [ebx] 
005821b7  lea eax, [ebp - 0x88] 
005821bd  push eax 
005821be  push 3 
005821c0  push ebx 
005821c1  call dword ptr [edx + 0x40] 
005821c4  test eax, eax 
005821c6  jge 0x5821d7 
005821c8  push 0x40 
005821ca  push 0x40dadc 
005821cf  push ebx 
005821d0  push eax 
005821d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005821d7  mov ecx, dword ptr [ebp - 0x88] 
005821dd  mov edx, dword ptr [esi] 
005821df  push 0x40c928 
005821e4  push 0 
005821e6  push 4 
005821e8  push esi 
005821e9  mov dword ptr [ebp - 0x12c], ecx 
005821ef  call dword ptr [edx + 0x340] 
005821f5  push eax 
005821f6  lea eax, [ebp - 0x74] 
005821f9  push eax 
005821fa  call edi 
005821fc  push eax 
005821fd  lea ecx, [ebp - 0x9c] 
00582203  push ecx 
00582204  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058220a  add esp, 0x10 
0058220d  push eax 
0058220e  call dword ptr [0x5ea3d4] __vbaCastObjVar
00582214  push eax 
00582215  lea edx, [ebp - 0x78] 
00582218  push edx 
00582219  call edi 
0058221b  lea ecx, [ebp - 0x7c] 
0058221e  push ecx 
0058221f  lea edx, [ebp - 0xac] 
00582225  mov ebx, eax 
00582227  push edx 
00582228  mov dword ptr [ebp - 0xa4], 5 
00582232  mov dword ptr [ebp - 0xac], 2 
0058223c  mov eax, dword ptr [ebx] 
0058223e  push ebx 
0058223f  call dword ptr [eax + 0x24] 
00582242  test eax, eax 
00582244  jge 0x582255 
00582246  push 0x24 
00582248  push 0x40c928 
0058224d  push ebx 
0058224e  push eax 
0058224f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582255  mov eax, dword ptr [ebp - 0x7c] 
00582258  mov ecx, dword ptr [eax] 
0058225a  lea edx, [ebp - 0x80] 
0058225d  push edx 
0058225e  push eax 
0058225f  mov ebx, eax 
00582261  call dword ptr [ecx + 0x34] 
00582264  test eax, eax 
00582266  jge 0x582277 
00582268  push 0x34 
0058226a  push 0x40c970 
0058226f  push ebx 
00582270  push eax 
00582271  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582277  mov eax, dword ptr [ebp - 0x80] 
0058227a  mov ecx, dword ptr [ebp - 0x12c] 
00582280  push eax 
00582281  lea edx, [ebp - 0x8c] 
00582287  mov dword ptr [ebp - 0x80], 0 
0058228e  mov ebx, dword ptr [ecx] 
00582290  push edx 
00582291  call edi 
00582293  push eax 
00582294  mov dword ptr [ebp - 0x3b0], ebx 
0058229a  mov ebx, dword ptr [ebp - 0x12c] 
005822a0  mov eax, dword ptr [ebp - 0x3b0] 
005822a6  push ebx 
005822a7  call dword ptr [eax + 0x5c] 
005822aa  test eax, eax 
005822ac  jge 0x5822bd 
005822ae  push 0x5c 
005822b0  push 0x40c980 
005822b5  push ebx 
005822b6  push eax 
005822b7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005822bd  lea ecx, [ebp - 0x88] 
005822c3  push ecx 
005822c4  lea edx, [ebp - 0x8c] 
005822ca  push edx 
005822cb  lea eax, [ebp - 0x84] 
005822d1  push eax 
005822d2  lea ecx, [ebp - 0x7c] 
005822d5  push ecx 
005822d6  lea edx, [ebp - 0x78] 
005822d9  push edx 
005822da  lea eax, [ebp - 0x74] 
005822dd  push eax 
005822de  push 6 
005822e0  call dword ptr [0x5ea300] __vbaFreeObjList
005822e6  add esp, 0x1c 
005822e9  lea ecx, [ebp - 0xac] 
005822ef  push ecx 
005822f0  lea edx, [ebp - 0x9c] 
005822f6  push edx 
005822f7  push 2 
005822f9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005822ff  mov eax, dword ptr [esi] 
00582301  add esp, 0xc 
00582304  push esi 
00582305  call dword ptr [eax + 0x32c] 
0058230b  push eax 
0058230c  lea ecx, [ebp - 0x88] 
00582312  push ecx 
00582313  call edi 
00582315  mov edx, dword ptr [esi] 
00582317  push 0x40c928 
0058231c  push 0 
0058231e  push 4 
00582320  push esi 
00582321  mov dword ptr [ebp - 0x124], eax 
00582327  call dword ptr [edx + 0x340] 
0058232d  push eax 
0058232e  lea eax, [ebp - 0x74] 
00582331  push eax 
00582332  call edi 
00582334  push eax 
00582335  lea ecx, [ebp - 0x9c] 
0058233b  push ecx 
0058233c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00582342  add esp, 0x10 
00582345  push eax 
00582346  call dword ptr [0x5ea3d4] __vbaCastObjVar
0058234c  push eax 
0058234d  lea edx, [ebp - 0x78] 
00582350  push edx 
00582351  call edi 
00582353  lea ecx, [ebp - 0x7c] 
00582356  push ecx 
00582357  lea edx, [ebp - 0xac] 
0058235d  mov ebx, eax 
0058235f  push edx 
00582360  mov dword ptr [ebp - 0xa4], 3 
0058236a  mov dword ptr [ebp - 0xac], 2 
00582374  mov eax, dword ptr [ebx] 
00582376  push ebx 
00582377  call dword ptr [eax + 0x24] 
0058237a  test eax, eax 
0058237c  jge 0x58238d 
0058237e  push 0x24 
00582380  push 0x40c928 
00582385  push ebx 
00582386  push eax 
00582387  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058238d  mov eax, dword ptr [ebp - 0x7c] 
00582390  mov ecx, dword ptr [eax] 
00582392  lea edx, [ebp - 0x80] 
00582395  push edx 
00582396  push eax 
00582397  mov ebx, eax 
00582399  call dword ptr [ecx + 0x34] 
0058239c  test eax, eax 
0058239e  jge 0x5823af 
005823a0  push 0x34 
005823a2  push 0x40c970 
005823a7  push ebx 
005823a8  push eax 
005823a9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005823af  mov eax, dword ptr [ebp - 0x80] 
005823b2  mov ecx, dword ptr [ebp - 0x124] 
005823b8  push eax 
005823b9  lea edx, [ebp - 0x84] 
005823bf  mov dword ptr [ebp - 0x80], 0 
005823c6  mov ebx, dword ptr [ecx] 
005823c8  push edx 
005823c9  call edi 
005823cb  push eax 
005823cc  mov dword ptr [ebp - 0x3b4], ebx 
005823d2  mov ebx, dword ptr [ebp - 0x124] 
005823d8  mov eax, dword ptr [ebp - 0x3b4] 
005823de  push ebx 
005823df  call dword ptr [eax + 0x5c] 
005823e2  test eax, eax 
005823e4  jge 0x5823f5 
005823e6  push 0x5c 
005823e8  push 0x40c980 
005823ed  push ebx 
005823ee  push eax 
005823ef  call dword ptr [0x5ea324] __vbaHresultCheckObj
005823f5  lea ecx, [ebp - 0x88] 
005823fb  push ecx 
005823fc  lea edx, [ebp - 0x84] 
00582402  push edx 
00582403  lea eax, [ebp - 0x7c] 
00582406  push eax 
00582407  lea ecx, [ebp - 0x78] 
0058240a  push ecx 
0058240b  lea edx, [ebp - 0x74] 
0058240e  push edx 
0058240f  push 5 
00582411  call dword ptr [0x5ea300] __vbaFreeObjList
00582417  add esp, 0x18 
0058241a  lea eax, [ebp - 0xac] 
00582420  push eax 
00582421  lea ecx, [ebp - 0x9c] 
00582427  push ecx 
00582428  push 2 
0058242a  call dword ptr [0x5ea2f0] __vbaFreeVarList
00582430  mov edx, dword ptr [esi] 
00582432  add esp, 0xc 
00582435  push esi 
00582436  call dword ptr [edx + 0x314] 
0058243c  push eax 
0058243d  lea eax, [ebp - 0x74] 
00582440  push eax 
00582441  call edi 
00582443  mov ebx, eax 
00582445  mov ecx, dword ptr [ebx] 
00582447  push 0 
00582449  push ebx 
0058244a  call dword ptr [ecx + 0x74] 
0058244d  test eax, eax 
0058244f  jge 0x582460 
00582451  push 0x74 
00582453  push 0x40d8e0 
00582458  push ebx 
00582459  push eax 
0058245a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582460  mov ebx, dword ptr [0x5ea514] 
00582466  lea ecx, [ebp - 0x74] 
00582469  call ebx 
0058246b  mov edx, dword ptr [esi] 
0058246d  push esi 
0058246e  call dword ptr [edx + 0x314] 
00582474  push eax 
00582475  lea eax, [ebp - 0x74] 
00582478  push eax 
00582479  call edi 
0058247b  mov ecx, dword ptr [eax] 
0058247d  push 0 
0058247f  push eax 
00582480  mov dword ptr [ebp - 0x114], eax 
00582486  call dword ptr [ecx + 0x7c] 
00582489  test eax, eax 
0058248b  jge 0x5824a2 
0058248d  mov edx, dword ptr [ebp - 0x114] 
00582493  push 0x7c 
00582495  push 0x40d8e0 
0058249a  push edx 
0058249b  push eax 
0058249c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005824a2  lea ecx, [ebp - 0x74] 
005824a5  call ebx 
005824a7  mov eax, dword ptr [esi] 
005824a9  push esi 
005824aa  call dword ptr [eax + 0x2fc] 
005824b0  push eax 
005824b1  lea ecx, [ebp - 0x74] 
005824b4  push ecx 
005824b5  call edi 
005824b7  mov edx, dword ptr [eax] 
005824b9  push 0 
005824bb  push eax 
005824bc  mov dword ptr [ebp - 0x114], eax 
005824c2  call dword ptr [edx + 0x7c] 
005824c5  test eax, eax 
005824c7  jge 0x5824de 
005824c9  mov ecx, dword ptr [ebp - 0x114] 
005824cf  push 0x7c 
005824d1  push 0x40d8e0 
005824d6  push ecx 
005824d7  push eax 
005824d8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005824de  lea ecx, [ebp - 0x74] 
005824e1  call ebx 
005824e3  mov edx, dword ptr [esi] 
005824e5  push esi 
005824e6  call dword ptr [edx + 0x2fc] 
005824ec  push eax 
005824ed  lea eax, [ebp - 0x74] 
005824f0  push eax 
005824f1  call edi 
005824f3  mov edi, eax 
005824f5  mov ecx, dword ptr [edi] 
005824f7  push 0 
005824f9  push edi 
005824fa  call dword ptr [ecx + 0x74] 
005824fd  test eax, eax 
005824ff  jge 0x582510 
00582501  push 0x74 
00582503  push 0x40d8e0 
00582508  push edi 
00582509  push eax 
0058250a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582510  lea ecx, [ebp - 0x74] 
00582513  call ebx 
00582515  mov edx, dword ptr [0x5e0074] 
0058251b  push edx 
0058251c  push 0x40fecc 
00582521  call dword ptr [0x5ea318] __vbaStrCat
00582527  mov edx, eax 
00582529  lea ecx, [ebp - 0x6c] 
0058252c  call dword ptr [0x5ea4e8] __vbaStrMove
00582532  push eax 
00582533  push 1 
00582535  push -1 
00582537  push 1 
00582539  call dword ptr [0x5ea45c] __vbaFileOpen
0058253f  mov edi, dword ptr [0x5ea510] 
00582545  lea ecx, [ebp - 0x6c] 
00582548  call edi 
0058254a  mov ebx, dword ptr [0x5ea2fc] 
00582550  push 1 
00582552  lea eax, [ebp - 0x24] 
00582555  push eax 
00582556  call ebx 
00582558  push 1 
0058255a  lea ecx, [ebp - 0x24] 
0058255d  push ecx 
0058255e  call ebx 
00582560  push 1 
00582562  lea edx, [ebp - 0x24] 
00582565  push edx 
00582566  call ebx 
00582568  lea eax, [ebp - 0x24] 
0058256b  push eax 
0058256c  lea ecx, [ebp - 0x6c] 
0058256f  push ecx 
00582570  call dword ptr [0x5ea444] __vbaStrVarVal
00582576  push eax 
00582577  call dword ptr [0x5ea518] rtcR8ValFromBstr
0058257d  fstp qword ptr [ebp - 0xe4] 
00582583  lea edx, [ebp - 0xec] 
00582589  lea ecx, [esi + 0x7c] 
0058258c  mov dword ptr [ebp - 0xec], 5 
00582596  call dword ptr [0x5ea2cc] __vbaVarMove
0058259c  lea ecx, [ebp - 0x6c] 
0058259f  call edi 
005825a1  push 1 
005825a3  lea edx, [ebp - 0x24] 
005825a6  push edx 
005825a7  call ebx 
005825a9  lea eax, [ebp - 0x24] 
005825ac  push eax 
005825ad  lea ecx, [ebp - 0x6c] 
005825b0  push ecx 
005825b1  call dword ptr [0x5ea444] __vbaStrVarVal
005825b7  push eax 
005825b8  call dword ptr [0x5ea518] rtcR8ValFromBstr
005825be  fstp qword ptr [ebp - 0xe4] 
005825c4  lea edx, [ebp - 0xec] 
005825ca  lea ecx, [esi + 0x8c] 
005825d0  mov dword ptr [ebp - 0xec], 5 
005825da  call dword ptr [0x5ea2cc] __vbaVarMove
005825e0  lea ecx, [ebp - 0x6c] 
005825e3  call edi 
005825e5  push 1 
005825e7  lea edx, [ebp - 0x24] 
005825ea  push edx 
005825eb  call ebx 
005825ed  lea eax, [ebp - 0x24] 
005825f0  push eax 
005825f1  lea ecx, [ebp - 0x6c] 
005825f4  push ecx 
005825f5  call dword ptr [0x5ea444] __vbaStrVarVal
005825fb  push eax 
005825fc  call dword ptr [0x5ea518] rtcR8ValFromBstr
00582602  fstp qword ptr [ebp - 0xe4] 
00582608  lea edx, [ebp - 0xec] 
0058260e  lea ecx, [esi + 0x9c] 
00582614  mov dword ptr [ebp - 0xec], 5 
0058261e  call dword ptr [0x5ea2cc] __vbaVarMove
00582624  lea ecx, [ebp - 0x6c] 
00582627  call edi 
00582629  push 1 
0058262b  lea edx, [ebp - 0x24] 
0058262e  push edx 
0058262f  call ebx 
00582631  lea eax, [ebp - 0x24] 
00582634  push eax 
00582635  lea ecx, [ebp - 0x6c] 
00582638  push ecx 
00582639  call dword ptr [0x5ea444] __vbaStrVarVal
0058263f  push eax 
00582640  call dword ptr [0x5ea518] rtcR8ValFromBstr
00582646  call dword ptr [0x5ea4c0] __vbaFpI2
0058264c  lea ecx, [ebp - 0x6c] 
0058264f  mov word ptr [esi + 0xcc], ax 
00582656  call edi 
00582658  push 1 
0058265a  lea edx, [ebp - 0x24] 
0058265d  push edx 
0058265e  call ebx 
00582660  lea eax, [ebp - 0x24] 
00582663  push eax 
00582664  lea ecx, [ebp - 0x6c] 
00582667  push ecx 
00582668  call dword ptr [0x5ea444] __vbaStrVarVal
0058266e  push eax 
0058266f  call dword ptr [0x5ea518] rtcR8ValFromBstr
00582675  fstp qword ptr [ebp - 0xe4] 
0058267b  lea ecx, [esi + 0xac] 
00582681  lea edx, [ebp - 0xec] 
00582687  mov dword ptr [ebp - 0xec], 5 
00582691  call dword ptr [0x5ea2cc] __vbaVarMove
00582697  lea ecx, [ebp - 0x6c] 
0058269a  call edi 
0058269c  mov eax, 2 
005826a1  mov dword ptr [ebp - 0xfc], eax 
005826a7  mov dword ptr [ebp - 0xec], eax 
005826ad  mov dword ptr [ebp - 0x10c], eax 
005826b3  lea edx, [ebp - 0xfc] 
005826b9  push edx 
005826ba  lea eax, [esi + 0xac] 
005826c0  push eax 
005826c1  mov ecx, 1 
005826c6  lea eax, [ebp - 0xec] 
005826cc  mov dword ptr [ebp - 0xf4], ecx 
005826d2  mov dword ptr [ebp - 0xe4], ecx 
005826d8  push eax 
005826d9  lea ecx, [ebp - 0x9c] 
005826df  push ecx 
005826e0  mov dword ptr [ebp - 0x104], 0 
005826ea  call dword ptr [0x5ea2a8] __vbaVarSub
005826f0  push eax 
005826f1  lea edx, [ebp - 0x10c] 
005826f7  push edx 
005826f8  lea eax, [ebp - 0x170] 
005826fe  push eax 
005826ff  lea ecx, [ebp - 0x160] 
00582705  push ecx 
00582706  lea edx, [ebp - 0x54] 
00582709  push edx 
0058270a  call dword ptr [0x5ea340] __vbaVarForInit
00582710  test eax, eax 
00582712  push 1 
00582714  je 0x58277f 
00582716  lea eax, [ebp - 0x24] 
00582719  push eax 
0058271a  call ebx 
0058271c  lea ecx, [ebp - 0x54] 
0058271f  push ecx 
00582720  call dword ptr [0x5ea4a0] __vbaI4Var
00582726  cmp eax, 0x1f 
00582729  mov dword ptr [ebp - 0x114], eax 
0058272f  jb 0x582737 
00582731  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
00582737  lea edx, [ebp - 0x24] 
0058273a  push edx 
0058273b  call dword ptr [0x5ea4f0] __vbaStrVarCopy
00582741  mov edx, eax 
00582743  lea ecx, [ebp - 0x6c] 
00582746  call dword ptr [0x5ea4e8] __vbaStrMove
0058274c  mov ecx, dword ptr [ebp - 0x114] 
00582752  mov edx, eax 
00582754  mov eax, dword ptr [esi + 0x40] 
00582757  lea ecx, [eax + ecx*4] 
0058275a  call dword ptr [0x5ea474] __vbaStrCopy
00582760  lea ecx, [ebp - 0x6c] 
00582763  call edi 
00582765  lea edx, [ebp - 0x170] 
0058276b  push edx 
0058276c  lea eax, [ebp - 0x160] 
00582772  push eax 
00582773  lea ecx, [ebp - 0x54] 
00582776  push ecx 
00582777  call dword ptr [0x5ea508] __vbaVarForNext
0058277d  jmp 0x582710 
0058277f  lea edx, [ebp - 0x24] 
00582782  push edx 
00582783  call ebx 
00582785  lea eax, [ebp - 0x24] 
00582788  push eax 
00582789  lea ecx, [ebp - 0x6c] 
0058278c  push ecx 
0058278d  call dword ptr [0x5ea444] __vbaStrVarVal
00582793  push eax 
00582794  call dword ptr [0x5ea518] rtcR8ValFromBstr
0058279a  fstp qword ptr [ebp - 0xe4] 
005827a0  lea ecx, [esi + 0xbc] 
005827a6  lea edx, [ebp - 0xec] 
005827ac  mov dword ptr [ebp - 0xec], 5 
005827b6  call dword ptr [0x5ea2cc] __vbaVarMove
005827bc  lea ecx, [ebp - 0x6c] 
005827bf  call edi 
005827c1  mov eax, 2 
005827c6  mov dword ptr [ebp - 0xfc], eax 
005827cc  mov dword ptr [ebp - 0xec], eax 
005827d2  mov dword ptr [ebp - 0x10c], eax 
005827d8  lea edx, [ebp - 0xfc] 
005827de  push edx 
005827df  lea eax, [esi + 0xbc] 
005827e5  push eax 
005827e6  mov ecx, 1 
005827eb  lea eax, [ebp - 0xec] 
005827f1  mov dword ptr [ebp - 0xf4], ecx 
005827f7  mov dword ptr [ebp - 0xe4], ecx 
005827fd  push eax 
005827fe  lea ecx, [ebp - 0x9c] 
00582804  push ecx 
00582805  mov dword ptr [ebp - 0x104], 0 
0058280f  call dword ptr [0x5ea2a8] __vbaVarSub
00582815  push eax 
00582816  lea edx, [ebp - 0x10c] 
0058281c  push edx 
0058281d  lea eax, [ebp - 0x190] 
00582823  push eax 
00582824  lea ecx, [ebp - 0x180] 
0058282a  push ecx 
0058282b  lea edx, [ebp - 0x54] 
0058282e  push edx 
0058282f  call dword ptr [0x5ea340] __vbaVarForInit
00582835  test eax, eax 
00582837  push 1 
00582839  je 0x5828a4 
0058283b  lea eax, [ebp - 0x24] 
0058283e  push eax 
0058283f  call ebx 
00582841  lea ecx, [ebp - 0x54] 
00582844  push ecx 
00582845  call dword ptr [0x5ea4a0] __vbaI4Var
0058284b  cmp eax, 0x29 
0058284e  mov dword ptr [ebp - 0x114], eax 
00582854  jb 0x58285c 
00582856  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0058285c  lea edx, [ebp - 0x24] 
0058285f  push edx 
00582860  call dword ptr [0x5ea4f0] __vbaStrVarCopy
00582866  mov edx, eax 
00582868  lea ecx, [ebp - 0x6c] 
0058286b  call dword ptr [0x5ea4e8] __vbaStrMove
00582871  mov ecx, dword ptr [ebp - 0x114] 
00582877  mov edx, eax 
00582879  mov eax, dword ptr [esi + 0x58] 
0058287c  lea ecx, [eax + ecx*4] 
0058287f  call dword ptr [0x5ea474] __vbaStrCopy
00582885  lea ecx, [ebp - 0x6c] 
00582888  call edi 
0058288a  lea edx, [ebp - 0x190] 
00582890  push edx 
00582891  lea eax, [ebp - 0x180] 
00582897  push eax 
00582898  lea ecx, [ebp - 0x54] 
0058289b  push ecx 
0058289c  call dword ptr [0x5ea508] __vbaVarForNext
005828a2  jmp 0x582835 
005828a4  call dword ptr [0x5ea3a4] __vbaFileClose
005828aa  mov dword ptr [ebp - 4], 0 
005828b1  wait  
005828b2  push 0x58297b 
005828b7  jmp 0x58292b 
005828b9  lea edx, [ebp - 0x70] 
005828bc  push edx 
005828bd  lea eax, [ebp - 0x6c] 
005828c0  push eax 
005828c1  push 2 
005828c3  call dword ptr [0x5ea484] __vbaFreeStrList
005828c9  add esp, 0xc 
005828cc  lea ecx, [ebp - 0x8c] 
005828d2  push ecx 
005828d3  lea edx, [ebp - 0x88] 
005828d9  push edx 
005828da  lea eax, [ebp - 0x84] 
005828e0  push eax 
005828e1  lea ecx, [ebp - 0x80] 
005828e4  push ecx 
005828e5  lea edx, [ebp - 0x7c] 
005828e8  push edx 
005828e9  lea eax, [ebp - 0x78] 
005828ec  push eax 
005828ed  lea ecx, [ebp - 0x74] 
005828f0  push ecx 
005828f1  push 7 
005828f3  call dword ptr [0x5ea300] __vbaFreeObjList
005828f9  add esp, 0x20 
005828fc  lea edx, [ebp - 0xdc] 
00582902  push edx 
00582903  lea eax, [ebp - 0xcc] 
00582909  push eax 
0058290a  lea ecx, [ebp - 0xbc] 
00582910  push ecx 
00582911  lea edx, [ebp - 0xac] 
00582917  push edx 
00582918  lea eax, [ebp - 0x9c] 
0058291e  push eax 
0058291f  push 5 
00582921  call dword ptr [0x5ea2f0] __vbaFreeVarList
00582927  add esp, 0x18 
0058292a  ret  
0058292b  lea ecx, [ebp - 0x190] 
00582931  push ecx 
00582932  lea edx, [ebp - 0x180] 
00582938  push edx 
00582939  lea eax, [ebp - 0x170] 
0058293f  push eax 
00582940  lea ecx, [ebp - 0x160] 
00582946  push ecx 
00582947  lea edx, [ebp - 0x150] 
0058294d  push edx 
0058294e  lea eax, [ebp - 0x140] 
00582954  push eax 
00582955  push 6 
00582957  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058295d  mov esi, dword ptr [0x5ea2d8] 
00582963  add esp, 0x1c 
00582966  lea ecx, [ebp - 0x24] 
00582969  call esi 
0058296b  lea ecx, [ebp - 0x44] 
0058296e  call esi 
00582970  lea ecx, [ebp - 0x54] 
00582973  call esi 
00582975  lea ecx, [ebp - 0x68] 
00582978  jmp esi 
0058297a  ret  
0058297b  mov eax, dword ptr [ebp + 8] 
0058297e  mov ecx, dword ptr [eax] 
00582980  push eax 
00582981  call dword ptr [ecx + 8] 
00582984  mov ecx, dword ptr [ebp - 0x14] 
00582987  mov eax, dword ptr [ebp - 4] 
0058298a  pop edi 
0058298b  pop esi 
0058298c  mov dword ptr fs:[0], ecx 
00582993  pop ebx 
00582994  mov esp, ebp 
00582996  pop ebp 
00582997  ret 4 
0058299a  cmp ax, 0x320 
0058299e  jne 0x57d95c 
005829a4  lea edi, [ebp - 0x110] 
005829aa  push edi 
005829ab  sub esp, 0x10 
005829ae  mov ecx, 3 
005829b3  mov dword ptr [ebp - 0xe4], ecx 
005829b9  mov dword ptr [ebp - 0xec], ecx 
005829bf  mov dword ptr [ebp - 0xfc], ecx 
005829c5  mov edi, esp 
005829c7  mov dword ptr [edi], ecx 
005829c9  mov ecx, dword ptr [ebp - 0xf8] 
005829cf  mov dword ptr [edi + 4], ecx 
005829d2  mov eax, 1 
005829d7  mov dword ptr [edi + 8], eax 
005829da  mov dword ptr [ebp - 0xf4], eax 
005829e0  mov eax, dword ptr [ebp - 0xf0] 
005829e6  mov dword ptr [edi + 0xc], eax 
005829e9  mov eax, dword ptr [ebp - 0xec] 
005829ef  sub esp, 0x10 
005829f2  mov edx, dword ptr [esi] 
005829f4  mov ecx, esp 
005829f6  mov dword ptr [ecx], eax 
005829f8  mov eax, dword ptr [ebp - 0xe8] 
005829fe  mov dword ptr [ecx + 4], eax 
00582a01  mov eax, dword ptr [ebp - 0xe4] 
00582a07  mov dword ptr [ecx + 8], eax 
00582a0a  mov eax, dword ptr [ebp - 0xe0] 
00582a10  mov dword ptr [ecx + 0xc], eax 
00582a13  mov ecx, dword ptr [0x5e01b0] 
00582a19  add ecx, 0x8c 
00582a1f  jo 0x582de7 
00582a25  mov dword ptr [ebp - 0x2b8], ecx 
00582a2b  fild dword ptr [ebp - 0x2b8] 
00582a31  fstp dword ptr [ebp - 0x2bc] 
00582a37  mov eax, dword ptr [ebp - 0x2bc] 
00582a3d  push eax 
00582a3e  push esi 
00582a3f  call dword ptr [edx + 0x2e0] 
00582a45  cmp eax, ebx 
00582a47  jge 0x582a5b 
00582a49  push 0x2e0 
00582a4e  push 0x40f668 
00582a53  push esi 
00582a54  push eax 
00582a55  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582a5b  fld dword ptr [ebp - 0x110] 
00582a61  call dword ptr [0x5ea4c0] __vbaFpI2
00582a67  lea edx, [ebp - 0x110] 
00582a6d  push edx 
00582a6e  sub esp, 0x10 
00582a71  mov edi, dword ptr [esi] 
00582a73  mov edx, esp 
00582a75  mov ecx, 3 
00582a7a  mov dword ptr [edx], ecx 
00582a7c  mov dword ptr [ebp - 0xf4], ecx 
00582a82  mov dword ptr [ebp - 0xfc], ecx 
00582a88  mov dword ptr [ebp - 0x10c], ecx 
00582a8e  mov ecx, dword ptr [ebp - 0x108] 
00582a94  mov dword ptr [edx + 4], ecx 
00582a97  mov dword ptr [ebp - 0x2c], eax 
00582a9a  mov eax, 1 
00582a9f  mov dword ptr [edx + 8], eax 
00582aa2  mov dword ptr [ebp - 0x104], eax 
00582aa8  mov eax, dword ptr [ebp - 0x100] 
00582aae  mov dword ptr [edx + 0xc], eax 
00582ab1  mov edx, dword ptr [ebp - 0xfc] 
00582ab7  mov eax, dword ptr [ebp - 0xf8] 
00582abd  sub esp, 0x10 
00582ac0  mov ecx, esp 
00582ac2  mov dword ptr [ecx], edx 
00582ac4  mov edx, dword ptr [ebp - 0xf4] 
00582aca  mov dword ptr [ecx + 4], eax 
00582acd  mov eax, dword ptr [ebp - 0xf0] 
00582ad3  mov dword ptr [ecx + 8], edx 
00582ad6  mov dword ptr [ecx + 0xc], eax 
00582ad9  lea ecx, [ebp - 0xec] 
00582adf  push ecx 
00582ae0  push 0x5e01a0 
00582ae5  lea edx, [ebp - 0x9c] 
00582aeb  push edx 
00582aec  mov dword ptr [ebp - 0xe4], ebx 
00582af2  mov dword ptr [ebp - 0xec], 2 
00582afc  call dword ptr [0x5ea4b0] __vbaVarAdd
00582b02  push eax 
00582b03  call dword ptr [0x5ea3e0] __vbaR4Var
00582b09  push ecx 
00582b0a  fstp dword ptr [esp] 
00582b0d  push esi 
00582b0e  call dword ptr [edi + 0x2dc] 
00582b14  cmp eax, ebx 
00582b16  jge 0x582b2a 
00582b18  push 0x2dc 
00582b1d  push 0x40f668 
00582b22  push esi 
00582b23  push eax 
00582b24  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582b2a  fld dword ptr [ebp - 0x110] 
00582b30  mov edi, dword ptr [0x5ea4c0] 
00582b36  call edi 
00582b38  lea ecx, [ebp - 0x9c] 
00582b3e  mov dword ptr [ebp - 0x34], eax 
00582b41  call dword ptr [0x5ea2d8] __vbaFreeVar
00582b47  mov ecx, dword ptr [esi] 
00582b49  lea edx, [ebp - 0x110] 
00582b4f  push edx 
00582b50  sub esp, 0x10 
00582b53  mov eax, 3 
00582b58  mov dword ptr [ebp - 0xfc], eax 
00582b5e  mov dword ptr [ebp - 0xe4], eax 
00582b64  mov dword ptr [ebp - 0xec], eax 
00582b6a  mov edx, esp 
00582b6c  mov dword ptr [edx], eax 
00582b6e  mov eax, dword ptr [ebp - 0xf8] 
00582b74  mov dword ptr [edx + 4], eax 
00582b77  mov dword ptr [ebp - 0xf4], 1 
00582b81  mov eax, dword ptr [ebp - 0xf4] 
00582b87  mov dword ptr [edx + 8], eax 
00582b8a  mov eax, dword ptr [ebp - 0xf0] 
00582b90  mov dword ptr [edx + 0xc], eax 
00582b93  mov eax, dword ptr [ebp - 0xec] 
00582b99  sub esp, 0x10 
00582b9c  mov edx, esp 
00582b9e  mov dword ptr [edx], eax 
00582ba0  mov eax, dword ptr [ebp - 0xe8] 
00582ba6  mov dword ptr [edx + 4], eax 
00582ba9  mov eax, dword ptr [ebp - 0xe4] 
00582baf  mov dword ptr [edx + 8], eax 
00582bb2  mov eax, dword ptr [ebp - 0xe0] 
00582bb8  push 0x43888000 
00582bbd  push esi 
00582bbe  mov dword ptr [edx + 0xc], eax 
00582bc1  call dword ptr [ecx + 0x2dc] 
00582bc7  cmp eax, ebx 
00582bc9  jge 0x582bdd 
00582bcb  push 0x2dc 
00582bd0  push 0x40f668 
00582bd5  push esi 
00582bd6  push eax 
00582bd7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582bdd  fld dword ptr [ebp - 0x110] 
00582be3  call edi 
00582be5  mov ecx, dword ptr [esi] 
00582be7  lea edx, [ebp - 0x110] 
00582bed  push edx 
00582bee  sub esp, 0x10 
00582bf1  mov edx, esp 
00582bf3  mov dword ptr [ebp - 0x58], eax 
00582bf6  mov eax, 3 
00582bfb  mov dword ptr [edx], eax 
00582bfd  mov dword ptr [ebp - 0xfc], eax 
00582c03  mov dword ptr [ebp - 0xe4], eax 
00582c09  mov dword ptr [ebp - 0xec], eax 
00582c0f  mov eax, dword ptr [ebp - 0xf8] 
00582c15  mov dword ptr [edx + 4], eax 
00582c18  mov dword ptr [ebp - 0xf4], 1 
00582c22  mov eax, dword ptr [ebp - 0xf4] 
00582c28  mov dword ptr [edx + 8], eax 
00582c2b  mov eax, dword ptr [ebp - 0xf0] 
00582c31  mov dword ptr [edx + 0xc], eax 
00582c34  mov eax, dword ptr [ebp - 0xec] 
00582c3a  sub esp, 0x10 
00582c3d  mov edx, esp 
00582c3f  mov dword ptr [edx], eax 
00582c41  mov eax, dword ptr [ebp - 0xe8] 
00582c47  mov dword ptr [edx + 4], eax 
00582c4a  mov eax, dword ptr [ebp - 0xe4] 
00582c50  mov dword ptr [edx + 8], eax 
00582c53  mov eax, dword ptr [ebp - 0xe0] 
00582c59  push 0x43b38000 
00582c5e  push esi 
00582c5f  mov dword ptr [edx + 0xc], eax 
00582c62  call dword ptr [ecx + 0x2e0] 
00582c68  cmp eax, ebx 
00582c6a  jge 0x582c7e 
00582c6c  push 0x2e0 
00582c71  push 0x40f668 
00582c76  push esi 
00582c77  push eax 
00582c78  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582c7e  fld dword ptr [ebp - 0x110] 
00582c84  call edi 
00582c86  lea ecx, [ebp - 0xec] 
00582c8c  push ecx 
00582c8d  lea edx, [ebp - 0xfc] 
00582c93  push edx 
00582c94  lea ecx, [ebp - 0x150] 
00582c9a  mov dword ptr [ebp - 0x30], eax 
00582c9d  mov eax, 2 
00582ca2  mov dword ptr [ebp - 0xec], eax 
00582ca8  mov dword ptr [ebp - 0xf4], eax 
00582cae  mov dword ptr [ebp - 0xfc], eax 
00582cb4  mov dword ptr [ebp - 0x10c], eax 
00582cba  lea eax, [ebp - 0x10c] 
00582cc0  push eax 
00582cc1  push ecx 
00582cc2  lea edx, [ebp - 0x140] 
00582cc8  push edx 
00582cc9  lea eax, [ebp - 0x54] 
00582ccc  push eax 
00582ccd  mov dword ptr [ebp - 0xe4], 1 
00582cd7  mov dword ptr [ebp - 0x104], ebx 
00582cdd  call dword ptr [0x5ea340] __vbaVarForInit
00582ce3  mov edi, dword ptr [0x5ea358] 
00582ce9  cmp eax, ebx 
00582ceb  je 0x57d962 
00582cf1  mov ecx, dword ptr [esi] 
00582cf3  push esi 
00582cf4  mov dword ptr [ebp - 0xe4], 7 
00582cfe  mov dword ptr [ebp - 0xec], 2 
00582d08  call dword ptr [ecx + 0x304] 
00582d0e  push eax 
00582d0f  lea edx, [ebp - 0x74] 
00582d12  push edx 
00582d13  call edi 
00582d15  mov ebx, dword ptr [eax] 
00582d17  mov dword ptr [ebp - 0x114], eax 
00582d1d  lea eax, [ebp - 0x78] 
00582d20  push eax 
00582d21  lea ecx, [ebp - 0x54] 
00582d24  push ecx 
00582d25  call dword ptr [0x5ea450] __vbaI2Var
00582d2b  mov dword ptr [ebp - 0x2c0], ebx 
00582d31  mov ebx, dword ptr [ebp - 0x114] 
00582d37  mov edx, dword ptr [ebp - 0x2c0] 
00582d3d  push eax 
00582d3e  push ebx 
00582d3f  call dword ptr [edx + 0x40] 
00582d42  test eax, eax 
00582d44  jge 0x582d55 
00582d46  push 0x40 
00582d48  push 0x40dadc 
00582d4d  push ebx 
00582d4e  push eax 
00582d4f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582d55  mov eax, dword ptr [ebp - 0x78] 
00582d58  mov ecx, dword ptr [eax] 
00582d5a  lea edx, [ebp - 0x7c] 
00582d5d  push edx 
00582d5e  push eax 
00582d5f  mov ebx, eax 
00582d61  call dword ptr [ecx + 0x170] 
00582d67  test eax, eax 
00582d69  jge 0x582d7d 
00582d6b  push 0x170 
00582d70  push 0x40dec4 
00582d75  push ebx 
00582d76  push eax 
00582d77  call dword ptr [0x5ea324] __vbaHresultCheckObj
00582d7d  mov ecx, dword ptr [ebp - 0xec] 
00582d83  mov edx, dword ptr [ebp - 0xe8] 
00582d89  sub esp, 0x10 
00582d8c  mov eax, esp 
00582d8e  mov dword ptr [eax], ecx 
00582d90  mov ecx, dword ptr [ebp - 0xe4] 
00582d96  mov dword ptr [eax + 4], edx 
00582d99  mov edx, dword ptr [ebp - 0xe0] 
00582d9f  mov dword ptr [eax + 8], ecx 
00582da2  mov dword ptr [eax + 0xc], edx 
00582da5  mov eax, dword ptr [ebp - 0x7c] 
00582da8  push 2 
00582daa  push eax 
00582dab  call dword ptr [0x5ea4fc] __vbaLateIdSt
00582db1  lea ecx, [ebp - 0x7c] 
00582db4  push ecx 
00582db5  lea edx, [ebp - 0x78] 
00582db8  push edx 
00582db9  lea eax, [ebp - 0x74] 
00582dbc  push eax 
00582dbd  push 3 
00582dbf  call dword ptr [0x5ea300] __vbaFreeObjList
00582dc5  add esp, 0x10 
00582dc8  lea ecx, [ebp - 0x150] 
00582dce  push ecx 
00582dcf  lea edx, [ebp - 0x140] 
00582dd5  push edx 
00582dd6  lea eax, [ebp - 0x54] 
00582dd9  push eax 
00582dda  call dword ptr [0x5ea508] __vbaVarForNext
00582de0  xor ebx, ebx 
00582de2  jmp 0x582ce9 
00582de7  call dword ptr [0x5ea458] __vbaErrorOverflow
00582ded  nop  
00582dee  nop  
00582def  nop  
