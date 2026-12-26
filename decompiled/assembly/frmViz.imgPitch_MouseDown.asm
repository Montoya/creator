005d77b0  push ebp 
005d77b1  mov ebp, esp 
005d77b3  sub esp, 0xc 
005d77b6  push 0x402376 
005d77bb  mov eax, dword ptr fs:[0] 
005d77c1  push eax 
005d77c2  mov dword ptr fs:[0], esp 
005d77c9  sub esp, 0x38 
005d77cc  push ebx 
005d77cd  push esi 
005d77ce  mov esi, dword ptr [ebp + 8] 
005d77d1  push edi 
005d77d2  mov eax, esi 
005d77d4  and esi, 0xfffffffe 
005d77d7  mov ecx, dword ptr [esi] 
005d77d9  mov dword ptr [ebp - 0xc], esp 
005d77dc  and eax, 1 
005d77df  mov dword ptr [ebp - 8], 0x402228 
005d77e6  push esi 
005d77e7  mov dword ptr [ebp - 4], eax 
005d77ea  mov dword ptr [ebp + 8], esi 
005d77ed  call dword ptr [ecx + 4] 
005d77f0  xor eax, eax 
005d77f2  push 0x5e017c 
005d77f7  lea edx, [ebp - 0x38] 
005d77fa  mov dword ptr [ebp - 0x38], eax 
005d77fd  push edx 
005d77fe  mov dword ptr [ebp - 0x18], eax 
005d7801  mov dword ptr [ebp - 0x28], eax 
005d7804  mov dword ptr [ebp - 0x30], 1 
005d780b  mov dword ptr [ebp - 0x38], 0x8002 
005d7812  call dword ptr [0x5ea3c0] __vbaVarTstEq
005d7818  test ax, ax 
005d781b  je 0x5d7842 
005d781d  mov edx, 0x4132b0 
005d7822  lea ecx, [ebp - 0x18] 
005d7825  call dword ptr [0x5ea474] __vbaStrCopy
005d782b  lea eax, [ebp - 0x18] 
005d782e  push eax 
005d782f  call 0x5b0550 
005d7834  lea ecx, [ebp - 0x18] 
005d7837  call dword ptr [0x5ea510] __vbaFreeStr
005d783d  jmp 0x5d7917 
005d7842  mov edi, dword ptr [0x5ea2cc] 
005d7848  lea edx, [ebp - 0x38] 
005d784b  mov ecx, 0x5e011c 
005d7850  mov dword ptr [ebp - 0x30], 3 
005d7857  mov dword ptr [ebp - 0x38], 2 
005d785e  call edi 
005d7860  movsx eax, word ptr [0x5e0088] 
005d7867  cmp eax, 0x320 
005d786c  je 0x5d78b5 
005d786e  cmp eax, 0x400 
005d7873  jne 0x5d7917 
005d7879  mov ebx, dword ptr [ebp + 0x18] 
005d787c  fld dword ptr [ebx] 
005d787e  fsub dword ptr [0x4020a0] 
005d7884  fnstsw ax 
005d7886  test al, 0xd 
005d7888  jne 0x5d7959 
005d788e  fabs  
005d7890  fnstsw ax 
005d7892  test al, 0xd 
005d7894  jne 0x5d7959 
005d789a  fstp dword ptr [ebp - 0x48] 
005d789d  fld dword ptr [ebp - 0x48] 
005d78a0  call dword ptr [0x5ea374] __vbaFpR4
005d78a6  fcomp dword ptr [0x4020a4] 
005d78ac  fnstsw ax 
005d78ae  test ah, 1 
005d78b1  je 0x5d7917 
005d78b3  jmp 0x5d78ef 
005d78b5  mov ebx, dword ptr [ebp + 0x18] 
005d78b8  fld dword ptr [ebx] 
005d78ba  fsub dword ptr [0x4020a0] 
005d78c0  fnstsw ax 
005d78c2  test al, 0xd 
005d78c4  jne 0x5d7959 
005d78ca  fabs  
005d78cc  fnstsw ax 
005d78ce  test al, 0xd 
005d78d0  jne 0x5d7959 
005d78d6  fstp dword ptr [ebp - 0x4c] 
005d78d9  fld dword ptr [ebp - 0x4c] 
005d78dc  call dword ptr [0x5ea374] __vbaFpR4
005d78e2  fcomp dword ptr [0x4020a4] 
005d78e8  fnstsw ax 
005d78ea  test ah, 1 
005d78ed  je 0x5d7917 
005d78ef  lea edx, [ebp - 0x38] 
005d78f2  lea ecx, [esi + 0x94] 
005d78f8  mov dword ptr [ebp - 0x30], 0xffffffff 
005d78ff  mov dword ptr [ebp - 0x38], 0xb 
005d7906  call edi 
005d7908  fld dword ptr [ebx] 
005d790a  call dword ptr [0x5ea4c0] __vbaFpI2
005d7910  mov word ptr [esi + 0x144], ax 
005d7917  mov dword ptr [ebp - 4], 0 
005d791e  wait  
005d791f  push 0x5d793a 
005d7924  jmp 0x5d7939 
005d7926  lea ecx, [ebp - 0x18] 
005d7929  call dword ptr [0x5ea510] __vbaFreeStr
005d792f  lea ecx, [ebp - 0x28] 
005d7932  call dword ptr [0x5ea2d8] __vbaFreeVar
005d7938  ret  
005d7939  ret  
005d793a  mov eax, dword ptr [ebp + 8] 
005d793d  mov ecx, dword ptr [eax] 
005d793f  push eax 
005d7940  call dword ptr [ecx + 8] 
005d7943  mov ecx, dword ptr [ebp - 0x14] 
005d7946  mov eax, dword ptr [ebp - 4] 
005d7949  pop edi 
005d794a  pop esi 
005d794b  mov dword ptr fs:[0], ecx 
005d7952  pop ebx 
005d7953  mov esp, ebp 
005d7955  pop ebp 
005d7956  ret 0x14 
005d7959  jmp 0x40237c 
005d795e  nop  
005d795f  nop  
