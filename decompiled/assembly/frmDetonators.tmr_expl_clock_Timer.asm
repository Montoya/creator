005dd310  push ebp 
005dd311  mov ebp, esp 
005dd313  sub esp, 0xc 
005dd316  push 0x402376 
005dd31b  mov eax, dword ptr fs:[0] 
005dd321  push eax 
005dd322  mov dword ptr fs:[0], esp 
005dd329  sub esp, 0x160 
005dd32f  push ebx 
005dd330  push esi 
005dd331  mov esi, dword ptr [ebp + 8] 
005dd334  push edi 
005dd335  mov eax, esi 
005dd337  and esi, 0xfffffffe 
005dd33a  mov ecx, dword ptr [esi] 
005dd33c  mov edi, 1 
005dd341  mov dword ptr [ebp - 0xc], esp 
005dd344  and eax, edi 
005dd346  mov dword ptr [ebp - 8], 0x402338 
005dd34d  push esi 
005dd34e  mov dword ptr [ebp - 4], eax 
005dd351  mov dword ptr [ebp + 8], esi 
005dd354  call dword ptr [ecx + 4] 
005dd357  xor ebx, ebx 
005dd359  mov eax, 2 
005dd35e  mov dword ptr [ebp - 0x78], ebx 
005dd361  mov dword ptr [ebp - 0x88], ebx 
005dd367  mov dword ptr [ebp - 0x98], ebx 
005dd36d  mov dword ptr [ebp - 0x78], eax 
005dd370  mov dword ptr [ebp - 0x88], eax 
005dd376  mov dword ptr [ebp - 0x98], eax 
005dd37c  lea edx, [ebp - 0x78] 
005dd37f  push edx 
005dd380  lea eax, [ebp - 0x88] 
005dd386  push eax 
005dd387  lea ecx, [ebp - 0x98] 
005dd38d  push ecx 
005dd38e  lea edx, [ebp - 0xe0] 
005dd394  push edx 
005dd395  lea eax, [ebp - 0xd0] 
005dd39b  push eax 
005dd39c  lea ecx, [ebp - 0x24] 
005dd39f  push ecx 
005dd3a0  mov dword ptr [ebp - 0x24], ebx 
005dd3a3  mov dword ptr [ebp - 0x28], ebx 
005dd3a6  mov dword ptr [ebp - 0x2c], ebx 
005dd3a9  mov dword ptr [ebp - 0x30], ebx 
005dd3ac  mov dword ptr [ebp - 0x34], ebx 
005dd3af  mov dword ptr [ebp - 0x38], ebx 
005dd3b2  mov dword ptr [ebp - 0x3c], ebx 
005dd3b5  mov dword ptr [ebp - 0x40], ebx 
005dd3b8  mov dword ptr [ebp - 0x44], ebx 
005dd3bb  mov dword ptr [ebp - 0x48], ebx 
005dd3be  mov dword ptr [ebp - 0x58], ebx 
005dd3c1  mov dword ptr [ebp - 0x68], ebx 
005dd3c4  mov dword ptr [ebp - 0x9c], ebx 
005dd3ca  mov dword ptr [ebp - 0xc0], ebx 
005dd3d0  mov dword ptr [ebp - 0xd0], ebx 
005dd3d6  mov dword ptr [ebp - 0xe0], ebx 
005dd3dc  mov dword ptr [ebp - 0x70], edi 
005dd3df  mov dword ptr [ebp - 0x80], 8 
005dd3e6  mov dword ptr [ebp - 0x90], edi 
005dd3ec  call dword ptr [0x5ea340] __vbaVarForInit
005dd3f2  mov edi, dword ptr [0x5ea358] 
005dd3f8  cmp eax, ebx 
005dd3fa  je 0x5de7b6 
005dd400  mov eax, dword ptr [0x5e05d8] 
005dd405  cmp eax, ebx 
005dd407  jne 0x5dd41e 
005dd409  push 0x5e05d8 
005dd40e  push 0x403f60 
005dd413  call dword ptr [0x5ea460] __vbaNew2
005dd419  mov eax, dword ptr [0x5e05d8] 
005dd41e  mov edx, dword ptr [eax] 
005dd420  push eax 
005dd421  call dword ptr [edx + 0x304] 
005dd427  push eax 
005dd428  lea eax, [ebp - 0x30] 
005dd42b  push eax 
005dd42c  call edi 
005dd42e  lea edx, [ebp - 0x28] 
005dd431  mov ebx, eax 
005dd433  mov ecx, dword ptr [ebx] 
005dd435  push edx 
005dd436  push ebx 
005dd437  call dword ptr [ecx + 0x1b8] 
005dd43d  test eax, eax 
005dd43f  jge 0x5dd453 
005dd441  push 0x1b8 
005dd446  push 0x40d8e0 
005dd44b  push ebx 
005dd44c  push eax 
005dd44d  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd453  mov eax, dword ptr [ebp - 0x28] 
005dd456  push eax 
005dd457  push 0x411004 
005dd45c  call dword ptr [0x5ea3bc] __vbaStrCmp
005dd462  mov ebx, eax 
005dd464  neg ebx 
005dd466  sbb ebx, ebx 
005dd468  neg ebx 
005dd46a  lea ecx, [ebp - 0x28] 
005dd46d  neg ebx 
005dd46f  call dword ptr [0x5ea510] __vbaFreeStr
005dd475  lea ecx, [ebp - 0x30] 
005dd478  call dword ptr [0x5ea514] __vbaFreeObj
005dd47e  test bx, bx 
005dd481  je 0x5dd4b9 
005dd483  mov ecx, dword ptr [esi] 
005dd485  push esi 
005dd486  call dword ptr [ecx + 0x310] 
005dd48c  push eax 
005dd48d  lea edx, [ebp - 0x30] 
005dd490  push edx 
005dd491  call edi 
005dd493  mov ebx, eax 
005dd495  mov eax, dword ptr [ebx] 
005dd497  push 0 
005dd499  push ebx 
005dd49a  call dword ptr [eax + 0x5c] 
005dd49d  test eax, eax 
005dd49f  jge 0x5dd4b0 
005dd4a1  push 0x5c 
005dd4a3  push 0x40e0fc 
005dd4a8  push ebx 
005dd4a9  push eax 
005dd4aa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd4b0  lea ecx, [ebp - 0x30] 
005dd4b3  call dword ptr [0x5ea514] __vbaFreeObj
005dd4b9  mov ecx, dword ptr [esi] 
005dd4bb  push esi 
005dd4bc  call dword ptr [ecx + 0x308] 
005dd4c2  push eax 
005dd4c3  lea edx, [ebp - 0x30] 
005dd4c6  push edx 
005dd4c7  call edi 
005dd4c9  mov ebx, dword ptr [eax] 
005dd4cb  mov dword ptr [ebp - 0xa0], eax 
005dd4d1  lea eax, [ebp - 0x34] 
005dd4d4  push eax 
005dd4d5  lea ecx, [ebp - 0x24] 
005dd4d8  push ecx 
005dd4d9  call dword ptr [0x5ea450] __vbaI2Var
005dd4df  mov dword ptr [ebp - 0x118], ebx 
005dd4e5  mov ebx, dword ptr [ebp - 0xa0] 
005dd4eb  mov edx, dword ptr [ebp - 0x118] 
005dd4f1  push eax 
005dd4f2  push ebx 
005dd4f3  call dword ptr [edx + 0x40] 
005dd4f6  test eax, eax 
005dd4f8  jge 0x5dd509 
005dd4fa  push 0x40 
005dd4fc  push 0x40dadc 
005dd501  push ebx 
005dd502  push eax 
005dd503  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd509  mov eax, dword ptr [ebp - 0x34] 
005dd50c  mov ecx, dword ptr [eax] 
005dd50e  lea edx, [ebp - 0x28] 
005dd511  push edx 
005dd512  push eax 
005dd513  mov ebx, eax 
005dd515  call dword ptr [ecx + 0xb8] 
005dd51b  test eax, eax 
005dd51d  jge 0x5dd531 
005dd51f  push 0xb8 
005dd524  push 0x40c980 
005dd529  push ebx 
005dd52a  push eax 
005dd52b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd531  mov eax, dword ptr [ebp - 0x28] 
005dd534  push eax 
005dd535  push 0x4133e4 
005dd53a  call dword ptr [0x5ea3bc] __vbaStrCmp
005dd540  mov ebx, eax 
005dd542  neg ebx 
005dd544  sbb ebx, ebx 
005dd546  neg ebx 
005dd548  lea ecx, [ebp - 0x28] 
005dd54b  neg ebx 
005dd54d  call dword ptr [0x5ea510] __vbaFreeStr
005dd553  lea ecx, [ebp - 0x34] 
005dd556  push ecx 
005dd557  lea edx, [ebp - 0x30] 
005dd55a  push edx 
005dd55b  push 2 
005dd55d  call dword ptr [0x5ea300] __vbaFreeObjList
005dd563  add esp, 0xc 
005dd566  test bx, bx 
005dd569  je 0x5de797 
005dd56f  mov eax, dword ptr [esi] 
005dd571  push esi 
005dd572  call dword ptr [eax + 0x308] 
005dd578  push eax 
005dd579  lea ecx, [ebp - 0x38] 
005dd57c  push ecx 
005dd57d  call edi 
005dd57f  mov ebx, dword ptr [eax] 
005dd581  lea edx, [ebp - 0x3c] 
005dd584  mov dword ptr [ebp - 0xb0], eax 
005dd58a  push edx 
005dd58b  lea eax, [ebp - 0x24] 
005dd58e  push eax 
005dd58f  call dword ptr [0x5ea450] __vbaI2Var
005dd595  mov dword ptr [ebp - 0x11c], ebx 
005dd59b  mov ebx, dword ptr [ebp - 0xb0] 
005dd5a1  mov ecx, dword ptr [ebp - 0x11c] 
005dd5a7  push eax 
005dd5a8  push ebx 
005dd5a9  call dword ptr [ecx + 0x40] 
005dd5ac  test eax, eax 
005dd5ae  jge 0x5dd5bf 
005dd5b0  push 0x40 
005dd5b2  push 0x40dadc 
005dd5b7  push ebx 
005dd5b8  push eax 
005dd5b9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd5bf  mov edx, dword ptr [ebp - 0x3c] 
005dd5c2  mov eax, dword ptr [esi] 
005dd5c4  push esi 
005dd5c5  mov dword ptr [ebp - 0xb8], edx 
005dd5cb  call dword ptr [eax + 0x308] 
005dd5d1  push eax 
005dd5d2  lea ecx, [ebp - 0x30] 
005dd5d5  push ecx 
005dd5d6  call edi 
005dd5d8  mov ebx, dword ptr [eax] 
005dd5da  lea edx, [ebp - 0x34] 
005dd5dd  mov dword ptr [ebp - 0xa0], eax 
005dd5e3  push edx 
005dd5e4  lea eax, [ebp - 0x24] 
005dd5e7  push eax 
005dd5e8  call dword ptr [0x5ea450] __vbaI2Var
005dd5ee  mov dword ptr [ebp - 0x120], ebx 
005dd5f4  mov ebx, dword ptr [ebp - 0xa0] 
005dd5fa  mov ecx, dword ptr [ebp - 0x120] 
005dd600  push eax 
005dd601  push ebx 
005dd602  call dword ptr [ecx + 0x40] 
005dd605  test eax, eax 
005dd607  jge 0x5dd618 
005dd609  push 0x40 
005dd60b  push 0x40dadc 
005dd610  push ebx 
005dd611  push eax 
005dd612  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd618  mov eax, dword ptr [ebp - 0x34] 
005dd61b  mov edx, dword ptr [eax] 
005dd61d  lea ecx, [ebp - 0x28] 
005dd620  push ecx 
005dd621  push eax 
005dd622  mov ebx, eax 
005dd624  call dword ptr [edx + 0xb8] 
005dd62a  test eax, eax 
005dd62c  jge 0x5dd640 
005dd62e  push 0xb8 
005dd633  push 0x40c980 
005dd638  push ebx 
005dd639  push eax 
005dd63a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd640  mov eax, dword ptr [ebp - 0x28] 
005dd643  mov edx, dword ptr [ebp - 0xb8] 
005dd649  mov ebx, dword ptr [edx] 
005dd64b  push eax 
005dd64c  call dword ptr [0x5ea518] rtcR8ValFromBstr
005dd652  fsub qword ptr [0x402330] 
005dd658  sub esp, 8 
005dd65b  fnstsw ax 
005dd65d  test al, 0xd 
005dd65f  jne 0x5de85d 
005dd665  fstp qword ptr [esp] 
005dd668  call dword ptr [0x5ea3ec] __vbaStrR8
005dd66e  mov edx, eax 
005dd670  lea ecx, [ebp - 0x2c] 
005dd673  call dword ptr [0x5ea4e8] __vbaStrMove
005dd679  mov dword ptr [ebp - 0x124], ebx 
005dd67f  mov ebx, dword ptr [ebp - 0xb8] 
005dd685  mov ecx, dword ptr [ebp - 0x124] 
005dd68b  push eax 
005dd68c  push ebx 
005dd68d  call dword ptr [ecx + 0xbc] 
005dd693  test eax, eax 
005dd695  jge 0x5dd6a9 
005dd697  push 0xbc 
005dd69c  push 0x40c980 
005dd6a1  push ebx 
005dd6a2  push eax 
005dd6a3  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd6a9  lea edx, [ebp - 0x2c] 
005dd6ac  push edx 
005dd6ad  lea eax, [ebp - 0x28] 
005dd6b0  push eax 
005dd6b1  push 2 
005dd6b3  call dword ptr [0x5ea484] __vbaFreeStrList
005dd6b9  add esp, 0xc 
005dd6bc  lea ecx, [ebp - 0x3c] 
005dd6bf  push ecx 
005dd6c0  lea edx, [ebp - 0x38] 
005dd6c3  push edx 
005dd6c4  lea eax, [ebp - 0x34] 
005dd6c7  push eax 
005dd6c8  lea ecx, [ebp - 0x30] 
005dd6cb  push ecx 
005dd6cc  push 4 
005dd6ce  call dword ptr [0x5ea300] __vbaFreeObjList
005dd6d4  mov edx, dword ptr [esi] 
005dd6d6  add esp, 0x14 
005dd6d9  push esi 
005dd6da  call dword ptr [edx + 0x308] 
005dd6e0  push eax 
005dd6e1  lea eax, [ebp - 0x30] 
005dd6e4  push eax 
005dd6e5  call edi 
005dd6e7  mov ebx, dword ptr [eax] 
005dd6e9  lea ecx, [ebp - 0x34] 
005dd6ec  push ecx 
005dd6ed  lea edx, [ebp - 0x24] 
005dd6f0  push edx 
005dd6f1  mov dword ptr [ebp - 0xa0], eax 
005dd6f7  call dword ptr [0x5ea450] __vbaI2Var
005dd6fd  mov dword ptr [ebp - 0x128], ebx 
005dd703  mov ebx, dword ptr [ebp - 0xa0] 
005dd709  push eax 
005dd70a  mov eax, dword ptr [ebp - 0x128] 
005dd710  push ebx 
005dd711  call dword ptr [eax + 0x40] 
005dd714  test eax, eax 
005dd716  jge 0x5dd727 
005dd718  push 0x40 
005dd71a  push 0x40dadc 
005dd71f  push ebx 
005dd720  push eax 
005dd721  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd727  mov eax, dword ptr [ebp - 0x34] 
005dd72a  mov ecx, dword ptr [eax] 
005dd72c  lea edx, [ebp - 0x28] 
005dd72f  push edx 
005dd730  push eax 
005dd731  mov ebx, eax 
005dd733  call dword ptr [ecx + 0xb8] 
005dd739  test eax, eax 
005dd73b  jge 0x5dd74f 
005dd73d  push 0xb8 
005dd742  push 0x40c980 
005dd747  push ebx 
005dd748  push eax 
005dd749  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd74f  mov edx, dword ptr [ebp - 0x28] 
005dd752  mov ebx, dword ptr [0x5ea4e8] 
005dd758  lea ecx, [ebp - 0xc0] 
005dd75e  mov dword ptr [ebp - 0x28], 0 
005dd765  call ebx 
005dd767  lea eax, [ebp - 0x34] 
005dd76a  push eax 
005dd76b  lea ecx, [ebp - 0x30] 
005dd76e  push ecx 
005dd76f  push 2 
005dd771  call dword ptr [0x5ea300] __vbaFreeObjList
005dd777  mov edx, dword ptr [ebp - 0xc0] 
005dd77d  add esp, 0xc 
005dd780  push edx 
005dd781  push 0 
005dd783  call dword ptr [0x5ea2b8] __vbaStrI2
005dd789  mov edx, eax 
005dd78b  lea ecx, [ebp - 0x28] 
005dd78e  call ebx 
005dd790  push eax 
005dd791  call dword ptr [0x5ea3bc] __vbaStrCmp
005dd797  neg eax 
005dd799  sbb eax, eax 
005dd79b  inc eax 
005dd79c  neg eax 
005dd79e  lea ecx, [ebp - 0x28] 
005dd7a1  mov dword ptr [ebp - 0x9c], eax 
005dd7a7  call dword ptr [0x5ea510] __vbaFreeStr
005dd7ad  cmp word ptr [ebp - 0x9c], 0 
005dd7b5  je 0x5dda94 
005dd7bb  or eax, 0xffffffff 
005dd7be  mov dword ptr [ebp - 0x80], eax 
005dd7c1  mov dword ptr [ebp - 0x90], eax 
005dd7c7  mov eax, dword ptr [0x5e0628] 
005dd7cc  test eax, eax 
005dd7ce  mov ebx, 3 
005dd7d3  mov dword ptr [ebp - 0x70], 0x5e02d0 
005dd7da  mov dword ptr [ebp - 0x78], 0x4003 
005dd7e1  mov dword ptr [ebp - 0x88], ebx 
005dd7e7  mov dword ptr [ebp - 0x98], ebx 
005dd7ed  jne 0x5dd804 
005dd7ef  push 0x5e0628 
005dd7f4  push 0x402d6c 
005dd7f9  call dword ptr [0x5ea460] __vbaNew2
005dd7ff  mov eax, dword ptr [0x5e0628] 
005dd804  mov edx, dword ptr [ebp - 0x78] 
005dd807  sub esp, 0x10 
005dd80a  mov ecx, esp 
005dd80c  mov dword ptr [ecx], edx 
005dd80e  mov edx, dword ptr [ebp - 0x74] 
005dd811  mov dword ptr [ecx + 4], edx 
005dd814  mov edx, dword ptr [ebp - 0x70] 
005dd817  mov dword ptr [ecx + 8], edx 
005dd81a  mov edx, dword ptr [ebp - 0x6c] 
005dd81d  mov dword ptr [ecx + 0xc], edx 
005dd820  mov edx, dword ptr [ebp - 0x88] 
005dd826  sub esp, 0x10 
005dd829  mov ecx, esp 
005dd82b  mov dword ptr [ecx], edx 
005dd82d  mov edx, dword ptr [ebp - 0x84] 
005dd833  mov dword ptr [ecx + 4], edx 
005dd836  mov edx, dword ptr [ebp - 0x80] 
005dd839  mov dword ptr [ecx + 8], edx 
005dd83c  mov edx, dword ptr [ebp - 0x7c] 
005dd83f  mov dword ptr [ecx + 0xc], edx 
005dd842  mov edx, dword ptr [ebp - 0x98] 
005dd848  sub esp, 0x10 
005dd84b  mov ecx, esp 
005dd84d  mov dword ptr [ecx], edx 
005dd84f  mov edx, dword ptr [ebp - 0x94] 
005dd855  mov dword ptr [ecx + 4], edx 
005dd858  mov edx, dword ptr [ebp - 0x90] 
005dd85e  mov dword ptr [ecx + 8], edx 
005dd861  mov edx, dword ptr [ebp - 0x8c] 
005dd867  push ebx 
005dd868  push 0xa 
005dd86a  mov dword ptr [ecx + 0xc], edx 
005dd86d  mov ecx, dword ptr [eax] 
005dd86f  push eax 
005dd870  call dword ptr [ecx + 0x2fc] 
005dd876  push eax 
005dd877  lea edx, [ebp - 0x30] 
005dd87a  push edx 
005dd87b  call edi 
005dd87d  push eax 
005dd87e  call dword ptr [0x5ea2e4] __vbaLateIdCall
005dd884  add esp, 0x3c 
005dd887  lea ecx, [ebp - 0x30] 
005dd88a  call dword ptr [0x5ea514] __vbaFreeObj
005dd890  mov ebx, dword ptr [0x5ea450] 
005dd896  lea eax, [ebp - 0x24] 
005dd899  push eax 
005dd89a  call ebx 
005dd89c  mov ecx, dword ptr [esi] 
005dd89e  lea edx, [ebp - 0x9c] 
005dd8a4  push edx 
005dd8a5  push esi 
005dd8a6  mov dword ptr [ebp - 0x9c], eax 
005dd8ac  call dword ptr [ecx + 0x714] 
005dd8b2  test eax, eax 
005dd8b4  jge 0x5dd8c8 
005dd8b6  push 0x714 
005dd8bb  push 0x40ece4 
005dd8c0  push esi 
005dd8c1  push eax 
005dd8c2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd8c8  mov eax, dword ptr [esi] 
005dd8ca  push esi 
005dd8cb  call dword ptr [eax + 0x2fc] 
005dd8d1  push eax 
005dd8d2  lea ecx, [ebp - 0x30] 
005dd8d5  push ecx 
005dd8d6  call edi 
005dd8d8  mov edx, dword ptr [eax] 
005dd8da  mov dword ptr [ebp - 0xa0], eax 
005dd8e0  lea eax, [ebp - 0x34] 
005dd8e3  push eax 
005dd8e4  lea ecx, [ebp - 0x24] 
005dd8e7  push ecx 
005dd8e8  mov dword ptr [ebp - 0x12c], edx 
005dd8ee  call ebx 
005dd8f0  mov ebx, dword ptr [ebp - 0xa0] 
005dd8f6  mov edx, dword ptr [ebp - 0x12c] 
005dd8fc  push eax 
005dd8fd  push ebx 
005dd8fe  call dword ptr [edx + 0x40] 
005dd901  test eax, eax 
005dd903  jge 0x5dd914 
005dd905  push 0x40 
005dd907  push 0x40dadc 
005dd90c  push ebx 
005dd90d  push eax 
005dd90e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd914  mov eax, dword ptr [ebp - 0x34] 
005dd917  mov ecx, dword ptr [eax] 
005dd919  push 0 
005dd91b  push eax 
005dd91c  mov ebx, eax 
005dd91e  call dword ptr [ecx + 0x9c] 
005dd924  test eax, eax 
005dd926  jge 0x5dd93a 
005dd928  push 0x9c 
005dd92d  push 0x40d8e0 
005dd932  push ebx 
005dd933  push eax 
005dd934  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dd93a  lea edx, [ebp - 0x34] 
005dd93d  push edx 
005dd93e  lea eax, [ebp - 0x30] 
005dd941  push eax 
005dd942  mov ebx, 2 
005dd947  push ebx 
005dd948  call dword ptr [0x5ea300] __vbaFreeObjList
005dd94e  add esp, 0xc 
005dd951  lea ecx, [ebp - 0x24] 
005dd954  push ecx 
005dd955  mov dword ptr [ebp - 0x70], 4 
005dd95c  mov dword ptr [ebp - 0x78], ebx 
005dd95f  call dword ptr [0x5ea450] __vbaI2Var
005dd965  mov word ptr [ebp - 0x80], ax 
005dd969  mov eax, dword ptr [0x5e0588] 
005dd96e  test eax, eax 
005dd970  mov dword ptr [ebp - 0x88], ebx 
005dd976  jne 0x5dd98d 
005dd978  push 0x5e0588 
005dd97d  push 0x4090f8 
005dd982  call dword ptr [0x5ea460] __vbaNew2
005dd988  mov eax, dword ptr [0x5e0588] 
005dd98d  mov ecx, dword ptr [ebp - 0x78] 
005dd990  sub esp, 0x10 
005dd993  mov edx, esp 
005dd995  mov dword ptr [edx], ecx 
005dd997  mov ecx, dword ptr [ebp - 0x74] 
005dd99a  mov dword ptr [edx + 4], ecx 
005dd99d  mov ecx, dword ptr [ebp - 0x70] 
005dd9a0  mov dword ptr [edx + 8], ecx 
005dd9a3  mov ecx, dword ptr [ebp - 0x6c] 
005dd9a6  mov dword ptr [edx + 0xc], ecx 
005dd9a9  mov ecx, dword ptr [ebp - 0x88] 
005dd9af  sub esp, 0x10 
005dd9b2  mov edx, esp 
005dd9b4  mov dword ptr [edx], ecx 
005dd9b6  mov ecx, dword ptr [ebp - 0x84] 
005dd9bc  mov dword ptr [edx + 4], ecx 
005dd9bf  mov ecx, dword ptr [ebp - 0x80] 
005dd9c2  mov dword ptr [edx + 8], ecx 
005dd9c5  mov ecx, dword ptr [ebp - 0x7c] 
005dd9c8  push 2 
005dd9ca  push 5 
005dd9cc  mov dword ptr [edx + 0xc], ecx 
005dd9cf  mov edx, dword ptr [eax] 
005dd9d1  push eax 
005dd9d2  call dword ptr [edx + 0x34c] 
005dd9d8  push eax 
005dd9d9  lea eax, [ebp - 0x30] 
005dd9dc  push eax 
005dd9dd  call edi 
005dd9df  mov ebx, dword ptr [0x5ea2e4] 
005dd9e5  push eax 
005dd9e6  call ebx 
005dd9e8  add esp, 0x2c 
005dd9eb  lea ecx, [ebp - 0x30] 
005dd9ee  call dword ptr [0x5ea514] __vbaFreeObj
005dd9f4  mov eax, 2 
005dd9f9  mov dword ptr [ebp - 0x78], eax 
005dd9fc  mov dword ptr [ebp - 0x88], eax 
005dda02  mov eax, dword ptr [0x5e0588] 
005dda07  test eax, eax 
005dda09  mov dword ptr [ebp - 0x70], 5 
005dda10  mov dword ptr [ebp - 0x80], 1 
005dda17  jne 0x5dda2e 
005dda19  push 0x5e0588 
005dda1e  push 0x4090f8 
005dda23  call dword ptr [0x5ea460] __vbaNew2
005dda29  mov eax, dword ptr [0x5e0588] 
005dda2e  mov edx, dword ptr [ebp - 0x78] 
005dda31  sub esp, 0x10 
005dda34  mov ecx, esp 
005dda36  mov dword ptr [ecx], edx 
005dda38  mov edx, dword ptr [ebp - 0x74] 
005dda3b  mov dword ptr [ecx + 4], edx 
005dda3e  mov edx, dword ptr [ebp - 0x70] 
005dda41  mov dword ptr [ecx + 8], edx 
005dda44  mov edx, dword ptr [ebp - 0x6c] 
005dda47  mov dword ptr [ecx + 0xc], edx 
005dda4a  mov edx, dword ptr [ebp - 0x88] 
005dda50  sub esp, 0x10 
005dda53  mov ecx, esp 
005dda55  mov dword ptr [ecx], edx 
005dda57  mov edx, dword ptr [ebp - 0x84] 
005dda5d  mov dword ptr [ecx + 4], edx 
005dda60  mov edx, dword ptr [ebp - 0x80] 
005dda63  mov dword ptr [ecx + 8], edx 
005dda66  mov edx, dword ptr [ebp - 0x7c] 
005dda69  push 2 
005dda6b  push 5 
005dda6d  mov dword ptr [ecx + 0xc], edx 
005dda70  mov ecx, dword ptr [eax] 
005dda72  push eax 
005dda73  call dword ptr [ecx + 0x34c] 
005dda79  push eax 
005dda7a  lea edx, [ebp - 0x30] 
005dda7d  push edx 
005dda7e  call edi 
005dda80  push eax 
005dda81  call ebx 
005dda83  add esp, 0x2c 
005dda86  lea ecx, [ebp - 0x30] 
005dda89  call dword ptr [0x5ea514] __vbaFreeObj
005dda8f  jmp 0x5de797 
005dda94  mov eax, dword ptr [ebp - 0xc0] 
005dda9a  push eax 
005dda9b  push 0x5a 
005dda9d  call dword ptr [0x5ea2b8] __vbaStrI2
005ddaa3  mov edx, eax 
005ddaa5  lea ecx, [ebp - 0x28] 
005ddaa8  call ebx 
005ddaaa  push eax 
005ddaab  call dword ptr [0x5ea3bc] __vbaStrCmp
005ddab1  neg eax 
005ddab3  sbb eax, eax 
005ddab5  inc eax 
005ddab6  neg eax 
005ddab8  lea ecx, [ebp - 0x28] 
005ddabb  mov dword ptr [ebp - 0x9c], eax 
005ddac1  call dword ptr [0x5ea510] __vbaFreeStr
005ddac7  cmp word ptr [ebp - 0x9c], 0 
005ddacf  je 0x5ddbf3 
005ddad5  mov ecx, dword ptr [esi] 
005ddad7  push esi 
005ddad8  call dword ptr [ecx + 0x308] 
005ddade  push eax 
005ddadf  lea edx, [ebp - 0x40] 
005ddae2  push edx 
005ddae3  call edi 
005ddae5  mov ebx, dword ptr [eax] 
005ddae7  mov dword ptr [ebp - 0xb0], eax 
005ddaed  lea eax, [ebp - 0x44] 
005ddaf0  push eax 
005ddaf1  lea ecx, [ebp - 0x24] 
005ddaf4  push ecx 
005ddaf5  call dword ptr [0x5ea450] __vbaI2Var
005ddafb  mov dword ptr [ebp - 0x130], ebx 
005ddb01  mov ebx, dword ptr [ebp - 0xb0] 
005ddb07  mov edx, dword ptr [ebp - 0x130] 
005ddb0d  push eax 
005ddb0e  push ebx 
005ddb0f  call dword ptr [edx + 0x40] 
005ddb12  test eax, eax 
005ddb14  jge 0x5ddb25 
005ddb16  push 0x40 
005ddb18  push 0x40dadc 
005ddb1d  push ebx 
005ddb1e  push eax 
005ddb1f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddb25  mov eax, dword ptr [ebp - 0x44] 
005ddb28  mov ecx, dword ptr [esi] 
005ddb2a  push 0x40c928 
005ddb2f  push 0 
005ddb31  push 4 
005ddb33  push esi 
005ddb34  mov dword ptr [ebp - 0xb8], eax 
005ddb3a  call dword ptr [ecx + 0x320] 
005ddb40  push eax 
005ddb41  lea edx, [ebp - 0x30] 
005ddb44  push edx 
005ddb45  call edi 
005ddb47  push eax 
005ddb48  lea eax, [ebp - 0x58] 
005ddb4b  push eax 
005ddb4c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ddb52  add esp, 0x10 
005ddb55  push eax 
005ddb56  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ddb5c  push eax 
005ddb5d  lea ecx, [ebp - 0x34] 
005ddb60  push ecx 
005ddb61  call edi 
005ddb63  mov ebx, eax 
005ddb65  lea eax, [ebp - 0x38] 
005ddb68  push eax 
005ddb69  lea ecx, [ebp - 0x68] 
005ddb6c  push ecx 
005ddb6d  mov dword ptr [ebp - 0x60], 6 
005ddb74  mov dword ptr [ebp - 0x68], 2 
005ddb7b  mov edx, dword ptr [ebx] 
005ddb7d  push ebx 
005ddb7e  call dword ptr [edx + 0x24] 
005ddb81  test eax, eax 
005ddb83  jge 0x5ddb94 
005ddb85  push 0x24 
005ddb87  push 0x40c928 
005ddb8c  push ebx 
005ddb8d  push eax 
005ddb8e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddb94  mov eax, dword ptr [ebp - 0x38] 
005ddb97  mov edx, dword ptr [eax] 
005ddb99  lea ecx, [ebp - 0x3c] 
005ddb9c  push ecx 
005ddb9d  push eax 
005ddb9e  mov ebx, eax 
005ddba0  call dword ptr [edx + 0x34] 
005ddba3  test eax, eax 
005ddba5  jge 0x5ddbb6 
005ddba7  push 0x34 
005ddba9  push 0x40c970 
005ddbae  push ebx 
005ddbaf  push eax 
005ddbb0  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddbb6  mov eax, dword ptr [ebp - 0x3c] 
005ddbb9  mov edx, dword ptr [ebp - 0xb8] 
005ddbbf  push eax 
005ddbc0  lea eax, [ebp - 0x48] 
005ddbc3  mov dword ptr [ebp - 0x3c], 0 
005ddbca  mov ebx, dword ptr [edx] 
005ddbcc  push eax 
005ddbcd  call edi 
005ddbcf  mov dword ptr [ebp - 0x134], ebx 
005ddbd5  mov ebx, dword ptr [ebp - 0xb8] 
005ddbdb  mov ecx, dword ptr [ebp - 0x134] 
005ddbe1  push eax 
005ddbe2  push ebx 
005ddbe3  call dword ptr [ecx + 0x5c] 
005ddbe6  test eax, eax 
005ddbe8  jge 0x5de761 
005ddbee  jmp 0x5de752 
005ddbf3  mov ecx, dword ptr [ebp - 0xc0] 
005ddbf9  push ecx 
005ddbfa  push 0x50 
005ddbfc  call dword ptr [0x5ea2b8] __vbaStrI2
005ddc02  mov edx, eax 
005ddc04  lea ecx, [ebp - 0x28] 
005ddc07  call ebx 
005ddc09  push eax 
005ddc0a  call dword ptr [0x5ea3bc] __vbaStrCmp
005ddc10  neg eax 
005ddc12  sbb eax, eax 
005ddc14  inc eax 
005ddc15  neg eax 
005ddc17  lea ecx, [ebp - 0x28] 
005ddc1a  mov dword ptr [ebp - 0x9c], eax 
005ddc20  call dword ptr [0x5ea510] __vbaFreeStr
005ddc26  cmp word ptr [ebp - 0x9c], 0 
005ddc2e  je 0x5ddd52 
005ddc34  mov edx, dword ptr [esi] 
005ddc36  push esi 
005ddc37  call dword ptr [edx + 0x308] 
005ddc3d  push eax 
005ddc3e  lea eax, [ebp - 0x40] 
005ddc41  push eax 
005ddc42  call edi 
005ddc44  mov ebx, dword ptr [eax] 
005ddc46  lea ecx, [ebp - 0x44] 
005ddc49  push ecx 
005ddc4a  lea edx, [ebp - 0x24] 
005ddc4d  push edx 
005ddc4e  mov dword ptr [ebp - 0xb0], eax 
005ddc54  call dword ptr [0x5ea450] __vbaI2Var
005ddc5a  mov dword ptr [ebp - 0x138], ebx 
005ddc60  mov ebx, dword ptr [ebp - 0xb0] 
005ddc66  push eax 
005ddc67  mov eax, dword ptr [ebp - 0x138] 
005ddc6d  push ebx 
005ddc6e  call dword ptr [eax + 0x40] 
005ddc71  test eax, eax 
005ddc73  jge 0x5ddc84 
005ddc75  push 0x40 
005ddc77  push 0x40dadc 
005ddc7c  push ebx 
005ddc7d  push eax 
005ddc7e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddc84  mov ecx, dword ptr [ebp - 0x44] 
005ddc87  mov edx, dword ptr [esi] 
005ddc89  push 0x40c928 
005ddc8e  push 0 
005ddc90  push 4 
005ddc92  push esi 
005ddc93  mov dword ptr [ebp - 0xb8], ecx 
005ddc99  call dword ptr [edx + 0x320] 
005ddc9f  push eax 
005ddca0  lea eax, [ebp - 0x30] 
005ddca3  push eax 
005ddca4  call edi 
005ddca6  push eax 
005ddca7  lea ecx, [ebp - 0x58] 
005ddcaa  push ecx 
005ddcab  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ddcb1  add esp, 0x10 
005ddcb4  push eax 
005ddcb5  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ddcbb  push eax 
005ddcbc  lea edx, [ebp - 0x34] 
005ddcbf  push edx 
005ddcc0  call edi 
005ddcc2  lea ecx, [ebp - 0x38] 
005ddcc5  push ecx 
005ddcc6  lea edx, [ebp - 0x68] 
005ddcc9  mov ebx, eax 
005ddccb  push edx 
005ddccc  mov dword ptr [ebp - 0x60], 7 
005ddcd3  mov dword ptr [ebp - 0x68], 2 
005ddcda  mov eax, dword ptr [ebx] 
005ddcdc  push ebx 
005ddcdd  call dword ptr [eax + 0x24] 
005ddce0  test eax, eax 
005ddce2  jge 0x5ddcf3 
005ddce4  push 0x24 
005ddce6  push 0x40c928 
005ddceb  push ebx 
005ddcec  push eax 
005ddced  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddcf3  mov eax, dword ptr [ebp - 0x38] 
005ddcf6  mov ecx, dword ptr [eax] 
005ddcf8  lea edx, [ebp - 0x3c] 
005ddcfb  push edx 
005ddcfc  push eax 
005ddcfd  mov ebx, eax 
005ddcff  call dword ptr [ecx + 0x34] 
005ddd02  test eax, eax 
005ddd04  jge 0x5ddd15 
005ddd06  push 0x34 
005ddd08  push 0x40c970 
005ddd0d  push ebx 
005ddd0e  push eax 
005ddd0f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddd15  mov eax, dword ptr [ebp - 0x3c] 
005ddd18  mov ecx, dword ptr [ebp - 0xb8] 
005ddd1e  push eax 
005ddd1f  lea edx, [ebp - 0x48] 
005ddd22  mov dword ptr [ebp - 0x3c], 0 
005ddd29  mov ebx, dword ptr [ecx] 
005ddd2b  push edx 
005ddd2c  call edi 
005ddd2e  push eax 
005ddd2f  mov dword ptr [ebp - 0x13c], ebx 
005ddd35  mov ebx, dword ptr [ebp - 0xb8] 
005ddd3b  mov eax, dword ptr [ebp - 0x13c] 
005ddd41  push ebx 
005ddd42  call dword ptr [eax + 0x5c] 
005ddd45  test eax, eax 
005ddd47  jge 0x5de5cc 
005ddd4d  jmp 0x5de5bd 
005ddd52  mov eax, dword ptr [ebp - 0xc0] 
005ddd58  push eax 
005ddd59  push 0x46 
005ddd5b  call dword ptr [0x5ea2b8] __vbaStrI2
005ddd61  mov edx, eax 
005ddd63  lea ecx, [ebp - 0x28] 
005ddd66  call ebx 
005ddd68  push eax 
005ddd69  call dword ptr [0x5ea3bc] __vbaStrCmp
005ddd6f  neg eax 
005ddd71  sbb eax, eax 
005ddd73  inc eax 
005ddd74  neg eax 
005ddd76  lea ecx, [ebp - 0x28] 
005ddd79  mov dword ptr [ebp - 0x9c], eax 
005ddd7f  call dword ptr [0x5ea510] __vbaFreeStr
005ddd85  cmp word ptr [ebp - 0x9c], 0 
005ddd8d  je 0x5ddeb1 
005ddd93  mov ecx, dword ptr [esi] 
005ddd95  push esi 
005ddd96  call dword ptr [ecx + 0x308] 
005ddd9c  push eax 
005ddd9d  lea edx, [ebp - 0x40] 
005ddda0  push edx 
005ddda1  call edi 
005ddda3  mov ebx, dword ptr [eax] 
005ddda5  mov dword ptr [ebp - 0xb0], eax 
005dddab  lea eax, [ebp - 0x44] 
005dddae  push eax 
005dddaf  lea ecx, [ebp - 0x24] 
005dddb2  push ecx 
005dddb3  call dword ptr [0x5ea450] __vbaI2Var
005dddb9  mov dword ptr [ebp - 0x140], ebx 
005dddbf  mov ebx, dword ptr [ebp - 0xb0] 
005dddc5  mov edx, dword ptr [ebp - 0x140] 
005dddcb  push eax 
005dddcc  push ebx 
005dddcd  call dword ptr [edx + 0x40] 
005dddd0  test eax, eax 
005dddd2  jge 0x5ddde3 
005dddd4  push 0x40 
005dddd6  push 0x40dadc 
005ddddb  push ebx 
005ddddc  push eax 
005ddddd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddde3  mov eax, dword ptr [ebp - 0x44] 
005ddde6  mov ecx, dword ptr [esi] 
005ddde8  push 0x40c928 
005ddded  push 0 
005dddef  push 4 
005dddf1  push esi 
005dddf2  mov dword ptr [ebp - 0xb8], eax 
005dddf8  call dword ptr [ecx + 0x320] 
005dddfe  push eax 
005dddff  lea edx, [ebp - 0x30] 
005dde02  push edx 
005dde03  call edi 
005dde05  push eax 
005dde06  lea eax, [ebp - 0x58] 
005dde09  push eax 
005dde0a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005dde10  add esp, 0x10 
005dde13  push eax 
005dde14  call dword ptr [0x5ea3d4] __vbaCastObjVar
005dde1a  push eax 
005dde1b  lea ecx, [ebp - 0x34] 
005dde1e  push ecx 
005dde1f  call edi 
005dde21  mov ebx, eax 
005dde23  lea eax, [ebp - 0x38] 
005dde26  push eax 
005dde27  lea ecx, [ebp - 0x68] 
005dde2a  push ecx 
005dde2b  mov dword ptr [ebp - 0x60], 8 
005dde32  mov dword ptr [ebp - 0x68], 2 
005dde39  mov edx, dword ptr [ebx] 
005dde3b  push ebx 
005dde3c  call dword ptr [edx + 0x24] 
005dde3f  test eax, eax 
005dde41  jge 0x5dde52 
005dde43  push 0x24 
005dde45  push 0x40c928 
005dde4a  push ebx 
005dde4b  push eax 
005dde4c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dde52  mov eax, dword ptr [ebp - 0x38] 
005dde55  mov edx, dword ptr [eax] 
005dde57  lea ecx, [ebp - 0x3c] 
005dde5a  push ecx 
005dde5b  push eax 
005dde5c  mov ebx, eax 
005dde5e  call dword ptr [edx + 0x34] 
005dde61  test eax, eax 
005dde63  jge 0x5dde74 
005dde65  push 0x34 
005dde67  push 0x40c970 
005dde6c  push ebx 
005dde6d  push eax 
005dde6e  call dword ptr [0x5ea324] __vbaHresultCheckObj
005dde74  mov eax, dword ptr [ebp - 0x3c] 
005dde77  mov edx, dword ptr [ebp - 0xb8] 
005dde7d  push eax 
005dde7e  lea eax, [ebp - 0x48] 
005dde81  mov dword ptr [ebp - 0x3c], 0 
005dde88  mov ebx, dword ptr [edx] 
005dde8a  push eax 
005dde8b  call edi 
005dde8d  mov dword ptr [ebp - 0x144], ebx 
005dde93  mov ebx, dword ptr [ebp - 0xb8] 
005dde99  mov ecx, dword ptr [ebp - 0x144] 
005dde9f  push eax 
005ddea0  push ebx 
005ddea1  call dword ptr [ecx + 0x5c] 
005ddea4  test eax, eax 
005ddea6  jge 0x5de761 
005ddeac  jmp 0x5de752 
005ddeb1  mov ecx, dword ptr [ebp - 0xc0] 
005ddeb7  push ecx 
005ddeb8  push 0x3c 
005ddeba  call dword ptr [0x5ea2b8] __vbaStrI2
005ddec0  mov edx, eax 
005ddec2  lea ecx, [ebp - 0x28] 
005ddec5  call ebx 
005ddec7  push eax 
005ddec8  call dword ptr [0x5ea3bc] __vbaStrCmp
005ddece  neg eax 
005dded0  sbb eax, eax 
005dded2  inc eax 
005dded3  neg eax 
005dded5  lea ecx, [ebp - 0x28] 
005dded8  mov dword ptr [ebp - 0x9c], eax 
005ddede  call dword ptr [0x5ea510] __vbaFreeStr
005ddee4  cmp word ptr [ebp - 0x9c], 0 
005ddeec  je 0x5de010 
005ddef2  mov edx, dword ptr [esi] 
005ddef4  push esi 
005ddef5  call dword ptr [edx + 0x308] 
005ddefb  push eax 
005ddefc  lea eax, [ebp - 0x40] 
005ddeff  push eax 
005ddf00  call edi 
005ddf02  mov ebx, dword ptr [eax] 
005ddf04  lea ecx, [ebp - 0x44] 
005ddf07  push ecx 
005ddf08  lea edx, [ebp - 0x24] 
005ddf0b  push edx 
005ddf0c  mov dword ptr [ebp - 0xb0], eax 
005ddf12  call dword ptr [0x5ea450] __vbaI2Var
005ddf18  mov dword ptr [ebp - 0x148], ebx 
005ddf1e  mov ebx, dword ptr [ebp - 0xb0] 
005ddf24  push eax 
005ddf25  mov eax, dword ptr [ebp - 0x148] 
005ddf2b  push ebx 
005ddf2c  call dword ptr [eax + 0x40] 
005ddf2f  test eax, eax 
005ddf31  jge 0x5ddf42 
005ddf33  push 0x40 
005ddf35  push 0x40dadc 
005ddf3a  push ebx 
005ddf3b  push eax 
005ddf3c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddf42  mov ecx, dword ptr [ebp - 0x44] 
005ddf45  mov edx, dword ptr [esi] 
005ddf47  push 0x40c928 
005ddf4c  push 0 
005ddf4e  push 4 
005ddf50  push esi 
005ddf51  mov dword ptr [ebp - 0xb8], ecx 
005ddf57  call dword ptr [edx + 0x320] 
005ddf5d  push eax 
005ddf5e  lea eax, [ebp - 0x30] 
005ddf61  push eax 
005ddf62  call edi 
005ddf64  push eax 
005ddf65  lea ecx, [ebp - 0x58] 
005ddf68  push ecx 
005ddf69  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005ddf6f  add esp, 0x10 
005ddf72  push eax 
005ddf73  call dword ptr [0x5ea3d4] __vbaCastObjVar
005ddf79  push eax 
005ddf7a  lea edx, [ebp - 0x34] 
005ddf7d  push edx 
005ddf7e  call edi 
005ddf80  lea ecx, [ebp - 0x38] 
005ddf83  push ecx 
005ddf84  lea edx, [ebp - 0x68] 
005ddf87  mov ebx, eax 
005ddf89  push edx 
005ddf8a  mov dword ptr [ebp - 0x60], 9 
005ddf91  mov dword ptr [ebp - 0x68], 2 
005ddf98  mov eax, dword ptr [ebx] 
005ddf9a  push ebx 
005ddf9b  call dword ptr [eax + 0x24] 
005ddf9e  test eax, eax 
005ddfa0  jge 0x5ddfb1 
005ddfa2  push 0x24 
005ddfa4  push 0x40c928 
005ddfa9  push ebx 
005ddfaa  push eax 
005ddfab  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddfb1  mov eax, dword ptr [ebp - 0x38] 
005ddfb4  mov ecx, dword ptr [eax] 
005ddfb6  lea edx, [ebp - 0x3c] 
005ddfb9  push edx 
005ddfba  push eax 
005ddfbb  mov ebx, eax 
005ddfbd  call dword ptr [ecx + 0x34] 
005ddfc0  test eax, eax 
005ddfc2  jge 0x5ddfd3 
005ddfc4  push 0x34 
005ddfc6  push 0x40c970 
005ddfcb  push ebx 
005ddfcc  push eax 
005ddfcd  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ddfd3  mov eax, dword ptr [ebp - 0x3c] 
005ddfd6  mov ecx, dword ptr [ebp - 0xb8] 
005ddfdc  push eax 
005ddfdd  lea edx, [ebp - 0x48] 
005ddfe0  mov dword ptr [ebp - 0x3c], 0 
005ddfe7  mov ebx, dword ptr [ecx] 
005ddfe9  push edx 
005ddfea  call edi 
005ddfec  push eax 
005ddfed  mov dword ptr [ebp - 0x14c], ebx 
005ddff3  mov ebx, dword ptr [ebp - 0xb8] 
005ddff9  mov eax, dword ptr [ebp - 0x14c] 
005ddfff  push ebx 
005de000  call dword ptr [eax + 0x5c] 
005de003  test eax, eax 
005de005  jge 0x5de5cc 
005de00b  jmp 0x5de5bd 
005de010  mov eax, dword ptr [ebp - 0xc0] 
005de016  push eax 
005de017  push 0x32 
005de019  call dword ptr [0x5ea2b8] __vbaStrI2
005de01f  mov edx, eax 
005de021  lea ecx, [ebp - 0x28] 
005de024  call ebx 
005de026  push eax 
005de027  call dword ptr [0x5ea3bc] __vbaStrCmp
005de02d  neg eax 
005de02f  sbb eax, eax 
005de031  inc eax 
005de032  neg eax 
005de034  lea ecx, [ebp - 0x28] 
005de037  mov dword ptr [ebp - 0x9c], eax 
005de03d  call dword ptr [0x5ea510] __vbaFreeStr
005de043  cmp word ptr [ebp - 0x9c], 0 
005de04b  je 0x5de16f 
005de051  mov ecx, dword ptr [esi] 
005de053  push esi 
005de054  call dword ptr [ecx + 0x308] 
005de05a  push eax 
005de05b  lea edx, [ebp - 0x40] 
005de05e  push edx 
005de05f  call edi 
005de061  mov ebx, dword ptr [eax] 
005de063  mov dword ptr [ebp - 0xb0], eax 
005de069  lea eax, [ebp - 0x44] 
005de06c  push eax 
005de06d  lea ecx, [ebp - 0x24] 
005de070  push ecx 
005de071  call dword ptr [0x5ea450] __vbaI2Var
005de077  mov dword ptr [ebp - 0x150], ebx 
005de07d  mov ebx, dword ptr [ebp - 0xb0] 
005de083  mov edx, dword ptr [ebp - 0x150] 
005de089  push eax 
005de08a  push ebx 
005de08b  call dword ptr [edx + 0x40] 
005de08e  test eax, eax 
005de090  jge 0x5de0a1 
005de092  push 0x40 
005de094  push 0x40dadc 
005de099  push ebx 
005de09a  push eax 
005de09b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de0a1  mov eax, dword ptr [ebp - 0x44] 
005de0a4  mov ecx, dword ptr [esi] 
005de0a6  push 0x40c928 
005de0ab  push 0 
005de0ad  push 4 
005de0af  push esi 
005de0b0  mov dword ptr [ebp - 0xb8], eax 
005de0b6  call dword ptr [ecx + 0x320] 
005de0bc  push eax 
005de0bd  lea edx, [ebp - 0x30] 
005de0c0  push edx 
005de0c1  call edi 
005de0c3  push eax 
005de0c4  lea eax, [ebp - 0x58] 
005de0c7  push eax 
005de0c8  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005de0ce  add esp, 0x10 
005de0d1  push eax 
005de0d2  call dword ptr [0x5ea3d4] __vbaCastObjVar
005de0d8  push eax 
005de0d9  lea ecx, [ebp - 0x34] 
005de0dc  push ecx 
005de0dd  call edi 
005de0df  mov ebx, eax 
005de0e1  lea eax, [ebp - 0x38] 
005de0e4  push eax 
005de0e5  lea ecx, [ebp - 0x68] 
005de0e8  push ecx 
005de0e9  mov dword ptr [ebp - 0x60], 0xa 
005de0f0  mov dword ptr [ebp - 0x68], 2 
005de0f7  mov edx, dword ptr [ebx] 
005de0f9  push ebx 
005de0fa  call dword ptr [edx + 0x24] 
005de0fd  test eax, eax 
005de0ff  jge 0x5de110 
005de101  push 0x24 
005de103  push 0x40c928 
005de108  push ebx 
005de109  push eax 
005de10a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de110  mov eax, dword ptr [ebp - 0x38] 
005de113  mov edx, dword ptr [eax] 
005de115  lea ecx, [ebp - 0x3c] 
005de118  push ecx 
005de119  push eax 
005de11a  mov ebx, eax 
005de11c  call dword ptr [edx + 0x34] 
005de11f  test eax, eax 
005de121  jge 0x5de132 
005de123  push 0x34 
005de125  push 0x40c970 
005de12a  push ebx 
005de12b  push eax 
005de12c  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de132  mov eax, dword ptr [ebp - 0x3c] 
005de135  mov edx, dword ptr [ebp - 0xb8] 
005de13b  push eax 
005de13c  lea eax, [ebp - 0x48] 
005de13f  mov dword ptr [ebp - 0x3c], 0 
005de146  mov ebx, dword ptr [edx] 
005de148  push eax 
005de149  call edi 
005de14b  mov dword ptr [ebp - 0x154], ebx 
005de151  mov ebx, dword ptr [ebp - 0xb8] 
005de157  mov ecx, dword ptr [ebp - 0x154] 
005de15d  push eax 
005de15e  push ebx 
005de15f  call dword ptr [ecx + 0x5c] 
005de162  test eax, eax 
005de164  jge 0x5de761 
005de16a  jmp 0x5de752 
005de16f  mov ecx, dword ptr [ebp - 0xc0] 
005de175  push ecx 
005de176  push 0x28 
005de178  call dword ptr [0x5ea2b8] __vbaStrI2
005de17e  mov edx, eax 
005de180  lea ecx, [ebp - 0x28] 
005de183  call ebx 
005de185  push eax 
005de186  call dword ptr [0x5ea3bc] __vbaStrCmp
005de18c  neg eax 
005de18e  sbb eax, eax 
005de190  inc eax 
005de191  neg eax 
005de193  lea ecx, [ebp - 0x28] 
005de196  mov dword ptr [ebp - 0x9c], eax 
005de19c  call dword ptr [0x5ea510] __vbaFreeStr
005de1a2  cmp word ptr [ebp - 0x9c], 0 
005de1aa  je 0x5de308 
005de1b0  mov edx, dword ptr [esi] 
005de1b2  push esi 
005de1b3  call dword ptr [edx + 0x308] 
005de1b9  push eax 
005de1ba  lea eax, [ebp - 0x40] 
005de1bd  push eax 
005de1be  call edi 
005de1c0  mov ebx, dword ptr [eax] 
005de1c2  lea ecx, [ebp - 0x44] 
005de1c5  push ecx 
005de1c6  lea edx, [ebp - 0x24] 
005de1c9  push edx 
005de1ca  mov dword ptr [ebp - 0xb0], eax 
005de1d0  call dword ptr [0x5ea450] __vbaI2Var
005de1d6  mov dword ptr [ebp - 0x158], ebx 
005de1dc  mov ebx, dword ptr [ebp - 0xb0] 
005de1e2  push eax 
005de1e3  mov eax, dword ptr [ebp - 0x158] 
005de1e9  push ebx 
005de1ea  call dword ptr [eax + 0x40] 
005de1ed  test eax, eax 
005de1ef  jge 0x5de200 
005de1f1  push 0x40 
005de1f3  push 0x40dadc 
005de1f8  push ebx 
005de1f9  push eax 
005de1fa  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de200  mov ecx, dword ptr [ebp - 0x44] 
005de203  mov edx, dword ptr [esi] 
005de205  push 0x40c928 
005de20a  push 0 
005de20c  push 4 
005de20e  push esi 
005de20f  mov dword ptr [ebp - 0xb8], ecx 
005de215  call dword ptr [edx + 0x320] 
005de21b  push eax 
005de21c  lea eax, [ebp - 0x30] 
005de21f  push eax 
005de220  call edi 
005de222  push eax 
005de223  lea ecx, [ebp - 0x58] 
005de226  push ecx 
005de227  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005de22d  add esp, 0x10 
005de230  push eax 
005de231  call dword ptr [0x5ea3d4] __vbaCastObjVar
005de237  push eax 
005de238  lea edx, [ebp - 0x34] 
005de23b  push edx 
005de23c  call edi 
005de23e  lea ecx, [ebp - 0x38] 
005de241  push ecx 
005de242  lea edx, [ebp - 0x68] 
005de245  mov ebx, eax 
005de247  push edx 
005de248  mov dword ptr [ebp - 0x60], 0xb 
005de24f  mov dword ptr [ebp - 0x68], 2 
005de256  mov eax, dword ptr [ebx] 
005de258  push ebx 
005de259  call dword ptr [eax + 0x24] 
005de25c  test eax, eax 
005de25e  jge 0x5de26f 
005de260  push 0x24 
005de262  push 0x40c928 
005de267  push ebx 
005de268  push eax 
005de269  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de26f  mov eax, dword ptr [ebp - 0x38] 
005de272  mov ecx, dword ptr [eax] 
005de274  lea edx, [ebp - 0x3c] 
005de277  push edx 
005de278  push eax 
005de279  mov ebx, eax 
005de27b  call dword ptr [ecx + 0x34] 
005de27e  test eax, eax 
005de280  jge 0x5de291 
005de282  push 0x34 
005de284  push 0x40c970 
005de289  push ebx 
005de28a  push eax 
005de28b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de291  mov eax, dword ptr [ebp - 0x3c] 
005de294  mov ecx, dword ptr [ebp - 0xb8] 
005de29a  push eax 
005de29b  lea edx, [ebp - 0x48] 
005de29e  mov dword ptr [ebp - 0x3c], 0 
005de2a5  mov ebx, dword ptr [ecx] 
005de2a7  push edx 
005de2a8  call edi 
005de2aa  push eax 
005de2ab  mov dword ptr [ebp - 0x15c], ebx 
005de2b1  mov ebx, dword ptr [ebp - 0xb8] 
005de2b7  mov eax, dword ptr [ebp - 0x15c] 
005de2bd  push ebx 
005de2be  call dword ptr [eax + 0x5c] 
005de2c1  test eax, eax 
005de2c3  jge 0x5de5cc 
005de2c9  push 0x5c 
005de2cb  push 0x40c980 
005de2d0  push ebx 
005de2d1  push eax 
005de2d2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de2d8  lea ecx, [ebp - 0x44] 
005de2db  push ecx 
005de2dc  lea edx, [ebp - 0x48] 
005de2df  push edx 
005de2e0  lea eax, [ebp - 0x40] 
005de2e3  push eax 
005de2e4  lea ecx, [ebp - 0x38] 
005de2e7  push ecx 
005de2e8  lea edx, [ebp - 0x34] 
005de2eb  push edx 
005de2ec  lea eax, [ebp - 0x30] 
005de2ef  push eax 
005de2f0  push 6 
005de2f2  call dword ptr [0x5ea300] __vbaFreeObjList
005de2f8  add esp, 0x1c 
005de2fb  lea ecx, [ebp - 0x68] 
005de2fe  push ecx 
005de2ff  lea edx, [ebp - 0x58] 
005de302  push edx 
005de303  jmp 0x5de78c 
005de308  mov eax, dword ptr [ebp - 0xc0] 
005de30e  push eax 
005de30f  push 0x1e 
005de311  call dword ptr [0x5ea2b8] __vbaStrI2
005de317  mov edx, eax 
005de319  lea ecx, [ebp - 0x28] 
005de31c  call ebx 
005de31e  push eax 
005de31f  call dword ptr [0x5ea3bc] __vbaStrCmp
005de325  neg eax 
005de327  sbb eax, eax 
005de329  inc eax 
005de32a  neg eax 
005de32c  lea ecx, [ebp - 0x28] 
005de32f  mov dword ptr [ebp - 0x9c], eax 
005de335  call dword ptr [0x5ea510] __vbaFreeStr
005de33b  cmp word ptr [ebp - 0x9c], 0 
005de343  je 0x5de467 
005de349  mov ecx, dword ptr [esi] 
005de34b  push esi 
005de34c  call dword ptr [ecx + 0x308] 
005de352  push eax 
005de353  lea edx, [ebp - 0x40] 
005de356  push edx 
005de357  call edi 
005de359  mov ebx, dword ptr [eax] 
005de35b  mov dword ptr [ebp - 0xb0], eax 
005de361  lea eax, [ebp - 0x44] 
005de364  push eax 
005de365  lea ecx, [ebp - 0x24] 
005de368  push ecx 
005de369  call dword ptr [0x5ea450] __vbaI2Var
005de36f  mov dword ptr [ebp - 0x160], ebx 
005de375  mov ebx, dword ptr [ebp - 0xb0] 
005de37b  mov edx, dword ptr [ebp - 0x160] 
005de381  push eax 
005de382  push ebx 
005de383  call dword ptr [edx + 0x40] 
005de386  test eax, eax 
005de388  jge 0x5de399 
005de38a  push 0x40 
005de38c  push 0x40dadc 
005de391  push ebx 
005de392  push eax 
005de393  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de399  mov eax, dword ptr [ebp - 0x44] 
005de39c  mov ecx, dword ptr [esi] 
005de39e  push 0x40c928 
005de3a3  push 0 
005de3a5  push 4 
005de3a7  push esi 
005de3a8  mov dword ptr [ebp - 0xb8], eax 
005de3ae  call dword ptr [ecx + 0x320] 
005de3b4  push eax 
005de3b5  lea edx, [ebp - 0x30] 
005de3b8  push edx 
005de3b9  call edi 
005de3bb  push eax 
005de3bc  lea eax, [ebp - 0x58] 
005de3bf  push eax 
005de3c0  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005de3c6  add esp, 0x10 
005de3c9  push eax 
005de3ca  call dword ptr [0x5ea3d4] __vbaCastObjVar
005de3d0  push eax 
005de3d1  lea ecx, [ebp - 0x34] 
005de3d4  push ecx 
005de3d5  call edi 
005de3d7  mov ebx, eax 
005de3d9  lea eax, [ebp - 0x38] 
005de3dc  push eax 
005de3dd  lea ecx, [ebp - 0x68] 
005de3e0  push ecx 
005de3e1  mov dword ptr [ebp - 0x60], 0xc 
005de3e8  mov dword ptr [ebp - 0x68], 2 
005de3ef  mov edx, dword ptr [ebx] 
005de3f1  push ebx 
005de3f2  call dword ptr [edx + 0x24] 
005de3f5  test eax, eax 
005de3f7  jge 0x5de408 
005de3f9  push 0x24 
005de3fb  push 0x40c928 
005de400  push ebx 
005de401  push eax 
005de402  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de408  mov eax, dword ptr [ebp - 0x38] 
005de40b  mov edx, dword ptr [eax] 
005de40d  lea ecx, [ebp - 0x3c] 
005de410  push ecx 
005de411  push eax 
005de412  mov ebx, eax 
005de414  call dword ptr [edx + 0x34] 
005de417  test eax, eax 
005de419  jge 0x5de42a 
005de41b  push 0x34 
005de41d  push 0x40c970 
005de422  push ebx 
005de423  push eax 
005de424  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de42a  mov eax, dword ptr [ebp - 0x3c] 
005de42d  mov edx, dword ptr [ebp - 0xb8] 
005de433  push eax 
005de434  lea eax, [ebp - 0x48] 
005de437  mov dword ptr [ebp - 0x3c], 0 
005de43e  mov ebx, dword ptr [edx] 
005de440  push eax 
005de441  call edi 
005de443  mov dword ptr [ebp - 0x164], ebx 
005de449  mov ebx, dword ptr [ebp - 0xb8] 
005de44f  mov ecx, dword ptr [ebp - 0x164] 
005de455  push eax 
005de456  push ebx 
005de457  call dword ptr [ecx + 0x5c] 
005de45a  test eax, eax 
005de45c  jge 0x5de761 
005de462  jmp 0x5de752 
005de467  mov ecx, dword ptr [ebp - 0xc0] 
005de46d  push ecx 
005de46e  push 0x14 
005de470  call dword ptr [0x5ea2b8] __vbaStrI2
005de476  mov edx, eax 
005de478  lea ecx, [ebp - 0x28] 
005de47b  call ebx 
005de47d  push eax 
005de47e  call dword ptr [0x5ea3bc] __vbaStrCmp
005de484  neg eax 
005de486  sbb eax, eax 
005de488  inc eax 
005de489  neg eax 
005de48b  lea ecx, [ebp - 0x28] 
005de48e  mov dword ptr [ebp - 0x9c], eax 
005de494  call dword ptr [0x5ea510] __vbaFreeStr
005de49a  cmp word ptr [ebp - 0x9c], 0 
005de4a2  je 0x5de5fc 
005de4a8  mov edx, dword ptr [esi] 
005de4aa  push esi 
005de4ab  call dword ptr [edx + 0x308] 
005de4b1  push eax 
005de4b2  lea eax, [ebp - 0x40] 
005de4b5  push eax 
005de4b6  call edi 
005de4b8  mov ebx, dword ptr [eax] 
005de4ba  lea ecx, [ebp - 0x44] 
005de4bd  push ecx 
005de4be  lea edx, [ebp - 0x24] 
005de4c1  push edx 
005de4c2  mov dword ptr [ebp - 0xb0], eax 
005de4c8  call dword ptr [0x5ea450] __vbaI2Var
005de4ce  mov dword ptr [ebp - 0x168], ebx 
005de4d4  mov ebx, dword ptr [ebp - 0xb0] 
005de4da  push eax 
005de4db  mov eax, dword ptr [ebp - 0x168] 
005de4e1  push ebx 
005de4e2  call dword ptr [eax + 0x40] 
005de4e5  test eax, eax 
005de4e7  jge 0x5de4f8 
005de4e9  push 0x40 
005de4eb  push 0x40dadc 
005de4f0  push ebx 
005de4f1  push eax 
005de4f2  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de4f8  mov ecx, dword ptr [ebp - 0x44] 
005de4fb  mov edx, dword ptr [esi] 
005de4fd  push 0x40c928 
005de502  push 0 
005de504  push 4 
005de506  push esi 
005de507  mov dword ptr [ebp - 0xb8], ecx 
005de50d  call dword ptr [edx + 0x320] 
005de513  push eax 
005de514  lea eax, [ebp - 0x30] 
005de517  push eax 
005de518  call edi 
005de51a  push eax 
005de51b  lea ecx, [ebp - 0x58] 
005de51e  push ecx 
005de51f  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005de525  add esp, 0x10 
005de528  push eax 
005de529  call dword ptr [0x5ea3d4] __vbaCastObjVar
005de52f  push eax 
005de530  lea edx, [ebp - 0x34] 
005de533  push edx 
005de534  call edi 
005de536  lea ecx, [ebp - 0x38] 
005de539  push ecx 
005de53a  lea edx, [ebp - 0x68] 
005de53d  mov ebx, eax 
005de53f  push edx 
005de540  mov dword ptr [ebp - 0x60], 0xd 
005de547  mov dword ptr [ebp - 0x68], 2 
005de54e  mov eax, dword ptr [ebx] 
005de550  push ebx 
005de551  call dword ptr [eax + 0x24] 
005de554  test eax, eax 
005de556  jge 0x5de567 
005de558  push 0x24 
005de55a  push 0x40c928 
005de55f  push ebx 
005de560  push eax 
005de561  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de567  mov eax, dword ptr [ebp - 0x38] 
005de56a  mov ecx, dword ptr [eax] 
005de56c  lea edx, [ebp - 0x3c] 
005de56f  push edx 
005de570  push eax 
005de571  mov ebx, eax 
005de573  call dword ptr [ecx + 0x34] 
005de576  test eax, eax 
005de578  jge 0x5de589 
005de57a  push 0x34 
005de57c  push 0x40c970 
005de581  push ebx 
005de582  push eax 
005de583  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de589  mov eax, dword ptr [ebp - 0x3c] 
005de58c  mov ecx, dword ptr [ebp - 0xb8] 
005de592  push eax 
005de593  lea edx, [ebp - 0x48] 
005de596  mov dword ptr [ebp - 0x3c], 0 
005de59d  mov ebx, dword ptr [ecx] 
005de59f  push edx 
005de5a0  call edi 
005de5a2  push eax 
005de5a3  mov dword ptr [ebp - 0x16c], ebx 
005de5a9  mov ebx, dword ptr [ebp - 0xb8] 
005de5af  mov eax, dword ptr [ebp - 0x16c] 
005de5b5  push ebx 
005de5b6  call dword ptr [eax + 0x5c] 
005de5b9  test eax, eax 
005de5bb  jge 0x5de5cc 
005de5bd  push 0x5c 
005de5bf  push 0x40c980 
005de5c4  push ebx 
005de5c5  push eax 
005de5c6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de5cc  lea ecx, [ebp - 0x44] 
005de5cf  push ecx 
005de5d0  lea edx, [ebp - 0x48] 
005de5d3  push edx 
005de5d4  lea eax, [ebp - 0x40] 
005de5d7  push eax 
005de5d8  lea ecx, [ebp - 0x38] 
005de5db  push ecx 
005de5dc  lea edx, [ebp - 0x34] 
005de5df  push edx 
005de5e0  lea eax, [ebp - 0x30] 
005de5e3  push eax 
005de5e4  push 6 
005de5e6  call dword ptr [0x5ea300] __vbaFreeObjList
005de5ec  add esp, 0x1c 
005de5ef  lea ecx, [ebp - 0x68] 
005de5f2  push ecx 
005de5f3  lea edx, [ebp - 0x58] 
005de5f6  push edx 
005de5f7  jmp 0x5de78c 
005de5fc  mov eax, dword ptr [ebp - 0xc0] 
005de602  push eax 
005de603  push 0xa 
005de605  call dword ptr [0x5ea2b8] __vbaStrI2
005de60b  mov edx, eax 
005de60d  lea ecx, [ebp - 0x28] 
005de610  call ebx 
005de612  push eax 
005de613  call dword ptr [0x5ea3bc] __vbaStrCmp
005de619  neg eax 
005de61b  sbb eax, eax 
005de61d  inc eax 
005de61e  neg eax 
005de620  lea ecx, [ebp - 0x28] 
005de623  mov dword ptr [ebp - 0x9c], eax 
005de629  call dword ptr [0x5ea510] __vbaFreeStr
005de62f  cmp word ptr [ebp - 0x9c], 0 
005de637  je 0x5de797 
005de63d  mov ecx, dword ptr [esi] 
005de63f  push esi 
005de640  call dword ptr [ecx + 0x308] 
005de646  push eax 
005de647  lea edx, [ebp - 0x40] 
005de64a  push edx 
005de64b  call edi 
005de64d  mov ebx, dword ptr [eax] 
005de64f  mov dword ptr [ebp - 0xb0], eax 
005de655  lea eax, [ebp - 0x44] 
005de658  push eax 
005de659  lea ecx, [ebp - 0x24] 
005de65c  push ecx 
005de65d  call dword ptr [0x5ea450] __vbaI2Var
005de663  mov dword ptr [ebp - 0x170], ebx 
005de669  mov ebx, dword ptr [ebp - 0xb0] 
005de66f  mov edx, dword ptr [ebp - 0x170] 
005de675  push eax 
005de676  push ebx 
005de677  call dword ptr [edx + 0x40] 
005de67a  test eax, eax 
005de67c  jge 0x5de68d 
005de67e  push 0x40 
005de680  push 0x40dadc 
005de685  push ebx 
005de686  push eax 
005de687  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de68d  mov eax, dword ptr [ebp - 0x44] 
005de690  mov ecx, dword ptr [esi] 
005de692  push 0x40c928 
005de697  push 0 
005de699  push 4 
005de69b  push esi 
005de69c  mov dword ptr [ebp - 0xb8], eax 
005de6a2  call dword ptr [ecx + 0x320] 
005de6a8  push eax 
005de6a9  lea edx, [ebp - 0x30] 
005de6ac  push edx 
005de6ad  call edi 
005de6af  push eax 
005de6b0  lea eax, [ebp - 0x58] 
005de6b3  push eax 
005de6b4  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005de6ba  add esp, 0x10 
005de6bd  push eax 
005de6be  call dword ptr [0x5ea3d4] __vbaCastObjVar
005de6c4  push eax 
005de6c5  lea ecx, [ebp - 0x34] 
005de6c8  push ecx 
005de6c9  call edi 
005de6cb  mov ebx, eax 
005de6cd  lea eax, [ebp - 0x38] 
005de6d0  push eax 
005de6d1  lea ecx, [ebp - 0x68] 
005de6d4  push ecx 
005de6d5  mov dword ptr [ebp - 0x60], 0xe 
005de6dc  mov dword ptr [ebp - 0x68], 2 
005de6e3  mov edx, dword ptr [ebx] 
005de6e5  push ebx 
005de6e6  call dword ptr [edx + 0x24] 
005de6e9  test eax, eax 
005de6eb  jge 0x5de6fc 
005de6ed  push 0x24 
005de6ef  push 0x40c928 
005de6f4  push ebx 
005de6f5  push eax 
005de6f6  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de6fc  mov eax, dword ptr [ebp - 0x38] 
005de6ff  mov edx, dword ptr [eax] 
005de701  lea ecx, [ebp - 0x3c] 
005de704  push ecx 
005de705  push eax 
005de706  mov ebx, eax 
005de708  call dword ptr [edx + 0x34] 
005de70b  test eax, eax 
005de70d  jge 0x5de71e 
005de70f  push 0x34 
005de711  push 0x40c970 
005de716  push ebx 
005de717  push eax 
005de718  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de71e  mov eax, dword ptr [ebp - 0x3c] 
005de721  mov edx, dword ptr [ebp - 0xb8] 
005de727  push eax 
005de728  lea eax, [ebp - 0x48] 
005de72b  mov dword ptr [ebp - 0x3c], 0 
005de732  mov ebx, dword ptr [edx] 
005de734  push eax 
005de735  call edi 
005de737  mov dword ptr [ebp - 0x174], ebx 
005de73d  mov ebx, dword ptr [ebp - 0xb8] 
005de743  mov ecx, dword ptr [ebp - 0x174] 
005de749  push eax 
005de74a  push ebx 
005de74b  call dword ptr [ecx + 0x5c] 
005de74e  test eax, eax 
005de750  jge 0x5de761 
005de752  push 0x5c 
005de754  push 0x40c980 
005de759  push ebx 
005de75a  push eax 
005de75b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005de761  lea edx, [ebp - 0x44] 
005de764  push edx 
005de765  lea eax, [ebp - 0x48] 
005de768  push eax 
005de769  lea ecx, [ebp - 0x40] 
005de76c  push ecx 
005de76d  lea edx, [ebp - 0x38] 
005de770  push edx 
005de771  lea eax, [ebp - 0x34] 
005de774  push eax 
005de775  lea ecx, [ebp - 0x30] 
005de778  push ecx 
005de779  push 6 
005de77b  call dword ptr [0x5ea300] __vbaFreeObjList
005de781  add esp, 0x1c 
005de784  lea edx, [ebp - 0x68] 
005de787  push edx 
005de788  lea eax, [ebp - 0x58] 
005de78b  push eax 
005de78c  push 2 
005de78e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005de794  add esp, 0xc 
005de797  lea ecx, [ebp - 0xe0] 
005de79d  push ecx 
005de79e  lea edx, [ebp - 0xd0] 
005de7a4  push edx 
005de7a5  lea eax, [ebp - 0x24] 
005de7a8  push eax 
005de7a9  call dword ptr [0x5ea508] __vbaVarForNext
005de7af  xor ebx, ebx 
005de7b1  jmp 0x5dd3f8 
005de7b6  mov dword ptr [ebp - 4], ebx 
005de7b9  wait  
005de7ba  push 0x5de83e 
005de7bf  jmp 0x5de80f 
005de7c1  lea ecx, [ebp - 0x2c] 
005de7c4  push ecx 
005de7c5  lea edx, [ebp - 0x28] 
005de7c8  push edx 
005de7c9  push 2 
005de7cb  call dword ptr [0x5ea484] __vbaFreeStrList
005de7d1  add esp, 0xc 
005de7d4  lea eax, [ebp - 0x48] 
005de7d7  push eax 
005de7d8  lea ecx, [ebp - 0x44] 
005de7db  push ecx 
005de7dc  lea edx, [ebp - 0x40] 
005de7df  push edx 
005de7e0  lea eax, [ebp - 0x3c] 
005de7e3  push eax 
005de7e4  lea ecx, [ebp - 0x38] 
005de7e7  push ecx 
005de7e8  lea edx, [ebp - 0x34] 
005de7eb  push edx 
005de7ec  lea eax, [ebp - 0x30] 
005de7ef  push eax 
005de7f0  push 7 
005de7f2  call dword ptr [0x5ea300] __vbaFreeObjList
005de7f8  add esp, 0x20 
005de7fb  lea ecx, [ebp - 0x68] 
005de7fe  push ecx 
005de7ff  lea edx, [ebp - 0x58] 
005de802  push edx 
005de803  push 2 
005de805  call dword ptr [0x5ea2f0] __vbaFreeVarList
005de80b  add esp, 0xc 
005de80e  ret  
005de80f  lea ecx, [ebp - 0xc0] 
005de815  call dword ptr [0x5ea510] __vbaFreeStr
005de81b  lea eax, [ebp - 0xe0] 
005de821  push eax 
005de822  lea ecx, [ebp - 0xd0] 
005de828  push ecx 
005de829  push 2 
005de82b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005de831  add esp, 0xc 
005de834  lea ecx, [ebp - 0x24] 
005de837  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005de83d  ret  
005de83e  mov eax, dword ptr [ebp + 8] 
005de841  mov edx, dword ptr [eax] 
005de843  push eax 
005de844  call dword ptr [edx + 8] 
005de847  mov ecx, dword ptr [ebp - 0x14] 
005de84a  mov eax, dword ptr [ebp - 4] 
005de84d  pop edi 
005de84e  pop esi 
005de84f  mov dword ptr fs:[0], ecx 
005de856  pop ebx 
005de857  mov esp, ebp 
005de859  pop ebp 
005de85a  ret 4 
005de85d  jmp 0x40237c 
005de862  nop  
005de863  nop  
005de864  nop  
005de865  nop  
005de866  nop  
005de867  nop  
005de868  nop  
005de869  nop  
005de86a  nop  
005de86b  nop  
005de86c  nop  
005de86d  nop  
005de86e  nop  
005de86f  nop  
