005b0550  push ebp 
005b0551  mov ebp, esp 
005b0553  sub esp, 8 
005b0556  push 0x402376 
005b055b  mov eax, dword ptr fs:[0] 
005b0561  push eax 
005b0562  mov dword ptr fs:[0], esp 
005b0569  sub esp, 0x70 
005b056c  push ebx 
005b056d  xor ebx, ebx 
005b056f  cmp word ptr [0x5e0334], -1 
005b0577  push esi 
005b0578  push edi 
005b0579  mov dword ptr [ebp - 8], esp 
005b057c  mov dword ptr [ebp - 4], 0x401e50 
005b0583  mov dword ptr [ebp - 0x14], ebx 
005b0586  mov dword ptr [ebp - 0x18], ebx 
005b0589  mov dword ptr [ebp - 0x1c], ebx 
005b058c  mov dword ptr [ebp - 0x2c], ebx 
005b058f  mov dword ptr [ebp - 0x3c], ebx 
005b0592  mov dword ptr [ebp - 0x4c], ebx 
005b0595  mov dword ptr [ebp - 0x5c], ebx 
005b0598  mov dword ptr [ebp - 0x6c], ebx 
005b059b  mov dword ptr [ebp - 0x70], ebx 
005b059e  mov dword ptr [ebp - 0x74], ebx 
005b05a1  jne 0x5b05bc 
005b05a3  cmp word ptr [0x5e00b8], bx 
005b05aa  jne 0x5b05bc 
005b05ac  call 0x5b0a20 
005b05b1  wait  
005b05b2  push 0x5b0a01 
005b05b7  jmp 0x5b0a00 
005b05bc  push 0x5e0324 
005b05c1  call dword ptr [0x5ea4a0] __vbaI4Var
005b05c7  mov dword ptr [ebp - 0x44], eax 
005b05ca  mov eax, dword ptr [0x5e0628] 
005b05cf  cmp eax, ebx 
005b05d1  mov dword ptr [ebp - 0x4c], 3 
005b05d8  jne 0x5b05ef 
005b05da  push 0x5e0628 
005b05df  push 0x402d6c 
005b05e4  call dword ptr [0x5ea460] __vbaNew2
005b05ea  mov eax, dword ptr [0x5e0628] 
005b05ef  mov edx, dword ptr [ebp - 0x4c] 
005b05f2  sub esp, 0x10 
005b05f5  mov ecx, esp 
005b05f7  mov dword ptr [ecx], edx 
005b05f9  mov edx, dword ptr [ebp - 0x48] 
005b05fc  mov dword ptr [ecx + 4], edx 
005b05ff  mov edx, dword ptr [ebp - 0x44] 
005b0602  mov dword ptr [ecx + 8], edx 
005b0605  mov edx, dword ptr [ebp - 0x40] 
005b0608  push 1 
005b060a  push 5 
005b060c  mov dword ptr [ecx + 0xc], edx 
005b060f  mov ecx, dword ptr [eax] 
005b0611  push eax 
005b0612  call dword ptr [ecx + 0x2fc] 
005b0618  push eax 
005b0619  lea edx, [ebp - 0x1c] 
005b061c  push edx 
005b061d  call dword ptr [0x5ea358] __vbaObjSet
005b0623  push eax 
005b0624  call dword ptr [0x5ea2e4] __vbaLateIdCall
005b062a  add esp, 0x1c 
005b062d  lea ecx, [ebp - 0x1c] 
005b0630  call dword ptr [0x5ea514] __vbaFreeObj
005b0636  mov edi, dword ptr [ebp + 8] 
005b0639  mov eax, dword ptr [edi] 
005b063b  push eax 
005b063c  call dword ptr [0x5ea518] rtcR8ValFromBstr
005b0642  fstp qword ptr [ebp - 0x44] 
005b0645  lea edx, [ebp - 0x4c] 
005b0648  mov ecx, 0x5e018c 
005b064d  mov dword ptr [ebp - 0x4c], 5 
005b0654  call dword ptr [0x5ea2cc] __vbaVarMove
005b065a  lea ecx, [ebp - 0x70] 
005b065d  push ecx 
005b065e  mov dword ptr [ebp - 0x70], ebx 
005b0661  call 0x5afcd0 
005b0666  cmp dword ptr [0x5e0600], ebx 
005b066c  jne 0x5b067e 
005b066e  push 0x5e0600 
005b0673  push 0x40a204 
005b0678  call dword ptr [0x5ea460] __vbaNew2
005b067e  mov esi, dword ptr [0x5e0600] 
005b0684  mov edx, dword ptr [esi] 
005b0686  lea eax, [ebp - 0x74] 
005b0689  push eax 
005b068a  push esi 
005b068b  call dword ptr [edx + 0x58] 
005b068e  cmp eax, ebx 
005b0690  jge 0x5b06a1 
005b0692  push 0x58 
005b0694  push 0x40dafc 
005b0699  push esi 
005b069a  push eax 
005b069b  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b06a1  mov ecx, dword ptr [edi] 
005b06a3  push ecx 
005b06a4  call dword ptr [0x5ea47c] __vbaI4Str
005b06aa  mov edx, dword ptr [0x5e0074] 
005b06b0  mov esi, dword ptr [0x5ea318] 
005b06b6  push eax 
005b06b7  push 8 
005b06b9  push edx 
005b06ba  push 0x412104 
005b06bf  call esi 
005b06c1  mov edi, dword ptr [0x5ea4e8] 
005b06c7  mov edx, eax 
005b06c9  lea ecx, [ebp - 0x14] 
005b06cc  call edi 
005b06ce  push eax 
005b06cf  lea eax, [ebp - 0x18] 
005b06d2  push eax 
005b06d3  call dword ptr [0x5ea4b8] __vbaStrToAnsi
005b06d9  mov ecx, dword ptr [ebp - 0x74] 
005b06dc  push eax 
005b06dd  push ecx 
005b06de  call 0x40cb88 
005b06e3  call dword ptr [0x5ea320] __vbaSetSystemError
005b06e9  mov ebx, dword ptr [0x5ea484] 
005b06ef  lea edx, [ebp - 0x18] 
005b06f2  push edx 
005b06f3  lea eax, [ebp - 0x14] 
005b06f6  push eax 
005b06f7  push 2 
005b06f9  call ebx 
005b06fb  mov ecx, dword ptr [0x5e0074] 
005b0701  add esp, 0xc 
005b0704  push ecx 
005b0705  push 0x412124 
005b070a  call esi 
005b070c  mov edx, eax 
005b070e  lea ecx, [ebp - 0x14] 
005b0711  call edi 
005b0713  mov edx, dword ptr [ebp + 8] 
005b0716  push eax 
005b0717  mov eax, dword ptr [edx] 
005b0719  push eax 
005b071a  call esi 
005b071c  mov edx, eax 
005b071e  lea ecx, [ebp - 0x18] 
005b0721  call edi 
005b0723  push eax 
005b0724  push 0x410264 
005b0729  call esi 
005b072b  mov dword ptr [ebp - 0x24], eax 
005b072e  mov eax, dword ptr [0x5e0628] 
005b0733  test eax, eax 
005b0735  mov dword ptr [ebp - 0x2c], 8 
005b073c  jne 0x5b0753 
005b073e  push 0x5e0628 
005b0743  push 0x402d6c 
005b0748  call dword ptr [0x5ea460] __vbaNew2
005b074e  mov eax, dword ptr [0x5e0628] 
005b0753  mov edx, dword ptr [ebp - 0x2c] 
005b0756  sub esp, 0x10 
005b0759  mov ecx, esp 
005b075b  mov dword ptr [ecx], edx 
005b075d  mov edx, dword ptr [ebp - 0x28] 
005b0760  mov dword ptr [ecx + 4], edx 
005b0763  mov edx, dword ptr [ebp - 0x24] 
005b0766  mov dword ptr [ecx + 8], edx 
005b0769  mov edx, dword ptr [ebp - 0x20] 
005b076c  push 1 
005b076e  push 1 
005b0770  mov dword ptr [ecx + 0xc], edx 
005b0773  mov ecx, dword ptr [eax] 
005b0775  push eax 
005b0776  call dword ptr [ecx + 0x2fc] 
005b077c  push eax 
005b077d  lea edx, [ebp - 0x1c] 
005b0780  push edx 
005b0781  call dword ptr [0x5ea358] __vbaObjSet
005b0787  push eax 
005b0788  lea eax, [ebp - 0x3c] 
005b078b  push eax 
005b078c  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
005b0792  mov esi, dword ptr [0x5ea4a0] 
005b0798  add esp, 0x20 
005b079b  push eax 
005b079c  call esi 
005b079e  mov edi, 3 
005b07a3  lea edx, [ebp - 0x4c] 
005b07a6  mov ecx, 0x5e0324 
005b07ab  mov dword ptr [ebp - 0x44], eax 
005b07ae  mov dword ptr [ebp - 0x4c], edi 
005b07b1  call dword ptr [0x5ea2cc] __vbaVarMove
005b07b7  lea ecx, [ebp - 0x18] 
005b07ba  push ecx 
005b07bb  lea edx, [ebp - 0x14] 
005b07be  push edx 
005b07bf  push 2 
005b07c1  call ebx 
005b07c3  add esp, 0xc 
005b07c6  lea ecx, [ebp - 0x1c] 
005b07c9  call dword ptr [0x5ea514] __vbaFreeObj
005b07cf  lea eax, [ebp - 0x3c] 
005b07d2  push eax 
005b07d3  lea ecx, [ebp - 0x2c] 
005b07d6  push ecx 
005b07d7  push 2 
005b07d9  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b07df  add esp, 0xc 
005b07e2  push 0x5e0324 
005b07e7  call esi 
005b07e9  mov dword ptr [ebp - 0x44], eax 
005b07ec  mov eax, dword ptr [0x5e0628] 
005b07f1  or esi, 0xffffffff 
005b07f4  or ebx, 0xffffffff 
005b07f7  test eax, eax 
005b07f9  mov dword ptr [ebp - 0x4c], edi 
005b07fc  jne 0x5b0813 
005b07fe  push 0x5e0628 
005b0803  push 0x402d6c 
005b0808  call dword ptr [0x5ea460] __vbaNew2
005b080e  mov eax, dword ptr [0x5e0628] 
005b0813  mov ecx, dword ptr [ebp - 0x4c] 
005b0816  sub esp, 0x10 
005b0819  mov edx, esp 
005b081b  mov dword ptr [edx], ecx 
005b081d  mov ecx, dword ptr [ebp - 0x48] 
005b0820  mov dword ptr [edx + 4], ecx 
005b0823  mov ecx, dword ptr [ebp - 0x44] 
005b0826  mov dword ptr [edx + 8], ecx 
005b0829  mov ecx, dword ptr [ebp - 0x40] 
005b082c  mov dword ptr [edx + 0xc], ecx 
005b082f  mov ecx, dword ptr [ebp - 0x58] 
005b0832  sub esp, 0x10 
005b0835  mov edx, esp 
005b0837  mov dword ptr [edx], edi 
005b0839  mov dword ptr [edx + 4], ecx 
005b083c  mov ecx, dword ptr [ebp - 0x50] 
005b083f  mov dword ptr [edx + 8], esi 
005b0842  mov dword ptr [edx + 0xc], ecx 
005b0845  sub esp, 0x10 
005b0848  mov edx, esp 
005b084a  mov ecx, 3 
005b084f  mov dword ptr [edx], ecx 
005b0851  mov ecx, dword ptr [ebp - 0x68] 
005b0854  mov dword ptr [edx + 4], ecx 
005b0857  mov ecx, dword ptr [ebp - 0x60] 
005b085a  push 3 
005b085c  mov dword ptr [edx + 8], ebx 
005b085f  push 0xa 
005b0861  mov dword ptr [edx + 0xc], ecx 
005b0864  mov edx, dword ptr [eax] 
005b0866  push eax 
005b0867  call dword ptr [edx + 0x2fc] 
005b086d  mov edi, dword ptr [0x5ea358] 
005b0873  push eax 
005b0874  lea eax, [ebp - 0x1c] 
005b0877  push eax 
005b0878  call edi 
005b087a  push eax 
005b087b  call dword ptr [0x5ea2e4] __vbaLateIdCall
005b0881  add esp, 0x3c 
005b0884  lea ecx, [ebp - 0x1c] 
005b0887  call dword ptr [0x5ea514] __vbaFreeObj
005b088d  mov eax, dword ptr [0x5e05d8] 
005b0892  test eax, eax 
005b0894  jne 0x5b08aa 
005b0896  mov ebx, dword ptr [0x5ea460] 
005b089c  push 0x5e05d8 
005b08a1  push 0x403f60 
005b08a6  call ebx 
005b08a8  jmp 0x5b08b0 
005b08aa  mov ebx, dword ptr [0x5ea460] 
005b08b0  mov esi, dword ptr [0x5e05d8] 
005b08b6  mov ecx, dword ptr [esi] 
005b08b8  push 0 
005b08ba  push esi 
005b08bb  call dword ptr [ecx + 0x704] 
005b08c1  test eax, eax 
005b08c3  jge 0x5b08d7 
005b08c5  push 0x704 
005b08ca  push 0x40d870 
005b08cf  push esi 
005b08d0  push eax 
005b08d1  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b08d7  mov eax, dword ptr [0x5e05d8] 
005b08dc  test eax, eax 
005b08de  jne 0x5b08f1 
005b08e0  push 0x5e05d8 
005b08e5  push 0x403f60 
005b08ea  call ebx 
005b08ec  mov eax, dword ptr [0x5e05d8] 
005b08f1  mov edx, dword ptr [eax] 
005b08f3  push eax 
005b08f4  call dword ptr [edx + 0x300] 
005b08fa  push eax 
005b08fb  lea eax, [ebp - 0x1c] 
005b08fe  push eax 
005b08ff  call edi 
005b0901  mov esi, eax 
005b0903  mov ecx, dword ptr [esi] 
005b0905  push -1 
005b0907  push esi 
005b0908  call dword ptr [ecx + 0x5c] 
005b090b  test eax, eax 
005b090d  jge 0x5b091e 
005b090f  push 0x5c 
005b0911  push 0x40e0fc 
005b0916  push esi 
005b0917  push eax 
005b0918  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b091e  lea ecx, [ebp - 0x1c] 
005b0921  call dword ptr [0x5ea514] __vbaFreeObj
005b0927  mov eax, dword ptr [0x5e05d8] 
005b092c  test eax, eax 
005b092e  jne 0x5b0941 
005b0930  push 0x5e05d8 
005b0935  push 0x403f60 
005b093a  call ebx 
005b093c  mov eax, dword ptr [0x5e05d8] 
005b0941  mov edx, dword ptr [eax] 
005b0943  push eax 
005b0944  call dword ptr [edx + 0x30c] 
005b094a  push eax 
005b094b  lea eax, [ebp - 0x1c] 
005b094e  push eax 
005b094f  call edi 
005b0951  mov esi, eax 
005b0953  mov edi, dword ptr [esi] 
005b0955  push 2 
005b0957  call dword ptr [0x5ea2b8] __vbaStrI2
005b095d  mov edx, eax 
005b095f  lea ecx, [ebp - 0x14] 
005b0962  call dword ptr [0x5ea4e8] __vbaStrMove
005b0968  push eax 
005b0969  push esi 
005b096a  call dword ptr [edi + 0xbc] 
005b0970  test eax, eax 
005b0972  jge 0x5b0986 
005b0974  push 0xbc 
005b0979  push 0x40c980 
005b097e  push esi 
005b097f  push eax 
005b0980  call dword ptr [0x5ea324] __vbaHresultCheckObj
005b0986  mov esi, dword ptr [0x5ea510] 
005b098c  lea ecx, [ebp - 0x14] 
005b098f  call esi 
005b0991  lea ecx, [ebp - 0x1c] 
005b0994  call dword ptr [0x5ea514] __vbaFreeObj
005b099a  mov edx, 0x41019c 
005b099f  lea ecx, [ebp - 0x14] 
005b09a2  mov word ptr [0x5e0334], 0xffff 
005b09ab  mov word ptr [0x5e00b8], 0 
005b09b4  call dword ptr [0x5ea474] __vbaStrCopy
005b09ba  lea ecx, [ebp - 0x14] 
005b09bd  push ecx 
005b09be  call 0x5b50f0 
005b09c3  lea ecx, [ebp - 0x14] 
005b09c6  call esi 
005b09c8  wait  
005b09c9  push 0x5b0a01 
005b09ce  jmp 0x5b0a00 
005b09d0  lea edx, [ebp - 0x18] 
005b09d3  push edx 
005b09d4  lea eax, [ebp - 0x14] 
005b09d7  push eax 
005b09d8  push 2 
005b09da  call dword ptr [0x5ea484] __vbaFreeStrList
005b09e0  add esp, 0xc 
005b09e3  lea ecx, [ebp - 0x1c] 
005b09e6  call dword ptr [0x5ea514] __vbaFreeObj
005b09ec  lea ecx, [ebp - 0x3c] 
005b09ef  push ecx 
005b09f0  lea edx, [ebp - 0x2c] 
005b09f3  push edx 
005b09f4  push 2 
005b09f6  call dword ptr [0x5ea2f0] __vbaFreeVarList
005b09fc  add esp, 0xc 
005b09ff  ret  
005b0a00  ret  
005b0a01  mov ecx, dword ptr [ebp - 0x10] 
005b0a04  pop edi 
005b0a05  pop esi 
005b0a06  mov dword ptr fs:[0], ecx 
005b0a0d  pop ebx 
005b0a0e  mov esp, ebp 
005b0a10  pop ebp 
005b0a11  ret 4 
005b0a14  nop  
005b0a15  nop  
005b0a16  nop  
005b0a17  nop  
005b0a18  nop  
005b0a19  nop  
005b0a1a  nop  
005b0a1b  nop  
005b0a1c  nop  
005b0a1d  nop  
005b0a1e  nop  
005b0a1f  nop  
