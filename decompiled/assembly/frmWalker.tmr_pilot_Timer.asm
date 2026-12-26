005a4750  push ebp 
005a4751  mov ebp, esp 
005a4753  sub esp, 0xc 
005a4756  push 0x402376 
005a475b  mov eax, dword ptr fs:[0] 
005a4761  push eax 
005a4762  mov dword ptr fs:[0], esp 
005a4769  sub esp, 0x194 
005a476f  push ebx 
005a4770  push esi 
005a4771  mov esi, dword ptr [ebp + 8] 
005a4774  push edi 
005a4775  mov eax, esi 
005a4777  and esi, 0xfffffffe 
005a477a  mov ecx, dword ptr [esi] 
005a477c  mov dword ptr [ebp - 0xc], esp 
005a477f  and eax, 1 
005a4782  mov dword ptr [ebp - 8], 0x401cb8 
005a4789  push esi 
005a478a  mov dword ptr [ebp - 4], eax 
005a478d  mov dword ptr [ebp + 8], esi 
005a4790  call dword ptr [ecx + 4] 
005a4793  mov eax, dword ptr [0x5e05d8] 
005a4798  xor ebx, ebx 
005a479a  cmp eax, ebx 
005a479c  mov dword ptr [ebp - 0x24], ebx 
005a479f  mov dword ptr [ebp - 0x34], ebx 
005a47a2  mov dword ptr [ebp - 0x38], ebx 
005a47a5  mov dword ptr [ebp - 0x3c], ebx 
005a47a8  mov dword ptr [ebp - 0x40], ebx 
005a47ab  mov dword ptr [ebp - 0x44], ebx 
005a47ae  mov dword ptr [ebp - 0x48], ebx 
005a47b1  mov dword ptr [ebp - 0x4c], ebx 
005a47b4  mov dword ptr [ebp - 0x5c], ebx 
005a47b7  mov dword ptr [ebp - 0x6c], ebx 
005a47ba  mov dword ptr [ebp - 0x7c], ebx 
005a47bd  mov dword ptr [ebp - 0x8c], ebx 
005a47c3  mov dword ptr [ebp - 0x9c], ebx 
005a47c9  mov dword ptr [ebp - 0xac], ebx 
005a47cf  mov dword ptr [ebp - 0xbc], ebx 
005a47d5  mov dword ptr [ebp - 0xcc], ebx 
005a47db  mov dword ptr [ebp - 0xd0], ebx 
005a47e1  mov dword ptr [ebp - 0x10c], ebx 
005a47e7  mov dword ptr [ebp - 0x11c], ebx 
005a47ed  mov dword ptr [ebp - 0x12c], ebx 
005a47f3  jne 0x5a480a 
005a47f5  push 0x5e05d8 
005a47fa  push 0x403f60 
005a47ff  call dword ptr [0x5ea460] __vbaNew2
005a4805  mov eax, dword ptr [0x5e05d8] 
005a480a  mov edx, dword ptr [eax] 
005a480c  push eax 
005a480d  call dword ptr [edx + 0x304] 
005a4813  mov edi, dword ptr [0x5ea358] 
005a4819  push eax 
005a481a  lea eax, [ebp - 0x3c] 
005a481d  push eax 
005a481e  call edi 
005a4820  mov ecx, dword ptr [eax] 
005a4822  lea edx, [ebp - 0x38] 
005a4825  push edx 
005a4826  push eax 
005a4827  mov dword ptr [ebp - 0xdc], eax 
005a482d  call dword ptr [ecx + 0x1b8] 
005a4833  cmp eax, ebx 
005a4835  jge 0x5a484f 
005a4837  mov ecx, dword ptr [ebp - 0xdc] 
005a483d  push 0x1b8 
005a4842  push 0x40d8e0 
005a4847  push ecx 
005a4848  push eax 
005a4849  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a484f  mov edx, dword ptr [ebp - 0x38] 
005a4852  push edx 
005a4853  push 0x411004 
005a4858  call dword ptr [0x5ea3bc] __vbaStrCmp
005a485e  neg eax 
005a4860  sbb eax, eax 
005a4862  neg eax 
005a4864  neg eax 
005a4866  lea ecx, [ebp - 0x38] 
005a4869  mov word ptr [ebp - 0xe4], ax 
005a4870  call dword ptr [0x5ea510] __vbaFreeStr
005a4876  lea ecx, [ebp - 0x3c] 
005a4879  call dword ptr [0x5ea514] __vbaFreeObj
005a487f  cmp word ptr [ebp - 0xe4], bx 
005a4886  je 0x5a48c7 
005a4888  mov eax, dword ptr [esi] 
005a488a  push esi 
005a488b  call dword ptr [eax + 0x32c] 
005a4891  push eax 
005a4892  lea ecx, [ebp - 0x3c] 
005a4895  push ecx 
005a4896  call edi 
005a4898  mov edx, dword ptr [eax] 
005a489a  push ebx 
005a489b  push eax 
005a489c  mov dword ptr [ebp - 0xdc], eax 
005a48a2  call dword ptr [edx + 0x5c] 
005a48a5  cmp eax, ebx 
005a48a7  jge 0x5a48be 
005a48a9  mov ecx, dword ptr [ebp - 0xdc] 
005a48af  push 0x5c 
005a48b1  push 0x40e0fc 
005a48b6  push ecx 
005a48b7  push eax 
005a48b8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a48be  lea ecx, [ebp - 0x3c] 
005a48c1  call dword ptr [0x5ea514] __vbaFreeObj
005a48c7  mov edx, dword ptr [esi + 0x64] 
005a48ca  mov ebx, dword ptr [0x5ea4b0] 
005a48d0  add edx, 0x10 
005a48d3  push edx 
005a48d4  lea eax, [ebp - 0xac] 
005a48da  push eax 
005a48db  lea ecx, [ebp - 0x5c] 
005a48de  push ecx 
005a48df  mov dword ptr [ebp - 0xa4], 0x9999999a 
005a48e9  mov dword ptr [ebp - 0xa0], 0x3fc99999 
005a48f3  mov dword ptr [ebp - 0xac], 5 
005a48fd  call ebx 
005a48ff  mov ecx, dword ptr [esi + 0x64] 
005a4902  mov edx, eax 
005a4904  add ecx, 0x10 
005a4907  call dword ptr [0x5ea2cc] __vbaVarMove
005a490d  lea ecx, [ebp - 0x5c] 
005a4910  call dword ptr [0x5ea2d8] __vbaFreeVar
005a4916  mov edx, dword ptr [esi + 0x64] 
005a4919  add edx, 0x20 
005a491c  push edx 
005a491d  lea eax, [ebp - 0xac] 
005a4923  push eax 
005a4924  lea ecx, [ebp - 0x5c] 
005a4927  push ecx 
005a4928  mov dword ptr [ebp - 0xa4], 0 
005a4932  mov dword ptr [ebp - 0xa0], 0x3fe00000 
005a493c  mov dword ptr [ebp - 0xac], 5 
005a4946  call ebx 
005a4948  mov ecx, dword ptr [esi + 0x64] 
005a494b  mov edx, eax 
005a494d  add ecx, 0x20 
005a4950  call dword ptr [0x5ea2cc] __vbaVarMove
005a4956  lea ecx, [ebp - 0x5c] 
005a4959  call dword ptr [0x5ea2d8] __vbaFreeVar
005a495f  mov edx, dword ptr [esi + 0x64] 
005a4962  add edx, 0x30 
005a4965  push edx 
005a4966  lea eax, [ebp - 0xac] 
005a496c  push eax 
005a496d  lea ecx, [ebp - 0x5c] 
005a4970  push ecx 
005a4971  mov dword ptr [ebp - 0xa4], 0x9999999a 
005a497b  mov dword ptr [ebp - 0xa0], 0x3fb99999 
005a4985  mov dword ptr [ebp - 0xac], 5 
005a498f  call ebx 
005a4991  mov ecx, dword ptr [esi + 0x64] 
005a4994  mov edx, eax 
005a4996  add ecx, 0x30 
005a4999  call dword ptr [0x5ea2cc] __vbaVarMove
005a499f  lea ecx, [ebp - 0x5c] 
005a49a2  call dword ptr [0x5ea2d8] __vbaFreeVar
005a49a8  mov edx, dword ptr [esi + 0x64] 
005a49ab  add edx, 0x40 
005a49ae  push edx 
005a49af  lea eax, [ebp - 0xac] 
005a49b5  push eax 
005a49b6  lea ecx, [ebp - 0x5c] 
005a49b9  push ecx 
005a49ba  mov dword ptr [ebp - 0xa4], 0x9999999a 
005a49c4  mov dword ptr [ebp - 0xa0], 0x3fc99999 
005a49ce  mov dword ptr [ebp - 0xac], 5 
005a49d8  call ebx 
005a49da  mov ecx, dword ptr [esi + 0x64] 
005a49dd  mov edx, eax 
005a49df  add ecx, 0x40 
005a49e2  call dword ptr [0x5ea2cc] __vbaVarMove
005a49e8  lea ecx, [ebp - 0x5c] 
005a49eb  call dword ptr [0x5ea2d8] __vbaFreeVar
005a49f1  mov eax, 2 
005a49f6  lea edx, [ebp - 0xac] 
005a49fc  mov dword ptr [ebp - 0xac], eax 
005a4a02  mov dword ptr [ebp - 0xbc], eax 
005a4a08  mov dword ptr [ebp - 0xc4], eax 
005a4a0e  mov dword ptr [ebp - 0xcc], eax 
005a4a14  push edx 
005a4a15  lea eax, [ebp - 0xbc] 
005a4a1b  mov dword ptr [ebp - 0xa4], 1 
005a4a25  mov dword ptr [ebp - 0xb4], 3 
005a4a2f  push eax 
005a4a30  lea ecx, [ebp - 0xcc] 
005a4a36  push ecx 
005a4a37  lea edx, [ebp - 0x11c] 
005a4a3d  push edx 
005a4a3e  lea eax, [ebp - 0x10c] 
005a4a44  push eax 
005a4a45  lea ecx, [ebp - 0x24] 
005a4a48  push ecx 
005a4a49  call dword ptr [0x5ea340] __vbaVarForInit
005a4a4f  test eax, eax 
005a4a51  je 0x5a4dd3 
005a4a57  lea edx, [ebp - 0x24] 
005a4a5a  push edx 
005a4a5b  call dword ptr [0x5ea4a0] __vbaI4Var
005a4a61  mov ebx, eax 
005a4a63  cmp ebx, 5 
005a4a66  jb 0x5a4a6e 
005a4a68  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005a4a6e  mov ecx, dword ptr [esi + 0x64] 
005a4a71  shl ebx, 4 
005a4a74  add ebx, ecx 
005a4a76  push ebx 
005a4a77  lea eax, [ebp - 0xac] 
005a4a7d  push eax 
005a4a7e  mov dword ptr [ebp - 0xa4], 0x168 
005a4a88  mov dword ptr [ebp - 0xac], 0x8002 
005a4a92  call dword ptr [0x5ea2ac] __vbaVarTstGt
005a4a98  test ax, ax 
005a4a9b  je 0x5a4ade 
005a4a9d  lea ecx, [ebp - 0x24] 
005a4aa0  push ecx 
005a4aa1  mov dword ptr [ebp - 0xa4], 0 
005a4aab  mov dword ptr [ebp - 0xac], 2 
005a4ab5  call dword ptr [0x5ea4a0] __vbaI4Var
005a4abb  mov ebx, eax 
005a4abd  cmp ebx, 5 
005a4ac0  jb 0x5a4ac8 
005a4ac2  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005a4ac8  mov eax, dword ptr [esi + 0x64] 
005a4acb  mov ecx, ebx 
005a4acd  shl ecx, 4 
005a4ad0  lea edx, [ebp - 0xac] 
005a4ad6  add ecx, eax 
005a4ad8  call dword ptr [0x5ea2cc] __vbaVarMove
005a4ade  lea edx, [ebp - 0x24] 
005a4ae1  push edx 
005a4ae2  call dword ptr [0x5ea4a0] __vbaI4Var
005a4ae8  mov ebx, eax 
005a4aea  cmp ebx, 5 
005a4aed  jb 0x5a4af5 
005a4aef  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005a4af5  mov ecx, dword ptr [esi + 0x64] 
005a4af8  shl ebx, 4 
005a4afb  add ebx, ecx 
005a4afd  push ebx 
005a4afe  call dword ptr [0x5ea48c] __vbaR8Var
005a4b04  sub esp, 8 
005a4b07  fstp qword ptr [esp] 
005a4b0a  call dword ptr [0x5ea2b4] rtcCos
005a4b10  mov eax, dword ptr [esi] 
005a4b12  fstp qword ptr [ebp - 0xd8] 
005a4b18  push esi 
005a4b19  call dword ptr [eax + 0x30c] 
005a4b1f  push eax 
005a4b20  lea ecx, [ebp - 0x44] 
005a4b23  push ecx 
005a4b24  call edi 
005a4b26  mov ebx, dword ptr [eax] 
005a4b28  lea edx, [ebp - 0x48] 
005a4b2b  mov dword ptr [ebp - 0xf0], eax 
005a4b31  push edx 
005a4b32  lea eax, [ebp - 0x24] 
005a4b35  push eax 
005a4b36  call dword ptr [0x5ea450] __vbaI2Var
005a4b3c  mov dword ptr [ebp - 0x18c], ebx 
005a4b42  mov ebx, dword ptr [ebp - 0xf0] 
005a4b48  mov ecx, dword ptr [ebp - 0x18c] 
005a4b4e  push eax 
005a4b4f  push ebx 
005a4b50  call dword ptr [ecx + 0x40] 
005a4b53  test eax, eax 
005a4b55  jge 0x5a4b66 
005a4b57  push 0x40 
005a4b59  push 0x40dadc 
005a4b5e  push ebx 
005a4b5f  push eax 
005a4b60  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4b66  mov edx, dword ptr [ebp - 0x48] 
005a4b69  mov eax, dword ptr [esi] 
005a4b6b  push esi 
005a4b6c  mov dword ptr [ebp - 0xf8], edx 
005a4b72  call dword ptr [eax + 0x30c] 
005a4b78  push eax 
005a4b79  lea ecx, [ebp - 0x3c] 
005a4b7c  push ecx 
005a4b7d  call edi 
005a4b7f  mov ebx, dword ptr [eax] 
005a4b81  lea edx, [ebp - 0x40] 
005a4b84  mov dword ptr [ebp - 0xe0], eax 
005a4b8a  push edx 
005a4b8b  lea eax, [ebp - 0x24] 
005a4b8e  push eax 
005a4b8f  call dword ptr [0x5ea450] __vbaI2Var
005a4b95  mov dword ptr [ebp - 0x190], ebx 
005a4b9b  mov ebx, dword ptr [ebp - 0xe0] 
005a4ba1  mov ecx, dword ptr [ebp - 0x190] 
005a4ba7  push eax 
005a4ba8  push ebx 
005a4ba9  call dword ptr [ecx + 0x40] 
005a4bac  test eax, eax 
005a4bae  jge 0x5a4bbf 
005a4bb0  push 0x40 
005a4bb2  push 0x40dadc 
005a4bb7  push ebx 
005a4bb8  push eax 
005a4bb9  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4bbf  mov eax, dword ptr [ebp - 0x40] 
005a4bc2  mov edx, dword ptr [eax] 
005a4bc4  lea ecx, [ebp - 0xd0] 
005a4bca  push ecx 
005a4bcb  push eax 
005a4bcc  mov ebx, eax 
005a4bce  call dword ptr [edx + 0x60] 
005a4bd1  test eax, eax 
005a4bd3  jge 0x5a4be4 
005a4bd5  push 0x60 
005a4bd7  push 0x4113c0 
005a4bdc  push ebx 
005a4bdd  push eax 
005a4bde  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4be4  fld qword ptr [ebp - 0xd8] 
005a4bea  mov ebx, dword ptr [ebp - 0xf8] 
005a4bf0  fmul qword ptr [0x401c10] 
005a4bf6  mov edx, dword ptr [ebx] 
005a4bf8  fadd dword ptr [ebp - 0xd0] 
005a4bfe  push ecx 
005a4bff  fnstsw ax 
005a4c01  test al, 0xd 
005a4c03  jne 0x5a613f 
005a4c09  fstp dword ptr [ebp - 0x194] 
005a4c0f  fld dword ptr [ebp - 0x194] 
005a4c15  fstp dword ptr [esp] 
005a4c18  push ebx 
005a4c19  call dword ptr [edx + 0x74] 
005a4c1c  test eax, eax 
005a4c1e  jge 0x5a4c2f 
005a4c20  push 0x74 
005a4c22  push 0x4113c0 
005a4c27  push ebx 
005a4c28  push eax 
005a4c29  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4c2f  lea eax, [ebp - 0x48] 
005a4c32  push eax 
005a4c33  lea ecx, [ebp - 0x44] 
005a4c36  push ecx 
005a4c37  lea edx, [ebp - 0x40] 
005a4c3a  push edx 
005a4c3b  lea eax, [ebp - 0x3c] 
005a4c3e  push eax 
005a4c3f  push 4 
005a4c41  call dword ptr [0x5ea300] __vbaFreeObjList
005a4c47  add esp, 0x14 
005a4c4a  lea ecx, [ebp - 0x24] 
005a4c4d  push ecx 
005a4c4e  call dword ptr [0x5ea4a0] __vbaI4Var
005a4c54  mov ebx, eax 
005a4c56  cmp ebx, 5 
005a4c59  jb 0x5a4c61 
005a4c5b  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
005a4c61  mov edx, dword ptr [esi + 0x64] 
005a4c64  shl ebx, 4 
005a4c67  add ebx, edx 
005a4c69  push ebx 
005a4c6a  call dword ptr [0x5ea48c] __vbaR8Var
005a4c70  sub esp, 8 
005a4c73  fstp qword ptr [esp] 
005a4c76  call dword ptr [0x5ea2a4] rtcSin
005a4c7c  mov edx, dword ptr [esi] 
005a4c7e  fstp qword ptr [ebp - 0xd8] 
005a4c84  push esi 
005a4c85  call dword ptr [edx + 0x30c] 
005a4c8b  push eax 
005a4c8c  lea eax, [ebp - 0x44] 
005a4c8f  push eax 
005a4c90  call edi 
005a4c92  mov ebx, dword ptr [eax] 
005a4c94  lea ecx, [ebp - 0x48] 
005a4c97  push ecx 
005a4c98  lea edx, [ebp - 0x24] 
005a4c9b  push edx 
005a4c9c  mov dword ptr [ebp - 0xf0], eax 
005a4ca2  call dword ptr [0x5ea450] __vbaI2Var
005a4ca8  mov dword ptr [ebp - 0x198], ebx 
005a4cae  mov ebx, dword ptr [ebp - 0xf0] 
005a4cb4  push eax 
005a4cb5  mov eax, dword ptr [ebp - 0x198] 
005a4cbb  push ebx 
005a4cbc  call dword ptr [eax + 0x40] 
005a4cbf  test eax, eax 
005a4cc1  jge 0x5a4cd2 
005a4cc3  push 0x40 
005a4cc5  push 0x40dadc 
005a4cca  push ebx 
005a4ccb  push eax 
005a4ccc  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4cd2  mov ecx, dword ptr [ebp - 0x48] 
005a4cd5  mov edx, dword ptr [esi] 
005a4cd7  push esi 
005a4cd8  mov dword ptr [ebp - 0xf8], ecx 
005a4cde  call dword ptr [edx + 0x30c] 
005a4ce4  push eax 
005a4ce5  lea eax, [ebp - 0x3c] 
005a4ce8  push eax 
005a4ce9  call edi 
005a4ceb  mov ebx, dword ptr [eax] 
005a4ced  lea ecx, [ebp - 0x40] 
005a4cf0  push ecx 
005a4cf1  lea edx, [ebp - 0x24] 
005a4cf4  push edx 
005a4cf5  mov dword ptr [ebp - 0xe0], eax 
005a4cfb  call dword ptr [0x5ea450] __vbaI2Var
005a4d01  mov dword ptr [ebp - 0x19c], ebx 
005a4d07  mov ebx, dword ptr [ebp - 0xe0] 
005a4d0d  push eax 
005a4d0e  mov eax, dword ptr [ebp - 0x19c] 
005a4d14  push ebx 
005a4d15  call dword ptr [eax + 0x40] 
005a4d18  test eax, eax 
005a4d1a  jge 0x5a4d2b 
005a4d1c  push 0x40 
005a4d1e  push 0x40dadc 
005a4d23  push ebx 
005a4d24  push eax 
005a4d25  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4d2b  mov eax, dword ptr [ebp - 0x40] 
005a4d2e  mov ecx, dword ptr [eax] 
005a4d30  lea edx, [ebp - 0xd0] 
005a4d36  push edx 
005a4d37  push eax 
005a4d38  mov ebx, eax 
005a4d3a  call dword ptr [ecx + 0x68] 
005a4d3d  test eax, eax 
005a4d3f  jge 0x5a4d50 
005a4d41  push 0x68 
005a4d43  push 0x4113c0 
005a4d48  push ebx 
005a4d49  push eax 
005a4d4a  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4d50  fld qword ptr [ebp - 0xd8] 
005a4d56  mov ebx, dword ptr [ebp - 0xf8] 
005a4d5c  fmul qword ptr [0x401c10] 
005a4d62  mov ecx, dword ptr [ebx] 
005a4d64  fadd dword ptr [ebp - 0xd0] 
005a4d6a  push ecx 
005a4d6b  fnstsw ax 
005a4d6d  test al, 0xd 
005a4d6f  jne 0x5a613f 
005a4d75  fstp dword ptr [ebp - 0x1a0] 
005a4d7b  fld dword ptr [ebp - 0x1a0] 
005a4d81  fstp dword ptr [esp] 
005a4d84  push ebx 
005a4d85  call dword ptr [ecx + 0x7c] 
005a4d88  test eax, eax 
005a4d8a  jge 0x5a4d9b 
005a4d8c  push 0x7c 
005a4d8e  push 0x4113c0 
005a4d93  push ebx 
005a4d94  push eax 
005a4d95  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4d9b  lea edx, [ebp - 0x48] 
005a4d9e  push edx 
005a4d9f  lea eax, [ebp - 0x44] 
005a4da2  push eax 
005a4da3  lea ecx, [ebp - 0x40] 
005a4da6  push ecx 
005a4da7  lea edx, [ebp - 0x3c] 
005a4daa  push edx 
005a4dab  push 4 
005a4dad  call dword ptr [0x5ea300] __vbaFreeObjList
005a4db3  add esp, 0x14 
005a4db6  lea eax, [ebp - 0x11c] 
005a4dbc  push eax 
005a4dbd  lea ecx, [ebp - 0x10c] 
005a4dc3  push ecx 
005a4dc4  lea edx, [ebp - 0x24] 
005a4dc7  push edx 
005a4dc8  call dword ptr [0x5ea508] __vbaVarForNext
005a4dce  jmp 0x5a4a4f 
005a4dd3  mov eax, dword ptr [0x5e0588] 
005a4dd8  test eax, eax 
005a4dda  jne 0x5a4dec 
005a4ddc  push 0x5e0588 
005a4de1  push 0x4090f8 
005a4de6  call dword ptr [0x5ea460] __vbaNew2
005a4dec  mov ebx, dword ptr [0x5e0588] 
005a4df2  mov eax, dword ptr [ebx] 
005a4df4  lea ecx, [ebp - 0x5c] 
005a4df7  push ecx 
005a4df8  push ebx 
005a4df9  call dword ptr [eax + 0x754] 
005a4dff  test eax, eax 
005a4e01  jge 0x5a4e15 
005a4e03  push 0x754 
005a4e08  push 0x40cc9c 
005a4e0d  push ebx 
005a4e0e  push eax 
005a4e0f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a4e15  lea edx, [ebp - 0x5c] 
005a4e18  push edx 
005a4e19  call dword ptr [0x5ea2e8] __vbaStrVarMove
005a4e1f  mov dword ptr [ebp - 0x64], eax 
005a4e22  mov eax, 8 
005a4e27  mov dword ptr [ebp - 0x6c], eax 
005a4e2a  mov dword ptr [ebp - 0xac], eax 
005a4e30  mov eax, dword ptr [0x5e0588] 
005a4e35  test eax, eax 
005a4e37  mov dword ptr [ebp - 0xa4], 0x410da0 
005a4e41  jne 0x5a4e58 
005a4e43  push 0x5e0588 
005a4e48  push 0x4090f8 
005a4e4d  call dword ptr [0x5ea460] __vbaNew2
005a4e53  mov eax, dword ptr [0x5e0588] 
005a4e58  mov edx, dword ptr [ebp - 0x6c] 
005a4e5b  sub esp, 0x10 
005a4e5e  mov ecx, esp 
005a4e60  mov dword ptr [ecx], edx 
005a4e62  mov edx, dword ptr [ebp - 0x68] 
005a4e65  mov dword ptr [ecx + 4], edx 
005a4e68  mov edx, dword ptr [ebp - 0x64] 
005a4e6b  mov dword ptr [ecx + 8], edx 
005a4e6e  mov edx, dword ptr [ebp - 0x60] 
005a4e71  mov dword ptr [ecx + 0xc], edx 
005a4e74  mov edx, dword ptr [ebp - 0xac] 
005a4e7a  sub esp, 0x10 
005a4e7d  mov ecx, esp 
005a4e7f  mov dword ptr [ecx], edx 
005a4e81  mov edx, dword ptr [ebp - 0xa8] 
005a4e87  mov dword ptr [ecx + 4], edx 
005a4e8a  mov edx, dword ptr [ebp - 0xa4] 
005a4e90  mov dword ptr [ecx + 8], edx 
005a4e93  mov edx, dword ptr [ebp - 0xa0] 
005a4e99  push 2 
005a4e9b  push 0x1e 
005a4e9d  mov dword ptr [ecx + 0xc], edx 
005a4ea0  mov ecx, dword ptr [eax] 
005a4ea2  push eax 
005a4ea3  call dword ptr [ecx + 0x34c] 
005a4ea9  push eax 
005a4eaa  lea edx, [ebp - 0x3c] 
005a4ead  push edx 
005a4eae  call edi 
005a4eb0  mov ebx, dword ptr [0x5ea3e4] 
005a4eb6  push eax 
005a4eb7  lea eax, [ebp - 0x7c] 
005a4eba  push eax 
005a4ebb  call ebx 
005a4ebd  add esp, 0x30 
005a4ec0  push eax 
005a4ec1  call dword ptr [0x5ea3e0] __vbaR4Var
005a4ec7  fstp dword ptr [ebp - 0xb4] 
005a4ecd  lea ecx, [esi + 0x48] 
005a4ed0  lea edx, [ebp - 0xbc] 
005a4ed6  mov dword ptr [ebp - 0xbc], 4 
005a4ee0  call dword ptr [0x5ea2cc] __vbaVarMove
005a4ee6  lea ecx, [ebp - 0x3c] 
005a4ee9  call dword ptr [0x5ea514] __vbaFreeObj
005a4eef  lea ecx, [ebp - 0x7c] 
005a4ef2  push ecx 
005a4ef3  lea edx, [ebp - 0x6c] 
005a4ef6  push edx 
005a4ef7  lea eax, [ebp - 0x5c] 
005a4efa  push eax 
005a4efb  push 3 
005a4efd  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a4f03  add esp, 0x10 
005a4f06  lea eax, [esi + 0x48] 
005a4f09  push eax 
005a4f0a  lea ecx, [ebp - 0x5c] 
005a4f0d  push ecx 
005a4f0e  mov dword ptr [ebp - 0xa4], 0x2d 
005a4f18  mov dword ptr [ebp - 0xac], 0x8002 
005a4f22  call dword ptr [0x5ea3b0] __vbaVarAbs
005a4f28  push eax 
005a4f29  lea edx, [ebp - 0xac] 
005a4f2f  push edx 
005a4f30  call dword ptr [0x5ea2ac] __vbaVarTstGt
005a4f36  test ax, ax 
005a4f39  je 0x5a4f7b 
005a4f3b  lea eax, [esi + 0x48] 
005a4f3e  push eax 
005a4f3f  call dword ptr [0x5ea48c] __vbaR8Var
005a4f45  sub esp, 8 
005a4f48  fstp qword ptr [esp] 
005a4f4b  call dword ptr [0x5ea304] __vbaR8Sgn
005a4f51  imul ax, ax, 0x2d 
005a4f55  jo 0x5a6144 
005a4f5b  lea edx, [ebp - 0xac] 
005a4f61  lea ecx, [esi + 0x48] 
005a4f64  mov word ptr [ebp - 0xa4], ax 
005a4f6b  mov dword ptr [ebp - 0xac], 2 
005a4f75  call dword ptr [0x5ea2cc] __vbaVarMove
005a4f7b  lea eax, [esi + 0x48] 
005a4f7e  push eax 
005a4f7f  lea eax, [ebp - 0xac] 
005a4f85  push eax 
005a4f86  lea ecx, [ebp - 0x5c] 
005a4f89  push ecx 
005a4f8a  mov dword ptr [ebp - 0xa4], 5 
005a4f94  mov dword ptr [ebp - 0xac], 2 
005a4f9e  call dword ptr [0x5ea434] __vbaVarDiv
005a4fa4  push eax 
005a4fa5  lea edx, [ebp - 0x6c] 
005a4fa8  push edx 
005a4fa9  call dword ptr [0x5ea468] __vbaVarInt
005a4faf  mov edx, eax 
005a4fb1  lea ecx, [esi + 0x48] 
005a4fb4  call dword ptr [0x5ea2cc] __vbaVarMove
005a4fba  lea edx, [esi + 0x48] 
005a4fbd  lea ecx, [ebp - 0x12c] 
005a4fc3  call dword ptr [0x5ea4d0] __vbaVarCopy
005a4fc9  lea eax, [ebp - 0x12c] 
005a4fcf  push eax 
005a4fd0  lea ecx, [ebp - 0xac] 
005a4fd6  push ecx 
005a4fd7  mov dword ptr [ebp - 0xa4], 9 
005a4fe1  mov dword ptr [ebp - 0xac], 0x8002 
005a4feb  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a4ff1  test ax, ax 
005a4ff4  je 0x5a504a 
005a4ff6  mov edx, dword ptr [esi] 
005a4ff8  push 0x40c928 
005a4ffd  push 0 
005a4fff  push 4 
005a5001  push esi 
005a5002  call dword ptr [edx + 0x34c] 
005a5008  push eax 
005a5009  lea eax, [ebp - 0x3c] 
005a500c  push eax 
005a500d  call edi 
005a500f  push eax 
005a5010  lea ecx, [ebp - 0x5c] 
005a5013  push ecx 
005a5014  call ebx 
005a5016  add esp, 0x10 
005a5019  push eax 
005a501a  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5020  push eax 
005a5021  lea edx, [ebp - 0x40] 
005a5024  push edx 
005a5025  call edi 
005a5027  lea ecx, [ebp - 0x44] 
005a502a  push ecx 
005a502b  lea edx, [ebp - 0x6c] 
005a502e  mov ebx, eax 
005a5030  push edx 
005a5031  mov dword ptr [ebp - 0x64], 0xa 
005a5038  mov dword ptr [ebp - 0x6c], 2 
005a503f  mov eax, dword ptr [ebx] 
005a5041  push ebx 
005a5042  call dword ptr [eax + 0x24] 
005a5045  jmp 0x5a571b 
005a504a  lea ecx, [ebp - 0x12c] 
005a5050  push ecx 
005a5051  lea edx, [ebp - 0xac] 
005a5057  push edx 
005a5058  mov dword ptr [ebp - 0xa4], 8 
005a5062  mov dword ptr [ebp - 0xac], 0x8002 
005a506c  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a5072  test ax, ax 
005a5075  je 0x5a50b6 
005a5077  mov eax, dword ptr [esi] 
005a5079  push 0x40c928 
005a507e  push 0 
005a5080  push 4 
005a5082  push esi 
005a5083  call dword ptr [eax + 0x34c] 
005a5089  push eax 
005a508a  lea ecx, [ebp - 0x3c] 
005a508d  push ecx 
005a508e  call edi 
005a5090  push eax 
005a5091  lea edx, [ebp - 0x5c] 
005a5094  push edx 
005a5095  call ebx 
005a5097  add esp, 0x10 
005a509a  push eax 
005a509b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a50a1  push eax 
005a50a2  lea eax, [ebp - 0x40] 
005a50a5  push eax 
005a50a6  call edi 
005a50a8  mov ebx, eax 
005a50aa  mov dword ptr [ebp - 0x64], 9 
005a50b1  jmp 0x5a5706 
005a50b6  lea ecx, [ebp - 0x12c] 
005a50bc  push ecx 
005a50bd  lea edx, [ebp - 0xac] 
005a50c3  push edx 
005a50c4  mov dword ptr [ebp - 0xa4], 7 
005a50ce  mov dword ptr [ebp - 0xac], 0x8002 
005a50d8  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a50de  test ax, ax 
005a50e1  je 0x5a5122 
005a50e3  mov eax, dword ptr [esi] 
005a50e5  push 0x40c928 
005a50ea  push 0 
005a50ec  push 4 
005a50ee  push esi 
005a50ef  call dword ptr [eax + 0x34c] 
005a50f5  push eax 
005a50f6  lea ecx, [ebp - 0x3c] 
005a50f9  push ecx 
005a50fa  call edi 
005a50fc  push eax 
005a50fd  lea edx, [ebp - 0x5c] 
005a5100  push edx 
005a5101  call ebx 
005a5103  add esp, 0x10 
005a5106  push eax 
005a5107  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a510d  push eax 
005a510e  lea eax, [ebp - 0x40] 
005a5111  push eax 
005a5112  call edi 
005a5114  mov ebx, eax 
005a5116  mov dword ptr [ebp - 0x64], 8 
005a511d  jmp 0x5a5706 
005a5122  lea ecx, [ebp - 0x12c] 
005a5128  push ecx 
005a5129  lea edx, [ebp - 0xac] 
005a512f  push edx 
005a5130  mov dword ptr [ebp - 0xa4], 6 
005a513a  mov dword ptr [ebp - 0xac], 0x8002 
005a5144  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a514a  test ax, ax 
005a514d  je 0x5a518e 
005a514f  mov eax, dword ptr [esi] 
005a5151  push 0x40c928 
005a5156  push 0 
005a5158  push 4 
005a515a  push esi 
005a515b  call dword ptr [eax + 0x34c] 
005a5161  push eax 
005a5162  lea ecx, [ebp - 0x3c] 
005a5165  push ecx 
005a5166  call edi 
005a5168  push eax 
005a5169  lea edx, [ebp - 0x5c] 
005a516c  push edx 
005a516d  call ebx 
005a516f  add esp, 0x10 
005a5172  push eax 
005a5173  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5179  push eax 
005a517a  lea eax, [ebp - 0x40] 
005a517d  push eax 
005a517e  call edi 
005a5180  mov ebx, eax 
005a5182  mov dword ptr [ebp - 0x64], 7 
005a5189  jmp 0x5a5706 
005a518e  lea ecx, [ebp - 0x12c] 
005a5194  push ecx 
005a5195  lea edx, [ebp - 0xac] 
005a519b  push edx 
005a519c  mov dword ptr [ebp - 0xa4], 5 
005a51a6  mov dword ptr [ebp - 0xac], 0x8002 
005a51b0  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a51b6  test ax, ax 
005a51b9  je 0x5a51fa 
005a51bb  mov eax, dword ptr [esi] 
005a51bd  push 0x40c928 
005a51c2  push 0 
005a51c4  push 4 
005a51c6  push esi 
005a51c7  call dword ptr [eax + 0x34c] 
005a51cd  push eax 
005a51ce  lea ecx, [ebp - 0x3c] 
005a51d1  push ecx 
005a51d2  call edi 
005a51d4  push eax 
005a51d5  lea edx, [ebp - 0x5c] 
005a51d8  push edx 
005a51d9  call ebx 
005a51db  add esp, 0x10 
005a51de  push eax 
005a51df  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a51e5  push eax 
005a51e6  lea eax, [ebp - 0x40] 
005a51e9  push eax 
005a51ea  call edi 
005a51ec  mov ebx, eax 
005a51ee  mov dword ptr [ebp - 0x64], 6 
005a51f5  jmp 0x5a5706 
005a51fa  lea ecx, [ebp - 0x12c] 
005a5200  push ecx 
005a5201  lea edx, [ebp - 0xac] 
005a5207  push edx 
005a5208  mov dword ptr [ebp - 0xa4], 4 
005a5212  mov dword ptr [ebp - 0xac], 0x8002 
005a521c  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a5222  test ax, ax 
005a5225  je 0x5a5266 
005a5227  mov eax, dword ptr [esi] 
005a5229  push 0x40c928 
005a522e  push 0 
005a5230  push 4 
005a5232  push esi 
005a5233  call dword ptr [eax + 0x34c] 
005a5239  push eax 
005a523a  lea ecx, [ebp - 0x3c] 
005a523d  push ecx 
005a523e  call edi 
005a5240  push eax 
005a5241  lea edx, [ebp - 0x5c] 
005a5244  push edx 
005a5245  call ebx 
005a5247  add esp, 0x10 
005a524a  push eax 
005a524b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5251  push eax 
005a5252  lea eax, [ebp - 0x40] 
005a5255  push eax 
005a5256  call edi 
005a5258  mov ebx, eax 
005a525a  mov dword ptr [ebp - 0x64], 5 
005a5261  jmp 0x5a5706 
005a5266  lea ecx, [ebp - 0x12c] 
005a526c  push ecx 
005a526d  lea edx, [ebp - 0xac] 
005a5273  push edx 
005a5274  mov dword ptr [ebp - 0xa4], 3 
005a527e  mov dword ptr [ebp - 0xac], 0x8002 
005a5288  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a528e  test ax, ax 
005a5291  je 0x5a52d2 
005a5293  mov eax, dword ptr [esi] 
005a5295  push 0x40c928 
005a529a  push 0 
005a529c  push 4 
005a529e  push esi 
005a529f  call dword ptr [eax + 0x34c] 
005a52a5  push eax 
005a52a6  lea ecx, [ebp - 0x3c] 
005a52a9  push ecx 
005a52aa  call edi 
005a52ac  push eax 
005a52ad  lea edx, [ebp - 0x5c] 
005a52b0  push edx 
005a52b1  call ebx 
005a52b3  add esp, 0x10 
005a52b6  push eax 
005a52b7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a52bd  push eax 
005a52be  lea eax, [ebp - 0x40] 
005a52c1  push eax 
005a52c2  call edi 
005a52c4  mov ebx, eax 
005a52c6  mov dword ptr [ebp - 0x64], 4 
005a52cd  jmp 0x5a5706 
005a52d2  lea ecx, [ebp - 0x12c] 
005a52d8  push ecx 
005a52d9  lea edx, [ebp - 0xac] 
005a52df  push edx 
005a52e0  mov dword ptr [ebp - 0xa4], 2 
005a52ea  mov dword ptr [ebp - 0xac], 0x8002 
005a52f4  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a52fa  test ax, ax 
005a52fd  je 0x5a533e 
005a52ff  mov eax, dword ptr [esi] 
005a5301  push 0x40c928 
005a5306  push 0 
005a5308  push 4 
005a530a  push esi 
005a530b  call dword ptr [eax + 0x34c] 
005a5311  push eax 
005a5312  lea ecx, [ebp - 0x3c] 
005a5315  push ecx 
005a5316  call edi 
005a5318  push eax 
005a5319  lea edx, [ebp - 0x5c] 
005a531c  push edx 
005a531d  call ebx 
005a531f  add esp, 0x10 
005a5322  push eax 
005a5323  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5329  push eax 
005a532a  lea eax, [ebp - 0x40] 
005a532d  push eax 
005a532e  call edi 
005a5330  mov ebx, eax 
005a5332  mov dword ptr [ebp - 0x64], 3 
005a5339  jmp 0x5a5706 
005a533e  lea ecx, [ebp - 0x12c] 
005a5344  push ecx 
005a5345  lea edx, [ebp - 0xac] 
005a534b  push edx 
005a534c  mov dword ptr [ebp - 0xa4], 1 
005a5356  mov dword ptr [ebp - 0xac], 0x8002 
005a5360  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a5366  test ax, ax 
005a5369  je 0x5a53ae 
005a536b  mov eax, dword ptr [esi] 
005a536d  push 0x40c928 
005a5372  push 0 
005a5374  push 4 
005a5376  push esi 
005a5377  call dword ptr [eax + 0x34c] 
005a537d  push eax 
005a537e  lea ecx, [ebp - 0x3c] 
005a5381  push ecx 
005a5382  call edi 
005a5384  push eax 
005a5385  lea edx, [ebp - 0x5c] 
005a5388  push edx 
005a5389  call ebx 
005a538b  add esp, 0x10 
005a538e  push eax 
005a538f  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5395  push eax 
005a5396  lea eax, [ebp - 0x40] 
005a5399  push eax 
005a539a  call edi 
005a539c  mov ebx, eax 
005a539e  mov eax, 2 
005a53a3  mov dword ptr [ebp - 0x64], eax 
005a53a6  mov dword ptr [ebp - 0x6c], eax 
005a53a9  jmp 0x5a570d 
005a53ae  lea ecx, [ebp - 0x12c] 
005a53b4  push ecx 
005a53b5  lea edx, [ebp - 0xac] 
005a53bb  push edx 
005a53bc  mov dword ptr [ebp - 0xa4], 0 
005a53c6  mov dword ptr [ebp - 0xac], 0x8002 
005a53d0  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a53d6  test ax, ax 
005a53d9  je 0x5a541a 
005a53db  mov eax, dword ptr [esi] 
005a53dd  push 0x40c928 
005a53e2  push 0 
005a53e4  push 4 
005a53e6  push esi 
005a53e7  call dword ptr [eax + 0x34c] 
005a53ed  push eax 
005a53ee  lea ecx, [ebp - 0x3c] 
005a53f1  push ecx 
005a53f2  call edi 
005a53f4  push eax 
005a53f5  lea edx, [ebp - 0x5c] 
005a53f8  push edx 
005a53f9  call ebx 
005a53fb  add esp, 0x10 
005a53fe  push eax 
005a53ff  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5405  push eax 
005a5406  lea eax, [ebp - 0x40] 
005a5409  push eax 
005a540a  call edi 
005a540c  mov ebx, eax 
005a540e  mov dword ptr [ebp - 0x64], 1 
005a5415  jmp 0x5a5706 
005a541a  lea ecx, [ebp - 0x12c] 
005a5420  push ecx 
005a5421  lea edx, [ebp - 0xac] 
005a5427  push edx 
005a5428  mov dword ptr [ebp - 0xa4], 0xffffffff 
005a5432  mov dword ptr [ebp - 0xac], 0x8002 
005a543c  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a5442  test ax, ax 
005a5445  je 0x5a5486 
005a5447  mov eax, dword ptr [esi] 
005a5449  push 0x40c928 
005a544e  push 0 
005a5450  push 4 
005a5452  push esi 
005a5453  call dword ptr [eax + 0x34c] 
005a5459  push eax 
005a545a  lea ecx, [ebp - 0x3c] 
005a545d  push ecx 
005a545e  call edi 
005a5460  push eax 
005a5461  lea edx, [ebp - 0x5c] 
005a5464  push edx 
005a5465  call ebx 
005a5467  add esp, 0x10 
005a546a  push eax 
005a546b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5471  push eax 
005a5472  lea eax, [ebp - 0x40] 
005a5475  push eax 
005a5476  call edi 
005a5478  mov ebx, eax 
005a547a  mov dword ptr [ebp - 0x64], 0xb 
005a5481  jmp 0x5a5706 
005a5486  lea ecx, [ebp - 0x12c] 
005a548c  push ecx 
005a548d  lea edx, [ebp - 0xac] 
005a5493  push edx 
005a5494  mov dword ptr [ebp - 0xa4], 0xfffffffe 
005a549e  mov dword ptr [ebp - 0xac], 0x8002 
005a54a8  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a54ae  test ax, ax 
005a54b1  je 0x5a54f2 
005a54b3  mov eax, dword ptr [esi] 
005a54b5  push 0x40c928 
005a54ba  push 0 
005a54bc  push 4 
005a54be  push esi 
005a54bf  call dword ptr [eax + 0x34c] 
005a54c5  push eax 
005a54c6  lea ecx, [ebp - 0x3c] 
005a54c9  push ecx 
005a54ca  call edi 
005a54cc  push eax 
005a54cd  lea edx, [ebp - 0x5c] 
005a54d0  push edx 
005a54d1  call ebx 
005a54d3  add esp, 0x10 
005a54d6  push eax 
005a54d7  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a54dd  push eax 
005a54de  lea eax, [ebp - 0x40] 
005a54e1  push eax 
005a54e2  call edi 
005a54e4  mov ebx, eax 
005a54e6  mov dword ptr [ebp - 0x64], 0xc 
005a54ed  jmp 0x5a5706 
005a54f2  lea ecx, [ebp - 0x12c] 
005a54f8  push ecx 
005a54f9  lea edx, [ebp - 0xac] 
005a54ff  push edx 
005a5500  mov dword ptr [ebp - 0xa4], 0xfffffffd 
005a550a  mov dword ptr [ebp - 0xac], 0x8002 
005a5514  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a551a  test ax, ax 
005a551d  je 0x5a555e 
005a551f  mov eax, dword ptr [esi] 
005a5521  push 0x40c928 
005a5526  push 0 
005a5528  push 4 
005a552a  push esi 
005a552b  call dword ptr [eax + 0x34c] 
005a5531  push eax 
005a5532  lea ecx, [ebp - 0x3c] 
005a5535  push ecx 
005a5536  call edi 
005a5538  push eax 
005a5539  lea edx, [ebp - 0x5c] 
005a553c  push edx 
005a553d  call ebx 
005a553f  add esp, 0x10 
005a5542  push eax 
005a5543  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5549  push eax 
005a554a  lea eax, [ebp - 0x40] 
005a554d  push eax 
005a554e  call edi 
005a5550  mov ebx, eax 
005a5552  mov dword ptr [ebp - 0x64], 0xd 
005a5559  jmp 0x5a5706 
005a555e  lea ecx, [ebp - 0x12c] 
005a5564  push ecx 
005a5565  lea edx, [ebp - 0xac] 
005a556b  push edx 
005a556c  mov dword ptr [ebp - 0xa4], 0xfffffffc 
005a5576  mov dword ptr [ebp - 0xac], 0x8002 
005a5580  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a5586  test ax, ax 
005a5589  je 0x5a55ca 
005a558b  mov eax, dword ptr [esi] 
005a558d  push 0x40c928 
005a5592  push 0 
005a5594  push 4 
005a5596  push esi 
005a5597  call dword ptr [eax + 0x34c] 
005a559d  push eax 
005a559e  lea ecx, [ebp - 0x3c] 
005a55a1  push ecx 
005a55a2  call edi 
005a55a4  push eax 
005a55a5  lea edx, [ebp - 0x5c] 
005a55a8  push edx 
005a55a9  call ebx 
005a55ab  add esp, 0x10 
005a55ae  push eax 
005a55af  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a55b5  push eax 
005a55b6  lea eax, [ebp - 0x40] 
005a55b9  push eax 
005a55ba  call edi 
005a55bc  mov ebx, eax 
005a55be  mov dword ptr [ebp - 0x64], 0xe 
005a55c5  jmp 0x5a5706 
005a55ca  lea ecx, [ebp - 0x12c] 
005a55d0  push ecx 
005a55d1  lea edx, [ebp - 0xac] 
005a55d7  push edx 
005a55d8  mov dword ptr [ebp - 0xa4], 0xfffffffb 
005a55e2  mov dword ptr [ebp - 0xac], 0x8002 
005a55ec  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a55f2  test ax, ax 
005a55f5  je 0x5a5636 
005a55f7  mov eax, dword ptr [esi] 
005a55f9  push 0x40c928 
005a55fe  push 0 
005a5600  push 4 
005a5602  push esi 
005a5603  call dword ptr [eax + 0x34c] 
005a5609  push eax 
005a560a  lea ecx, [ebp - 0x3c] 
005a560d  push ecx 
005a560e  call edi 
005a5610  push eax 
005a5611  lea edx, [ebp - 0x5c] 
005a5614  push edx 
005a5615  call ebx 
005a5617  add esp, 0x10 
005a561a  push eax 
005a561b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5621  push eax 
005a5622  lea eax, [ebp - 0x40] 
005a5625  push eax 
005a5626  call edi 
005a5628  mov ebx, eax 
005a562a  mov dword ptr [ebp - 0x64], 0xf 
005a5631  jmp 0x5a5706 
005a5636  lea ecx, [ebp - 0x12c] 
005a563c  push ecx 
005a563d  lea edx, [ebp - 0xac] 
005a5643  push edx 
005a5644  mov dword ptr [ebp - 0xa4], 0xfffffffa 
005a564e  mov dword ptr [ebp - 0xac], 0x8002 
005a5658  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a565e  test ax, ax 
005a5661  je 0x5a569f 
005a5663  mov eax, dword ptr [esi] 
005a5665  push 0x40c928 
005a566a  push 0 
005a566c  push 4 
005a566e  push esi 
005a566f  call dword ptr [eax + 0x34c] 
005a5675  push eax 
005a5676  lea ecx, [ebp - 0x3c] 
005a5679  push ecx 
005a567a  call edi 
005a567c  push eax 
005a567d  lea edx, [ebp - 0x5c] 
005a5680  push edx 
005a5681  call ebx 
005a5683  add esp, 0x10 
005a5686  push eax 
005a5687  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a568d  push eax 
005a568e  lea eax, [ebp - 0x40] 
005a5691  push eax 
005a5692  call edi 
005a5694  mov ebx, eax 
005a5696  mov dword ptr [ebp - 0x64], 0x10 
005a569d  jmp 0x5a5706 
005a569f  lea ecx, [ebp - 0x12c] 
005a56a5  push ecx 
005a56a6  lea edx, [ebp - 0xac] 
005a56ac  push edx 
005a56ad  mov dword ptr [ebp - 0xa4], 0xfffffff9 
005a56b7  mov dword ptr [ebp - 0xac], 0x8002 
005a56c1  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a56c7  test ax, ax 
005a56ca  je 0x5a574a 
005a56cc  mov eax, dword ptr [esi] 
005a56ce  push 0x40c928 
005a56d3  push 0 
005a56d5  push 4 
005a56d7  push esi 
005a56d8  call dword ptr [eax + 0x34c] 
005a56de  push eax 
005a56df  lea ecx, [ebp - 0x3c] 
005a56e2  push ecx 
005a56e3  call edi 
005a56e5  push eax 
005a56e6  lea edx, [ebp - 0x5c] 
005a56e9  push edx 
005a56ea  call ebx 
005a56ec  add esp, 0x10 
005a56ef  push eax 
005a56f0  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a56f6  push eax 
005a56f7  lea eax, [ebp - 0x40] 
005a56fa  push eax 
005a56fb  call edi 
005a56fd  mov ebx, eax 
005a56ff  mov dword ptr [ebp - 0x64], 0x11 
005a5706  mov dword ptr [ebp - 0x6c], 2 
005a570d  mov ecx, dword ptr [ebx] 
005a570f  lea edx, [ebp - 0x44] 
005a5712  push edx 
005a5713  lea eax, [ebp - 0x6c] 
005a5716  push eax 
005a5717  push ebx 
005a5718  call dword ptr [ecx + 0x24] 
005a571b  test eax, eax 
005a571d  jge 0x5a572e 
005a571f  push 0x24 
005a5721  push 0x40c928 
005a5726  push ebx 
005a5727  push eax 
005a5728  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a572e  mov eax, dword ptr [ebp - 0x44] 
005a5731  mov ecx, dword ptr [eax] 
005a5733  lea edx, [ebp - 0x48] 
005a5736  push edx 
005a5737  push eax 
005a5738  mov ebx, eax 
005a573a  call dword ptr [ecx + 0x34] 
005a573d  test eax, eax 
005a573f  jge 0x5a5868 
005a5745  jmp 0x5a5859 
005a574a  lea ecx, [ebp - 0x12c] 
005a5750  push ecx 
005a5751  lea edx, [ebp - 0xac] 
005a5757  push edx 
005a5758  mov dword ptr [ebp - 0xa4], 0xfffffff8 
005a5762  mov dword ptr [ebp - 0xac], 0x8002 
005a576c  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a5772  test ax, ax 
005a5775  je 0x5a57b3 
005a5777  mov eax, dword ptr [esi] 
005a5779  push 0x40c928 
005a577e  push 0 
005a5780  push 4 
005a5782  push esi 
005a5783  call dword ptr [eax + 0x34c] 
005a5789  push eax 
005a578a  lea ecx, [ebp - 0x3c] 
005a578d  push ecx 
005a578e  call edi 
005a5790  push eax 
005a5791  lea edx, [ebp - 0x5c] 
005a5794  push edx 
005a5795  call ebx 
005a5797  add esp, 0x10 
005a579a  push eax 
005a579b  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a57a1  push eax 
005a57a2  lea eax, [ebp - 0x40] 
005a57a5  push eax 
005a57a6  call edi 
005a57a8  mov ebx, eax 
005a57aa  mov dword ptr [ebp - 0x64], 0x12 
005a57b1  jmp 0x5a581e 
005a57b3  lea ecx, [ebp - 0x12c] 
005a57b9  push ecx 
005a57ba  lea edx, [ebp - 0xac] 
005a57c0  push edx 
005a57c1  mov dword ptr [ebp - 0xa4], 0xfffffff7 
005a57cb  mov dword ptr [ebp - 0xac], 0x8002 
005a57d5  call dword ptr [0x5ea3c0] __vbaVarTstEq
005a57db  test ax, ax 
005a57de  je 0x5a58e2 
005a57e4  mov eax, dword ptr [esi] 
005a57e6  push 0x40c928 
005a57eb  push 0 
005a57ed  push 4 
005a57ef  push esi 
005a57f0  call dword ptr [eax + 0x34c] 
005a57f6  push eax 
005a57f7  lea ecx, [ebp - 0x3c] 
005a57fa  push ecx 
005a57fb  call edi 
005a57fd  push eax 
005a57fe  lea edx, [ebp - 0x5c] 
005a5801  push edx 
005a5802  call ebx 
005a5804  add esp, 0x10 
005a5807  push eax 
005a5808  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a580e  push eax 
005a580f  lea eax, [ebp - 0x40] 
005a5812  push eax 
005a5813  call edi 
005a5815  mov ebx, eax 
005a5817  mov dword ptr [ebp - 0x64], 0x13 
005a581e  lea edx, [ebp - 0x44] 
005a5821  push edx 
005a5822  lea eax, [ebp - 0x6c] 
005a5825  push eax 
005a5826  mov dword ptr [ebp - 0x6c], 2 
005a582d  mov ecx, dword ptr [ebx] 
005a582f  push ebx 
005a5830  call dword ptr [ecx + 0x24] 
005a5833  test eax, eax 
005a5835  jge 0x5a5846 
005a5837  push 0x24 
005a5839  push 0x40c928 
005a583e  push ebx 
005a583f  push eax 
005a5840  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a5846  mov eax, dword ptr [ebp - 0x44] 
005a5849  mov ecx, dword ptr [eax] 
005a584b  lea edx, [ebp - 0x48] 
005a584e  push edx 
005a584f  push eax 
005a5850  mov ebx, eax 
005a5852  call dword ptr [ecx + 0x34] 
005a5855  test eax, eax 
005a5857  jge 0x5a5868 
005a5859  push 0x34 
005a585b  push 0x40c970 
005a5860  push ebx 
005a5861  push eax 
005a5862  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a5868  mov eax, dword ptr [ebp - 0x48] 
005a586b  sub esp, 0x10 
005a586e  mov edx, esp 
005a5870  mov ecx, 9 
005a5875  mov dword ptr [edx], ecx 
005a5877  mov dword ptr [ebp - 0x7c], ecx 
005a587a  mov ecx, dword ptr [ebp - 0x78] 
005a587d  mov dword ptr [edx + 4], ecx 
005a5880  mov ecx, dword ptr [esi] 
005a5882  mov dword ptr [edx + 8], eax 
005a5885  mov dword ptr [ebp - 0x74], eax 
005a5888  mov eax, dword ptr [ebp - 0x70] 
005a588b  push 1 
005a588d  push esi 
005a588e  mov dword ptr [ebp - 0x48], 0 
005a5895  mov dword ptr [edx + 0xc], eax 
005a5898  call dword ptr [ecx + 0x344] 
005a589e  push eax 
005a589f  lea edx, [ebp - 0x4c] 
005a58a2  push edx 
005a58a3  call edi 
005a58a5  mov ebx, dword ptr [0x5ea4fc] 
005a58ab  push eax 
005a58ac  call ebx 
005a58ae  lea eax, [ebp - 0x4c] 
005a58b1  push eax 
005a58b2  lea ecx, [ebp - 0x44] 
005a58b5  push ecx 
005a58b6  lea edx, [ebp - 0x40] 
005a58b9  push edx 
005a58ba  lea eax, [ebp - 0x3c] 
005a58bd  push eax 
005a58be  push 4 
005a58c0  call dword ptr [0x5ea300] __vbaFreeObjList
005a58c6  add esp, 0x14 
005a58c9  lea ecx, [ebp - 0x7c] 
005a58cc  push ecx 
005a58cd  lea edx, [ebp - 0x6c] 
005a58d0  push edx 
005a58d1  lea eax, [ebp - 0x5c] 
005a58d4  push eax 
005a58d5  push 3 
005a58d7  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a58dd  add esp, 0x10 
005a58e0  jmp 0x5a58e8 
005a58e2  mov ebx, dword ptr [0x5ea4fc] 
005a58e8  mov eax, dword ptr [0x5e0588] 
005a58ed  test eax, eax 
005a58ef  jne 0x5a5901 
005a58f1  push 0x5e0588 
005a58f6  push 0x4090f8 
005a58fb  call dword ptr [0x5ea460] __vbaNew2
005a5901  mov eax, dword ptr [0x5e0588] 
005a5906  mov ecx, dword ptr [eax] 
005a5908  lea edx, [ebp - 0x5c] 
005a590b  push edx 
005a590c  push eax 
005a590d  mov dword ptr [ebp - 0xdc], eax 
005a5913  call dword ptr [ecx + 0x754] 
005a5919  test eax, eax 
005a591b  jge 0x5a5935 
005a591d  mov ecx, dword ptr [ebp - 0xdc] 
005a5923  push 0x754 
005a5928  push 0x40cc9c 
005a592d  push ecx 
005a592e  push eax 
005a592f  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a5935  lea edx, [ebp - 0x5c] 
005a5938  push edx 
005a5939  call dword ptr [0x5ea2e8] __vbaStrVarMove
005a593f  mov dword ptr [ebp - 0x64], eax 
005a5942  mov eax, 8 
005a5947  mov dword ptr [ebp - 0x6c], eax 
005a594a  mov dword ptr [ebp - 0xac], eax 
005a5950  mov eax, dword ptr [0x5e0588] 
005a5955  test eax, eax 
005a5957  mov dword ptr [ebp - 0xa4], 0x410bec 
005a5961  jne 0x5a5978 
005a5963  push 0x5e0588 
005a5968  push 0x4090f8 
005a596d  call dword ptr [0x5ea460] __vbaNew2
005a5973  mov eax, dword ptr [0x5e0588] 
005a5978  mov edx, dword ptr [ebp - 0x6c] 
005a597b  sub esp, 0x10 
005a597e  mov ecx, esp 
005a5980  mov dword ptr [ecx], edx 
005a5982  mov edx, dword ptr [ebp - 0x68] 
005a5985  mov dword ptr [ecx + 4], edx 
005a5988  mov edx, dword ptr [ebp - 0x64] 
005a598b  mov dword ptr [ecx + 8], edx 
005a598e  mov edx, dword ptr [ebp - 0x60] 
005a5991  mov dword ptr [ecx + 0xc], edx 
005a5994  mov edx, dword ptr [ebp - 0xac] 
005a599a  sub esp, 0x10 
005a599d  mov ecx, esp 
005a599f  mov dword ptr [ecx], edx 
005a59a1  mov edx, dword ptr [ebp - 0xa8] 
005a59a7  mov dword ptr [ecx + 4], edx 
005a59aa  mov edx, dword ptr [ebp - 0xa4] 
005a59b0  mov dword ptr [ecx + 8], edx 
005a59b3  mov edx, dword ptr [ebp - 0xa0] 
005a59b9  push 2 
005a59bb  push 0x1e 
005a59bd  mov dword ptr [ecx + 0xc], edx 
005a59c0  mov ecx, dword ptr [eax] 
005a59c2  push eax 
005a59c3  call dword ptr [ecx + 0x34c] 
005a59c9  push eax 
005a59ca  lea edx, [ebp - 0x3c] 
005a59cd  push edx 
005a59ce  call edi 
005a59d0  push eax 
005a59d1  lea eax, [ebp - 0x7c] 
005a59d4  push eax 
005a59d5  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a59db  add esp, 0x30 
005a59de  push eax 
005a59df  call dword ptr [0x5ea3e0] __vbaR4Var
005a59e5  fstp dword ptr [ebp - 0xb4] 
005a59eb  lea ecx, [esi + 0x38] 
005a59ee  lea edx, [ebp - 0xbc] 
005a59f4  mov dword ptr [ebp - 0xbc], 4 
005a59fe  call dword ptr [0x5ea2cc] __vbaVarMove
005a5a04  lea ecx, [ebp - 0x3c] 
005a5a07  call dword ptr [0x5ea514] __vbaFreeObj
005a5a0d  lea ecx, [ebp - 0x7c] 
005a5a10  push ecx 
005a5a11  lea edx, [ebp - 0x6c] 
005a5a14  push edx 
005a5a15  lea eax, [ebp - 0x5c] 
005a5a18  push eax 
005a5a19  push 3 
005a5a1b  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a5a21  add esp, 0x10 
005a5a24  lea eax, [esi + 0x38] 
005a5a27  push eax 
005a5a28  lea ecx, [ebp - 0x5c] 
005a5a2b  push ecx 
005a5a2c  mov dword ptr [ebp - 0xa4], 0x3c 
005a5a36  mov dword ptr [ebp - 0xac], 0x8002 
005a5a40  call dword ptr [0x5ea3b0] __vbaVarAbs
005a5a46  push eax 
005a5a47  lea edx, [ebp - 0xac] 
005a5a4d  push edx 
005a5a4e  call dword ptr [0x5ea2ac] __vbaVarTstGt
005a5a54  test ax, ax 
005a5a57  je 0x5a5a99 
005a5a59  lea eax, [esi + 0x38] 
005a5a5c  push eax 
005a5a5d  call dword ptr [0x5ea48c] __vbaR8Var
005a5a63  sub esp, 8 
005a5a66  fstp qword ptr [esp] 
005a5a69  call dword ptr [0x5ea304] __vbaR8Sgn
005a5a6f  imul ax, ax, 0x3c 
005a5a73  jo 0x5a6144 
005a5a79  lea edx, [ebp - 0xac] 
005a5a7f  lea ecx, [esi + 0x38] 
005a5a82  mov word ptr [ebp - 0xa4], ax 
005a5a89  mov dword ptr [ebp - 0xac], 2 
005a5a93  call dword ptr [0x5ea2cc] __vbaVarMove
005a5a99  cmp word ptr [0x5e0088], 0x320 
005a5aa2  jne 0x5a5b49 
005a5aa8  mov eax, 2 
005a5aad  mov dword ptr [ebp - 0xbc], eax 
005a5ab3  mov dword ptr [ebp - 0xa4], eax 
005a5ab9  mov dword ptr [ebp - 0xac], eax 
005a5abf  lea eax, [ebp - 0xbc] 
005a5ac5  push eax 
005a5ac6  lea eax, [esi + 0x38] 
005a5ac9  push eax 
005a5aca  lea ecx, [ebp - 0xac] 
005a5ad0  push ecx 
005a5ad1  lea edx, [ebp - 0x5c] 
005a5ad4  push edx 
005a5ad5  mov dword ptr [ebp - 0xb4], 0x5e 
005a5adf  call dword ptr [0x5ea414] __vbaVarMul
005a5ae5  push eax 
005a5ae6  lea eax, [ebp - 0x6c] 
005a5ae9  push eax 
005a5aea  call dword ptr [0x5ea2a8] __vbaVarSub
005a5af0  push eax 
005a5af1  call dword ptr [0x5ea450] __vbaI2Var
005a5af7  mov edx, dword ptr [ebp - 0xc8] 
005a5afd  sub esp, 0x10 
005a5b00  mov word ptr [ebp - 0xc4], ax 
005a5b07  mov ecx, esp 
005a5b09  mov eax, 2 
005a5b0e  mov dword ptr [ecx], eax 
005a5b10  mov dword ptr [ebp - 0xcc], eax 
005a5b16  mov eax, dword ptr [ebp - 0xc4] 
005a5b1c  mov dword ptr [ecx + 4], edx 
005a5b1f  mov edx, dword ptr [ebp - 0xc0] 
005a5b25  mov dword ptr [ecx + 8], eax 
005a5b28  mov eax, dword ptr [esi] 
005a5b2a  push 5 
005a5b2c  push esi 
005a5b2d  mov dword ptr [ecx + 0xc], edx 
005a5b30  call dword ptr [eax + 0x344] 
005a5b36  push eax 
005a5b37  lea ecx, [ebp - 0x3c] 
005a5b3a  push ecx 
005a5b3b  call edi 
005a5b3d  push eax 
005a5b3e  call ebx 
005a5b40  lea ecx, [ebp - 0x3c] 
005a5b43  call dword ptr [0x5ea514] __vbaFreeObj
005a5b49  cmp word ptr [0x5e0088], 0x400 
005a5b52  jne 0x5a5bf9 
005a5b58  mov eax, 2 
005a5b5d  mov dword ptr [ebp - 0xbc], eax 
005a5b63  mov dword ptr [ebp - 0xa4], eax 
005a5b69  mov dword ptr [ebp - 0xac], eax 
005a5b6f  lea edx, [ebp - 0xbc] 
005a5b75  push edx 
005a5b76  lea eax, [esi + 0x38] 
005a5b79  push eax 
005a5b7a  lea eax, [ebp - 0xac] 
005a5b80  push eax 
005a5b81  lea ecx, [ebp - 0x5c] 
005a5b84  push ecx 
005a5b85  mov dword ptr [ebp - 0xb4], 0x79 
005a5b8f  call dword ptr [0x5ea414] __vbaVarMul
005a5b95  push eax 
005a5b96  lea edx, [ebp - 0x6c] 
005a5b99  push edx 
005a5b9a  call dword ptr [0x5ea2a8] __vbaVarSub
005a5ba0  push eax 
005a5ba1  call dword ptr [0x5ea450] __vbaI2Var
005a5ba7  mov edx, dword ptr [ebp - 0xc8] 
005a5bad  sub esp, 0x10 
005a5bb0  mov word ptr [ebp - 0xc4], ax 
005a5bb7  mov ecx, esp 
005a5bb9  mov eax, 2 
005a5bbe  mov dword ptr [ecx], eax 
005a5bc0  mov dword ptr [ebp - 0xcc], eax 
005a5bc6  mov eax, dword ptr [ebp - 0xc4] 
005a5bcc  mov dword ptr [ecx + 4], edx 
005a5bcf  mov edx, dword ptr [ebp - 0xc0] 
005a5bd5  mov dword ptr [ecx + 8], eax 
005a5bd8  mov eax, dword ptr [esi] 
005a5bda  push 5 
005a5bdc  push esi 
005a5bdd  mov dword ptr [ecx + 0xc], edx 
005a5be0  call dword ptr [eax + 0x344] 
005a5be6  push eax 
005a5be7  lea ecx, [ebp - 0x3c] 
005a5bea  push ecx 
005a5beb  call edi 
005a5bed  push eax 
005a5bee  call ebx 
005a5bf0  lea ecx, [ebp - 0x3c] 
005a5bf3  call dword ptr [0x5ea514] __vbaFreeObj
005a5bf9  mov edx, dword ptr [esi] 
005a5bfb  push 0x40c928 
005a5c00  push 0 
005a5c02  push 4 
005a5c04  push esi 
005a5c05  call dword ptr [edx + 0x348] 
005a5c0b  push eax 
005a5c0c  lea eax, [ebp - 0x3c] 
005a5c0f  push eax 
005a5c10  call edi 
005a5c12  push eax 
005a5c13  lea ecx, [ebp - 0x5c] 
005a5c16  push ecx 
005a5c17  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a5c1d  add esp, 0x10 
005a5c20  push eax 
005a5c21  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5c27  push eax 
005a5c28  lea edx, [ebp - 0x40] 
005a5c2b  push edx 
005a5c2c  call edi 
005a5c2e  lea ecx, [ebp - 0x6c] 
005a5c31  mov ebx, eax 
005a5c33  push ecx 
005a5c34  mov dword ptr [ebp - 0x64], 1 
005a5c3b  mov dword ptr [ebp - 0x6c], 2 
005a5c42  mov eax, dword ptr [ebx] 
005a5c44  push ebx 
005a5c45  call dword ptr [eax + 0x3c] 
005a5c48  test eax, eax 
005a5c4a  jge 0x5a5c5b 
005a5c4c  push 0x3c 
005a5c4e  push 0x40c928 
005a5c53  push ebx 
005a5c54  push eax 
005a5c55  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a5c5b  lea edx, [ebp - 0x40] 
005a5c5e  push edx 
005a5c5f  lea eax, [ebp - 0x3c] 
005a5c62  push eax 
005a5c63  push 2 
005a5c65  call dword ptr [0x5ea300] __vbaFreeObjList
005a5c6b  add esp, 0xc 
005a5c6e  lea ecx, [ebp - 0x6c] 
005a5c71  push ecx 
005a5c72  lea edx, [ebp - 0x5c] 
005a5c75  push edx 
005a5c76  push 2 
005a5c78  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a5c7e  mov eax, dword ptr [esi] 
005a5c80  add esp, 0xc 
005a5c83  push 0 
005a5c85  push 0xe 
005a5c87  push esi 
005a5c88  call dword ptr [eax + 0x344] 
005a5c8e  push eax 
005a5c8f  lea ecx, [ebp - 0x3c] 
005a5c92  push ecx 
005a5c93  call edi 
005a5c95  mov ebx, dword ptr [0x5ea3e4] 
005a5c9b  push eax 
005a5c9c  lea edx, [ebp - 0x5c] 
005a5c9f  push edx 
005a5ca0  call ebx 
005a5ca2  mov eax, dword ptr [esi] 
005a5ca4  add esp, 0x10 
005a5ca7  push 0x40c928 
005a5cac  push 0 
005a5cae  push 4 
005a5cb0  push esi 
005a5cb1  call dword ptr [eax + 0x348] 
005a5cb7  push eax 
005a5cb8  lea ecx, [ebp - 0x40] 
005a5cbb  push ecx 
005a5cbc  call edi 
005a5cbe  push eax 
005a5cbf  lea edx, [ebp - 0x6c] 
005a5cc2  push edx 
005a5cc3  call ebx 
005a5cc5  add esp, 0x10 
005a5cc8  push eax 
005a5cc9  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5ccf  push eax 
005a5cd0  lea eax, [ebp - 0x44] 
005a5cd3  push eax 
005a5cd4  call edi 
005a5cd6  push 0x41138c 
005a5cdb  lea ecx, [ebp - 0x5c] 
005a5cde  push ecx 
005a5cdf  mov ebx, eax 
005a5ce1  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5ce7  lea edx, [ebp - 0xbc] 
005a5ced  lea ecx, [ebp - 0x8c] 
005a5cf3  mov dword ptr [ebp - 0x94], eax 
005a5cf9  mov dword ptr [ebp - 0x9c], 9 
005a5d03  mov dword ptr [ebp - 0xb4], 0x40e250 
005a5d0d  mov dword ptr [ebp - 0xbc], 8 
005a5d17  call dword ptr [0x5ea4b4] __vbaVarDup
005a5d1d  lea eax, [ebp - 0x48] 
005a5d20  push eax 
005a5d21  lea ecx, [ebp - 0x9c] 
005a5d27  push ecx 
005a5d28  lea eax, [ebp - 0x8c] 
005a5d2e  push eax 
005a5d2f  lea ecx, [ebp - 0x7c] 
005a5d32  push ecx 
005a5d33  mov dword ptr [ebp - 0x74], 1 
005a5d3a  mov dword ptr [ebp - 0x7c], 2 
005a5d41  mov edx, dword ptr [ebx] 
005a5d43  push ebx 
005a5d44  call dword ptr [edx + 0x2c] 
005a5d47  test eax, eax 
005a5d49  jge 0x5a5d5a 
005a5d4b  push 0x2c 
005a5d4d  push 0x40c928 
005a5d52  push ebx 
005a5d53  push eax 
005a5d54  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a5d5a  mov eax, dword ptr [ebp - 0x48] 
005a5d5d  push eax 
005a5d5e  lea edx, [ebp - 0x34] 
005a5d61  push edx 
005a5d62  mov dword ptr [ebp - 0x48], 0 
005a5d69  call dword ptr [0x5ea478] __vbaVarSetObj
005a5d6f  lea eax, [ebp - 0x44] 
005a5d72  push eax 
005a5d73  lea ecx, [ebp - 0x40] 
005a5d76  push ecx 
005a5d77  lea edx, [ebp - 0x3c] 
005a5d7a  push edx 
005a5d7b  push 3 
005a5d7d  call dword ptr [0x5ea300] __vbaFreeObjList
005a5d83  add esp, 0x10 
005a5d86  lea eax, [ebp - 0x9c] 
005a5d8c  push eax 
005a5d8d  lea ecx, [ebp - 0x8c] 
005a5d93  push ecx 
005a5d94  lea edx, [ebp - 0x7c] 
005a5d97  push edx 
005a5d98  lea eax, [ebp - 0x6c] 
005a5d9b  push eax 
005a5d9c  lea ecx, [ebp - 0x5c] 
005a5d9f  push ecx 
005a5da0  push 5 
005a5da2  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a5da8  mov edx, dword ptr [esi] 
005a5daa  add esp, 0x18 
005a5dad  push esi 
005a5dae  call dword ptr [edx + 0x328] 
005a5db4  push eax 
005a5db5  lea eax, [ebp - 0x44] 
005a5db8  push eax 
005a5db9  call edi 
005a5dbb  push 0x41138c 
005a5dc0  mov edx, 2 
005a5dc5  mov dword ptr [ebp - 0xb4], edx 
005a5dcb  mov dword ptr [ebp - 0xbc], edx 
005a5dd1  mov dword ptr [ebp - 0xac], edx 
005a5dd7  mov dword ptr [ebp - 0xdc], eax 
005a5ddd  sub esp, 0x10 
005a5de0  mov ecx, 1 
005a5de5  mov dword ptr [ebp - 0xa4], ecx 
005a5deb  mov ebx, dword ptr [eax] 
005a5ded  mov eax, esp 
005a5def  mov dword ptr [eax], edx 
005a5df1  mov edx, dword ptr [ebp - 0xa8] 
005a5df7  mov dword ptr [eax + 4], edx 
005a5dfa  mov dword ptr [eax + 8], ecx 
005a5dfd  mov ecx, dword ptr [ebp - 0xa0] 
005a5e03  mov dword ptr [eax + 0xc], ecx 
005a5e06  mov eax, dword ptr [ebp - 0xbc] 
005a5e0c  mov ecx, dword ptr [ebp - 0xb8] 
005a5e12  sub esp, 0x10 
005a5e15  mov edx, esp 
005a5e17  mov dword ptr [edx], eax 
005a5e19  mov eax, dword ptr [ebp - 0xb4] 
005a5e1f  mov dword ptr [edx + 4], ecx 
005a5e22  mov ecx, dword ptr [ebp - 0xb0] 
005a5e28  push 2 
005a5e2a  mov dword ptr [edx + 8], eax 
005a5e2d  push 6 
005a5e2f  mov dword ptr [edx + 0xc], ecx 
005a5e32  mov edx, dword ptr [esi] 
005a5e34  push esi 
005a5e35  call dword ptr [edx + 0x348] 
005a5e3b  push eax 
005a5e3c  lea eax, [ebp - 0x3c] 
005a5e3f  push eax 
005a5e40  call edi 
005a5e42  push eax 
005a5e43  lea ecx, [ebp - 0x5c] 
005a5e46  push ecx 
005a5e47  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a5e4d  add esp, 0x30 
005a5e50  push eax 
005a5e51  call dword ptr [0x5ea3d4] __vbaCastObjVar
005a5e57  push eax 
005a5e58  lea edx, [ebp - 0x40] 
005a5e5b  push edx 
005a5e5c  call edi 
005a5e5e  push eax 
005a5e5f  mov dword ptr [ebp - 0x1a4], ebx 
005a5e65  mov ebx, dword ptr [ebp - 0xdc] 
005a5e6b  mov eax, dword ptr [ebp - 0x1a4] 
005a5e71  push ebx 
005a5e72  call dword ptr [eax + 0x64] 
005a5e75  test eax, eax 
005a5e77  jge 0x5a5e88 
005a5e79  push 0x64 
005a5e7b  push 0x40d8e0 
005a5e80  push ebx 
005a5e81  push eax 
005a5e82  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a5e88  lea ecx, [ebp - 0x44] 
005a5e8b  push ecx 
005a5e8c  lea edx, [ebp - 0x40] 
005a5e8f  push edx 
005a5e90  lea eax, [ebp - 0x3c] 
005a5e93  push eax 
005a5e94  push 3 
005a5e96  call dword ptr [0x5ea300] __vbaFreeObjList
005a5e9c  add esp, 0x10 
005a5e9f  lea ecx, [ebp - 0x5c] 
005a5ea2  call dword ptr [0x5ea2d8] __vbaFreeVar
005a5ea8  mov eax, dword ptr [0x5e0588] 
005a5ead  test eax, eax 
005a5eaf  jne 0x5a5ec1 
005a5eb1  push 0x5e0588 
005a5eb6  push 0x4090f8 
005a5ebb  call dword ptr [0x5ea460] __vbaNew2
005a5ec1  mov ebx, dword ptr [0x5e0588] 
005a5ec7  mov ecx, dword ptr [ebx] 
005a5ec9  lea edx, [ebp - 0x5c] 
005a5ecc  push edx 
005a5ecd  push ebx 
005a5ece  call dword ptr [ecx + 0x754] 
005a5ed4  test eax, eax 
005a5ed6  jge 0x5a5eea 
005a5ed8  push 0x754 
005a5edd  push 0x40cc9c 
005a5ee2  push ebx 
005a5ee3  push eax 
005a5ee4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a5eea  lea eax, [ebp - 0x5c] 
005a5eed  push eax 
005a5eee  call dword ptr [0x5ea2e8] __vbaStrVarMove
005a5ef4  mov dword ptr [ebp - 0x64], eax 
005a5ef7  mov eax, 8 
005a5efc  mov dword ptr [ebp - 0x6c], eax 
005a5eff  mov dword ptr [ebp - 0xac], eax 
005a5f05  mov eax, dword ptr [0x5e0588] 
005a5f0a  test eax, eax 
005a5f0c  mov dword ptr [ebp - 0xa4], 0x41150c 
005a5f16  jne 0x5a5f2d 
005a5f18  push 0x5e0588 
005a5f1d  push 0x4090f8 
005a5f22  call dword ptr [0x5ea460] __vbaNew2
005a5f28  mov eax, dword ptr [0x5e0588] 
005a5f2d  mov edx, dword ptr [ebp - 0x6c] 
005a5f30  sub esp, 0x10 
005a5f33  mov ecx, esp 
005a5f35  mov dword ptr [ecx], edx 
005a5f37  mov edx, dword ptr [ebp - 0x68] 
005a5f3a  mov dword ptr [ecx + 4], edx 
005a5f3d  mov edx, dword ptr [ebp - 0x64] 
005a5f40  mov dword ptr [ecx + 8], edx 
005a5f43  mov edx, dword ptr [ebp - 0x60] 
005a5f46  mov dword ptr [ecx + 0xc], edx 
005a5f49  mov edx, dword ptr [ebp - 0xac] 
005a5f4f  sub esp, 0x10 
005a5f52  mov ecx, esp 
005a5f54  mov dword ptr [ecx], edx 
005a5f56  mov edx, dword ptr [ebp - 0xa8] 
005a5f5c  mov dword ptr [ecx + 4], edx 
005a5f5f  mov edx, dword ptr [ebp - 0xa4] 
005a5f65  mov dword ptr [ecx + 8], edx 
005a5f68  mov edx, dword ptr [ebp - 0xa0] 
005a5f6e  push 2 
005a5f70  push 0x1e 
005a5f72  mov dword ptr [ecx + 0xc], edx 
005a5f75  mov ecx, dword ptr [eax] 
005a5f77  push eax 
005a5f78  call dword ptr [ecx + 0x34c] 
005a5f7e  push eax 
005a5f7f  lea edx, [ebp - 0x3c] 
005a5f82  push edx 
005a5f83  call edi 
005a5f85  push eax 
005a5f86  lea eax, [ebp - 0x7c] 
005a5f89  push eax 
005a5f8a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005a5f90  add esp, 0x30 
005a5f93  push eax 
005a5f94  call dword ptr [0x5ea3e0] __vbaR4Var
005a5f9a  fstp dword ptr [ebp - 0xb4] 
005a5fa0  lea ebx, [esi + 0x80] 
005a5fa6  lea edx, [ebp - 0xbc] 
005a5fac  mov ecx, ebx 
005a5fae  mov dword ptr [ebp - 0xbc], 4 
005a5fb8  call dword ptr [0x5ea2cc] __vbaVarMove
005a5fbe  lea ecx, [ebp - 0x3c] 
005a5fc1  call dword ptr [0x5ea514] __vbaFreeObj
005a5fc7  lea ecx, [ebp - 0x7c] 
005a5fca  push ecx 
005a5fcb  lea edx, [ebp - 0x6c] 
005a5fce  push edx 
005a5fcf  lea eax, [ebp - 0x5c] 
005a5fd2  push eax 
005a5fd3  push 3 
005a5fd5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a5fdb  mov ecx, dword ptr [esi] 
005a5fdd  add esp, 0x10 
005a5fe0  push esi 
005a5fe1  call dword ptr [ecx + 0x330] 
005a5fe7  push eax 
005a5fe8  lea edx, [ebp - 0x3c] 
005a5feb  push edx 
005a5fec  call edi 
005a5fee  mov edi, eax 
005a5ff0  mov eax, 2 
005a5ff5  mov dword ptr [ebp - 0xbc], eax 
005a5ffb  mov dword ptr [ebp - 0xac], eax 
005a6001  lea eax, [ebp - 0xbc] 
005a6007  push eax 
005a6008  push ebx 
005a6009  add esi, 0x90 
005a600f  mov dword ptr [ebp - 0xb4], 0xce 
005a6019  mov dword ptr [ebp - 0xa4], 0x64 
005a6023  mov edx, dword ptr [edi] 
005a6025  push esi 
005a6026  lea ecx, [ebp - 0x5c] 
005a6029  push ecx 
005a602a  mov dword ptr [ebp - 0x1a8], edx 
005a6030  call dword ptr [0x5ea434] __vbaVarDiv
005a6036  push eax 
005a6037  lea edx, [ebp - 0xac] 
005a603d  push edx 
005a603e  lea eax, [ebp - 0x6c] 
005a6041  push eax 
005a6042  call dword ptr [0x5ea414] __vbaVarMul
005a6048  push eax 
005a6049  lea ecx, [ebp - 0x7c] 
005a604c  push ecx 
005a604d  call dword ptr [0x5ea468] __vbaVarInt
005a6053  push eax 
005a6054  lea edx, [ebp - 0x8c] 
005a605a  push edx 
005a605b  call dword ptr [0x5ea2a8] __vbaVarSub
005a6061  push eax 
005a6062  call dword ptr [0x5ea3e0] __vbaR4Var
005a6068  mov eax, dword ptr [ebp - 0x1a8] 
005a606e  push ecx 
005a606f  fstp dword ptr [esp] 
005a6072  push edi 
005a6073  call dword ptr [eax + 0x74] 
005a6076  test eax, eax 
005a6078  jge 0x5a6089 
005a607a  push 0x74 
005a607c  push 0x410a68 
005a6081  push edi 
005a6082  push eax 
005a6083  call dword ptr [0x5ea324] __vbaHresultCheckObj
005a6089  lea ecx, [ebp - 0x3c] 
005a608c  call dword ptr [0x5ea514] __vbaFreeObj
005a6092  mov dword ptr [ebp - 4], 0 
005a6099  wait  
005a609a  push 0x5a6120 
005a609f  jmp 0x5a60ef 
005a60a1  lea ecx, [ebp - 0x38] 
005a60a4  call dword ptr [0x5ea510] __vbaFreeStr
005a60aa  lea ecx, [ebp - 0x4c] 
005a60ad  push ecx 
005a60ae  lea edx, [ebp - 0x48] 
005a60b1  push edx 
005a60b2  lea eax, [ebp - 0x44] 
005a60b5  push eax 
005a60b6  lea ecx, [ebp - 0x40] 
005a60b9  push ecx 
005a60ba  lea edx, [ebp - 0x3c] 
005a60bd  push edx 
005a60be  push 5 
005a60c0  call dword ptr [0x5ea300] __vbaFreeObjList
005a60c6  add esp, 0x18 
005a60c9  lea eax, [ebp - 0x9c] 
005a60cf  push eax 
005a60d0  lea ecx, [ebp - 0x8c] 
005a60d6  push ecx 
005a60d7  lea edx, [ebp - 0x7c] 
005a60da  push edx 
005a60db  lea eax, [ebp - 0x6c] 
005a60de  push eax 
005a60df  lea ecx, [ebp - 0x5c] 
005a60e2  push ecx 
005a60e3  push 5 
005a60e5  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a60eb  add esp, 0x18 
005a60ee  ret  
005a60ef  lea edx, [ebp - 0x12c] 
005a60f5  push edx 
005a60f6  lea eax, [ebp - 0x11c] 
005a60fc  push eax 
005a60fd  lea ecx, [ebp - 0x10c] 
005a6103  push ecx 
005a6104  push 3 
005a6106  call dword ptr [0x5ea2f0] __vbaFreeVarList
005a610c  mov esi, dword ptr [0x5ea2d8] 
005a6112  add esp, 0x10 
005a6115  lea ecx, [ebp - 0x24] 
005a6118  call esi 
005a611a  lea ecx, [ebp - 0x34] 
005a611d  jmp esi 
005a611f  ret  
005a6120  mov eax, dword ptr [ebp + 8] 
005a6123  mov edx, dword ptr [eax] 
005a6125  push eax 
005a6126  call dword ptr [edx + 8] 
005a6129  mov ecx, dword ptr [ebp - 0x14] 
005a612c  mov eax, dword ptr [ebp - 4] 
005a612f  pop edi 
005a6130  pop esi 
005a6131  mov dword ptr fs:[0], ecx 
005a6138  pop ebx 
005a6139  mov esp, ebp 
005a613b  pop ebp 
005a613c  ret 4 
005a613f  jmp 0x40237c 
005a6144  call dword ptr [0x5ea458] __vbaErrorOverflow
005a614a  nop  
005a614b  nop  
005a614c  nop  
005a614d  nop  
005a614e  nop  
005a614f  nop  
