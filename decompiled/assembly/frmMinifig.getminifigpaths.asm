0058f4f0  push ebp 
0058f4f1  mov ebp, esp 
0058f4f3  sub esp, 0xc 
0058f4f6  push 0x402376 
0058f4fb  mov eax, dword ptr fs:[0] 
0058f501  push eax 
0058f502  mov dword ptr fs:[0], esp 
0058f509  sub esp, 0x68 
0058f50c  push ebx 
0058f50d  push esi 
0058f50e  push edi 
0058f50f  mov edi, dword ptr [ebp + 8] 
0058f512  mov eax, dword ptr [edi] 
0058f514  mov dword ptr [ebp - 0xc], esp 
0058f517  xor ebx, ebx 
0058f519  mov dword ptr [ebp - 8], 0x4018d0 
0058f520  push edi 
0058f521  mov dword ptr [ebp - 4], ebx 
0058f524  call dword ptr [eax + 4] 
0058f527  cmp dword ptr [0x5e0588], ebx 
0058f52d  mov dword ptr [ebp - 0x18], ebx 
0058f530  mov dword ptr [ebp - 0x1c], ebx 
0058f533  mov dword ptr [ebp - 0x2c], ebx 
0058f536  mov dword ptr [ebp - 0x3c], ebx 
0058f539  mov dword ptr [ebp - 0x4c], ebx 
0058f53c  jne 0x58f54e 
0058f53e  push 0x5e0588 
0058f543  push 0x4090f8 
0058f548  call dword ptr [0x5ea460] __vbaNew2
0058f54e  mov esi, dword ptr [0x5e0588] 
0058f554  mov ecx, dword ptr [esi] 
0058f556  lea edx, [ebp - 0x2c] 
0058f559  push edx 
0058f55a  push esi 
0058f55b  call dword ptr [ecx + 0x754] 
0058f561  cmp eax, ebx 
0058f563  jge 0x58f577 
0058f565  push 0x754 
0058f56a  push 0x40cc9c 
0058f56f  push esi 
0058f570  push eax 
0058f571  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f577  lea eax, [ebp - 0x2c] 
0058f57a  push eax 
0058f57b  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058f581  mov dword ptr [ebp - 0x34], eax 
0058f584  mov eax, dword ptr [0x5e0588] 
0058f589  test eax, eax 
0058f58b  mov ebx, 8 
0058f590  mov dword ptr [ebp - 0x3c], ebx 
0058f593  mov esi, 0x4103a8 
0058f598  jne 0x58f5af 
0058f59a  push 0x5e0588 
0058f59f  push 0x4090f8 
0058f5a4  call dword ptr [0x5ea460] __vbaNew2
0058f5aa  mov eax, dword ptr [0x5e0588] 
0058f5af  mov edx, dword ptr [ebp - 0x3c] 
0058f5b2  sub esp, 0x10 
0058f5b5  mov ecx, esp 
0058f5b7  mov dword ptr [ecx], edx 
0058f5b9  mov edx, dword ptr [ebp - 0x38] 
0058f5bc  mov dword ptr [ecx + 4], edx 
0058f5bf  mov edx, dword ptr [ebp - 0x34] 
0058f5c2  mov dword ptr [ecx + 8], edx 
0058f5c5  mov edx, dword ptr [ebp - 0x30] 
0058f5c8  mov dword ptr [ecx + 0xc], edx 
0058f5cb  mov edx, dword ptr [ebp - 0x50] 
0058f5ce  sub esp, 0x10 
0058f5d1  mov ecx, esp 
0058f5d3  mov dword ptr [ecx], ebx 
0058f5d5  mov ebx, dword ptr [ebp - 0x58] 
0058f5d8  mov dword ptr [ecx + 4], ebx 
0058f5db  push 2 
0058f5dd  mov dword ptr [ecx + 8], esi 
0058f5e0  push 0x1c 
0058f5e2  mov dword ptr [ecx + 0xc], edx 
0058f5e5  mov ecx, dword ptr [eax] 
0058f5e7  push eax 
0058f5e8  call dword ptr [ecx + 0x34c] 
0058f5ee  mov esi, dword ptr [0x5ea358] 
0058f5f4  push eax 
0058f5f5  lea edx, [ebp - 0x18] 
0058f5f8  push edx 
0058f5f9  call esi 
0058f5fb  push eax 
0058f5fc  lea eax, [ebp - 0x4c] 
0058f5ff  push eax 
0058f600  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058f606  add esp, 0x30 
0058f609  push eax 
0058f60a  call dword ptr [0x5ea4a0] __vbaI4Var
0058f610  mov ecx, eax 
0058f612  call dword ptr [0x5ea3c8] __vbaI2I4
0058f618  mov edx, dword ptr [ebp - 0x68] 
0058f61b  sub esp, 0x10 
0058f61e  mov word ptr [ebp - 0x64], ax 
0058f622  mov ecx, esp 
0058f624  mov eax, 2 
0058f629  mov dword ptr [ecx], eax 
0058f62b  mov eax, dword ptr [ebp - 0x64] 
0058f62e  mov dword ptr [ecx + 4], edx 
0058f631  mov edx, dword ptr [ebp - 0x60] 
0058f634  mov dword ptr [ecx + 8], eax 
0058f637  mov eax, dword ptr [edi] 
0058f639  push 0x68030000 
0058f63e  push edi 
0058f63f  mov dword ptr [ecx + 0xc], edx 
0058f642  call dword ptr [eax + 0x338] 
0058f648  push eax 
0058f649  lea ecx, [ebp - 0x1c] 
0058f64c  push ecx 
0058f64d  call esi 
0058f64f  push eax 
0058f650  call dword ptr [0x5ea4fc] __vbaLateIdSt
0058f656  lea edx, [ebp - 0x1c] 
0058f659  push edx 
0058f65a  lea eax, [ebp - 0x18] 
0058f65d  push eax 
0058f65e  push 2 
0058f660  call dword ptr [0x5ea300] __vbaFreeObjList
0058f666  add esp, 0xc 
0058f669  lea ecx, [ebp - 0x4c] 
0058f66c  push ecx 
0058f66d  lea edx, [ebp - 0x3c] 
0058f670  push edx 
0058f671  lea eax, [ebp - 0x2c] 
0058f674  push eax 
0058f675  push 3 
0058f677  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058f67d  mov eax, dword ptr [0x5e0588] 
0058f682  add esp, 0x10 
0058f685  test eax, eax 
0058f687  jne 0x58f699 
0058f689  push 0x5e0588 
0058f68e  push 0x4090f8 
0058f693  call dword ptr [0x5ea460] __vbaNew2
0058f699  mov eax, dword ptr [0x5e0588] 
0058f69e  mov ecx, dword ptr [eax] 
0058f6a0  lea edx, [ebp - 0x2c] 
0058f6a3  push edx 
0058f6a4  push eax 
0058f6a5  mov dword ptr [ebp - 0x70], eax 
0058f6a8  call dword ptr [ecx + 0x754] 
0058f6ae  test eax, eax 
0058f6b0  jge 0x58f6c7 
0058f6b2  mov ecx, dword ptr [ebp - 0x70] 
0058f6b5  push 0x754 
0058f6ba  push 0x40cc9c 
0058f6bf  push ecx 
0058f6c0  push eax 
0058f6c1  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f6c7  lea edx, [ebp - 0x2c] 
0058f6ca  push edx 
0058f6cb  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058f6d1  mov dword ptr [ebp - 0x34], eax 
0058f6d4  mov eax, dword ptr [0x5e0588] 
0058f6d9  test eax, eax 
0058f6db  mov dword ptr [ebp - 0x3c], 8 
0058f6e2  jne 0x58f6f9 
0058f6e4  push 0x5e0588 
0058f6e9  push 0x4090f8 
0058f6ee  call dword ptr [0x5ea460] __vbaNew2
0058f6f4  mov eax, dword ptr [0x5e0588] 
0058f6f9  mov edx, dword ptr [ebp - 0x3c] 
0058f6fc  sub esp, 0x10 
0058f6ff  mov ecx, esp 
0058f701  mov dword ptr [ecx], edx 
0058f703  mov edx, dword ptr [ebp - 0x38] 
0058f706  mov dword ptr [ecx + 4], edx 
0058f709  mov edx, dword ptr [ebp - 0x34] 
0058f70c  mov dword ptr [ecx + 8], edx 
0058f70f  mov edx, dword ptr [ebp - 0x30] 
0058f712  mov dword ptr [ecx + 0xc], edx 
0058f715  sub esp, 0x10 
0058f718  mov edx, esp 
0058f71a  mov ecx, 8 
0058f71f  mov dword ptr [edx], ecx 
0058f721  mov dword ptr [edx + 4], ebx 
0058f724  mov ecx, 0x41038c 
0058f729  mov dword ptr [edx + 8], ecx 
0058f72c  mov ecx, dword ptr [ebp - 0x50] 
0058f72f  push 2 
0058f731  push 0x1c 
0058f733  mov dword ptr [edx + 0xc], ecx 
0058f736  mov edx, dword ptr [eax] 
0058f738  push eax 
0058f739  call dword ptr [edx + 0x34c] 
0058f73f  push eax 
0058f740  lea eax, [ebp - 0x18] 
0058f743  push eax 
0058f744  call esi 
0058f746  push eax 
0058f747  lea ecx, [ebp - 0x4c] 
0058f74a  push ecx 
0058f74b  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058f751  add esp, 0x30 
0058f754  push eax 
0058f755  call dword ptr [0x5ea4a0] __vbaI4Var
0058f75b  mov ecx, eax 
0058f75d  call dword ptr [0x5ea3c8] __vbaI2I4
0058f763  mov word ptr [ebp - 0x64], ax 
0058f767  mov ecx, dword ptr [ebp - 0x64] 
0058f76a  sub esp, 0x10 
0058f76d  mov edx, esp 
0058f76f  mov eax, 2 
0058f774  mov dword ptr [edx], eax 
0058f776  mov eax, dword ptr [ebp - 0x68] 
0058f779  mov dword ptr [edx + 4], eax 
0058f77c  mov eax, dword ptr [ebp - 0x60] 
0058f77f  mov dword ptr [edx + 8], ecx 
0058f782  mov ecx, dword ptr [edi] 
0058f784  push 0x68030000 
0058f789  push edi 
0058f78a  mov dword ptr [edx + 0xc], eax 
0058f78d  call dword ptr [ecx + 0x33c] 
0058f793  push eax 
0058f794  lea edx, [ebp - 0x1c] 
0058f797  push edx 
0058f798  call esi 
0058f79a  push eax 
0058f79b  call dword ptr [0x5ea4fc] __vbaLateIdSt
0058f7a1  lea eax, [ebp - 0x1c] 
0058f7a4  push eax 
0058f7a5  lea ecx, [ebp - 0x18] 
0058f7a8  push ecx 
0058f7a9  push 2 
0058f7ab  call dword ptr [0x5ea300] __vbaFreeObjList
0058f7b1  add esp, 0xc 
0058f7b4  lea edx, [ebp - 0x4c] 
0058f7b7  push edx 
0058f7b8  lea eax, [ebp - 0x3c] 
0058f7bb  push eax 
0058f7bc  lea ecx, [ebp - 0x2c] 
0058f7bf  push ecx 
0058f7c0  push 3 
0058f7c2  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058f7c8  mov eax, dword ptr [0x5e0588] 
0058f7cd  add esp, 0x10 
0058f7d0  test eax, eax 
0058f7d2  jne 0x58f7e4 
0058f7d4  push 0x5e0588 
0058f7d9  push 0x4090f8 
0058f7de  call dword ptr [0x5ea460] __vbaNew2
0058f7e4  mov eax, dword ptr [0x5e0588] 
0058f7e9  mov edx, dword ptr [eax] 
0058f7eb  lea ecx, [ebp - 0x2c] 
0058f7ee  push ecx 
0058f7ef  push eax 
0058f7f0  mov dword ptr [ebp - 0x70], eax 
0058f7f3  call dword ptr [edx + 0x754] 
0058f7f9  test eax, eax 
0058f7fb  jge 0x58f812 
0058f7fd  mov edx, dword ptr [ebp - 0x70] 
0058f800  push 0x754 
0058f805  push 0x40cc9c 
0058f80a  push edx 
0058f80b  push eax 
0058f80c  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f812  lea eax, [ebp - 0x2c] 
0058f815  push eax 
0058f816  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058f81c  mov dword ptr [ebp - 0x34], eax 
0058f81f  mov eax, dword ptr [0x5e0588] 
0058f824  test eax, eax 
0058f826  mov dword ptr [ebp - 0x3c], 8 
0058f82d  jne 0x58f844 
0058f82f  push 0x5e0588 
0058f834  push 0x4090f8 
0058f839  call dword ptr [0x5ea460] __vbaNew2
0058f83f  mov eax, dword ptr [0x5e0588] 
0058f844  mov edx, dword ptr [ebp - 0x3c] 
0058f847  sub esp, 0x10 
0058f84a  mov ecx, esp 
0058f84c  mov dword ptr [ecx], edx 
0058f84e  mov edx, dword ptr [ebp - 0x38] 
0058f851  mov dword ptr [ecx + 4], edx 
0058f854  mov edx, dword ptr [ebp - 0x34] 
0058f857  mov dword ptr [ecx + 8], edx 
0058f85a  mov edx, dword ptr [ebp - 0x30] 
0058f85d  mov dword ptr [ecx + 0xc], edx 
0058f860  sub esp, 0x10 
0058f863  mov edx, esp 
0058f865  mov ecx, 8 
0058f86a  mov dword ptr [edx], ecx 
0058f86c  mov dword ptr [edx + 4], ebx 
0058f86f  mov ecx, 0x410360 
0058f874  mov dword ptr [edx + 8], ecx 
0058f877  mov ecx, dword ptr [ebp - 0x50] 
0058f87a  push 2 
0058f87c  push 0x1e 
0058f87e  mov dword ptr [edx + 0xc], ecx 
0058f881  mov edx, dword ptr [eax] 
0058f883  push eax 
0058f884  call dword ptr [edx + 0x34c] 
0058f88a  push eax 
0058f88b  lea eax, [ebp - 0x18] 
0058f88e  push eax 
0058f88f  call esi 
0058f891  push eax 
0058f892  lea ecx, [ebp - 0x4c] 
0058f895  push ecx 
0058f896  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058f89c  add esp, 0x30 
0058f89f  push eax 
0058f8a0  call dword ptr [0x5ea3e0] __vbaR4Var
0058f8a6  call dword ptr [0x5ea4c0] __vbaFpI2
0058f8ac  mov word ptr [ebp - 0x64], ax 
0058f8b0  mov ecx, dword ptr [ebp - 0x64] 
0058f8b3  sub esp, 0x10 
0058f8b6  mov edx, esp 
0058f8b8  mov eax, 2 
0058f8bd  mov dword ptr [edx], eax 
0058f8bf  mov eax, dword ptr [ebp - 0x68] 
0058f8c2  mov dword ptr [edx + 4], eax 
0058f8c5  mov eax, dword ptr [ebp - 0x60] 
0058f8c8  mov dword ptr [edx + 8], ecx 
0058f8cb  mov ecx, dword ptr [edi] 
0058f8cd  push 0x68030000 
0058f8d2  push edi 
0058f8d3  mov dword ptr [edx + 0xc], eax 
0058f8d6  call dword ptr [ecx + 0x330] 
0058f8dc  push eax 
0058f8dd  lea edx, [ebp - 0x1c] 
0058f8e0  push edx 
0058f8e1  call esi 
0058f8e3  push eax 
0058f8e4  call dword ptr [0x5ea4fc] __vbaLateIdSt
0058f8ea  lea eax, [ebp - 0x1c] 
0058f8ed  push eax 
0058f8ee  lea ecx, [ebp - 0x18] 
0058f8f1  push ecx 
0058f8f2  push 2 
0058f8f4  call dword ptr [0x5ea300] __vbaFreeObjList
0058f8fa  add esp, 0xc 
0058f8fd  lea edx, [ebp - 0x4c] 
0058f900  push edx 
0058f901  lea eax, [ebp - 0x3c] 
0058f904  push eax 
0058f905  lea ecx, [ebp - 0x2c] 
0058f908  push ecx 
0058f909  push 3 
0058f90b  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058f911  mov eax, dword ptr [0x5e0588] 
0058f916  add esp, 0x10 
0058f919  test eax, eax 
0058f91b  jne 0x58f92d 
0058f91d  push 0x5e0588 
0058f922  push 0x4090f8 
0058f927  call dword ptr [0x5ea460] __vbaNew2
0058f92d  mov eax, dword ptr [0x5e0588] 
0058f932  mov edx, dword ptr [eax] 
0058f934  lea ecx, [ebp - 0x2c] 
0058f937  push ecx 
0058f938  push eax 
0058f939  mov dword ptr [ebp - 0x70], eax 
0058f93c  call dword ptr [edx + 0x754] 
0058f942  test eax, eax 
0058f944  jge 0x58f95b 
0058f946  mov edx, dword ptr [ebp - 0x70] 
0058f949  push 0x754 
0058f94e  push 0x40cc9c 
0058f953  push edx 
0058f954  push eax 
0058f955  call dword ptr [0x5ea324] __vbaHresultCheckObj
0058f95b  lea eax, [ebp - 0x2c] 
0058f95e  push eax 
0058f95f  call dword ptr [0x5ea2e8] __vbaStrVarMove
0058f965  mov dword ptr [ebp - 0x34], eax 
0058f968  mov eax, 8 
0058f96d  mov dword ptr [ebp - 0x3c], eax 
0058f970  mov dword ptr [ebp - 0x5c], eax 
0058f973  mov eax, dword ptr [0x5e0588] 
0058f978  test eax, eax 
0058f97a  jne 0x58f991 
0058f97c  push 0x5e0588 
0058f981  push 0x4090f8 
0058f986  call dword ptr [0x5ea460] __vbaNew2
0058f98c  mov eax, dword ptr [0x5e0588] 
0058f991  mov edx, dword ptr [ebp - 0x3c] 
0058f994  sub esp, 0x10 
0058f997  mov ecx, esp 
0058f999  mov dword ptr [ecx], edx 
0058f99b  mov edx, dword ptr [ebp - 0x38] 
0058f99e  mov dword ptr [ecx + 4], edx 
0058f9a1  mov edx, dword ptr [ebp - 0x34] 
0058f9a4  mov dword ptr [ecx + 8], edx 
0058f9a7  mov edx, dword ptr [ebp - 0x30] 
0058f9aa  mov dword ptr [ecx + 0xc], edx 
0058f9ad  mov ecx, dword ptr [ebp - 0x5c] 
0058f9b0  sub esp, 0x10 
0058f9b3  mov edx, esp 
0058f9b5  mov dword ptr [edx], ecx 
0058f9b7  mov dword ptr [edx + 4], ebx 
0058f9ba  mov ecx, 0x410330 
0058f9bf  mov dword ptr [edx + 8], ecx 
0058f9c2  mov ecx, dword ptr [ebp - 0x50] 
0058f9c5  push 2 
0058f9c7  push 0x1c 
0058f9c9  mov dword ptr [edx + 0xc], ecx 
0058f9cc  mov edx, dword ptr [eax] 
0058f9ce  push eax 
0058f9cf  call dword ptr [edx + 0x34c] 
0058f9d5  push eax 
0058f9d6  lea eax, [ebp - 0x18] 
0058f9d9  push eax 
0058f9da  call esi 
0058f9dc  push eax 
0058f9dd  lea ecx, [ebp - 0x4c] 
0058f9e0  push ecx 
0058f9e1  call dword ptr [0x5ea3e4] __vbaLateIdCallLd
0058f9e7  add esp, 0x30 
0058f9ea  push eax 
0058f9eb  call dword ptr [0x5ea4a0] __vbaI4Var
0058f9f1  mov ecx, eax 
0058f9f3  call dword ptr [0x5ea3c8] __vbaI2I4
0058f9f9  mov word ptr [ebp - 0x64], ax 
0058f9fd  mov ecx, dword ptr [ebp - 0x64] 
0058fa00  sub esp, 0x10 
0058fa03  mov edx, esp 
0058fa05  mov eax, 2 
0058fa0a  mov dword ptr [edx], eax 
0058fa0c  mov eax, dword ptr [ebp - 0x68] 
0058fa0f  mov dword ptr [edx + 4], eax 
0058fa12  mov eax, dword ptr [ebp - 0x60] 
0058fa15  mov dword ptr [edx + 8], ecx 
0058fa18  mov ecx, dword ptr [edi] 
0058fa1a  push 0x68030000 
0058fa1f  push edi 
0058fa20  mov dword ptr [edx + 0xc], eax 
0058fa23  call dword ptr [ecx + 0x334] 
0058fa29  push eax 
0058fa2a  lea edx, [ebp - 0x1c] 
0058fa2d  push edx 
0058fa2e  call esi 
0058fa30  push eax 
0058fa31  call dword ptr [0x5ea4fc] __vbaLateIdSt
0058fa37  lea eax, [ebp - 0x1c] 
0058fa3a  push eax 
0058fa3b  lea ecx, [ebp - 0x18] 
0058fa3e  push ecx 
0058fa3f  push 2 
0058fa41  call dword ptr [0x5ea300] __vbaFreeObjList
0058fa47  add esp, 0xc 
0058fa4a  lea edx, [ebp - 0x4c] 
0058fa4d  push edx 
0058fa4e  lea eax, [ebp - 0x3c] 
0058fa51  push eax 
0058fa52  lea ecx, [ebp - 0x2c] 
0058fa55  push ecx 
0058fa56  push 3 
0058fa58  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058fa5e  add esp, 0x10 
0058fa61  wait  
0058fa62  push 0x58fa95 
0058fa67  jmp 0x58fa94 
0058fa69  lea edx, [ebp - 0x1c] 
0058fa6c  push edx 
0058fa6d  lea eax, [ebp - 0x18] 
0058fa70  push eax 
0058fa71  push 2 
0058fa73  call dword ptr [0x5ea300] __vbaFreeObjList
0058fa79  add esp, 0xc 
0058fa7c  lea ecx, [ebp - 0x4c] 
0058fa7f  push ecx 
0058fa80  lea edx, [ebp - 0x3c] 
0058fa83  push edx 
0058fa84  lea eax, [ebp - 0x2c] 
0058fa87  push eax 
0058fa88  push 3 
0058fa8a  call dword ptr [0x5ea2f0] __vbaFreeVarList
0058fa90  add esp, 0x10 
0058fa93  ret  
0058fa94  ret  
0058fa95  mov eax, dword ptr [ebp + 8] 
0058fa98  mov ecx, dword ptr [eax] 
0058fa9a  push eax 
0058fa9b  call dword ptr [ecx + 8] 
0058fa9e  mov ecx, dword ptr [ebp - 0x14] 
0058faa1  mov eax, dword ptr [ebp - 4] 
0058faa4  pop edi 
0058faa5  pop esi 
0058faa6  mov dword ptr fs:[0], ecx 
0058faad  pop ebx 
0058faae  mov esp, ebp 
0058fab0  pop ebp 
0058fab1  ret 4 
0058fab4  nop  
0058fab5  nop  
0058fab6  nop  
0058fab7  nop  
0058fab8  nop  
0058fab9  nop  
0058faba  nop  
0058fabb  nop  
0058fabc  nop  
0058fabd  nop  
0058fabe  nop  
0058fabf  nop  
