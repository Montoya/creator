005ae740  push ebp 
005ae741  mov ebp, esp 
005ae743  sub esp, 0xc 
005ae746  push 0x402376 
005ae74b  mov eax, dword ptr fs:[0] 
005ae751  push eax 
005ae752  mov dword ptr fs:[0], esp 
005ae759  sub esp, 0xac 
005ae75f  mov eax, dword ptr [0x5e0550] 
005ae764  push ebx 
005ae765  push esi 
005ae766  push edi 
005ae767  xor edi, edi 
005ae769  mov dword ptr [ebp - 0xc], esp 
005ae76c  push 0xff 
005ae771  push eax 
005ae772  lea ecx, [ebp - 0x8c] 
005ae778  push ecx 
005ae779  mov dword ptr [ebp - 8], 0x401e00 
005ae780  mov dword ptr [ebp - 0x24], edi 
005ae783  mov dword ptr [ebp - 0x34], edi 
005ae786  mov dword ptr [ebp - 0x44], edi 
005ae789  mov dword ptr [ebp - 0x54], edi 
005ae78c  mov dword ptr [ebp - 0x64], edi 
005ae78f  mov dword ptr [ebp - 0x74], edi 
005ae792  mov dword ptr [ebp - 0x84], edi 
005ae798  mov dword ptr [ebp - 0x8c], edi 
005ae79e  mov dword ptr [ebp - 0x90], edi 
005ae7a4  mov dword ptr [ebp - 0xa0], edi 
005ae7aa  mov dword ptr [ebp - 0xb0], edi 
005ae7b0  call dword ptr [0x5ea4b8] __vbaStrToAnsi
005ae7b6  push eax 
005ae7b7  call 0x40c7f4 
005ae7bc  mov esi, eax 
005ae7be  call dword ptr [0x5ea320] __vbaSetSystemError
005ae7c4  mov edx, dword ptr [ebp - 0x8c] 
005ae7ca  push edx 
005ae7cb  lea eax, [ebp - 0x90] 
005ae7d1  push eax 
005ae7d2  call dword ptr [0x5ea420] __vbaStrToUnicode
005ae7d8  mov ecx, dword ptr [0x5e0550] 
005ae7de  mov ebx, dword ptr [0x5ea31c] 
005ae7e4  push eax 
005ae7e5  push ecx 
005ae7e6  push edi 
005ae7e7  call ebx 
005ae7e9  mov ecx, esi 
005ae7eb  call dword ptr [0x5ea3c8] __vbaI2I4
005ae7f1  lea edx, [ebp - 0x90] 
005ae7f7  push edx 
005ae7f8  mov esi, eax 
005ae7fa  lea eax, [ebp - 0x8c] 
005ae800  push eax 
005ae801  push 2 
005ae803  call dword ptr [0x5ea484] __vbaFreeStrList
005ae809  mov edx, dword ptr [0x5e0550] 
005ae80f  movsx eax, si 
005ae812  add esp, 0xc 
005ae815  push eax 
005ae816  lea ecx, [ebp - 0x8c] 
005ae81c  mov dword ptr [ebp - 0xc0], eax 
005ae822  call dword ptr [0x5ea474] __vbaStrCopy
005ae828  push eax 
005ae829  call dword ptr [0x5ea4c8] rtcLeftCharBstr
005ae82f  mov esi, dword ptr [0x5ea4e8] 
005ae835  mov edx, eax 
005ae837  lea ecx, [ebp - 0x90] 
005ae83d  call esi 
005ae83f  mov ecx, dword ptr [ebp - 0x8c] 
005ae845  mov edx, dword ptr [0x5e0550] 
005ae84b  push ecx 
005ae84c  push edx 
005ae84d  push edi 
005ae84e  call ebx 
005ae850  mov eax, dword ptr [ebp - 0x90] 
005ae856  mov ebx, dword ptr [0x5ea318] 
005ae85c  push eax 
005ae85d  push 0x40e250 
005ae862  call ebx 
005ae864  mov ecx, dword ptr [0x5e0550] 
005ae86a  push eax 
005ae86b  push ecx 
005ae86c  push edi 
005ae86d  call dword ptr [0x5ea44c] __vbaLsetFixstrFree
005ae873  lea edx, [ebp - 0x90] 
005ae879  push edx 
005ae87a  lea eax, [ebp - 0x8c] 
005ae880  push eax 
005ae881  push 2 
005ae883  call dword ptr [0x5ea484] __vbaFreeStrList
005ae889  mov ecx, dword ptr [ebp - 0xc0] 
005ae88f  mov edx, dword ptr [0x5e0550] 
005ae895  add esp, 0xc 
005ae898  push ecx 
005ae899  lea ecx, [ebp - 0x8c] 
005ae89f  call dword ptr [0x5ea474] __vbaStrCopy
005ae8a5  push eax 
005ae8a6  call dword ptr [0x5ea4c8] rtcLeftCharBstr
005ae8ac  mov edx, eax 
005ae8ae  lea ecx, [ebp - 0x90] 
005ae8b4  call esi 
005ae8b6  mov edx, dword ptr [ebp - 0x8c] 
005ae8bc  mov eax, dword ptr [0x5e0550] 
005ae8c1  push edx 
005ae8c2  push eax 
005ae8c3  push edi 
005ae8c4  call dword ptr [0x5ea31c] __vbaLsetFixstr
005ae8ca  mov ecx, dword ptr [ebp - 0x90] 
005ae8d0  push ecx 
005ae8d1  push 0x40e250 
005ae8d6  call ebx 
005ae8d8  lea edx, [ebp - 0xa0] 
005ae8de  mov ecx, 0x5e02a0 
005ae8e3  mov dword ptr [ebp - 0x98], eax 
005ae8e9  mov dword ptr [ebp - 0xa0], 8 
005ae8f3  call dword ptr [0x5ea2cc] __vbaVarMove
005ae8f9  lea edx, [ebp - 0x90] 
005ae8ff  push edx 
005ae900  lea eax, [ebp - 0x8c] 
005ae906  push eax 
005ae907  push 2 
005ae909  call dword ptr [0x5ea484] __vbaFreeStrList
005ae90f  mov edi, dword ptr [0x5ea4a4] 
005ae915  add esp, 0xc 
005ae918  sub esp, 0x10 
005ae91b  mov edx, esp 
005ae91d  mov ecx, 8 
005ae922  mov dword ptr [edx], ecx 
005ae924  mov dword ptr [ebp - 0xb0], ecx 
005ae92a  mov ecx, dword ptr [ebp - 0xac] 
005ae930  mov eax, 0x411d0c 
005ae935  mov dword ptr [edx + 4], ecx 
005ae938  push 0x411cf4 
005ae93d  mov dword ptr [edx + 8], eax 
005ae940  mov dword ptr [ebp - 0xa8], eax 
005ae946  mov eax, dword ptr [ebp - 0xa4] 
005ae94c  push 0x410d70 
005ae951  push 0x410d54 
005ae956  mov dword ptr [edx + 0xc], eax 
005ae959  call edi 
005ae95b  mov edx, eax 
005ae95d  mov ecx, 0x5e0078 
005ae962  call esi 
005ae964  mov ecx, dword ptr [0x5e0078] 
005ae96a  push ecx 
005ae96b  push 0x410db0 
005ae970  call dword ptr [0x5ea3bc] __vbaStrCmp
005ae976  test eax, eax 
005ae978  jne 0x5ae9b6 
005ae97a  mov edx, 0x411cf4 
005ae97f  lea ecx, [ebp - 0x8c] 
005ae985  call dword ptr [0x5ea474] __vbaStrCopy
005ae98b  lea edx, [ebp - 0x8c] 
005ae991  push edx 
005ae992  lea eax, [ebp - 0xa0] 
005ae998  push eax 
005ae999  call 0x5af3f0 
005ae99e  lea ecx, [ebp - 0x8c] 
005ae9a4  call dword ptr [0x5ea510] __vbaFreeStr
005ae9aa  lea ecx, [ebp - 0xa0] 
005ae9b0  call dword ptr [0x5ea2d8] __vbaFreeVar
005ae9b6  sub esp, 0x10 
005ae9b9  mov edx, esp 
005ae9bb  mov ecx, 8 
005ae9c0  mov dword ptr [edx], ecx 
005ae9c2  mov dword ptr [ebp - 0xb0], ecx 
005ae9c8  mov ecx, dword ptr [ebp - 0xac] 
005ae9ce  mov eax, 0x411d64 
005ae9d3  mov dword ptr [edx + 4], ecx 
005ae9d6  push 0x411d38 
005ae9db  mov dword ptr [edx + 8], eax 
005ae9de  mov dword ptr [ebp - 0xa8], eax 
005ae9e4  mov eax, dword ptr [ebp - 0xa4] 
005ae9ea  push 0x410d70 
005ae9ef  push 0x410d54 
005ae9f4  mov dword ptr [edx + 0xc], eax 
005ae9f7  call edi 
005ae9f9  mov edx, eax 
005ae9fb  mov ecx, 0x5e007c 
005aea00  call esi 
005aea02  mov ecx, dword ptr [0x5e007c] 
005aea08  push ecx 
005aea09  push 0x411d64 
005aea0e  call dword ptr [0x5ea3bc] __vbaStrCmp
005aea14  test eax, eax 
005aea16  jne 0x5aea54 
005aea18  mov edx, 0x411d38 
005aea1d  lea ecx, [ebp - 0x8c] 
005aea23  call dword ptr [0x5ea474] __vbaStrCopy
005aea29  lea edx, [ebp - 0x8c] 
005aea2f  push edx 
005aea30  lea eax, [ebp - 0xa0] 
005aea36  push eax 
005aea37  call 0x5af3f0 
005aea3c  lea ecx, [ebp - 0x8c] 
005aea42  call dword ptr [0x5ea510] __vbaFreeStr
005aea48  lea ecx, [ebp - 0xa0] 
005aea4e  call dword ptr [0x5ea2d8] __vbaFreeVar
005aea54  sub esp, 0x10 
005aea57  mov edx, esp 
005aea59  mov ecx, 8 
005aea5e  mov dword ptr [edx], ecx 
005aea60  mov dword ptr [ebp - 0xb0], ecx 
005aea66  mov ecx, dword ptr [ebp - 0xac] 
005aea6c  mov eax, 0x410db0 
005aea71  mov dword ptr [edx + 4], ecx 
005aea74  push 0x410d90 
005aea79  mov dword ptr [edx + 8], eax 
005aea7c  mov dword ptr [ebp - 0xa8], eax 
005aea82  mov eax, dword ptr [ebp - 0xa4] 
005aea88  push 0x410d70 
005aea8d  push 0x410d54 
005aea92  mov dword ptr [edx + 0xc], eax 
005aea95  call edi 
005aea97  mov edx, eax 
005aea99  mov ecx, 0x5e0074 
005aea9e  call esi 
005aeaa0  mov ecx, dword ptr [0x5e0074] 
005aeaa6  push ecx 
005aeaa7  push 0x410db0 
005aeaac  call dword ptr [0x5ea3bc] __vbaStrCmp
005aeab2  test eax, eax 
005aeab4  jne 0x5aeaf2 
005aeab6  mov edx, 0x410d90 
005aeabb  lea ecx, [ebp - 0x8c] 
005aeac1  call dword ptr [0x5ea474] __vbaStrCopy
005aeac7  lea edx, [ebp - 0x8c] 
005aeacd  push edx 
005aeace  lea eax, [ebp - 0xa0] 
005aead4  push eax 
005aead5  call 0x5af3f0 
005aeada  lea ecx, [ebp - 0x8c] 
005aeae0  call dword ptr [0x5ea510] __vbaFreeStr
005aeae6  lea ecx, [ebp - 0xa0] 
005aeaec  call dword ptr [0x5ea2d8] __vbaFreeVar
005aeaf2  mov ecx, dword ptr [0x5e0074] 
005aeaf8  push ecx 
005aeaf9  push 0x411d84 
005aeafe  call ebx 
005aeb00  mov edx, eax 
005aeb02  mov ecx, 0x5e0094 
005aeb07  call esi 
005aeb09  mov edx, dword ptr [0x5e0074] 
005aeb0f  push edx 
005aeb10  push 0x411dac 
005aeb15  call ebx 
005aeb17  mov edi, dword ptr [0x5ea2cc] 
005aeb1d  lea edx, [ebp - 0xa0] 
005aeb23  lea ecx, [ebp - 0x54] 
005aeb26  mov dword ptr [ebp - 0x98], eax 
005aeb2c  mov dword ptr [ebp - 0xa0], 8 
005aeb36  call edi 
005aeb38  mov eax, dword ptr [0x5e0074] 
005aeb3d  push eax 
005aeb3e  push 0x411ddc 
005aeb43  call ebx 
005aeb45  mov edx, eax 
005aeb47  mov ecx, 0x5e0098 
005aeb4c  call esi 
005aeb4e  mov ecx, dword ptr [0x5e0074] 
005aeb54  push ecx 
005aeb55  push 0x411e04 
005aeb5a  call ebx 
005aeb5c  mov edx, eax 
005aeb5e  mov ecx, 0x5e00ac 
005aeb63  call esi 
005aeb65  mov edx, dword ptr [0x5e0074] 
005aeb6b  push edx 
005aeb6c  push 0x411e30 
005aeb71  call ebx 
005aeb73  mov edx, eax 
005aeb75  mov ecx, 0x5e00b0 
005aeb7a  call esi 
005aeb7c  mov eax, dword ptr [0x5e0074] 
005aeb81  push eax 
005aeb82  push 0x411e5c 
005aeb87  call ebx 
005aeb89  mov edx, eax 
005aeb8b  mov ecx, 0x5e009c 
005aeb90  call esi 
005aeb92  mov ecx, dword ptr [0x5e0074] 
005aeb98  push ecx 
005aeb99  push 0x411e88 
005aeb9e  call ebx 
005aeba0  mov edx, eax 
005aeba2  mov ecx, 0x5e008c 
005aeba7  call esi 
005aeba9  mov edx, dword ptr [0x5e0074] 
005aebaf  push edx 
005aebb0  push 0x411eac 
005aebb5  call ebx 
005aebb7  mov edx, eax 
005aebb9  mov ecx, 0x5e00a4 
005aebbe  call esi 
005aebc0  mov eax, dword ptr [0x5e0074] 
005aebc5  push eax 
005aebc6  push 0x411ed4 
005aebcb  call ebx 
005aebcd  mov edx, eax 
005aebcf  mov ecx, 0x5e0090 
005aebd4  call esi 
005aebd6  mov ecx, dword ptr [0x5e0074] 
005aebdc  push ecx 
005aebdd  push 0x411efc 
005aebe2  call ebx 
005aebe4  mov edx, eax 
005aebe6  mov ecx, 0x5e00a8 
005aebeb  call esi 
005aebed  mov edx, dword ptr [0x5e0074] 
005aebf3  push edx 
005aebf4  push 0x411f24 
005aebf9  call ebx 
005aebfb  mov edx, eax 
005aebfd  mov ecx, 0x5e00a0 
005aec02  call esi 
005aec04  mov eax, dword ptr [0x5e0074] 
005aec09  push eax 
005aec0a  push 0x411f48 
005aec0f  call ebx 
005aec11  mov esi, 8 
005aec16  lea edx, [ebp - 0xa0] 
005aec1c  lea ecx, [ebp - 0x84] 
005aec22  mov dword ptr [ebp - 0x98], eax 
005aec28  mov dword ptr [ebp - 0xa0], esi 
005aec2e  call edi 
005aec30  mov ecx, dword ptr [0x5e0074] 
005aec36  push ecx 
005aec37  push 0x411f5c 
005aec3c  call ebx 
005aec3e  lea edx, [ebp - 0xa0] 
005aec44  lea ecx, [ebp - 0x74] 
005aec47  mov dword ptr [ebp - 0x98], eax 
005aec4d  mov dword ptr [ebp - 0xa0], esi 
005aec53  call edi 
005aec55  mov edx, dword ptr [0x5e0074] 
005aec5b  push edx 
005aec5c  push 0x411f7c 
005aec61  call ebx 
005aec63  lea edx, [ebp - 0xa0] 
005aec69  lea ecx, [ebp - 0x44] 
005aec6c  mov dword ptr [ebp - 0x98], eax 
005aec72  mov dword ptr [ebp - 0xa0], esi 
005aec78  call edi 
005aec7a  mov edi, dword ptr [0x5ea4d0] 
005aec80  lea edx, [ebp - 0xb0] 
005aec86  mov ecx, 0x5e013c 
005aec8b  mov dword ptr [ebp - 0xa8], 0x411f9c 
005aec95  mov dword ptr [ebp - 0xb0], esi 
005aec9b  call edi 
005aec9d  lea edx, [ebp - 0xb0] 
005aeca3  mov ecx, 0x5e014c 
005aeca8  mov dword ptr [ebp - 0xa8], 0x411fb0 
005aecb2  mov dword ptr [ebp - 0xb0], esi 
005aecb8  call edi 
005aecba  push 0x5aed1e 
005aecbf  jmp 0x5aecf6 
005aecc1  test byte ptr [ebp - 4], 4 
005aecc5  je 0x5aecd0 
005aecc7  lea ecx, [ebp - 0x34] 
005aecca  call dword ptr [0x5ea2d8] __vbaFreeVar
005aecd0  lea eax, [ebp - 0x90] 
005aecd6  push eax 
005aecd7  lea ecx, [ebp - 0x8c] 
005aecdd  push ecx 
005aecde  push 2 
005aece0  call dword ptr [0x5ea484] __vbaFreeStrList
005aece6  add esp, 0xc 
005aece9  lea ecx, [ebp - 0xa0] 
005aecef  call dword ptr [0x5ea2d8] __vbaFreeVar
005aecf5  ret  
005aecf6  mov esi, dword ptr [0x5ea2d8] 
005aecfc  lea ecx, [ebp - 0x24] 
005aecff  call esi 
005aed01  lea ecx, [ebp - 0x44] 
005aed04  call esi 
005aed06  lea ecx, [ebp - 0x54] 
005aed09  call esi 
005aed0b  lea ecx, [ebp - 0x64] 
005aed0e  call esi 
005aed10  lea ecx, [ebp - 0x74] 
005aed13  call esi 
005aed15  lea ecx, [ebp - 0x84] 
005aed1b  jmp esi 
005aed1d  ret  
005aed1e  mov eax, dword ptr [ebp + 8] 
005aed21  mov ecx, dword ptr [ebp - 0x34] 
005aed24  mov edx, eax 
005aed26  mov dword ptr [edx], ecx 
005aed28  mov ecx, dword ptr [ebp - 0x30] 
005aed2b  mov dword ptr [edx + 4], ecx 
005aed2e  mov ecx, dword ptr [ebp - 0x2c] 
005aed31  mov dword ptr [edx + 8], ecx 
005aed34  mov ecx, dword ptr [ebp - 0x28] 
005aed37  pop edi 
005aed38  mov dword ptr [edx + 0xc], ecx 
005aed3b  mov ecx, dword ptr [ebp - 0x14] 
005aed3e  pop esi 
005aed3f  mov dword ptr fs:[0], ecx 
005aed46  pop ebx 
005aed47  mov esp, ebp 
005aed49  pop ebp 
005aed4a  ret 4 
005aed4d  nop  
005aed4e  nop  
005aed4f  nop  
