00599720  push ebp 
00599721  mov ebp, esp 
00599723  sub esp, 0xc 
00599726  push 0x402376 
0059972b  mov eax, dword ptr fs:[0] 
00599731  push eax 
00599732  mov dword ptr fs:[0], esp 
00599739  sub esp, 0x60 
0059973c  mov eax, dword ptr [ebp + 8] 
0059973f  push ebx 
00599740  push esi 
00599741  push edi 
00599742  mov ecx, eax 
00599744  and eax, 0xfffffffe 
00599747  mov edx, dword ptr [eax] 
00599749  mov esi, 1 
0059974e  mov dword ptr [ebp - 0xc], esp 
00599751  and ecx, esi 
00599753  mov dword ptr [ebp - 8], 0x401a40 
0059975a  push eax 
0059975b  mov dword ptr [ebp - 4], ecx 
0059975e  mov dword ptr [ebp + 8], eax 
00599761  call dword ptr [edx + 4] 
00599764  mov eax, dword ptr [ebp + 0xc] 
00599767  movsx eax, word ptr [eax] 
0059976a  xor ebx, ebx 
0059976c  sub eax, ebx 
0059976e  mov dword ptr [ebp - 0x18], ebx 
00599771  mov dword ptr [ebp - 0x1c], ebx 
00599774  mov dword ptr [ebp - 0x2c], ebx 
00599777  mov dword ptr [ebp - 0x3c], ebx 
0059977a  mov dword ptr [ebp - 0x4c], ebx 
0059977d  mov dword ptr [ebp - 0x5c], ebx 
00599780  je 0x5998b0 
00599786  dec eax 
00599787  je 0x59979a 
00599789  dec eax 
0059978a  jne 0x599c70 
00599790  call 0x5b5dd0 
00599795  jmp 0x599c70 
0059979a  push 0x5e017c 
0059979f  lea ecx, [ebp - 0x3c] 
005997a2  push ecx 
005997a3  mov dword ptr [ebp - 0x34], esi 
005997a6  mov dword ptr [ebp - 0x3c], 0x8002 
005997ad  call dword ptr [0x5ea3c0] __vbaVarTstEq
005997b3  test ax, ax 
005997b6  je 0x5997dd 
005997b8  mov edx, 0x410998 
005997bd  lea ecx, [ebp - 0x18] 
005997c0  call dword ptr [0x5ea474] __vbaStrCopy
005997c6  lea edx, [ebp - 0x18] 
005997c9  push edx 
005997ca  call 0x5b0550 
005997cf  lea ecx, [ebp - 0x18] 
005997d2  call dword ptr [0x5ea510] __vbaFreeStr
005997d8  jmp 0x599c70 
005997dd  cmp dword ptr [0x5e0810], ebx 
005997e3  jne 0x5997f5 
005997e5  push 0x5e0810 
005997ea  push 0x404834 
005997ef  call dword ptr [0x5ea460] __vbaNew2
005997f5  mov esi, dword ptr [0x5e0810] 
005997fb  sub esp, 0x10 
005997fe  mov ebx, esp 
00599800  mov ecx, 0xa 
00599805  mov dword ptr [ebx], ecx 
00599807  mov dword ptr [ebp - 0x3c], ecx 
0059980a  mov ecx, dword ptr [ebp - 0x48] 
0059980d  mov dword ptr [ebx + 4], ecx 
00599810  mov eax, 0x80020004 
00599815  mov dword ptr [ebx + 8], eax 
00599818  mov edx, eax 
0059981a  mov eax, dword ptr [ebp - 0x40] 
0059981d  mov dword ptr [ebx + 0xc], eax 
00599820  mov eax, dword ptr [ebp - 0x3c] 
00599823  sub esp, 0x10 
00599826  mov ecx, esp 
00599828  mov dword ptr [ecx], eax 
0059982a  mov eax, dword ptr [ebp - 0x38] 
0059982d  mov dword ptr [ecx + 4], eax 
00599830  mov dword ptr [ebp - 0x34], edx 
00599833  mov edi, dword ptr [esi] 
00599835  mov dword ptr [ecx + 8], edx 
00599838  mov edx, dword ptr [ebp - 0x30] 
0059983b  push esi 
0059983c  mov dword ptr [ecx + 0xc], edx 
0059983f  call dword ptr [edi + 0x2b0] 
00599845  test eax, eax 
00599847  jge 0x59985b 
00599849  push 0x2b0 
0059984e  push 0x4109a4 
00599853  push esi 
00599854  push eax 
00599855  call dword ptr [0x5ea324] __vbaHresultCheckObj
0059985b  mov eax, dword ptr [0x5e0810] 
00599860  test eax, eax 
00599862  jne 0x599874 
00599864  push 0x5e0810 
00599869  push 0x404834 
0059986e  call dword ptr [0x5ea460] __vbaNew2
00599874  mov esi, dword ptr [0x5e0810] 
0059987a  mov eax, dword ptr [esi] 
0059987c  push esi 
0059987d  call dword ptr [eax + 0x2a0] 
00599883  test eax, eax 
00599885  jge 0x599899 
00599887  push 0x2a0 
0059988c  push 0x4109a4 
00599891  push esi 
00599892  push eax 
00599893  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599899  mov eax, dword ptr [ebp + 8] 
0059989c  mov ecx, dword ptr [eax] 
0059989e  push eax 
0059989f  mov word ptr [eax + 0x34], 0xffff 
005998a5  call dword ptr [ecx + 0x760] 
005998ab  jmp 0x599c6e 
005998b0  push 0x5e017c 
005998b5  lea edx, [ebp - 0x3c] 
005998b8  push edx 
005998b9  mov dword ptr [ebp - 0x34], esi 
005998bc  mov dword ptr [ebp - 0x3c], 0x8002 
005998c3  call dword ptr [0x5ea3c0] __vbaVarTstEq
005998c9  test ax, ax 
005998cc  je 0x5998f3 
005998ce  mov edx, 0x410c9c 
005998d3  lea ecx, [ebp - 0x18] 
005998d6  call dword ptr [0x5ea474] __vbaStrCopy
005998dc  lea eax, [ebp - 0x18] 
005998df  push eax 
005998e0  call 0x5b0550 
005998e5  lea ecx, [ebp - 0x18] 
005998e8  call dword ptr [0x5ea510] __vbaFreeStr
005998ee  jmp 0x599c70 
005998f3  mov eax, dword ptr [0x5e0574] 
005998f8  cmp eax, ebx 
005998fa  jne 0x599915 
005998fc  mov edi, dword ptr [0x5ea460] 
00599902  push 0x5e0574 
00599907  push 0x402f1c 
0059990c  call edi 
0059990e  mov eax, dword ptr [0x5e0574] 
00599913  jmp 0x59991b 
00599915  mov edi, dword ptr [0x5ea460] 
0059991b  mov ecx, dword ptr [eax] 
0059991d  push ebx 
0059991e  push 8 
00599920  push eax 
00599921  call dword ptr [ecx + 0x2fc] 
00599927  push eax 
00599928  lea edx, [ebp - 0x1c] 
0059992b  push edx 
0059992c  call dword ptr [0x5ea358] __vbaObjSet
00599932  push eax 
00599933  call dword ptr [0x5ea2e4] __vbaLateIdCall
00599939  add esp, 0xc 
0059993c  lea ecx, [ebp - 0x1c] 
0059993f  call dword ptr [0x5ea514] __vbaFreeObj
00599945  cmp dword ptr [0x5e0574], ebx 
0059994b  jne 0x599959 
0059994d  push 0x5e0574 
00599952  push 0x402f1c 
00599957  call edi 
00599959  mov esi, dword ptr [0x5e0574] 
0059995f  mov edx, 0x5e0418 
00599964  lea ecx, [ebp - 0x2c] 
00599967  call dword ptr [0x5ea4d0] __vbaVarCopy
0059996d  mov eax, dword ptr [esi] 
0059996f  lea ecx, [ebp - 0x2c] 
00599972  push ecx 
00599973  push esi 
00599974  call dword ptr [eax + 0x6fc] 
0059997a  cmp eax, ebx 
0059997c  jge 0x599990 
0059997e  push 0x6fc 
00599983  push 0x40cbb8 
00599988  push esi 
00599989  push eax 
0059998a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599990  lea ecx, [ebp - 0x2c] 
00599993  call dword ptr [0x5ea2d8] __vbaFreeVar
00599999  cmp dword ptr [0x5e05c4], ebx 
0059999f  jne 0x5999ad 
005999a1  push 0x5e05c4 
005999a6  push 0x4030dc 
005999ab  call edi 
005999ad  mov esi, dword ptr [0x5e05c4] 
005999b3  mov ebx, dword ptr [ebp - 0x48] 
005999b6  mov eax, 0x80020004 
005999bb  mov edx, eax 
005999bd  mov ecx, 0xa 
005999c2  mov dword ptr [ebp - 0x3c], ecx 
005999c5  mov dword ptr [ebp - 0x34], edx 
005999c8  mov edi, dword ptr [esi] 
005999ca  sub esp, 0x10 
005999cd  mov dword ptr [ebp - 0x74], edi 
005999d0  mov edi, esp 
005999d2  mov dword ptr [edi], ecx 
005999d4  mov dword ptr [edi + 4], ebx 
005999d7  mov dword ptr [edi + 8], eax 
005999da  mov eax, dword ptr [ebp - 0x40] 
005999dd  mov dword ptr [edi + 0xc], eax 
005999e0  mov eax, dword ptr [ebp - 0x3c] 
005999e3  sub esp, 0x10 
005999e6  mov ecx, esp 
005999e8  mov dword ptr [ecx], eax 
005999ea  mov eax, dword ptr [ebp - 0x38] 
005999ed  mov dword ptr [ecx + 4], eax 
005999f0  mov eax, dword ptr [ebp - 0x74] 
005999f3  mov dword ptr [ecx + 8], edx 
005999f6  mov edx, dword ptr [ebp - 0x30] 
005999f9  push esi 
005999fa  mov dword ptr [ecx + 0xc], edx 
005999fd  call dword ptr [eax + 0x2b0] 
00599a03  test eax, eax 
00599a05  jge 0x599a19 
00599a07  push 0x2b0 
00599a0c  push 0x40d7d4 
00599a11  push esi 
00599a12  push eax 
00599a13  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599a19  mov eax, dword ptr [0x5e0588] 
00599a1e  test eax, eax 
00599a20  jne 0x599a32 
00599a22  push 0x5e0588 
00599a27  push 0x4090f8 
00599a2c  call dword ptr [0x5ea460] __vbaNew2
00599a32  mov esi, dword ptr [0x5e0588] 
00599a38  mov ecx, dword ptr [esi] 
00599a3a  push esi 
00599a3b  call dword ptr [ecx + 0x2a8] 
00599a41  test eax, eax 
00599a43  jge 0x599a57 
00599a45  push 0x2a8 
00599a4a  push 0x40cc6c 
00599a4f  push esi 
00599a50  push eax 
00599a51  call dword ptr [0x5ea324] __vbaHresultCheckObj
00599a57  mov eax, dword ptr [0x5e0588] 
00599a5c  test eax, eax 
00599a5e  mov edi, 8 
00599a63  mov dword ptr [ebp - 0x34], 0x410cac 
00599a6a  mov dword ptr [ebp - 0x3c], edi 
00599a6d  mov esi, 0x410ce8 
00599a72  jne 0x599a89 
00599a74  push 0x5e0588 
00599a79  push 0x4090f8 
00599a7e  call dword ptr [0x5ea460] __vbaNew2
00599a84  mov eax, dword ptr [0x5e0588] 
00599a89  mov ecx, dword ptr [ebp - 0x3c] 
00599a8c  sub esp, 0x10 
00599a8f  mov edx, esp 
00599a91  mov dword ptr [edx], ecx 
00599a93  mov ecx, dword ptr [ebp - 0x38] 
00599a96  mov dword ptr [edx + 4], ecx 
00599a99  mov ecx, dword ptr [ebp - 0x34] 
00599a9c  mov dword ptr [edx + 8], ecx 
00599a9f  mov ecx, dword ptr [ebp - 0x30] 
00599aa2  mov dword ptr [edx + 0xc], ecx 
00599aa5  mov ecx, dword ptr [ebp - 0x40] 
00599aa8  sub esp, 0x10 
00599aab  mov edx, esp 
00599aad  mov dword ptr [edx], edi 
00599aaf  mov dword ptr [edx + 4], ebx 
00599ab2  push 2 
00599ab4  mov dword ptr [edx + 8], esi 
00599ab7  push 0x1c 
00599ab9  mov dword ptr [edx + 0xc], ecx 
00599abc  mov edx, dword ptr [eax] 
00599abe  push eax 
00599abf  call dword ptr [edx + 0x34c] 
00599ac5  push eax 
00599ac6  lea eax, [ebp - 0x1c] 
00599ac9  push eax 
00599aca  call dword ptr [0x5ea358] __vbaObjSet
00599ad0  push eax 
00599ad1  lea ecx, [ebp - 0x2c] 
00599ad4  push ecx 
00599ad5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00599adb  add esp, 0x30 
00599ade  push eax 
00599adf  call dword ptr [0x5ea4a0] __vbaI4Var
00599ae5  mov esi, eax 
00599ae7  neg esi 
00599ae9  sbb esi, esi 
00599aeb  inc esi 
00599aec  lea ecx, [ebp - 0x1c] 
00599aef  neg esi 
00599af1  call dword ptr [0x5ea514] __vbaFreeObj
00599af7  lea ecx, [ebp - 0x2c] 
00599afa  call dword ptr [0x5ea2d8] __vbaFreeVar
00599b00  test si, si 
00599b03  je 0x599c6e 
00599b09  mov eax, dword ptr [0x5e0588] 
00599b0e  test eax, eax 
00599b10  mov edi, 8 
00599b15  mov dword ptr [ebp - 0x34], 0x410cac 
00599b1c  mov dword ptr [ebp - 0x3c], edi 
00599b1f  mov esi, 0x410ce8 
00599b24  mov ebx, 1 
00599b29  jne 0x599b40 
00599b2b  push 0x5e0588 
00599b30  push 0x4090f8 
00599b35  call dword ptr [0x5ea460] __vbaNew2
00599b3b  mov eax, dword ptr [0x5e0588] 
00599b40  mov ecx, dword ptr [ebp - 0x3c] 
00599b43  sub esp, 0x10 
00599b46  mov edx, esp 
00599b48  mov dword ptr [edx], ecx 
00599b4a  mov ecx, dword ptr [ebp - 0x38] 
00599b4d  mov dword ptr [edx + 4], ecx 
00599b50  mov ecx, dword ptr [ebp - 0x34] 
00599b53  mov dword ptr [edx + 8], ecx 
00599b56  mov ecx, dword ptr [ebp - 0x30] 
00599b59  mov dword ptr [edx + 0xc], ecx 
00599b5c  mov ecx, dword ptr [ebp - 0x48] 
00599b5f  sub esp, 0x10 
00599b62  mov edx, esp 
00599b64  mov dword ptr [edx], edi 
00599b66  mov edi, dword ptr [ebp - 0x50] 
00599b69  mov dword ptr [edx + 4], ecx 
00599b6c  mov ecx, dword ptr [ebp - 0x40] 
00599b6f  mov dword ptr [edx + 8], esi 
00599b72  mov esi, dword ptr [ebp - 0x58] 
00599b75  mov dword ptr [edx + 0xc], ecx 
00599b78  sub esp, 0x10 
00599b7b  mov edx, esp 
00599b7d  mov ecx, 3 
00599b82  mov dword ptr [edx], ecx 
00599b84  push ecx 
00599b85  mov ecx, dword ptr [eax] 
00599b87  mov dword ptr [edx + 4], esi 
00599b8a  push 0x1d 
00599b8c  mov dword ptr [edx + 8], ebx 
00599b8f  push eax 
00599b90  mov dword ptr [edx + 0xc], edi 
00599b93  call dword ptr [ecx + 0x34c] 
00599b99  push eax 
00599b9a  lea edx, [ebp - 0x1c] 
00599b9d  push edx 
00599b9e  call dword ptr [0x5ea358] __vbaObjSet
00599ba4  push eax 
00599ba5  call dword ptr [0x5ea2e4] __vbaLateIdCall
00599bab  add esp, 0x3c 
00599bae  lea ecx, [ebp - 0x1c] 
00599bb1  call dword ptr [0x5ea514] __vbaFreeObj
00599bb7  mov eax, dword ptr [0x5e0588] 
00599bbc  test eax, eax 
00599bbe  mov dword ptr [ebp - 0x34], 0x410d14 
00599bc5  mov dword ptr [ebp - 0x3c], 8 
00599bcc  mov ebx, 0x40ff38 
00599bd1  mov dword ptr [ebp - 0x4c], 8 
00599bd8  mov dword ptr [ebp - 0x54], 1 
00599bdf  jne 0x599bf6 
00599be1  push 0x5e0588 
00599be6  push 0x4090f8 
00599beb  call dword ptr [0x5ea460] __vbaNew2
00599bf1  mov eax, dword ptr [0x5e0588] 
00599bf6  mov edx, dword ptr [ebp - 0x3c] 
00599bf9  sub esp, 0x10 
00599bfc  mov ecx, esp 
00599bfe  mov dword ptr [ecx], edx 
00599c00  mov edx, dword ptr [ebp - 0x38] 
00599c03  mov dword ptr [ecx + 4], edx 
00599c06  mov edx, dword ptr [ebp - 0x34] 
00599c09  mov dword ptr [ecx + 8], edx 
00599c0c  mov edx, dword ptr [ebp - 0x30] 
00599c0f  mov dword ptr [ecx + 0xc], edx 
00599c12  mov edx, dword ptr [ebp - 0x4c] 
00599c15  sub esp, 0x10 
00599c18  mov ecx, esp 
00599c1a  mov dword ptr [ecx], edx 
00599c1c  mov edx, dword ptr [ebp - 0x48] 
00599c1f  mov dword ptr [ecx + 4], edx 
00599c22  mov edx, dword ptr [ebp - 0x40] 
00599c25  mov dword ptr [ecx + 8], ebx 
00599c28  mov dword ptr [ecx + 0xc], edx 
00599c2b  sub esp, 0x10 
00599c2e  mov edx, esp 
00599c30  mov ecx, 3 
00599c35  mov dword ptr [edx], ecx 
00599c37  mov ecx, dword ptr [ebp - 0x54] 
00599c3a  mov dword ptr [edx + 4], esi 
00599c3d  push 3 
00599c3f  mov dword ptr [edx + 8], ecx 
00599c42  push 0x1d 
00599c44  mov dword ptr [edx + 0xc], edi 
00599c47  mov edx, dword ptr [eax] 
00599c49  push eax 
00599c4a  call dword ptr [edx + 0x34c] 
00599c50  push eax 
00599c51  lea eax, [ebp - 0x1c] 
00599c54  push eax 
00599c55  call dword ptr [0x5ea358] __vbaObjSet
00599c5b  push eax 
00599c5c  call dword ptr [0x5ea2e4] __vbaLateIdCall
00599c62  add esp, 0x3c 
00599c65  lea ecx, [ebp - 0x1c] 
00599c68  call dword ptr [0x5ea514] __vbaFreeObj
00599c6e  xor ebx, ebx 
00599c70  mov dword ptr [ebp - 4], ebx 
00599c73  push 0x599c97 
00599c78  jmp 0x599c96 
00599c7a  lea ecx, [ebp - 0x18] 
00599c7d  call dword ptr [0x5ea510] __vbaFreeStr
00599c83  lea ecx, [ebp - 0x1c] 
00599c86  call dword ptr [0x5ea514] __vbaFreeObj
00599c8c  lea ecx, [ebp - 0x2c] 
00599c8f  call dword ptr [0x5ea2d8] __vbaFreeVar
00599c95  ret  
00599c96  ret  
00599c97  mov eax, dword ptr [ebp + 8] 
00599c9a  mov ecx, dword ptr [eax] 
00599c9c  push eax 
00599c9d  call dword ptr [ecx + 8] 
00599ca0  mov ecx, dword ptr [ebp - 0x14] 
00599ca3  mov eax, dword ptr [ebp - 4] 
00599ca6  pop edi 
00599ca7  pop esi 
00599ca8  mov dword ptr fs:[0], ecx 
00599caf  pop ebx 
00599cb0  mov esp, ebp 
00599cb2  pop ebp 
00599cb3  ret 8 
00599cb6  nop  
00599cb7  nop  
00599cb8  nop  
00599cb9  nop  
00599cba  nop  
00599cbb  nop  
00599cbc  nop  
00599cbd  nop  
00599cbe  nop  
00599cbf  nop  
