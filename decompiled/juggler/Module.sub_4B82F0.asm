004b82f0  push ebp 
004b82f1  mov ebp, esp 
004b82f3  sub esp, 8 
004b82f6  push 0x401096 
004b82fb  mov eax, dword ptr fs:[0] 
004b8301  push eax 
004b8302  mov dword ptr fs:[0], esp 
004b8309  sub esp, 8 
004b830c  push ebx 
004b830d  push esi 
004b830e  push edi 
004b830f  mov dword ptr [ebp - 8], esp 
004b8312  push 0x401fd8 
004b8317  push 0 
004b8319  mov dword ptr [ebp - 4], 0x401048 
004b8320  mov dword ptr [ebp - 0x14], 0 
004b8327  call dword ptr [0x4ba194] __vbaCastObj
004b832d  push eax 
004b832e  lea eax, [ebp - 0x14] 
004b8331  push eax 
004b8332  call dword ptr [0x4ba120] __vbaObjSet
004b8338  push 0x4b8347 
004b833d  lea ecx, [ebp - 0x14] 
004b8340  jmp dword ptr [0x4ba1a8] __vbaFreeObj
004b8346  ret  
004b8347  mov ecx, dword ptr [ebp - 0x10] 
004b834a  pop edi 
004b834b  pop esi 
004b834c  mov dword ptr fs:[0], ecx 
004b8353  pop ebx 
004b8354  mov esp, ebp 
004b8356  pop ebp 
004b8357  ret  
004b8358  nop  
004b8359  nop  
004b835a  nop  
004b835b  nop  
004b835c  nop  
004b835d  nop  
004b835e  nop  
004b835f  nop  
004b8360  ret  
004b8361  nop  
004b8362  nop  
004b8363  nop  
004b8364  nop  
004b8365  nop  
004b8366  nop  
004b8367  nop  
004b8368  nop  
004b8369  nop  
004b836a  nop  
004b836b  nop  
004b836c  nop  
004b836d  nop  
004b836e  nop  
004b836f  nop  
