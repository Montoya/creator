005ba690  push ebp 
005ba691  mov ebp, esp 
005ba693  sub esp, 0xc 
005ba696  push 0x402376 
005ba69b  mov eax, dword ptr fs:[0] 
005ba6a1  push eax 
005ba6a2  mov dword ptr fs:[0], esp 
005ba6a9  sub esp, 0x84 
005ba6af  fld dword ptr [0x5e0724] 
005ba6b5  push ebx 
005ba6b6  fcomp dword ptr [0x401f08] 
005ba6bc  xor ebx, ebx 
005ba6be  push esi 
005ba6bf  push edi 
005ba6c0  mov dword ptr [ebp - 0xc], esp 
005ba6c3  fnstsw ax 
005ba6c5  mov dword ptr [ebp - 8], 0x401f28 
005ba6cc  mov dword ptr [ebp - 0x28], ebx 
005ba6cf  test ah, 0x40 
005ba6d2  mov dword ptr [ebp - 0x38], ebx 
005ba6d5  mov dword ptr [ebp - 0x3c], ebx 
005ba6d8  mov dword ptr [ebp - 0x40], ebx 
005ba6db  mov dword ptr [ebp - 0x50], ebx 
005ba6de  mov dword ptr [ebp - 0x60], ebx 
005ba6e1  mov dword ptr [ebp - 0x70], ebx 
005ba6e4  mov dword ptr [ebp - 0x80], ebx 
005ba6e7  mov dword ptr [ebp - 0x84], ebx 
005ba6ed  je 0x5ba6f6 
005ba6ef  mov eax, 1 
005ba6f4  jmp 0x5ba6f8 
005ba6f6  xor eax, eax 
005ba6f8  mov edx, dword ptr [ebp + 0xc] 
005ba6fb  xor ecx, ecx 
005ba6fd  cmp word ptr [edx], 1 
005ba701  setne cl 
005ba704  or ecx, eax 
005ba706  jne 0x5ba93b 
005ba70c  mov eax, dword ptr [ebp + 0x14] 
005ba70f  mov ecx, dword ptr [eax] 
005ba711  mov eax, 2 
005ba716  lea edx, [ebp - 0x80] 
005ba719  push edx 
005ba71a  mov dword ptr [ebp - 0x68], eax 
005ba71d  mov dword ptr [ebp - 0x70], eax 
005ba720  push 0x5e0774 
005ba725  lea eax, [ebp - 0x70] 
005ba728  mov dword ptr [ebp - 0x78], ecx 
005ba72b  push eax 
005ba72c  lea ecx, [ebp - 0x50] 
005ba72f  push ecx 
005ba730  mov dword ptr [ebp - 0x80], 4 
005ba737  call dword ptr [0x5ea434] __vbaVarDiv
005ba73d  mov edi, dword ptr [0x5ea2a8] 
005ba743  push eax 
005ba744  lea edx, [ebp - 0x60] 
005ba747  push edx 
005ba748  call edi 
005ba74a  push eax 
005ba74b  call dword ptr [0x5ea3e0] __vbaR4Var
005ba751  fstp dword ptr [ebp - 0x18] 
005ba754  fld dword ptr [ebp - 0x18] 
005ba757  fcomp dword ptr [0x401f08] 
005ba75d  fnstsw ax 
005ba75f  test ah, 1 
005ba762  je 0x5ba767 
005ba764  mov dword ptr [ebp - 0x18], ebx 
005ba767  mov eax, dword ptr [ebp - 0x18] 
005ba76a  mov dword ptr [ebp - 0x78], eax 
005ba76d  mov eax, dword ptr [0x5e05b0] 
005ba772  cmp eax, ebx 
005ba774  mov dword ptr [ebp - 0x80], 0x8004 
005ba77b  jne 0x5ba792 
005ba77d  push 0x5e05b0 
005ba782  push 0x40802c 
005ba787  call dword ptr [0x5ea460] __vbaNew2
005ba78d  mov eax, dword ptr [0x5e05b0] 
005ba792  mov ecx, dword ptr [eax] 
005ba794  push eax 
005ba795  call dword ptr [ecx + 0x32c] 
005ba79b  push eax 
005ba79c  lea edx, [ebp - 0x40] 
005ba79f  push edx 
005ba7a0  call dword ptr [0x5ea358] __vbaObjSet
005ba7a6  lea ecx, [ebp - 0x84] 
005ba7ac  mov esi, eax 
005ba7ae  mov eax, dword ptr [esi] 
005ba7b0  push ecx 
005ba7b1  push esi 
005ba7b2  call dword ptr [eax + 0x88] 
005ba7b8  cmp eax, ebx 
005ba7ba  jge 0x5ba7ce 
005ba7bc  push 0x88 
005ba7c1  push 0x40d8e0 
005ba7c6  push esi 
005ba7c7  push eax 
005ba7c8  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ba7ce  mov edx, dword ptr [ebp - 0x84] 
005ba7d4  lea eax, [ebp - 0x80] 
005ba7d7  push eax 
005ba7d8  lea ecx, [ebp - 0x70] 
005ba7db  push ecx 
005ba7dc  mov dword ptr [ebp - 0x68], edx 
005ba7df  push 0x5e0774 
005ba7e4  lea edx, [ebp - 0x50] 
005ba7e7  push edx 
005ba7e8  mov dword ptr [ebp - 0x70], 4 
005ba7ef  call edi 
005ba7f1  mov edi, dword ptr [0x5ea2ac] 
005ba7f7  push eax 
005ba7f8  call edi 
005ba7fa  mov ebx, dword ptr [0x5ea514] 
005ba800  lea ecx, [ebp - 0x40] 
005ba803  mov esi, eax 
005ba805  call ebx 
005ba807  test si, si 
005ba80a  je 0x5ba89c 
005ba810  mov eax, dword ptr [0x5e05b0] 
005ba815  test eax, eax 
005ba817  jne 0x5ba82e 
005ba819  push 0x5e05b0 
005ba81e  push 0x40802c 
005ba823  call dword ptr [0x5ea460] __vbaNew2
005ba829  mov eax, dword ptr [0x5e05b0] 
005ba82e  mov ecx, dword ptr [eax] 
005ba830  push eax 
005ba831  call dword ptr [ecx + 0x32c] 
005ba837  push eax 
005ba838  lea edx, [ebp - 0x40] 
005ba83b  push edx 
005ba83c  call dword ptr [0x5ea358] __vbaObjSet
005ba842  lea ecx, [ebp - 0x84] 
005ba848  mov esi, eax 
005ba84a  mov eax, dword ptr [esi] 
005ba84c  push ecx 
005ba84d  push esi 
005ba84e  call dword ptr [eax + 0x88] 
005ba854  test eax, eax 
005ba856  jge 0x5ba86a 
005ba858  push 0x88 
005ba85d  push 0x40d8e0 
005ba862  push esi 
005ba863  push eax 
005ba864  call dword ptr [0x5ea324] __vbaHresultCheckObj
005ba86a  mov edx, dword ptr [ebp - 0x84] 
005ba870  lea eax, [ebp - 0x70] 
005ba873  push eax 
005ba874  push 0x5e0754 
005ba879  lea ecx, [ebp - 0x50] 
005ba87c  push ecx 
005ba87d  mov dword ptr [ebp - 0x68], edx 
005ba880  mov dword ptr [ebp - 0x70], 4 
005ba887  call dword ptr [0x5ea2a8] __vbaVarSub
005ba88d  push eax 
005ba88e  call dword ptr [0x5ea3e0] __vbaR4Var
005ba894  fstp dword ptr [ebp - 0x18] 
005ba897  lea ecx, [ebp - 0x40] 
005ba89a  call ebx 
005ba89c  fld dword ptr [ebp - 0x18] 
005ba89f  cmp dword ptr [0x5e0000], 0 
005ba8a6  jne 0x5ba8b0 
005ba8a8  fdiv dword ptr [0x5e0724] 
005ba8ae  jmp 0x5ba8bb 
005ba8b0  push dword ptr [0x5e0724] 
005ba8b6  call 0x402388 
005ba8bb  fnstsw ax 
005ba8bd  test al, 0xd 
005ba8bf  jne 0x5ba9b1 
005ba8c5  call dword ptr [0x5ea504] __vbaFPInt
005ba8cb  fstp dword ptr [ebp - 0x68] 
005ba8ce  lea edx, [ebp - 0x70] 
005ba8d1  lea ecx, [ebp - 0x28] 
005ba8d4  mov dword ptr [ebp - 0x70], 4 
005ba8db  call dword ptr [0x5ea2cc] __vbaVarMove
005ba8e1  mov esi, dword ptr [0x5ea4d0] 
005ba8e7  lea edx, [ebp - 0x28] 
005ba8ea  mov ecx, 0x5e06e4 
005ba8ef  call esi 
005ba8f1  push 0x5e06e4 
005ba8f6  push 0x5e06f4 
005ba8fb  call edi 
005ba8fd  test ax, ax 
005ba900  je 0x5ba90e 
005ba902  mov edx, 0x5e06f4 
005ba907  mov ecx, 0x5e06e4 
005ba90c  call esi 
005ba90e  mov edx, 0x412338 
005ba913  lea ecx, [ebp - 0x3c] 
005ba916  call dword ptr [0x5ea474] __vbaStrCopy
005ba91c  lea edx, [ebp - 0x3c] 
005ba91f  push edx 
005ba920  lea eax, [ebp - 0x50] 
005ba923  push eax 
005ba924  call 0x5b8ac0 
005ba929  lea ecx, [ebp - 0x3c] 
005ba92c  call dword ptr [0x5ea510] __vbaFreeStr
005ba932  lea ecx, [ebp - 0x50] 
005ba935  call dword ptr [0x5ea2d8] __vbaFreeVar
005ba93b  wait  
005ba93c  push 0x5ba982 
005ba941  jmp 0x5ba978 
005ba943  test byte ptr [ebp - 4], 4 
005ba947  je 0x5ba952 
005ba949  lea ecx, [ebp - 0x38] 
005ba94c  call dword ptr [0x5ea2d8] __vbaFreeVar
005ba952  lea ecx, [ebp - 0x3c] 
005ba955  call dword ptr [0x5ea510] __vbaFreeStr
005ba95b  lea ecx, [ebp - 0x40] 
005ba95e  call dword ptr [0x5ea514] __vbaFreeObj
005ba964  lea ecx, [ebp - 0x60] 
005ba967  push ecx 
005ba968  lea edx, [ebp - 0x50] 
005ba96b  push edx 
005ba96c  push 2 
005ba96e  call dword ptr [0x5ea2f0] __vbaFreeVarList
005ba974  add esp, 0xc 
005ba977  ret  
005ba978  lea ecx, [ebp - 0x28] 
005ba97b  jmp dword ptr [0x5ea2d8] __vbaFreeVar
005ba981  ret  
005ba982  mov eax, dword ptr [ebp + 8] 
005ba985  mov edx, dword ptr [ebp - 0x38] 
005ba988  mov ecx, eax 
005ba98a  mov dword ptr [ecx], edx 
005ba98c  mov edx, dword ptr [ebp - 0x34] 
005ba98f  mov dword ptr [ecx + 4], edx 
005ba992  mov edx, dword ptr [ebp - 0x30] 
005ba995  mov dword ptr [ecx + 8], edx 
005ba998  mov edx, dword ptr [ebp - 0x2c] 
005ba99b  pop edi 
005ba99c  mov dword ptr [ecx + 0xc], edx 
005ba99f  mov ecx, dword ptr [ebp - 0x14] 
005ba9a2  pop esi 
005ba9a3  mov dword ptr fs:[0], ecx 
005ba9aa  pop ebx 
005ba9ab  mov esp, ebp 
005ba9ad  pop ebp 
005ba9ae  ret 0x10 
005ba9b1  jmp 0x40237c 
005ba9b6  nop  
005ba9b7  nop  
005ba9b8  nop  
005ba9b9  nop  
005ba9ba  nop  
005ba9bb  nop  
005ba9bc  nop  
005ba9bd  nop  
005ba9be  nop  
005ba9bf  nop  
