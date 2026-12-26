00568a00  push ebp 
00568a01  mov ebp, esp 
00568a03  sub esp, 0xc 
00568a06  push 0x402376 
00568a0b  mov eax, dword ptr fs:[0] 
00568a11  push eax 
00568a12  mov dword ptr fs:[0], esp 
00568a19  sub esp, 0xd0 
00568a1f  push ebx 
00568a20  push esi 
00568a21  push edi 
00568a22  mov edi, dword ptr [ebp + 8] 
00568a25  mov eax, edi 
00568a27  and edi, 0xfffffffe 
00568a2a  mov ecx, dword ptr [edi] 
00568a2c  mov dword ptr [ebp - 0xc], esp 
00568a2f  and eax, 1 
00568a32  mov dword ptr [ebp - 8], 0x401378 
00568a39  push edi 
00568a3a  mov dword ptr [ebp - 4], eax 
00568a3d  mov dword ptr [ebp + 8], edi 
00568a40  call dword ptr [ecx + 4] 
00568a43  xor eax, eax 
00568a45  push 0x40eb84 
00568a4a  lea edx, [ebp - 0x3c] 
00568a4d  push edx 
00568a4e  mov dword ptr [ebp - 0x24], eax 
00568a51  mov dword ptr [ebp - 0x40], eax 
00568a54  mov dword ptr [ebp - 0x44], eax 
00568a57  mov dword ptr [ebp - 0x48], eax 
00568a5a  mov dword ptr [ebp - 0x4c], eax 
00568a5d  mov dword ptr [ebp - 0x50], eax 
00568a60  mov dword ptr [ebp - 0x54], eax 
00568a63  mov dword ptr [ebp - 0x58], eax 
00568a66  mov dword ptr [ebp - 0x5c], eax 
00568a69  mov dword ptr [ebp - 0x60], eax 
00568a6c  mov dword ptr [ebp - 0x70], eax 
00568a6f  mov dword ptr [ebp - 0x80], eax 
00568a72  mov dword ptr [ebp - 0x90], eax 
00568a78  mov dword ptr [ebp - 0x94], eax 
00568a7e  call dword ptr [0x5ea3d8] __vbaAryConstruct
00568a84  mov eax, dword ptr [ebp - 0x30] 
00568a87  mov esi, dword ptr [0x5ea2cc] 
00568a8d  mov ebx, 2 
00568a92  lea edx, [ebp - 0x90] 
00568a98  lea ecx, [eax + 0x10] 
00568a9b  mov dword ptr [ebp - 0x88], ebx 
00568aa1  mov dword ptr [ebp - 0x90], ebx 
00568aa7  call esi 
00568aa9  mov ecx, dword ptr [ebp - 0x30] 
00568aac  lea edx, [ebp - 0x90] 
00568ab2  add ecx, 0x20 
00568ab5  mov dword ptr [ebp - 0x88], 3 
00568abf  mov dword ptr [ebp - 0x90], ebx 
00568ac5  call esi 
00568ac7  mov eax, dword ptr [ebp - 0x30] 
00568aca  lea edx, [ebp - 0x90] 
00568ad0  lea ecx, [eax + 0x30] 
00568ad3  mov dword ptr [ebp - 0x88], 4 
00568add  mov dword ptr [ebp - 0x90], ebx 
00568ae3  call esi 
00568ae5  mov ecx, dword ptr [ebp - 0x30] 
00568ae8  lea edx, [ebp - 0x90] 
00568aee  add ecx, 0x40 
00568af1  mov dword ptr [ebp - 0x88], 5 
00568afb  mov dword ptr [ebp - 0x90], ebx 
00568b01  call esi 
00568b03  mov eax, dword ptr [ebp - 0x30] 
00568b06  lea edx, [ebp - 0x90] 
00568b0c  lea ecx, [eax + 0x50] 
00568b0f  mov dword ptr [ebp - 0x88], 6 
00568b19  mov dword ptr [ebp - 0x90], ebx 
00568b1f  call esi 
00568b21  mov ecx, dword ptr [ebp - 0x30] 
00568b24  lea edx, [ebp - 0x90] 
00568b2a  add ecx, 0x60 
00568b2d  mov dword ptr [ebp - 0x88], 7 
00568b37  mov dword ptr [ebp - 0x90], ebx 
00568b3d  call esi 
00568b3f  mov eax, dword ptr [ebp - 0x30] 
00568b42  lea edx, [ebp - 0x90] 
00568b48  lea ecx, [eax + 0x70] 
00568b4b  mov dword ptr [ebp - 0x88], 8 
00568b55  mov dword ptr [ebp - 0x90], ebx 
00568b5b  call esi 
00568b5d  mov ecx, dword ptr [ebp - 0x30] 
00568b60  mov dword ptr [ebp - 0x88], 9 
00568b6a  mov dword ptr [ebp - 0x90], ebx 
00568b70  lea edx, [ebp - 0x90] 
00568b76  add ecx, 0x80 
00568b7c  call esi 
00568b7e  mov eax, dword ptr [ebp - 0x30] 
00568b81  lea edx, [ebp - 0x90] 
00568b87  lea ecx, [eax + 0x90] 
00568b8d  mov dword ptr [ebp - 0x88], 0xa 
00568b97  mov dword ptr [ebp - 0x90], ebx 
00568b9d  call esi 
00568b9f  mov ecx, dword ptr [ebp - 0x30] 
00568ba2  lea edx, [ebp - 0x90] 
00568ba8  add ecx, 0xa0 
00568bae  mov dword ptr [ebp - 0x88], 0xb 
00568bb8  mov dword ptr [ebp - 0x90], ebx 
00568bbe  call esi 
00568bc0  mov eax, dword ptr [ebp - 0x30] 
00568bc3  lea edx, [ebp - 0x90] 
00568bc9  lea ecx, [eax + 0xb0] 
00568bcf  mov dword ptr [ebp - 0x88], 0xc 
00568bd9  mov dword ptr [ebp - 0x90], ebx 
00568bdf  call esi 
00568be1  mov ecx, dword ptr [ebp - 0x30] 
00568be4  lea edx, [ebp - 0x90] 
00568bea  add ecx, 0xc0 
00568bf0  mov dword ptr [ebp - 0x88], 0xd 
00568bfa  mov dword ptr [ebp - 0x90], ebx 
00568c00  call esi 
00568c02  mov eax, dword ptr [ebp - 0x30] 
00568c05  lea edx, [ebp - 0x90] 
00568c0b  lea ecx, [eax + 0xd0] 
00568c11  mov dword ptr [ebp - 0x88], 0xe 
00568c1b  mov dword ptr [ebp - 0x90], ebx 
00568c21  call esi 
00568c23  mov ecx, dword ptr [ebp - 0x30] 
00568c26  lea edx, [ebp - 0x90] 
00568c2c  add ecx, 0xe0 
00568c32  mov dword ptr [ebp - 0x88], 0xf 
00568c3c  mov dword ptr [ebp - 0x90], ebx 
00568c42  call esi 
00568c44  mov eax, dword ptr [ebp - 0x30] 
00568c47  lea edx, [ebp - 0x90] 
00568c4d  lea ecx, [eax + 0xf0] 
00568c53  mov dword ptr [ebp - 0x88], 0x10 
00568c5d  mov dword ptr [ebp - 0x90], ebx 
00568c63  call esi 
00568c65  mov ecx, dword ptr [ebp - 0x30] 
00568c68  lea edx, [ebp - 0x90] 
00568c6e  add ecx, 0x100 
00568c74  mov dword ptr [ebp - 0x88], 0x11 
00568c7e  mov dword ptr [ebp - 0x90], ebx 
00568c84  call esi 
00568c86  mov edx, dword ptr [edi] 
00568c88  push edi 
00568c89  call dword ptr [edx + 0x370] 
00568c8f  push eax 
00568c90  lea eax, [ebp - 0x48] 
00568c93  push eax 
00568c94  call dword ptr [0x5ea358] __vbaObjSet
00568c9a  lea edx, [ebp - 0x40] 
00568c9d  mov esi, eax 
00568c9f  mov ecx, dword ptr [esi] 
00568ca1  push edx 
00568ca2  push esi 
00568ca3  call dword ptr [ecx + 0x70] 
00568ca6  test eax, eax 
00568ca8  jge 0x568cb9 
00568caa  push 0x70 
00568cac  push 0x40e0fc 
00568cb1  push esi 
00568cb2  push eax 
00568cb3  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568cb9  mov eax, dword ptr [ebp - 0x40] 
00568cbc  push eax 
00568cbd  call dword ptr [0x5ea518] rtcR8ValFromBstr
00568cc3  call dword ptr [0x5ea384] __vbaFpR8
00568cc9  fcomp qword ptr [0x401248] 
00568ccf  fnstsw ax 
00568cd1  test ah, 0x40 
00568cd4  je 0x568cdd 
00568cd6  mov esi, 1 
00568cdb  jmp 0x568cdf 
00568cdd  xor esi, esi 
00568cdf  lea ecx, [ebp - 0x40] 
00568ce2  call dword ptr [0x5ea510] __vbaFreeStr
00568ce8  lea ecx, [ebp - 0x48] 
00568ceb  call dword ptr [0x5ea514] __vbaFreeObj
00568cf1  neg esi 
00568cf3  test si, si 
00568cf6  je 0x568daa 
00568cfc  mov ecx, dword ptr [edi] 
00568cfe  push edi 
00568cff  call dword ptr [ecx + 0x370] 
00568d05  push eax 
00568d06  lea edx, [ebp - 0x48] 
00568d09  push edx 
00568d0a  call dword ptr [0x5ea358] __vbaObjSet
00568d10  mov esi, dword ptr [eax] 
00568d12  push 1 
00568d14  mov dword ptr [ebp - 0xa0], eax 
00568d1a  call dword ptr [0x5ea2b8] __vbaStrI2
00568d20  mov edx, eax 
00568d22  lea ecx, [ebp - 0x40] 
00568d25  call dword ptr [0x5ea4e8] __vbaStrMove
00568d2b  push eax 
00568d2c  mov dword ptr [ebp - 0xd4], esi 
00568d32  mov esi, dword ptr [ebp - 0xa0] 
00568d38  mov eax, dword ptr [ebp - 0xd4] 
00568d3e  push esi 
00568d3f  call dword ptr [eax + 0x74] 
00568d42  test eax, eax 
00568d44  jge 0x568d55 
00568d46  push 0x74 
00568d48  push 0x40e0fc 
00568d4d  push esi 
00568d4e  push eax 
00568d4f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568d55  lea ecx, [ebp - 0x40] 
00568d58  call dword ptr [0x5ea510] __vbaFreeStr
00568d5e  lea ecx, [ebp - 0x48] 
00568d61  call dword ptr [0x5ea514] __vbaFreeObj
00568d67  mov eax, dword ptr [0x5e0600] 
00568d6c  test eax, eax 
00568d6e  jne 0x568d80 
00568d70  push 0x5e0600 
00568d75  push 0x40a204 
00568d7a  call dword ptr [0x5ea460] __vbaNew2
00568d80  mov esi, dword ptr [0x5e0600] 
00568d86  mov ecx, dword ptr [esi] 
00568d88  push 0x40e150 
00568d8d  push esi 
00568d8e  call dword ptr [ecx + 0x1c4] 
00568d94  test eax, eax 
00568d96  jge 0x568daa 
00568d98  push 0x1c4 
00568d9d  push 0x40dafc 
00568da2  push esi 
00568da3  push eax 
00568da4  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568daa  mov edx, dword ptr [edi] 
00568dac  push edi 
00568dad  call dword ptr [edx + 0x370] 
00568db3  push eax 
00568db4  lea eax, [ebp - 0x48] 
00568db7  push eax 
00568db8  call dword ptr [0x5ea358] __vbaObjSet
00568dbe  lea edx, [ebp - 0x40] 
00568dc1  mov esi, eax 
00568dc3  mov ecx, dword ptr [esi] 
00568dc5  push edx 
00568dc6  push esi 
00568dc7  call dword ptr [ecx + 0x70] 
00568dca  test eax, eax 
00568dcc  jge 0x568ddd 
00568dce  push 0x70 
00568dd0  push 0x40e0fc 
00568dd5  push esi 
00568dd6  push eax 
00568dd7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568ddd  mov eax, dword ptr [ebp - 0x40] 
00568de0  push eax 
00568de1  call dword ptr [0x5ea518] rtcR8ValFromBstr
00568de7  call dword ptr [0x5ea384] __vbaFpR8
00568ded  fcomp qword ptr [0x401260] 
00568df3  fnstsw ax 
00568df5  test ah, 0x40 
00568df8  je 0x568e01 
00568dfa  mov esi, 1 
00568dff  jmp 0x568e03 
00568e01  xor esi, esi 
00568e03  lea ecx, [ebp - 0x40] 
00568e06  call dword ptr [0x5ea510] __vbaFreeStr
00568e0c  lea ecx, [ebp - 0x48] 
00568e0f  call dword ptr [0x5ea514] __vbaFreeObj
00568e15  neg esi 
00568e17  test si, si 
00568e1a  je 0x5692a7 
00568e20  mov ecx, dword ptr [edi] 
00568e22  push edi 
00568e23  call dword ptr [ecx + 0x370] 
00568e29  push eax 
00568e2a  lea edx, [ebp - 0x48] 
00568e2d  push edx 
00568e2e  call dword ptr [0x5ea358] __vbaObjSet
00568e34  mov esi, dword ptr [eax] 
00568e36  push 0 
00568e38  mov dword ptr [ebp - 0xa0], eax 
00568e3e  call dword ptr [0x5ea2b8] __vbaStrI2
00568e44  mov edx, eax 
00568e46  lea ecx, [ebp - 0x40] 
00568e49  call dword ptr [0x5ea4e8] __vbaStrMove
00568e4f  push eax 
00568e50  mov dword ptr [ebp - 0xd8], esi 
00568e56  mov esi, dword ptr [ebp - 0xa0] 
00568e5c  mov eax, dword ptr [ebp - 0xd8] 
00568e62  push esi 
00568e63  call dword ptr [eax + 0x74] 
00568e66  test eax, eax 
00568e68  jge 0x568e79 
00568e6a  push 0x74 
00568e6c  push 0x40e0fc 
00568e71  push esi 
00568e72  push eax 
00568e73  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568e79  lea ecx, [ebp - 0x40] 
00568e7c  call dword ptr [0x5ea510] __vbaFreeStr
00568e82  lea ecx, [ebp - 0x48] 
00568e85  call dword ptr [0x5ea514] __vbaFreeObj
00568e8b  mov eax, dword ptr [0x5e0600] 
00568e90  test eax, eax 
00568e92  jne 0x568ea4 
00568e94  push 0x5e0600 
00568e99  push 0x40a204 
00568e9e  call dword ptr [0x5ea460] __vbaNew2
00568ea4  mov esi, dword ptr [0x5e0600] 
00568eaa  mov ecx, dword ptr [esi] 
00568eac  lea edx, [ebp - 0x40] 
00568eaf  push edx 
00568eb0  push esi 
00568eb1  call dword ptr [ecx + 0x1c0] 
00568eb7  test eax, eax 
00568eb9  jge 0x568ecd 
00568ebb  push 0x1c0 
00568ec0  push 0x40dafc 
00568ec5  push esi 
00568ec6  push eax 
00568ec7  call dword ptr [0x5ea324] __vbaHresultCheckObj
00568ecd  mov eax, dword ptr [ebp - 0x40] 
00568ed0  push eax 
00568ed1  push 0x40e150 
00568ed6  call dword ptr [0x5ea3bc] __vbaStrCmp
00568edc  mov esi, eax 
00568ede  neg esi 
00568ee0  sbb esi, esi 
00568ee2  inc esi 
00568ee3  lea ecx, [ebp - 0x40] 
00568ee6  neg esi 
00568ee8  call dword ptr [0x5ea510] __vbaFreeStr
00568eee  test si, si 
00568ef1  je 0x569150 
00568ef7  mov eax, dword ptr [0x5e0600] 
00568efc  test eax, eax 
00568efe  jne 0x568f14 
00568f00  mov ebx, dword ptr [0x5ea460] 
00568f06  push 0x5e0600 
00568f0b  push 0x40a204 
00568f10  call ebx 
00568f12  jmp 0x568f1a 
00568f14  mov ebx, dword ptr [0x5ea460] 
00568f1a  mov esi, dword ptr [0x5e0600] 
00568f20  mov ecx, dword ptr [esi] 
00568f22  push esi 
00568f23  call dword ptr [ecx + 0x2b4] 
00568f29  test eax, eax 
00568f2b  jge 0x568f43 
00568f2d  mov edi, dword ptr [0x5ea324] 
00568f33  push 0x2b4 
00568f38  push 0x40dafc 
00568f3d  push esi 
00568f3e  push eax 
00568f3f  call edi 
00568f41  jmp 0x568f49 
00568f43  mov edi, dword ptr [0x5ea324] 
00568f49  mov eax, dword ptr [0x5e0588] 
00568f4e  test eax, eax 
00568f50  jne 0x568f5e 
00568f52  push 0x5e0588 
00568f57  push 0x4090f8 
00568f5c  call ebx 
00568f5e  mov esi, dword ptr [0x5e0588] 
00568f64  mov edx, dword ptr [esi] 
00568f66  push esi 
00568f67  call dword ptr [edx + 0x2b4] 
00568f6d  test eax, eax 
00568f6f  jge 0x568f7f 
00568f71  push 0x2b4 
00568f76  push 0x40cc6c 
00568f7b  push esi 
00568f7c  push eax 
00568f7d  call edi 
00568f7f  mov eax, dword ptr [0x5e05b0] 
00568f84  test eax, eax 
00568f86  jne 0x568f94 
00568f88  push 0x5e05b0 
00568f8d  push 0x40802c 
00568f92  call ebx 
00568f94  mov esi, dword ptr [0x5e05b0] 
00568f9a  mov eax, dword ptr [esi] 
00568f9c  push esi 
00568f9d  call dword ptr [eax + 0x2b4] 
00568fa3  test eax, eax 
00568fa5  jge 0x568fb5 
00568fa7  push 0x2b4 
00568fac  push 0x40d1d0 
00568fb1  push esi 
00568fb2  push eax 
00568fb3  call edi 
00568fb5  push 0 
00568fb7  push 0x40eb74 
00568fbc  lea ecx, [ebp - 0x24] 
00568fbf  push ecx 
00568fc0  call dword ptr [0x5ea3c4] __vbaObjVar
00568fc6  push eax 
00568fc7  call dword ptr [0x5ea4ac] __vbaLateMemCall
00568fcd  mov eax, dword ptr [0x5e05d8] 
00568fd2  add esp, 0xc 
00568fd5  test eax, eax 
00568fd7  jne 0x568fe5 
00568fd9  push 0x5e05d8 
00568fde  push 0x403f60 
00568fe3  call ebx 
00568fe5  mov esi, dword ptr [0x5e05d8] 
00568feb  mov edx, dword ptr [esi] 
00568fed  push esi 
00568fee  call dword ptr [edx + 0x2b4] 
00568ff4  test eax, eax 
00568ff6  jge 0x569006 
00568ff8  push 0x2b4 
00568ffd  push 0x40d840 
00569002  push esi 
00569003  push eax 
00569004  call edi 
00569006  mov eax, dword ptr [0x5e136c] 
0056900b  test eax, eax 
0056900d  jne 0x56901b 
0056900f  push 0x5e136c 
00569014  push 0x40c8e8 
00569019  call ebx 
0056901b  mov eax, dword ptr [0x5e0588] 
00569020  test eax, eax 
00569022  mov esi, dword ptr [0x5e136c] 
00569028  jne 0x569036 
0056902a  push 0x5e0588 
0056902f  push 0x4090f8 
00569034  call ebx 
00569036  mov eax, dword ptr [0x5e0588] 
0056903b  mov edi, dword ptr [0x5ea364] 
00569041  mov ebx, dword ptr [esi] 
00569043  push eax 
00569044  lea ecx, [ebp - 0x48] 
00569047  push ecx 
00569048  call edi 
0056904a  push eax 
0056904b  push esi 
0056904c  call dword ptr [ebx + 0x10] 
0056904f  test eax, eax 
00569051  jge 0x569062 
00569053  push 0x10 
00569055  push 0x40c8d8 
0056905a  push esi 
0056905b  push eax 
0056905c  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569062  lea ecx, [ebp - 0x48] 
00569065  call dword ptr [0x5ea514] __vbaFreeObj
0056906b  mov eax, dword ptr [0x5e136c] 
00569070  test eax, eax 
00569072  jne 0x569084 
00569074  push 0x5e136c 
00569079  push 0x40c8e8 
0056907e  call dword ptr [0x5ea460] __vbaNew2
00569084  mov eax, dword ptr [0x5e05b0] 
00569089  test eax, eax 
0056908b  mov esi, dword ptr [0x5e136c] 
00569091  jne 0x5690a3 
00569093  push 0x5e05b0 
00569098  push 0x40802c 
0056909d  call dword ptr [0x5ea460] __vbaNew2
005690a3  mov edx, dword ptr [0x5e05b0] 
005690a9  mov ebx, dword ptr [esi] 
005690ab  push edx 
005690ac  lea eax, [ebp - 0x48] 
005690af  push eax 
005690b0  call edi 
005690b2  push eax 
005690b3  push esi 
005690b4  call dword ptr [ebx + 0x10] 
005690b7  test eax, eax 
005690b9  jge 0x5690ca 
005690bb  push 0x10 
005690bd  push 0x40c8d8 
005690c2  push esi 
005690c3  push eax 
005690c4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005690ca  mov ebx, dword ptr [0x5ea514] 
005690d0  lea ecx, [ebp - 0x48] 
005690d3  call ebx 
005690d5  mov eax, dword ptr [0x5e136c] 
005690da  test eax, eax 
005690dc  jne 0x5690ee 
005690de  push 0x5e136c 
005690e3  push 0x40c8e8 
005690e8  call dword ptr [0x5ea460] __vbaNew2
005690ee  mov eax, dword ptr [0x5e05d8] 
005690f3  test eax, eax 
005690f5  mov esi, dword ptr [0x5e136c] 
005690fb  jne 0x56910d 
005690fd  push 0x5e05d8 
00569102  push 0x403f60 
00569107  call dword ptr [0x5ea460] __vbaNew2
0056910d  mov ecx, dword ptr [0x5e05d8] 
00569113  mov edx, dword ptr [esi] 
00569115  push ecx 
00569116  lea eax, [ebp - 0x48] 
00569119  push eax 
0056911a  mov dword ptr [ebp - 0xdc], edx 
00569120  call edi 
00569122  mov ecx, dword ptr [ebp - 0xdc] 
00569128  push eax 
00569129  push esi 
0056912a  call dword ptr [ecx + 0x10] 
0056912d  test eax, eax 
0056912f  jge 0x569140 
00569131  push 0x10 
00569133  push 0x40c8d8 
00569138  push esi 
00569139  push eax 
0056913a  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569140  lea ecx, [ebp - 0x48] 
00569143  call ebx 
00569145  call dword ptr [0x5ea2ec] __vbaEnd
0056914b  jmp 0x5694e2 
00569150  mov edx, dword ptr [edi] 
00569152  push edi 
00569153  call dword ptr [edx + 0x36c] 
00569159  mov esi, dword ptr [0x5ea358] 
0056915f  push eax 
00569160  lea eax, [ebp - 0x5c] 
00569163  push eax 
00569164  call esi 
00569166  mov ecx, dword ptr [edi] 
00569168  push 0x40c928 
0056916d  push 0 
0056916f  push 4 
00569171  push edi 
00569172  mov dword ptr [ebp - 0xb0], eax 
00569178  call dword ptr [ecx + 0x3d8] 
0056917e  push eax 
0056917f  lea edx, [ebp - 0x48] 
00569182  push edx 
00569183  call esi 
00569185  push eax 
00569186  lea eax, [ebp - 0x70] 
00569189  push eax 
0056918a  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
00569190  add esp, 0x10 
00569193  push eax 
00569194  call dword ptr [0x5ea3d4] __vbaCastObjVar
0056919a  push eax 
0056919b  lea ecx, [ebp - 0x4c] 
0056919e  push ecx 
0056919f  call esi 
005691a1  mov esi, eax 
005691a3  lea eax, [ebp - 0x50] 
005691a6  push eax 
005691a7  lea ecx, [ebp - 0x80] 
005691aa  push ecx 
005691ab  mov dword ptr [ebp - 0x78], 1 
005691b2  mov dword ptr [ebp - 0x80], ebx 
005691b5  mov edx, dword ptr [esi] 
005691b7  push esi 
005691b8  call dword ptr [edx + 0x24] 
005691bb  test eax, eax 
005691bd  jge 0x5691ce 
005691bf  push 0x24 
005691c1  push 0x40c928 
005691c6  push esi 
005691c7  push eax 
005691c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005691ce  mov eax, dword ptr [ebp - 0x50] 
005691d1  mov edx, dword ptr [eax] 
005691d3  lea ecx, [ebp - 0x54] 
005691d6  push ecx 
005691d7  push eax 
005691d8  mov esi, eax 
005691da  call dword ptr [edx + 0x34] 
005691dd  test eax, eax 
005691df  jge 0x5691f0 
005691e1  push 0x34 
005691e3  push 0x40c970 
005691e8  push esi 
005691e9  push eax 
005691ea  call dword ptr [0x5ea324] __vbaHresultCheckObj
005691f0  mov eax, dword ptr [ebp - 0x54] 
005691f3  mov edx, dword ptr [ebp - 0xb0] 
005691f9  push eax 
005691fa  lea eax, [ebp - 0x58] 
005691fd  mov dword ptr [ebp - 0x54], 0 
00569204  mov esi, dword ptr [edx] 
00569206  push eax 
00569207  call dword ptr [0x5ea358] __vbaObjSet
0056920d  mov dword ptr [ebp - 0xe0], esi 
00569213  mov esi, dword ptr [ebp - 0xb0] 
00569219  mov ecx, dword ptr [ebp - 0xe0] 
0056921f  push eax 
00569220  push esi 
00569221  call dword ptr [ecx + 0x64] 
00569224  test eax, eax 
00569226  jge 0x569237 
00569228  push 0x64 
0056922a  push 0x40d8e0 
0056922f  push esi 
00569230  push eax 
00569231  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569237  lea edx, [ebp - 0x5c] 
0056923a  push edx 
0056923b  lea eax, [ebp - 0x58] 
0056923e  push eax 
0056923f  lea ecx, [ebp - 0x50] 
00569242  push ecx 
00569243  lea edx, [ebp - 0x4c] 
00569246  push edx 
00569247  lea eax, [ebp - 0x48] 
0056924a  push eax 
0056924b  push 5 
0056924d  call dword ptr [0x5ea300] __vbaFreeObjList
00569253  add esp, 0x18 
00569256  lea ecx, [ebp - 0x80] 
00569259  push ecx 
0056925a  lea edx, [ebp - 0x70] 
0056925d  push edx 
0056925e  push ebx 
0056925f  call dword ptr [0x5ea2f0] __vbaFreeVarList
00569265  mov eax, dword ptr [edi] 
00569267  add esp, 0xc 
0056926a  push edi 
0056926b  call dword ptr [eax + 0x370] 
00569271  push eax 
00569272  lea ecx, [ebp - 0x48] 
00569275  push ecx 
00569276  call dword ptr [0x5ea358] __vbaObjSet
0056927c  mov esi, eax 
0056927e  mov edx, dword ptr [esi] 
00569280  push 0 
00569282  push esi 
00569283  call dword ptr [edx + 0x5c] 
00569286  test eax, eax 
00569288  jge 0x569299 
0056928a  push 0x5c 
0056928c  push 0x40e0fc 
00569291  push esi 
00569292  push eax 
00569293  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569299  lea ecx, [ebp - 0x48] 
0056929c  call dword ptr [0x5ea514] __vbaFreeObj
005692a2  jmp 0x5694e2 
005692a7  mov eax, dword ptr [edi] 
005692a9  push edi 
005692aa  call dword ptr [eax + 0x370] 
005692b0  push eax 
005692b1  lea ecx, [ebp - 0x48] 
005692b4  push ecx 
005692b5  call dword ptr [0x5ea358] __vbaObjSet
005692bb  mov esi, eax 
005692bd  mov edx, dword ptr [esi] 
005692bf  lea eax, [ebp - 0x40] 
005692c2  push eax 
005692c3  push esi 
005692c4  call dword ptr [edx + 0x70] 
005692c7  test eax, eax 
005692c9  jge 0x5692da 
005692cb  push 0x70 
005692cd  push 0x40e0fc 
005692d2  push esi 
005692d3  push eax 
005692d4  call dword ptr [0x5ea324] __vbaHresultCheckObj
005692da  mov ecx, dword ptr [ebp - 0x40] 
005692dd  push ecx 
005692de  call dword ptr [0x5ea518] rtcR8ValFromBstr
005692e4  fstp qword ptr [ebp - 0x9c] 
005692ea  mov edx, dword ptr [edi] 
005692ec  push edi 
005692ed  call dword ptr [edx + 0x36c] 
005692f3  mov esi, dword ptr [0x5ea358] 
005692f9  push eax 
005692fa  lea eax, [ebp - 0x60] 
005692fd  push eax 
005692fe  call esi 
00569300  mov ecx, dword ptr [edi] 
00569302  push 0x40c928 
00569307  push 0 
00569309  push 4 
0056930b  push edi 
0056930c  mov dword ptr [ebp - 0xbc], eax 
00569312  call dword ptr [ecx + 0x3d8] 
00569318  push eax 
00569319  lea edx, [ebp - 0x4c] 
0056931c  push edx 
0056931d  call esi 
0056931f  push eax 
00569320  lea eax, [ebp - 0x70] 
00569323  push eax 
00569324  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0056932a  add esp, 0x10 
0056932d  push eax 
0056932e  call dword ptr [0x5ea3d4] __vbaCastObjVar
00569334  push eax 
00569335  lea ecx, [ebp - 0x50] 
00569338  push ecx 
00569339  call esi 
0056933b  fld qword ptr [ebp - 0x9c] 
00569341  mov dword ptr [ebp - 0xac], eax 
00569347  call dword ptr [0x5ea4cc] __vbaFpI4
0056934d  mov esi, eax 
0056934f  cmp esi, 0x12 
00569352  jb 0x56935a 
00569354  call dword ptr [0x5ea3b4] __vbaGenerateBoundsError
0056935a  mov eax, dword ptr [ebp - 0xac] 
00569360  mov edx, dword ptr [eax] 
00569362  lea ecx, [ebp - 0x54] 
00569365  push ecx 
00569366  mov ecx, dword ptr [ebp - 0x30] 
00569369  shl esi, 4 
0056936c  add esi, ecx 
0056936e  push esi 
0056936f  push eax 
00569370  call dword ptr [edx + 0x24] 
00569373  test eax, eax 
00569375  jge 0x56938c 
00569377  mov edx, dword ptr [ebp - 0xac] 
0056937d  push 0x24 
0056937f  push 0x40c928 
00569384  push edx 
00569385  push eax 
00569386  call dword ptr [0x5ea324] __vbaHresultCheckObj
0056938c  mov eax, dword ptr [ebp - 0x54] 
0056938f  mov ecx, dword ptr [eax] 
00569391  lea edx, [ebp - 0x58] 
00569394  push edx 
00569395  push eax 
00569396  mov esi, eax 
00569398  call dword ptr [ecx + 0x34] 
0056939b  test eax, eax 
0056939d  jge 0x5693ae 
0056939f  push 0x34 
005693a1  push 0x40c970 
005693a6  push esi 
005693a7  push eax 
005693a8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005693ae  mov eax, dword ptr [ebp - 0x58] 
005693b1  mov ecx, dword ptr [ebp - 0xbc] 
005693b7  push eax 
005693b8  lea edx, [ebp - 0x5c] 
005693bb  mov dword ptr [ebp - 0x58], 0 
005693c2  mov esi, dword ptr [ecx] 
005693c4  push edx 
005693c5  call dword ptr [0x5ea358] __vbaObjSet
005693cb  push eax 
005693cc  mov dword ptr [ebp - 0xe4], esi 
005693d2  mov esi, dword ptr [ebp - 0xbc] 
005693d8  mov eax, dword ptr [ebp - 0xe4] 
005693de  push esi 
005693df  call dword ptr [eax + 0x64] 
005693e2  test eax, eax 
005693e4  jge 0x5693f5 
005693e6  push 0x64 
005693e8  push 0x40d8e0 
005693ed  push esi 
005693ee  push eax 
005693ef  call dword ptr [0x5ea324] __vbaHresultCheckObj
005693f5  lea ecx, [ebp - 0x40] 
005693f8  call dword ptr [0x5ea510] __vbaFreeStr
005693fe  lea ecx, [ebp - 0x60] 
00569401  push ecx 
00569402  lea edx, [ebp - 0x5c] 
00569405  push edx 
00569406  lea eax, [ebp - 0x54] 
00569409  push eax 
0056940a  lea ecx, [ebp - 0x50] 
0056940d  push ecx 
0056940e  lea edx, [ebp - 0x4c] 
00569411  push edx 
00569412  lea eax, [ebp - 0x48] 
00569415  push eax 
00569416  push 6 
00569418  call dword ptr [0x5ea300] __vbaFreeObjList
0056941e  add esp, 0x1c 
00569421  lea ecx, [ebp - 0x70] 
00569424  call dword ptr [0x5ea2d8] __vbaFreeVar
0056942a  mov ecx, dword ptr [edi] 
0056942c  push edi 
0056942d  call dword ptr [ecx + 0x370] 
00569433  push eax 
00569434  lea edx, [ebp - 0x4c] 
00569437  push edx 
00569438  call dword ptr [0x5ea358] __vbaObjSet
0056943e  mov esi, eax 
00569440  mov eax, dword ptr [edi] 
00569442  push edi 
00569443  call dword ptr [eax + 0x370] 
00569449  push eax 
0056944a  lea ecx, [ebp - 0x48] 
0056944d  push ecx 
0056944e  call dword ptr [0x5ea358] __vbaObjSet
00569454  mov edi, eax 
00569456  mov edx, dword ptr [edi] 
00569458  lea eax, [ebp - 0x40] 
0056945b  push eax 
0056945c  push edi 
0056945d  call dword ptr [edx + 0x70] 
00569460  test eax, eax 
00569462  jge 0x569473 
00569464  push 0x70 
00569466  push 0x40e0fc 
0056946b  push edi 
0056946c  push eax 
0056946d  call dword ptr [0x5ea324] __vbaHresultCheckObj
00569473  mov ecx, dword ptr [ebp - 0x40] 
00569476  mov edi, dword ptr [esi] 
00569478  push ecx 
00569479  call dword ptr [0x5ea518] rtcR8ValFromBstr
0056947f  fsub qword ptr [0x401258] 
00569485  sub esp, 8 
00569488  fnstsw ax 
0056948a  test al, 0xd 
0056948c  jne 0x569583 
00569492  fstp qword ptr [esp] 
00569495  call dword ptr [0x5ea3ec] __vbaStrR8
0056949b  mov edx, eax 
0056949d  lea ecx, [ebp - 0x44] 
005694a0  call dword ptr [0x5ea4e8] __vbaStrMove
005694a6  push eax 
005694a7  push esi 
005694a8  call dword ptr [edi + 0x74] 
005694ab  test eax, eax 
005694ad  jge 0x5694be 
005694af  push 0x74 
005694b1  push 0x40e0fc 
005694b6  push esi 
005694b7  push eax 
005694b8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005694be  lea edx, [ebp - 0x44] 
005694c1  push edx 
005694c2  lea eax, [ebp - 0x40] 
005694c5  push eax 
005694c6  push ebx 
005694c7  call dword ptr [0x5ea484] __vbaFreeStrList
005694cd  add esp, 0xc 
005694d0  lea ecx, [ebp - 0x4c] 
005694d3  push ecx 
005694d4  lea edx, [ebp - 0x48] 
005694d7  push edx 
005694d8  push ebx 
005694d9  call dword ptr [0x5ea300] __vbaFreeObjList
005694df  add esp, 0xc 
005694e2  mov dword ptr [ebp - 4], 0 
005694e9  wait  
005694ea  push 0x569564 
005694ef  jmp 0x569542 
005694f1  lea eax, [ebp - 0x44] 
005694f4  push eax 
005694f5  lea ecx, [ebp - 0x40] 
005694f8  push ecx 
005694f9  mov ebx, 2 
005694fe  push ebx 
005694ff  call dword ptr [0x5ea484] __vbaFreeStrList
00569505  add esp, 0xc 
00569508  lea edx, [ebp - 0x60] 
0056950b  push edx 
0056950c  lea eax, [ebp - 0x5c] 
0056950f  push eax 
00569510  lea ecx, [ebp - 0x58] 
00569513  push ecx 
00569514  lea edx, [ebp - 0x54] 
00569517  push edx 
00569518  lea eax, [ebp - 0x50] 
0056951b  push eax 
0056951c  lea ecx, [ebp - 0x4c] 
0056951f  push ecx 
00569520  lea edx, [ebp - 0x48] 
00569523  push edx 
00569524  push 7 
00569526  call dword ptr [0x5ea300] __vbaFreeObjList
0056952c  add esp, 0x20 
0056952f  lea eax, [ebp - 0x80] 
00569532  push eax 
00569533  lea ecx, [ebp - 0x70] 
00569536  push ecx 
00569537  push ebx 
00569538  call dword ptr [0x5ea2f0] __vbaFreeVarList
0056953e  add esp, 0xc 
00569541  ret  
00569542  lea ecx, [ebp - 0x24] 
00569545  call dword ptr [0x5ea2d8] __vbaFreeVar
0056954b  lea eax, [ebp - 0x94] 
00569551  push eax 
00569552  lea edx, [ebp - 0x3c] 
00569555  push 0 
00569557  mov dword ptr [ebp - 0x94], edx 
0056955d  call dword ptr [0x5ea330] __vbaAryDestruct
00569563  ret  
00569564  mov eax, dword ptr [ebp + 8] 
00569567  mov ecx, dword ptr [eax] 
00569569  push eax 
0056956a  call dword ptr [ecx + 8] 
0056956d  mov ecx, dword ptr [ebp - 0x14] 
00569570  mov eax, dword ptr [ebp - 4] 
00569573  pop edi 
00569574  pop esi 
00569575  mov dword ptr fs:[0], ecx 
0056957c  pop ebx 
0056957d  mov esp, ebp 
0056957f  pop ebp 
00569580  ret 4 
00569583  jmp 0x40237c 
00569588  nop  
00569589  nop  
0056958a  nop  
0056958b  nop  
0056958c  nop  
0056958d  nop  
0056958e  nop  
0056958f  nop  
