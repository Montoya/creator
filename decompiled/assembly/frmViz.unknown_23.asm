005d37c0  push ebp 
005d37c1  mov ebp, esp 
005d37c3  sub esp, 8 
005d37c6  push 0x402376 
005d37cb  mov eax, dword ptr fs:[0] 
005d37d1  push eax 
005d37d2  mov dword ptr fs:[0], esp 
005d37d9  sub esp, 0xc8 
005d37df  push ebx 
005d37e0  push esi 
005d37e1  push edi 
005d37e2  xor edi, edi 
005d37e4  mov dword ptr [ebp - 8], esp 
005d37e7  push 0x40ebe8 
005d37ec  lea eax, [ebp - 0x58] 
005d37ef  push eax 
005d37f0  mov dword ptr [ebp - 4], 0x402168 
005d37f7  mov dword ptr [ebp - 0x20], edi 
005d37fa  mov dword ptr [ebp - 0x30], edi 
005d37fd  mov dword ptr [ebp - 0x40], edi 
005d3800  mov dword ptr [ebp - 0x5c], edi 
005d3803  mov dword ptr [ebp - 0x60], edi 
005d3806  mov dword ptr [ebp - 0x70], edi 
005d3809  mov dword ptr [ebp - 0x80], edi 
005d380c  mov dword ptr [ebp - 0x90], edi 
005d3812  mov dword ptr [ebp - 0xa0], edi 
005d3818  mov dword ptr [ebp - 0xb0], edi 
005d381e  mov dword ptr [ebp - 0xc0], edi 
005d3824  mov dword ptr [ebp - 0xc4], edi 
005d382a  call dword ptr [0x5ea3d8] __vbaAryConstruct
005d3830  mov ecx, dword ptr [ebp - 0x4c] 
005d3833  mov esi, dword ptr [0x5ea2cc] 
005d3839  mov ebx, 2 
005d383e  lea edx, [ebp - 0xb0] 
005d3844  add ecx, 0x10 
005d3847  mov dword ptr [ebp - 0xa8], ebx 
005d384d  mov dword ptr [ebp - 0xb0], ebx 
005d3853  call esi 
005d3855  mov eax, dword ptr [ebp - 0x4c] 
005d3858  lea edx, [ebp - 0xb0] 
005d385e  lea ecx, [eax + 0x20] 
005d3861  mov dword ptr [ebp - 0xa8], 3 
005d386b  mov dword ptr [ebp - 0xb0], ebx 
005d3871  call esi 
005d3873  mov ecx, dword ptr [ebp - 0x4c] 
005d3876  lea edx, [ebp - 0xb0] 
005d387c  add ecx, 0x30 
005d387f  mov dword ptr [ebp - 0xa8], 4 
005d3889  mov dword ptr [ebp - 0xb0], ebx 
005d388f  call esi 
005d3891  mov eax, dword ptr [ebp - 0x4c] 
005d3894  lea edx, [ebp - 0xb0] 
005d389a  lea ecx, [eax + 0x40] 
005d389d  mov dword ptr [ebp - 0xa8], 5 
005d38a7  mov dword ptr [ebp - 0xb0], ebx 
005d38ad  call esi 
005d38af  mov ecx, dword ptr [ebp - 0x4c] 
005d38b2  lea edx, [ebp - 0xb0] 
005d38b8  add ecx, 0x50 
005d38bb  mov dword ptr [ebp - 0xa8], 4 
005d38c5  mov dword ptr [ebp - 0xb0], ebx 
005d38cb  call esi 
005d38cd  mov eax, dword ptr [ebp - 0x4c] 
005d38d0  lea edx, [ebp - 0xb0] 
005d38d6  lea ecx, [eax + 0x60] 
005d38d9  mov dword ptr [ebp - 0xa8], 3 
005d38e3  mov dword ptr [ebp - 0xb0], ebx 
005d38e9  call esi 
005d38eb  mov ecx, dword ptr [ebp - 0x4c] 
005d38ee  lea edx, [ebp - 0xb0] 
005d38f4  add ecx, 0x70 
005d38f7  mov dword ptr [ebp - 0xa8], ebx 
005d38fd  mov dword ptr [ebp - 0xb0], ebx 
005d3903  call esi 
005d3905  mov eax, dword ptr [ebp - 0x4c] 
005d3908  lea edx, [ebp - 0xb0] 
005d390e  lea ecx, [eax + 0x80] 
005d3914  mov dword ptr [ebp - 0xa8], 1 
005d391e  mov dword ptr [ebp - 0xb0], ebx 
005d3924  call esi 
005d3926  mov esi, dword ptr [0x5ea3c4] 
005d392c  push edi 
005d392d  push 0x4130a4 
005d3932  lea ecx, [ebp - 0x20] 
005d3935  push ecx 
005d3936  call esi 
005d3938  push eax 
005d3939  lea edx, [ebp - 0x70] 
005d393c  push edx 
005d393d  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005d3943  add esp, 0x10 
005d3946  push eax 
005d3947  lea eax, [ebp - 0x5c] 
005d394a  push eax 
005d394b  call dword ptr [0x5ea444] __vbaStrVarVal
005d3951  push eax 
005d3952  call dword ptr [0x5ea518] rtcR8ValFromBstr
005d3958  call dword ptr [0x5ea384] __vbaFpR8
005d395e  fcomp qword ptr [0x402088] 
005d3964  mov dword ptr [ebp - 0xd4], 1 
005d396e  fnstsw ax 
005d3970  test ah, 0x40 
005d3973  jne 0x5d397b 
005d3975  mov dword ptr [ebp - 0xd4], edi 
005d397b  lea ecx, [ebp - 0x5c] 
005d397e  call dword ptr [0x5ea510] __vbaFreeStr
005d3984  lea ecx, [ebp - 0x70] 
005d3987  call dword ptr [0x5ea2d8] __vbaFreeVar
005d398d  mov eax, dword ptr [ebp - 0xd4] 
005d3993  neg eax 
005d3995  test ax, ax 
005d3998  je 0x5d3a7f 
005d399e  mov edx, dword ptr [ebp - 0xac] 
005d39a4  sub esp, 0x10 
005d39a7  mov ecx, esp 
005d39a9  mov dword ptr [ecx], ebx 
005d39ab  mov dword ptr [ecx + 4], edx 
005d39ae  mov eax, 1 
005d39b3  mov dword ptr [ecx + 8], eax 
005d39b6  mov dword ptr [ebp - 0xa8], eax 
005d39bc  mov eax, dword ptr [ebp - 0xa4] 
005d39c2  mov dword ptr [ecx + 0xc], eax 
005d39c5  push 0x4130a4 
005d39ca  lea ecx, [ebp - 0x20] 
005d39cd  push ecx 
005d39ce  mov dword ptr [ebp - 0xb0], ebx 
005d39d4  call esi 
005d39d6  push eax 
005d39d7  call dword ptr [0x5ea334] __vbaLateMemSt
005d39dd  mov eax, dword ptr [0x5e0588] 
005d39e2  cmp eax, edi 
005d39e4  mov dword ptr [ebp - 0xa8], ebx 
005d39ea  mov dword ptr [ebp - 0xb0], ebx 
005d39f0  jne 0x5d3a07 
005d39f2  push 0x5e0588 
005d39f7  push 0x4090f8 
005d39fc  call dword ptr [0x5ea460] __vbaNew2
005d3a02  mov eax, dword ptr [0x5e0588] 
005d3a07  mov ecx, dword ptr [ebp - 0xb0] 
005d3a0d  sub esp, 0x10 
005d3a10  mov edx, esp 
005d3a12  mov dword ptr [edx], ecx 
005d3a14  mov ecx, dword ptr [ebp - 0xac] 
005d3a1a  mov dword ptr [edx + 4], ecx 
005d3a1d  mov ecx, dword ptr [ebp - 0xa8] 
005d3a23  mov dword ptr [edx + 8], ecx 
005d3a26  mov ecx, dword ptr [ebp - 0xa4] 
005d3a2c  mov dword ptr [edx + 0xc], ecx 
005d3a2f  sub esp, 0x10 
005d3a32  mov edx, esp 
005d3a34  mov ecx, 2 
005d3a39  mov dword ptr [edx], ecx 
005d3a3b  mov ecx, dword ptr [ebp - 0xbc] 
005d3a41  mov dword ptr [edx + 4], ecx 
005d3a44  mov ecx, 1 
005d3a49  mov dword ptr [edx + 8], ecx 
005d3a4c  mov ecx, dword ptr [ebp - 0xb4] 
005d3a52  push ebx 
005d3a53  push 5 
005d3a55  mov dword ptr [edx + 0xc], ecx 
005d3a58  mov edx, dword ptr [eax] 
005d3a5a  push eax 
005d3a5b  call dword ptr [edx + 0x34c] 
005d3a61  push eax 
005d3a62  lea eax, [ebp - 0x60] 
005d3a65  push eax 
005d3a66  call dword ptr [0x5ea358] __vbaObjSet
005d3a6c  push eax 
005d3a6d  call dword ptr [0x5ea2e4] __vbaLateIdCall
005d3a73  add esp, 0x2c 
005d3a76  lea ecx, [ebp - 0x60] 
005d3a79  call dword ptr [0x5ea514] __vbaFreeObj
005d3a7f  push edi 
005d3a80  push 0x4130a4 
005d3a85  lea ecx, [ebp - 0x20] 
005d3a88  push ecx 
005d3a89  call esi 
005d3a8b  push eax 
005d3a8c  lea edx, [ebp - 0x70] 
005d3a8f  push edx 
005d3a90  call dword ptr [0x5ea4dc] __vbaLateMemCallLd
005d3a96  add esp, 0x10 
005d3a99  push eax 
005d3a9a  lea eax, [ebp - 0x5c] 
005d3a9d  push eax 
005d3a9e  call dword ptr [0x5ea444] __vbaStrVarVal
005d3aa4  push eax 
005d3aa5  call dword ptr [0x5ea518] rtcR8ValFromBstr
005d3aab  call dword ptr [0x5ea384] __vbaFpR8
005d3ab1  fcomp qword ptr [0x402090] 
005d3ab7  mov dword ptr [ebp - 0xd8], 1 
005d3ac1  fnstsw ax 
005d3ac3  test ah, 0x40 
005d3ac6  jne 0x5d3ace 
005d3ac8  mov dword ptr [ebp - 0xd8], edi 
005d3ace  lea ecx, [ebp - 0x5c] 
005d3ad1  call dword ptr [0x5ea510] __vbaFreeStr
005d3ad7  lea ecx, [ebp - 0x70] 
005d3ada  call dword ptr [0x5ea2d8] __vbaFreeVar
005d3ae0  mov eax, dword ptr [ebp - 0xd8] 
005d3ae6  neg eax 
005d3ae8  test ax, ax 
005d3aeb  je 0x5d3b73 
005d3af1  mov edx, dword ptr [ebp - 0xac] 
005d3af7  mov eax, dword ptr [ebp - 0xa4] 
005d3afd  sub esp, 0x10 
005d3b00  mov ecx, esp 
005d3b02  mov dword ptr [ecx], ebx 
005d3b04  mov dword ptr [ecx + 4], edx 
005d3b07  mov dword ptr [ecx + 8], edi 
005d3b0a  mov dword ptr [ecx + 0xc], eax 
005d3b0d  push 0x4130a4 
005d3b12  lea ecx, [ebp - 0x20] 
005d3b15  push ecx 
005d3b16  mov dword ptr [ebp - 0xa8], edi 
005d3b1c  mov dword ptr [ebp - 0xb0], ebx 
005d3b22  call esi 
005d3b24  mov ebx, dword ptr [0x5ea334] 
005d3b2a  push eax 
005d3b2b  call ebx 
005d3b2d  mov ecx, dword ptr [ebp - 0xa4] 
005d3b33  sub esp, 0x10 
005d3b36  mov edx, esp 
005d3b38  mov eax, 0xb 
005d3b3d  mov dword ptr [edx], eax 
005d3b3f  mov dword ptr [ebp - 0xb0], eax 
005d3b45  mov eax, dword ptr [ebp - 0xac] 
005d3b4b  mov dword ptr [edx + 4], eax 
005d3b4e  mov dword ptr [edx + 8], edi 
005d3b51  mov dword ptr [edx + 0xc], ecx 
005d3b54  push 0x411fc4 
005d3b59  lea edx, [ebp - 0x20] 
005d3b5c  push edx 
005d3b5d  mov dword ptr [ebp - 0xa8], edi 
005d3b63  call esi 
005d3b65  push eax 
005d3b66  call ebx 
005d3b68  wait  
005d3b69  push 0x5d3dbf 
005d3b6e  jmp 0x5d3d91 
005d3b73  push edi 
005d3b74  push 0x4130a4 
005d3b79  lea eax, [ebp - 0x20] 
005d3b7c  push eax 
005d3b7d  call esi 
005d3b7f  mov ebx, dword ptr [0x5ea4dc] 
005d3b85  push eax 
005d3b86  lea ecx, [ebp - 0x70] 
005d3b89  push ecx 
005d3b8a  call ebx 
005d3b8c  add esp, 0x10 
005d3b8f  push eax 
005d3b90  lea edx, [ebp - 0x5c] 
005d3b93  push edx 
005d3b94  call dword ptr [0x5ea444] __vbaStrVarVal
005d3b9a  push eax 
005d3b9b  call dword ptr [0x5ea518] rtcR8ValFromBstr
005d3ba1  call dword ptr [0x5ea4cc] __vbaFpI4
005d3ba7  cmp eax, 0xa 
005d3baa  mov dword ptr [ebp - 0xc8], eax 
005d3bb0  jb 0x5d3bbe 
005d3bb2  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005d3bb8  mov eax, dword ptr [ebp - 0xc8] 
005d3bbe  mov edx, dword ptr [ebp - 0x4c] 
005d3bc1  shl eax, 4 
005d3bc4  add eax, edx 
005d3bc6  test ah, 0x40 
005d3bc9  jne 0x5d3c2e 
005d3bcb  push edi 
005d3bcc  push 0x4130a4 
005d3bd1  lea eax, [ebp - 0x20] 
005d3bd4  push eax 
005d3bd5  call esi 
005d3bd7  push eax 
005d3bd8  lea ecx, [ebp - 0x70] 
005d3bdb  push ecx 
005d3bdc  call ebx 
005d3bde  add esp, 0x10 
005d3be1  push eax 
005d3be2  lea edx, [ebp - 0x5c] 
005d3be5  push edx 
005d3be6  call dword ptr [0x5ea444] __vbaStrVarVal
005d3bec  push eax 
005d3bed  call dword ptr [0x5ea518] rtcR8ValFromBstr
005d3bf3  call dword ptr [0x5ea4cc] __vbaFpI4
005d3bf9  cmp eax, 0xa 
005d3bfc  mov dword ptr [ebp - 0xc8], eax 
005d3c02  jb 0x5d3c10 
005d3c04  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005d3c0a  mov eax, dword ptr [ebp - 0xc8] 
005d3c10  mov ecx, dword ptr [ebp - 0x4c] 
005d3c13  shl eax, 4 
005d3c16  add eax, ecx 
005d3c18  mov dword ptr [ebp - 0xa8], eax 
005d3c1e  mov dword ptr [ebp - 0xb0], 0x400c 
005d3c28  lea eax, [ebp - 0xb0] 
005d3c2e  mov edx, dword ptr [eax] 
005d3c30  push edi 
005d3c31  push 0x412268 
005d3c36  sub esp, 0x10 
005d3c39  mov ecx, esp 
005d3c3b  mov dword ptr [ecx], edx 
005d3c3d  mov edx, dword ptr [eax + 4] 
005d3c40  mov dword ptr [ecx + 4], edx 
005d3c43  mov edx, dword ptr [eax + 8] 
005d3c46  mov eax, dword ptr [eax + 0xc] 
005d3c49  mov dword ptr [ecx + 8], edx 
005d3c4c  push 1 
005d3c4e  mov dword ptr [ecx + 0xc], eax 
005d3c51  push 0x412250 
005d3c56  lea ecx, [ebp - 0x40] 
005d3c59  push ecx 
005d3c5a  call esi 
005d3c5c  push eax 
005d3c5d  lea edx, [ebp - 0x90] 
005d3c63  push edx 
005d3c64  call ebx 
005d3c66  add esp, 0x20 
005d3c69  push eax 
005d3c6a  call esi 
005d3c6c  push eax 
005d3c6d  lea eax, [ebp - 0xa0] 
005d3c73  push eax 
005d3c74  call ebx 
005d3c76  mov edx, dword ptr [eax] 
005d3c78  mov ecx, esp 
005d3c7a  mov dword ptr [ecx], edx 
005d3c7c  mov edx, dword ptr [eax + 4] 
005d3c7f  mov dword ptr [ecx + 4], edx 
005d3c82  mov edx, dword ptr [eax + 8] 
005d3c85  mov eax, dword ptr [eax + 0xc] 
005d3c88  mov dword ptr [ecx + 8], edx 
005d3c8b  mov dword ptr [ecx + 0xc], eax 
005d3c8e  push 0x412268 
005d3c93  lea ecx, [ebp - 0x30] 
005d3c96  push ecx 
005d3c97  call esi 
005d3c99  push eax 
005d3c9a  call dword ptr [0x5ea334] __vbaLateMemSt
005d3ca0  lea ecx, [ebp - 0x5c] 
005d3ca3  call dword ptr [0x5ea510] __vbaFreeStr
005d3ca9  lea edx, [ebp - 0xa0] 
005d3caf  push edx 
005d3cb0  lea eax, [ebp - 0x90] 
005d3cb6  push eax 
005d3cb7  lea ecx, [ebp - 0x70] 
005d3cba  push ecx 
005d3cbb  push 3 
005d3cbd  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d3cc3  add esp, 0x10 
005d3cc6  push edi 
005d3cc7  push 0x4130a4 
005d3ccc  lea edx, [ebp - 0x20] 
005d3ccf  push edx 
005d3cd0  call esi 
005d3cd2  push eax 
005d3cd3  lea eax, [ebp - 0x70] 
005d3cd6  push eax 
005d3cd7  call ebx 
005d3cd9  add esp, 0x10 
005d3cdc  push eax 
005d3cdd  lea ecx, [ebp - 0x5c] 
005d3ce0  push ecx 
005d3ce1  call dword ptr [0x5ea444] __vbaStrVarVal
005d3ce7  push eax 
005d3ce8  call dword ptr [0x5ea518] rtcR8ValFromBstr
005d3cee  fsub qword ptr [0x402070] 
005d3cf4  fstp qword ptr [ebp - 0xa8] 
005d3cfa  fnstsw ax 
005d3cfc  test al, 0xd 
005d3cfe  jne 0x5d3dd4 
005d3d04  mov eax, 5 
005d3d09  sub esp, 0x10 
005d3d0c  mov edx, esp 
005d3d0e  mov dword ptr [ebp - 0xb0], eax 
005d3d14  mov dword ptr [edx], eax 
005d3d16  mov eax, dword ptr [ebp - 0xac] 
005d3d1c  mov ecx, dword ptr [ebp - 0xa8] 
005d3d22  mov dword ptr [edx + 4], eax 
005d3d25  mov eax, dword ptr [ebp - 0xa4] 
005d3d2b  mov dword ptr [edx + 8], ecx 
005d3d2e  push 0x4130a4 
005d3d33  lea ecx, [ebp - 0x20] 
005d3d36  push ecx 
005d3d37  mov dword ptr [edx + 0xc], eax 
005d3d3a  call esi 
005d3d3c  push eax 
005d3d3d  call dword ptr [0x5ea334] __vbaLateMemSt
005d3d43  lea ecx, [ebp - 0x5c] 
005d3d46  call dword ptr [0x5ea510] __vbaFreeStr
005d3d4c  lea ecx, [ebp - 0x70] 
005d3d4f  call dword ptr [0x5ea2d8] __vbaFreeVar
005d3d55  wait  
005d3d56  push 0x5d3dbf 
005d3d5b  jmp 0x5d3d91 
005d3d5d  lea ecx, [ebp - 0x5c] 
005d3d60  call dword ptr [0x5ea510] __vbaFreeStr
005d3d66  lea ecx, [ebp - 0x60] 
005d3d69  call dword ptr [0x5ea514] __vbaFreeObj
005d3d6f  lea edx, [ebp - 0xa0] 
005d3d75  push edx 
005d3d76  lea eax, [ebp - 0x90] 
005d3d7c  push eax 
005d3d7d  lea ecx, [ebp - 0x80] 
005d3d80  push ecx 
005d3d81  lea edx, [ebp - 0x70] 
005d3d84  push edx 
005d3d85  push 4 
005d3d87  call dword ptr [0x5ea2f0] __vbaFreeVarList
005d3d8d  add esp, 0x14 
005d3d90  ret  
005d3d91  mov esi, dword ptr [0x5ea2d8] 
005d3d97  lea ecx, [ebp - 0x20] 
005d3d9a  call esi 
005d3d9c  lea ecx, [ebp - 0x30] 
005d3d9f  call esi 
005d3da1  lea ecx, [ebp - 0x40] 
005d3da4  call esi 
005d3da6  lea ecx, [ebp - 0xc4] 
005d3dac  push ecx 
005d3dad  lea eax, [ebp - 0x58] 
005d3db0  push 0 
005d3db2  mov dword ptr [ebp - 0xc4], eax 
005d3db8  call dword ptr [0x5ea330] __vbaAryDestruct
005d3dbe  ret  
005d3dbf  mov ecx, dword ptr [ebp - 0x10] 
005d3dc2  pop edi 
005d3dc3  pop esi 
005d3dc4  xor eax, eax 
005d3dc6  mov dword ptr fs:[0], ecx 
005d3dcd  pop ebx 
005d3dce  mov esp, ebp 
005d3dd0  pop ebp 
005d3dd1  ret 4 
005d3dd4  jmp 0x40237c 
005d3dd9  nop  
005d3dda  nop  
005d3ddb  nop  
005d3ddc  nop  
005d3ddd  nop  
005d3dde  nop  
005d3ddf  nop  
