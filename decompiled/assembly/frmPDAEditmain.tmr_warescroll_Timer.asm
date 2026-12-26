00597510  push ebp 
00597511  mov ebp, esp 
00597513  sub esp, 0xc 
00597516  push 0x402376 
0059751b  mov eax, dword ptr fs:[0] 
00597521  push eax 
00597522  mov dword ptr fs:[0], esp 
00597529  sub esp, 0x3c 
0059752c  push ebx 
0059752d  push esi 
0059752e  push edi 
0059752f  mov edi, dword ptr [ebp + 8] 
00597532  mov eax, edi 
00597534  and edi, 0xfffffffe 
00597537  mov ecx, dword ptr [edi] 
00597539  mov dword ptr [ebp - 0xc], esp 
0059753c  and eax, 1 
0059753f  mov dword ptr [ebp - 8], 0x4019b0 
00597546  push edi 
00597547  mov dword ptr [ebp - 4], eax 
0059754a  mov dword ptr [ebp + 8], edi 
0059754d  call dword ptr [ecx + 4] 
00597550  mov edx, dword ptr [edi] 
00597552  xor esi, esi 
00597554  push edi 
00597555  mov dword ptr [ebp - 0x18], esi 
00597558  mov dword ptr [ebp - 0x1c], esi 
0059755b  mov dword ptr [ebp - 0x2c], esi 
0059755e  mov dword ptr [ebp - 0x34], esi 
00597561  mov dword ptr [ebp - 0x40], esi 
00597564  call dword ptr [edx + 0x334] 
0059756a  push eax 
0059756b  lea eax, [ebp - 0x1c] 
0059756e  push eax 
0059756f  call dword ptr [0x5ea358] __vbaObjSet
00597575  lea edx, [ebp - 0x18] 
00597578  mov ebx, eax 
0059757a  mov ecx, dword ptr [ebx] 
0059757c  push edx 
0059757d  push ebx 
0059757e  call dword ptr [ecx + 0x70] 
00597581  cmp eax, esi 
00597583  jge 0x597594 
00597585  push 0x70 
00597587  push 0x40e0fc 
0059758c  push ebx 
0059758d  push eax 
0059758e  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597594  mov edx, dword ptr [ebp - 0x18] 
00597597  mov ebx, dword ptr [0x5ea4e8] 
0059759d  lea ecx, [ebp - 0x40] 
005975a0  mov dword ptr [ebp - 0x18], esi 
005975a3  call ebx 
005975a5  lea ecx, [ebp - 0x1c] 
005975a8  call dword ptr [0x5ea514] __vbaFreeObj
005975ae  mov eax, dword ptr [ebp - 0x40] 
005975b1  push eax 
005975b2  push esi 
005975b3  call dword ptr [0x5ea2b8] __vbaStrI2
005975b9  mov edx, eax 
005975bb  lea ecx, [ebp - 0x18] 
005975be  call ebx 
005975c0  push eax 
005975c1  call dword ptr [0x5ea3bc] __vbaStrCmp
005975c7  mov esi, eax 
005975c9  neg esi 
005975cb  sbb esi, esi 
005975cd  inc esi 
005975ce  lea ecx, [ebp - 0x18] 
005975d1  neg esi 
005975d3  call dword ptr [0x5ea510] __vbaFreeStr
005975d9  test si, si 
005975dc  je 0x597604 
005975de  mov edx, 0x410aa0 
005975e3  lea ecx, [ebp - 0x18] 
005975e6  call dword ptr [0x5ea474] __vbaStrCopy
005975ec  lea ecx, [ebp - 0x18] 
005975ef  push ecx 
005975f0  lea edx, [ebp - 0x2c] 
005975f3  push edx 
005975f4  call 0x5b8ac0 
005975f9  lea ecx, [ebp - 0x18] 
005975fc  call dword ptr [0x5ea510] __vbaFreeStr
00597602  jmp 0x597657 
00597604  mov eax, dword ptr [ebp - 0x40] 
00597607  push eax 
00597608  push 1 
0059760a  call dword ptr [0x5ea2b8] __vbaStrI2
00597610  mov edx, eax 
00597612  lea ecx, [ebp - 0x18] 
00597615  call ebx 
00597617  push eax 
00597618  call dword ptr [0x5ea3bc] __vbaStrCmp
0059761e  mov ebx, dword ptr [0x5ea510] 
00597624  mov esi, eax 
00597626  neg esi 
00597628  sbb esi, esi 
0059762a  inc esi 
0059762b  lea ecx, [ebp - 0x18] 
0059762e  neg esi 
00597630  call ebx 
00597632  test si, si 
00597635  je 0x597660 
00597637  mov edx, 0x410ab8 
0059763c  lea ecx, [ebp - 0x18] 
0059763f  call dword ptr [0x5ea474] __vbaStrCopy
00597645  lea ecx, [ebp - 0x18] 
00597648  push ecx 
00597649  lea edx, [ebp - 0x2c] 
0059764c  push edx 
0059764d  call 0x5b8ac0 
00597652  lea ecx, [ebp - 0x18] 
00597655  call ebx 
00597657  lea ecx, [ebp - 0x2c] 
0059765a  call dword ptr [0x5ea2d8] __vbaFreeVar
00597660  mov eax, dword ptr [edi] 
00597662  push edi 
00597663  call dword ptr [eax + 0x334] 
00597669  mov ebx, dword ptr [0x5ea358] 
0059766f  push eax 
00597670  lea ecx, [ebp - 0x1c] 
00597673  push ecx 
00597674  call ebx 
00597676  mov esi, eax 
00597678  mov edx, dword ptr [esi] 
0059767a  lea eax, [ebp - 0x34] 
0059767d  push eax 
0059767e  push esi 
0059767f  call dword ptr [edx + 0x60] 
00597682  test eax, eax 
00597684  jge 0x597695 
00597686  push 0x60 
00597688  push 0x40e0fc 
0059768d  push esi 
0059768e  push eax 
0059768f  call dword ptr [0x5ea324] __vbaHresultCheckObj
00597695  mov esi, dword ptr [ebp - 0x34] 
00597698  lea ecx, [ebp - 0x1c] 
0059769b  call dword ptr [0x5ea514] __vbaFreeObj
005976a1  mov eax, esi 
005976a3  dec eax 
005976a4  je 0x5976cd 
005976a6  sub eax, 0x18f 
005976ab  jne 0x597706 
005976ad  mov ecx, dword ptr [edi] 
005976af  push edi 
005976b0  call dword ptr [ecx + 0x334] 
005976b6  push eax 
005976b7  lea edx, [ebp - 0x1c] 
005976ba  push edx 
005976bb  call ebx 
005976bd  mov esi, eax 
005976bf  mov eax, dword ptr [esi] 
005976c1  push 0x64 
005976c3  push esi 
005976c4  call dword ptr [eax + 0x64] 
005976c7  test eax, eax 
005976c9  jge 0x5976fd 
005976cb  jmp 0x5976ee 
005976cd  mov ecx, dword ptr [edi] 
005976cf  push edi 
005976d0  call dword ptr [ecx + 0x334] 
005976d6  push eax 
005976d7  lea edx, [ebp - 0x1c] 
005976da  push edx 
005976db  call ebx 
005976dd  mov esi, eax 
005976df  mov eax, dword ptr [esi] 
005976e1  push 0x190 
005976e6  push esi 
005976e7  call dword ptr [eax + 0x64] 
005976ea  test eax, eax 
005976ec  jge 0x5976fd 
005976ee  push 0x64 
005976f0  push 0x40e0fc 
005976f5  push esi 
005976f6  push eax 
005976f7  call dword ptr [0x5ea324] __vbaHresultCheckObj
005976fd  lea ecx, [ebp - 0x1c] 
00597700  call dword ptr [0x5ea514] __vbaFreeObj
00597706  mov dword ptr [ebp - 4], 0 
0059770d  push 0x59773a 
00597712  jmp 0x597730 
00597714  lea ecx, [ebp - 0x18] 
00597717  call dword ptr [0x5ea510] __vbaFreeStr
0059771d  lea ecx, [ebp - 0x1c] 
00597720  call dword ptr [0x5ea514] __vbaFreeObj
00597726  lea ecx, [ebp - 0x2c] 
00597729  call dword ptr [0x5ea2d8] __vbaFreeVar
0059772f  ret  
00597730  lea ecx, [ebp - 0x40] 
00597733  jmp dword ptr [0x5ea510] __vbaFreeStr
00597739  ret  
0059773a  mov eax, dword ptr [ebp + 8] 
0059773d  mov ecx, dword ptr [eax] 
0059773f  push eax 
00597740  call dword ptr [ecx + 8] 
00597743  mov ecx, dword ptr [ebp - 0x14] 
00597746  mov eax, dword ptr [ebp - 4] 
00597749  pop edi 
0059774a  pop esi 
0059774b  mov dword ptr fs:[0], ecx 
00597752  pop ebx 
00597753  mov esp, ebp 
00597755  pop ebp 
00597756  ret 4 
00597759  nop  
0059775a  nop  
0059775b  nop  
0059775c  nop  
0059775d  nop  
0059775e  nop  
0059775f  nop  
